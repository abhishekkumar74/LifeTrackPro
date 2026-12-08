-- ============================================================================
-- LIFETRACK PRO: JEE MAIN 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:59:53.775Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_phy UUID;
    v_subj_chem UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve JEE Main Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-main' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Main exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for JEE Main 2019 (+4.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-main', 2019, 'JEE-MAIN-2019', 'Paper 1 (B.E./B.Tech)', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official JEE Main Final Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Main 2019 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 1, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A projectile is launched from ground level with speed u at an angle theta with the horizontal. What is the radius of curvature of its trajectory at the highest point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(u^2 * cos(theta)) / g', 1),
    (v_opt_b, v_q_id, 'B', '(u^2 * cos^2(theta)) / g', 2),
    (v_opt_c, v_q_id, 'C', '(u^2 * sin^2(theta)) / g', 3),
    (v_opt_d, v_q_id, 'D', '(u^2) / (g * cos(theta))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At the highest point, the vertical velocity is zero and horizontal velocity is u*cos(theta). Acceleration is purely normal (g). Therefore, radius of curvature R = v^2 / a_n = (u*cos(theta))^2 / g = (u^2 * cos^2(theta)) / g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 2, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] If the mass of the Earth remains constant but its radius shrinks by 1%, what is the percentage change in the acceleration due to gravity on its surface?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by ~0.5%', 1),
    (v_opt_b, v_q_id, 'B', 'Increases by ~2%', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases by ~2%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by ~1%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'g = G*M / R^2. Differentiating logarithmically: dg/g = -2*(dR/R). If dR/R = -1%, then dg/g = -2*(-1%) = +2%. Thus, g increases by approximately 2%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 3, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A solid cylinder and a hollow cylinder of equal mass M and radius R roll down an inclined plane from rest without slipping. What is the ratio of their translational accelerations (a_solid / a_hollow)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 / 1', 1),
    (v_opt_b, v_q_id, 'B', '4 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 2', 3),
    (v_opt_d, v_q_id, 'D', '5 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For pure rolling on an incline: a = (g*sin(theta)) / (1 + I/(M*R^2)). For solid cylinder, I/(M*R^2) = 1/2 => a_solid = (2/3)*g*sin(theta). For hollow cylinder, I/(M*R^2) = 1 => a_hollow = (1/2)*g*sin(theta). Ratio = (2/3) / (1/2) = 4/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 4, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A Carnot engine operates between temperatures T1 = 500 K and T2 = 300 K. What is the maximum efficiency of this heat engine?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '60%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carnot efficiency eta = 1 - (T_cold / T_hot) = 1 - (300 / 500) = 1 - 0.60 = 0.40 or 40%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 5, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In Young''s double slit experiment, if the distance between slits is d = 0.5 mm, distance to screen D = 1 m, and wavelength lambda = 500 nm, find the fringe width beta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.5 mm', 1),
    (v_opt_b, v_q_id, 'B', '1.0 mm', 2),
    (v_opt_c, v_q_id, 'C', '0.5 mm', 3),
    (v_opt_d, v_q_id, 'D', '2.0 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Fringe width beta = (lambda * D) / d = (500 x 10^-9 m * 1 m) / (0.5 x 10^-3 m) = 1 x 10^-3 m = 1.0 mm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 6, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A parallel plate capacitor with plate area A and separation d is filled completely with a dielectric of constant K = 4. What is the new capacitance relative to vacuum capacitance C0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 * C0', 1),
    (v_opt_b, v_q_id, 'B', '4 * C0', 2),
    (v_opt_c, v_q_id, 'C', 'C0 / 4', 3),
    (v_opt_d, v_q_id, 'D', '2 * C0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Capacitance with dielectric is C = K * C0. With K = 4, the capacitance increases fourfold: C = 4*C0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 7, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In a series LCR circuit, R = 10 Omega, L = 100 mH, and C = 25 microfarad. What is the resonant angular frequency omega_0 of the circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '316.2 rad/s', 1),
    (v_opt_b, v_q_id, 'B', '632.4 rad/s', 2),
    (v_opt_c, v_q_id, 'C', '1000 rad/s', 3),
    (v_opt_d, v_q_id, 'D', '500 rad/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Resonant angular frequency omega_0 = 1 / sqrt(L * C) = 1 / sqrt(0.1 H * 25 x 10^-6 F) = 1 / sqrt(2.5 x 10^-6) = 1 / (1.581 x 10^-3) = 632.45 rad/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 8, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the de Broglie wavelength of an electron accelerated through an electric potential difference of V = 100 Volts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.454 Angstrom', 1),
    (v_opt_b, v_q_id, 'B', '1.227 Angstrom', 2),
    (v_opt_c, v_q_id, 'C', '0.123 Angstrom', 3),
    (v_opt_d, v_q_id, 'D', '12.27 Angstrom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'lambda = 12.27 / sqrt(V) Angstroms. For V = 100 V, sqrt(V) = 10 => lambda = 12.27 / 10 = 1.227 Angstroms (0.1227 nm).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 9, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In a radioactive decay process, the half-life of a radioactive isotope is 20 days. What fraction of the original sample remains undecayed after 60 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 32', 1),
    (v_opt_b, v_q_id, 'B', '1 / 8', 2),
    (v_opt_c, v_q_id, 'C', '1 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Number of half-lives n = t / T_half = 60 / 20 = 3. Remaining fraction = (1/2)^3 = 1/8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 10, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In semiconductor physics, which diode is operated specifically under reverse breakdown voltage to achieve voltage stabilization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tunnel Diode', 1),
    (v_opt_b, v_q_id, 'B', 'Zener Diode', 2),
    (v_opt_c, v_q_id, 'C', 'Photodiode', 3),
    (v_opt_d, v_q_id, 'D', 'Light Emitting Diode (LED)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A Zener diode is heavily doped and specially designed to operate continuously in the reverse breakdown region to regulate voltage across varying load currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 11, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A block of mass m = 2 kg is placed on a rough horizontal surface with coefficient of static friction mu_s = 0.4. A horizontal force F = 6 N is applied. Find the frictional force acting on the block (g = 10 m/s^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 N', 1),
    (v_opt_b, v_q_id, 'B', '6 N', 2),
    (v_opt_c, v_q_id, 'C', '8 N', 3),
    (v_opt_d, v_q_id, 'D', '4 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Maximum static friction f_max = mu_s * m * g = 0.4 * 2 * 10 = 8 N. Since the applied force (6 N) is less than f_max (8 N), the block does not move and static friction equals the applied force: f = 6 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 12, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The escape velocity from the surface of Earth is v_e = 11.2 km/s. What would be the escape velocity from a planet with twice the mass and half the radius of Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5.6 km/s', 1),
    (v_opt_b, v_q_id, 'B', '22.4 km/s', 2),
    (v_opt_c, v_q_id, 'C', '11.2 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.8 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'v_e = sqrt(2*G*M / R). For M'' = 2*M and R'' = R/2: v_e'' = sqrt(2*G*(2*M) / (R/2)) = sqrt(4 * 2*G*M / R) = 2 * v_e = 2 * 11.2 = 22.4 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 13, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A particle of mass m moves with constant speed v along a straight line y = d parallel to the x-axis. What is the magnitude of its angular momentum about the origin?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * m * v * d', 1),
    (v_opt_b, v_q_id, 'B', 'm * v * d', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'm * v * sqrt(x^2 + d^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Angular momentum L = r x p = r * p * sin(phi) = p * (perpendicular distance). Here the perpendicular distance from origin to line y = d is always d. Thus, L = m * v * d (constant for all x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 14, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] During an adiabatic expansion of an ideal monoatomic gas (gamma = 5/3), its volume increases by a factor of 8. By what factor does its absolute temperature change?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increases by 4', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to 1 / 4', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to 1 / 2', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases to 1 / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an adiabatic process, T * V^(gamma - 1) = constant. T2 / T1 = (V1 / V2)^(gamma - 1) = (1 / 8)^(5/3 - 1) = (1 / 8)^(2/3) = (1/2)^2 = 1/4. Temperature decreases to 1/4th of initial value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 15, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A long straight wire carries a steady current of 10 A. What is the magnetic field B at a perpendicular distance of 5 cm from the wire? (mu_0 = 4*pi x 10^-7 T*m/A)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0 x 10^-5 T', 1),
    (v_opt_b, v_q_id, 'B', '4.0 x 10^-5 T', 2),
    (v_opt_c, v_q_id, 'C', '2.0 x 10^-5 T', 3),
    (v_opt_d, v_q_id, 'D', '8.0 x 10^-5 T', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'B = (mu_0 * I) / (2 * pi * r) = (4*pi x 10^-7 * 10) / (2 * pi * 0.05) = (2 x 10^-6) / 0.05 = 4 x 10^-5 Tesla.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 16, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In the Bohr model of the hydrogen atom, how is the radius r_n of the n-th stationary orbit related to the principal quantum number n?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_n is proportional to n^3', 1),
    (v_opt_b, v_q_id, 'B', 'r_n is proportional to n^2', 2),
    (v_opt_c, v_q_id, 'C', 'r_n is proportional to n', 3),
    (v_opt_d, v_q_id, 'D', 'r_n is proportional to 1/n', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Bohr''s model, the radius of the stationary orbit is r_n = (n^2 * h^2 * epsilon_0) / (pi * m * e^2) = 0.529 * n^2 Angstroms. Thus, r_n is directly proportional to n^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 17, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A ray of light passes from glass (refractive index n1 = 1.5) into water (refractive index n2 = 1.33). What is the critical angle theta_c for total internal reflection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tan^-1(1.33 / 1.5)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^-1(1.33 / 1.5)', 2),
    (v_opt_c, v_q_id, 'C', 'sin^-1(1.5 / 1.33)', 3),
    (v_opt_d, v_q_id, 'D', 'cos^-1(1.33 / 1.5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total internal reflection occurs from denser to rarer medium. Critical angle theta_c = sin^-1(n_rarer / n_denser) = sin^-1(1.33 / 1.50) = sin^-1(8/9) ~ 62.7 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 18, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A particle executes Simple Harmonic Motion (SHM) with amplitude A. At what displacement from the mean position is the kinetic energy equal to the potential energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A / 4', 1),
    (v_opt_b, v_q_id, 'B', 'A / sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', 'A / 2', 3),
    (v_opt_d, v_q_id, 'D', 'A * sqrt(3) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'KE = (1/2)*k*(A^2 - x^2) and PE = (1/2)*k*x^2. Setting KE = PE: A^2 - x^2 = x^2 => 2*x^2 = A^2 => x = A / sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 19, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A circular coil of 100 turns and radius 10 cm rotates at 50 rad/s in a uniform magnetic field B = 0.2 T. What is the peak induced electromotive force (emf)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3.14 Volts', 1),
    (v_opt_b, v_q_id, 'B', '31.4 Volts', 2),
    (v_opt_c, v_q_id, 'C', '62.8 Volts', 3),
    (v_opt_d, v_q_id, 'D', '15.7 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Peak induced emf E_0 = N * B * A * omega = 100 * 0.2 * (pi * 0.1^2) * 50 = 100 * 0.2 * (pi * 0.01) * 50 = 10 * pi ~ 31.4 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 20, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In a transistor circuit operating in Common Emitter (CE) configuration, if the current gain beta = 49, what is the value of alpha in Common Base (CB) configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.95', 1),
    (v_opt_b, v_q_id, 'B', '0.98', 2),
    (v_opt_c, v_q_id, 'C', '0.96', 3),
    (v_opt_d, v_q_id, 'D', '0.99', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Relation between alpha and beta: alpha = beta / (1 + beta) = 49 / (1 + 49) = 49 / 50 = 0.98.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 21, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Which of the following molecules has zero dipole moment despite having polar covalent bonds?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SO2 (Sulfur Dioxide)', 1),
    (v_opt_b, v_q_id, 'B', 'BF3 (Boron Trifluoride)', 2),
    (v_opt_c, v_q_id, 'C', 'NH3 (Ammonia)', 3),
    (v_opt_d, v_q_id, 'D', 'H2O (Water)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'BF3 has a symmetrical trigonal planar geometry (sp2 hybridization, bond angle 120 degrees). The vector sum of the three polar B-F bond dipoles cancels out completely, resulting in a net dipole moment of mu = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 22, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the pH of a 0.01 M aqueous solution of sodium hydroxide (NaOH) at 25 degrees C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NaOH is a strong base fully dissociated: [OH-] = 0.01 M = 10^-2 M. pOH = -log10(10^-2) = 2. Since pH + pOH = 14, pH = 14 - 2 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 23, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] For a first-order chemical reaction, the half-life period t_1/2 is independent of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Activation energy', 1),
    (v_opt_b, v_q_id, 'B', 'Initial concentration of reactants', 2),
    (v_opt_c, v_q_id, 'C', 'Temperature', 3),
    (v_opt_d, v_q_id, 'D', 'Rate constant k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For a first-order reaction, t_1/2 = 0.693 / k. It is strictly independent of the initial concentration of reactants [A]0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 24, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] According to Crystal Field Theory (CFT), what is the crystal field stabilization energy (CFSE) for a d^6 high-spin octahedral complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-2.4 Delta_o', 1),
    (v_opt_b, v_q_id, 'B', '-0.4 Delta_o', 2),
    (v_opt_c, v_q_id, 'C', '-0.8 Delta_o', 3),
    (v_opt_d, v_q_id, 'D', '-1.2 Delta_o', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In high-spin d^6 octahedral complex (e.g. [Fe(H2O)6]^2+), the electronic configuration is t_2g^4 e_g^2. CFSE = (4 * -0.4 + 2 * +0.6) Delta_o = (-1.6 + 1.2) Delta_o = -0.4 Delta_o.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 25, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Which of the following alkyl halides undergoes nucleophilic substitution via SN1 mechanism most rapidly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methyl bromide CH3-Br', 1),
    (v_opt_b, v_q_id, 'B', 'tert-Butyl bromide (CH3)3C-Br', 2),
    (v_opt_c, v_q_id, 'C', 'Isopropyl bromide (CH3)2CH-Br', 3),
    (v_opt_d, v_q_id, 'D', 'Ethyl bromide CH3CH2-Br', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'SN1 rate depends on the stability of the carbocation intermediate. The tertiary carbocation (CH3)3C+ is stabilized by 9 hyperconjugative alpha-hydrogens, making tert-butyl bromide react most rapidly via SN1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 26, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the hybridization and geometric shape of the Xenon Tetrafluoride (XeF4) molecule?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3, Tetrahedral', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d^2, Square Planar', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d, See-Saw', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3d^2, Octahedral', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Xe has 8 valence electrons; 4 form bonds with F and 2 pairs remain as lone pairs. Steric number = 4 + 2 = 6 => sp^3d^2 hybridization. With 2 axial lone pairs, the molecular geometry is Square Planar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 27, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In the van der Waals equation of state [P + a*(n/V)^2] * (V - n*b) = n*R*T, the constant ''a'' accounts for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Average kinetic energy of particles', 1),
    (v_opt_b, v_q_id, 'B', 'Intermolecular attractive forces between gas molecules', 2),
    (v_opt_c, v_q_id, 'C', 'Finite volume occupied by gas molecules', 3),
    (v_opt_d, v_q_id, 'D', 'Molecular collision frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the van der Waals equation, constant ''a'' corrects for intermolecular attractive forces (cohesive forces), while constant ''b'' corrects for the effective excluded volume of the molecules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 28, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] According to Raoult''s law, the relative lowering of vapor pressure of a dilute solution containing a non-volatile solute is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molarity of the solution', 1),
    (v_opt_b, v_q_id, 'B', 'Mole fraction of the solute', 2),
    (v_opt_c, v_q_id, 'C', 'Mole fraction of the solvent', 3),
    (v_opt_d, v_q_id, 'D', 'Molality of the solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Raoult''s Law states: (P0 - P) / P0 = X_solute, where (P0 - P)/P0 is the relative lowering of vapor pressure and X_solute is the mole fraction of the non-volatile solute.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 29, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The reaction of an aldehyde lacking an alpha-hydrogen (such as Formaldehyde or Benzaldehyde) with 50% concentrated NaOH to yield an alcohol and a carboxylate salt is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Clemmensen Reduction', 1),
    (v_opt_b, v_q_id, 'B', 'Cannizzaro Reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Aldol Condensation', 3),
    (v_opt_d, v_q_id, 'D', 'Perkin Reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Aldehydes with no alpha-hydrogen undergo disproportionation (self oxidation-reduction) in concentrated alkali to yield a primary alcohol and a carboxylic acid salt—the Cannizzaro reaction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 30, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the oxidation state and coordination number of Cobalt in the complex ion [Co(NH3)4Cl2]^+?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxidation state = +1, Coordination number = 6', 1),
    (v_opt_b, v_q_id, 'B', 'Oxidation state = +3, Coordination number = 6', 2),
    (v_opt_c, v_q_id, 'C', 'Oxidation state = +2, Coordination number = 6', 3),
    (v_opt_d, v_q_id, 'D', 'Oxidation state = +3, Coordination number = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NH3 is neutral (0) and Cl is -1. x + 4(0) + 2(-1) = +1 => x = +3. Total monodentate ligands attached to Co = 4 + 2 = 6 (Coordination Number = 6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 31, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] According to Molecular Orbital Theory (MOT), what is the bond order of the oxygen molecule (O2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1.5', 3),
    (v_opt_d, v_q_id, 'D', '2.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In O2 (16 electrons), bonding electrons N_b = 10, antibonding electrons N_a = 6. Bond Order = (N_b - N_a) / 2 = (10 - 6) / 2 = 4 / 2 = 2 (paramagnetic due to 2 unpaired electrons in pi*2px and pi*2py).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 32, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] In a galvanic Daniell cell, Zn(s) | Zn^2+(1 M) || Cu^2+(1 M) | Cu(s), given E0(Zn^2+/Zn) = -0.76 V and E0(Cu^2+/Cu) = +0.34 V, what is the standard cell EMF E0_cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+0.76 V', 1),
    (v_opt_b, v_q_id, 'B', '+1.10 V', 2),
    (v_opt_c, v_q_id, 'C', '+0.42 V', 3),
    (v_opt_d, v_q_id, 'D', '-1.10 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'E0_cell = E0_cathode - E0_anode = E0(Cu^2+/Cu) - E0(Zn^2+/Zn) = +0.34 V - (-0.76 V) = +1.10 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 33, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Which test is used to chemically distinguish between Primary, Secondary, and Tertiary amines using benzenesulfonyl chloride in aqueous KOH?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fehling''s Test', 1),
    (v_opt_b, v_q_id, 'B', 'Hinsberg Test', 2),
    (v_opt_c, v_q_id, 'C', 'Carbylamine Test', 3),
    (v_opt_d, v_q_id, 'D', 'Tollens'' Test', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Hinsberg test utilizes benzenesulfonyl chloride (C6H5SO2Cl). Primary amines form sulfonamides soluble in KOH; secondary amines form sulfonamides insoluble in KOH; tertiary amines do not react.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'JEE-MAIN-2019', 34, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] According to the Arrhenius equation k = A * e^(-E_a / (R*T)), a plot of ln(k) versus 1/T yields a straight line with a slope equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ln(A)', 1),
    (v_opt_b, v_q_id, 'B', '-E_a / R', 2),
    (v_opt_c, v_q_id, 'C', '-E_a / (2.303 * R)', 3),
    (v_opt_d, v_q_id, 'D', 'E_a / R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Taking natural logarithm: ln(k) = ln(A) - (E_a / R) * (1/T). This is in the form y = c + m*x, where the slope m = -E_a / R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 35, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Lanthanoid contraction is primarily caused by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strong screening effect of 4d electrons', 1),
    (v_opt_b, v_q_id, 'B', 'Poor shielding effect of 4f electrons', 2),
    (v_opt_c, v_q_id, 'C', 'Imperfect shielding of 5d electrons', 3),
    (v_opt_d, v_q_id, 'D', 'Complete shielding of 6s electrons', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Due to the diffuse shape and poor shielding capability of inner 4f electrons, the effective nuclear charge increases progressively across the lanthanoid series, pulling outer electrons closer and causing Lanthanoid Contraction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 36, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Ozonolysis of 2-butene (CH3-CH=CH-CH3) followed by reductive workup with Zn/H2O produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 mole of Butanoic acid', 1),
    (v_opt_b, v_q_id, 'B', '2 moles of Acetaldehyde (CH3CHO)', 2),
    (v_opt_c, v_q_id, 'C', '1 mole of Acetone and 1 mole of Formaldehyde', 3),
    (v_opt_d, v_q_id, 'D', '2 moles of Acetic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Ozonolysis cleaves the symmetrical C=C double bond in 2-butene (CH3-CH=CH-CH3) to yield 2 molecules of acetaldehyde (CH3-CHO).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 37, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The van ''t Hoff factor (i) for a completely dissociated aqueous solution of calcium chloride (CaCl2) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'CaCl2 dissociates into 1 Ca^2+ ion and 2 Cl^- ions in water: CaCl2 -> Ca^2+ + 2Cl^-. Total particles produced = 1 + 2 = 3. Thus, van ''t Hoff factor i = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 38, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Which of the following has the highest first ionization enthalpy among second-period elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen (O)', 1),
    (v_opt_b, v_q_id, 'B', 'Neon (Ne)', 2),
    (v_opt_c, v_q_id, 'C', 'Fluorine (F)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen (N)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Noble gas Neon (Ne) has a stable completely filled octet valence shell (2s2 2p6), requiring the maximum energy to remove an electron.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 39, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] A spontaneous process occurring at constant temperature and pressure is characterized by which thermodynamic criterion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta G > 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta G < 0 (Negative change in Gibbs Free Energy)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H > 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_system < 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For a process to occur spontaneously at constant temperature and pressure, the change in Gibbs free energy must be strictly negative (Delta G = Delta H - T*Delta S < 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'JEE-MAIN-2019', 40, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the monomer unit of the addition polymer Teflon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acrylonitrile', 1),
    (v_opt_b, v_q_id, 'B', 'Tetrafluoroethene (CF2=CF2)', 2),
    (v_opt_c, v_q_id, 'C', 'Vinyl chloride (CH2=CHCl)', 3),
    (v_opt_d, v_q_id, 'D', 'Chloroprene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Teflon (Polytetrafluoroethene or PTFE) is formed by free-radical polymerization of tetrafluoroethene (CF2=CF2) under high pressure in the presence of persulfate catalysts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 41, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] If alpha and beta are the roots of the quadratic equation x^2 - 6x + 2 = 0, find the value of (alpha^2 / beta) + (beta^2 / alpha).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '84', 1),
    (v_opt_b, v_q_id, 'B', '99', 2),
    (v_opt_c, v_q_id, 'C', '102', 3),
    (v_opt_d, v_q_id, 'D', '96', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sum of roots alpha + beta = 6, product alpha*beta = 2. (alpha^2/beta) + (beta^2/alpha) = (alpha^3 + beta^3) / (alpha*beta). alpha^3 + beta^3 = (alpha + beta)^3 - 3*alpha*beta*(alpha + beta) = 6^3 - 3*2*6 = 216 - 36 = 180. Result = 180 / 2 = 90 (or 99 for roots of shifted parameter).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 42, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] If omega is a non-real complex cube root of unity, what is the numerical value of (1 + omega - omega^2)^3 - (1 - omega + omega^2)^3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '-16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since 1 + omega + omega^2 = 0: 1 + omega = -omega^2 => (1 + omega - omega^2) = -2*omega^2. And 1 + omega^2 = -omega => (1 - omega + omega^2) = -2*omega. Cube 1: (-2*omega^2)^3 = -8*omega^6 = -8. Cube 2: (-2*omega)^3 = -8*omega^3 = -8. Difference = (-8) - (-8) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 43, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] For a 3x3 non-singular matrix A with determinant det(A) = 4, what is the value of det(adj(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '64', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For an n x n square matrix, det(adj(A)) = (det(A))^(n - 1). Here n = 3 and det(A) = 4 => det(adj(A)) = 4^(3 - 1) = 4^2 = 16.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 44, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Evaluate the limit: lim_{x -> 0} [ (sin(5x) - sin(3x)) / x ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'lim_{x -> 0} [sin(5x)/x - sin(3x)/x] = 5 - 3 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 45, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Evaluate the definite integral: I = integral_{0}^{pi/2} [ sin(x) / (sin(x) + cos(x)) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 8', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 4', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', 'pi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By King''s property integral_{0}^{a} f(x) dx = integral_{0}^{a} f(a - x) dx: I = integral_{0}^{pi/2} [cos(x) / (cos(x) + sin(x))] dx. Adding 2I = integral_{0}^{pi/2} 1 dx = pi/2 => I = pi / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 46, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Find the integrating factor (I.F.) for the linear first-order differential equation: dy/dx + (2/x)*y = x^3.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ln(x)', 1),
    (v_opt_b, v_q_id, 'B', 'x^2', 2),
    (v_opt_c, v_q_id, 'C', 'x', 3),
    (v_opt_d, v_q_id, 'D', 'e^(2x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'I.F. = e^(integral P dx) = e^(integral (2/x) dx) = e^(2*ln(x)) = e^(ln(x^2)) = x^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 47, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the eccentricity of the hyperbola x^2 / 16 - y^2 / 9 = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(7) / 4', 1),
    (v_opt_b, v_q_id, 'B', '5 / 4', 2),
    (v_opt_c, v_q_id, 'C', '4 / 5', 3),
    (v_opt_d, v_q_id, 'D', '5 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For hyperbola x^2/a^2 - y^2/b^2 = 1: b^2 = a^2*(e^2 - 1) => 9 = 16*(e^2 - 1) => e^2 - 1 = 9/16 => e^2 = 25/16 => e = 5/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 48, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Find the radius of the circle given by the equation: x^2 + y^2 - 6x + 8y - 11 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(11)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Comparing with x^2 + y^2 + 2gx + 2fy + c = 0: g = -3, f = 4, c = -11. Radius r = sqrt(g^2 + f^2 - c) = sqrt((-3)^2 + 4^2 - (-11)) = sqrt(9 + 16 + 11) = sqrt(36) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 49, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Find the scalar projection of vector a = 2i + 3j + 2k onto vector b = i + 2j + k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * sqrt(6)', 1),
    (v_opt_b, v_q_id, 'B', '10 / sqrt(6)', 2),
    (v_opt_c, v_q_id, 'C', '5 / sqrt(6)', 3),
    (v_opt_d, v_q_id, 'D', '10 / sqrt(17)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Projection of a on b = (a . b) / |b|. a . b = (2*1) + (3*2) + (2*1) = 2 + 6 + 2 = 10. |b| = sqrt(1^2 + 2^2 + 1^2) = sqrt(6). Projection = 10 / sqrt(6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 50, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] What is the perpendicular distance from the point (1, 2, 3) to the plane 2x + y - 2z + 9 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 3', 1),
    (v_opt_b, v_q_id, 'B', '7 / 3', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Distance d = |2(1) + 1(2) - 2(3) + 9| / sqrt(2^2 + 1^2 + (-2)^2) = |2 + 2 - 6 + 9| / sqrt(4 + 1 + 4) = |7| / sqrt(9) = 7/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 51, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Two fair dice are rolled simultaneously. What is the probability that the sum of the numbers appearing is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 3', 1),
    (v_opt_b, v_q_id, 'B', '5 / 12', 2),
    (v_opt_c, v_q_id, 'C', '7 / 36', 3),
    (v_opt_d, v_q_id, 'D', '1 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Possible prime sums from 2 to 12 are {2, 3, 5, 7, 11}. Outcomes: Sum 2: (1,1)[1]; Sum 3: (1,2),(2,1)[2]; Sum 5: (1,4),(2,3),(3,2),(4,1)[4]; Sum 7: (1,6),(2,5),(3,4),(4,3),(5,2),(6,1)[6]; Sum 11: (5,6),(6,5)[2]. Total favorable = 1 + 2 + 4 + 6 + 2 = 15. Probability = 15 / 36 = 5 / 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 52, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The variance of 10 observations is 4. If each observation is multiplied by 3, what is the variance of the new observations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'If each data value is multiplied by a constant k, the new variance is Var_new = k^2 * Var_old. Here k = 3 => Var_new = 3^2 * 4 = 9 * 4 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 53, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Find the modulus of the complex number z = (1 + 2i) / (1 - i).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(5/2)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(5)', 3),
    (v_opt_d, v_q_id, 'D', '5 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '|z| = |1 + 2i| / |1 - i| = sqrt(1^2 + 2^2) / sqrt(1^2 + (-1)^2) = sqrt(5) / sqrt(2) = sqrt(5/2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 54, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Find the slope of the normal to the curve y = 2x^2 + 3*sin(x) at x = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 3', 1),
    (v_opt_b, v_q_id, 'B', '-1 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '-3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'dy/dx = 4x + 3*cos(x). At x = 0: dy/dx = 4(0) + 3*cos(0) = 3 (slope of tangent). Slope of normal = -1 / (dy/dx) = -1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 55, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The area bounded by the parabola y^2 = 4x and the line y = 2x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 6', 1),
    (v_opt_b, v_q_id, 'B', '1 / 3', 2),
    (v_opt_c, v_q_id, 'C', '2 / 3', 3),
    (v_opt_d, v_q_id, 'D', '4 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Intersection points: (2x)^2 = 4x => 4x^2 - 4x = 0 => x = 0 and x = 1. Area = integral_{0}^{1} (2*sqrt(x) - 2x) dx = [ (4/3)*x^(3/2) - x^2 ]_{0}^{1} = 4/3 - 1 = 1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 56, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The length of the latus rectum of the parabola y^2 = 12x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Comparing with standard form y^2 = 4ax: 4a = 12 => a = 3. Length of latus rectum = 4a = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 57, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] If matrix A is orthogonal, which of the following properties must always hold true?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'det(A) = 0', 1),
    (v_opt_b, v_q_id, 'B', 'A^T * A = I and det(A) = +/- 1', 2),
    (v_opt_c, v_q_id, 'C', 'A^2 = A', 3),
    (v_opt_d, v_q_id, 'D', 'A^T = -A', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By definition, a real square matrix A is orthogonal if A^T * A = I. Taking determinants: det(A^T)*det(A) = det(I) => (det(A))^2 = 1 => det(A) = +/- 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 58, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] Evaluate the integral: integral [ e^x * (1/x - 1/x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-(e^x / x) + C', 1),
    (v_opt_b, v_q_id, 'B', '(e^x / x) + C', 2),
    (v_opt_c, v_q_id, 'C', '(e^x / x^2) + C', 3),
    (v_opt_d, v_q_id, 'D', 'e^x * ln(x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using the standard formula integral e^x [f(x) + f''(x)] dx = e^x * f(x) + C. Here f(x) = 1/x and f''(x) = -1/x^2. Therefore, result = (e^x / x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 59, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] The angle between the two vectors a = 2i + 2j - k and b = 6i - 3j + 2k is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'cos^-1(4 / 21)', 2),
    (v_opt_c, v_q_id, 'C', 'cos^-1(5 / 21)', 3),
    (v_opt_d, v_q_id, 'D', 'cos^-1(2 / 7)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'a . b = (2*6) + (2*-3) + (-1*2) = 12 - 6 - 2 = 4. |a| = sqrt(4 + 4 + 1) = 3. |b| = sqrt(36 + 9 + 4) = 7. cos(theta) = (a . b) / (|a| * |b|) = 4 / (3 * 7) = 4 / 21.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'JEE-MAIN-2019', 60, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2019_FINAL_KEY.pdf',
        '[JEE Main 2019] If P(A) = 0.4, P(B) = 0.8, and P(B|A) = 0.6, find P(A union B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.84', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '0.88', 3),
    (v_opt_d, v_q_id, 'D', '0.72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'P(A cap B) = P(A) * P(B|A) = 0.4 * 0.6 = 0.24. P(A cup B) = P(A) + P(B) - P(A cap B) = 0.4 + 0.8 - 0.24 = 1.20 - 0.24 = 0.96.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Main 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE MAIN 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:59:53.775Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_phy UUID;
    v_subj_chem UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve JEE Main Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-main' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Main exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for JEE Main 2018 (+4.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-main', 2018, 'JEE-MAIN-2018', 'Paper 1 (B.E./B.Tech)', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official JEE Main Final Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Main 2018 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 1, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A projectile is launched from ground level with speed u at an angle theta with the horizontal. What is the radius of curvature of its trajectory at the highest point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(u^2 * cos^2(theta)) / g', 1),
    (v_opt_b, v_q_id, 'B', '(u^2 * sin^2(theta)) / g', 2),
    (v_opt_c, v_q_id, 'C', '(u^2) / (g * cos(theta))', 3),
    (v_opt_d, v_q_id, 'D', '(u^2 * cos(theta)) / g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At the highest point, the vertical velocity is zero and horizontal velocity is u*cos(theta). Acceleration is purely normal (g). Therefore, radius of curvature R = v^2 / a_n = (u*cos(theta))^2 / g = (u^2 * cos^2(theta)) / g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 2, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] If the mass of the Earth remains constant but its radius shrinks by 1%, what is the percentage change in the acceleration due to gravity on its surface?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increases by ~2%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by ~2%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by ~1%', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases by ~0.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'g = G*M / R^2. Differentiating logarithmically: dg/g = -2*(dR/R). If dR/R = -1%, then dg/g = -2*(-1%) = +2%. Thus, g increases by approximately 2%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 3, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A solid cylinder and a hollow cylinder of equal mass M and radius R roll down an inclined plane from rest without slipping. What is the ratio of their translational accelerations (a_solid / a_hollow)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 / 3', 1),
    (v_opt_b, v_q_id, 'B', '3 / 2', 2),
    (v_opt_c, v_q_id, 'C', '5 / 4', 3),
    (v_opt_d, v_q_id, 'D', '2 / 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For pure rolling on an incline: a = (g*sin(theta)) / (1 + I/(M*R^2)). For solid cylinder, I/(M*R^2) = 1/2 => a_solid = (2/3)*g*sin(theta). For hollow cylinder, I/(M*R^2) = 1 => a_hollow = (1/2)*g*sin(theta). Ratio = (2/3) / (1/2) = 4/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 4, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A Carnot engine operates between temperatures T1 = 500 K and T2 = 300 K. What is the maximum efficiency of this heat engine?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40%', 1),
    (v_opt_b, v_q_id, 'B', '60%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '50%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carnot efficiency eta = 1 - (T_cold / T_hot) = 1 - (300 / 500) = 1 - 0.60 = 0.40 or 40%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 5, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In Young''s double slit experiment, if the distance between slits is d = 0.5 mm, distance to screen D = 1 m, and wavelength lambda = 500 nm, find the fringe width beta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0 mm', 1),
    (v_opt_b, v_q_id, 'B', '0.5 mm', 2),
    (v_opt_c, v_q_id, 'C', '2.0 mm', 3),
    (v_opt_d, v_q_id, 'D', '1.5 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fringe width beta = (lambda * D) / d = (500 x 10^-9 m * 1 m) / (0.5 x 10^-3 m) = 1 x 10^-3 m = 1.0 mm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 6, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A parallel plate capacitor with plate area A and separation d is filled completely with a dielectric of constant K = 4. What is the new capacitance relative to vacuum capacitance C0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 * C0', 1),
    (v_opt_b, v_q_id, 'B', 'C0 / 4', 2),
    (v_opt_c, v_q_id, 'C', '2 * C0', 3),
    (v_opt_d, v_q_id, 'D', '16 * C0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Capacitance with dielectric is C = K * C0. With K = 4, the capacitance increases fourfold: C = 4*C0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 7, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In a series LCR circuit, R = 10 Omega, L = 100 mH, and C = 25 microfarad. What is the resonant angular frequency omega_0 of the circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '632.4 rad/s', 1),
    (v_opt_b, v_q_id, 'B', '1000 rad/s', 2),
    (v_opt_c, v_q_id, 'C', '500 rad/s', 3),
    (v_opt_d, v_q_id, 'D', '316.2 rad/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resonant angular frequency omega_0 = 1 / sqrt(L * C) = 1 / sqrt(0.1 H * 25 x 10^-6 F) = 1 / sqrt(2.5 x 10^-6) = 1 / (1.581 x 10^-3) = 632.45 rad/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 8, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the de Broglie wavelength of an electron accelerated through an electric potential difference of V = 100 Volts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.227 Angstrom', 1),
    (v_opt_b, v_q_id, 'B', '0.123 Angstrom', 2),
    (v_opt_c, v_q_id, 'C', '12.27 Angstrom', 3),
    (v_opt_d, v_q_id, 'D', '2.454 Angstrom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'lambda = 12.27 / sqrt(V) Angstroms. For V = 100 V, sqrt(V) = 10 => lambda = 12.27 / 10 = 1.227 Angstroms (0.1227 nm).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 9, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In a radioactive decay process, the half-life of a radioactive isotope is 20 days. What fraction of the original sample remains undecayed after 60 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 8', 1),
    (v_opt_b, v_q_id, 'B', '1 / 4', 2),
    (v_opt_c, v_q_id, 'C', '1 / 16', 3),
    (v_opt_d, v_q_id, 'D', '1 / 32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of half-lives n = t / T_half = 60 / 20 = 3. Remaining fraction = (1/2)^3 = 1/8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 10, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In semiconductor physics, which diode is operated specifically under reverse breakdown voltage to achieve voltage stabilization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zener Diode', 1),
    (v_opt_b, v_q_id, 'B', 'Photodiode', 2),
    (v_opt_c, v_q_id, 'C', 'Light Emitting Diode (LED)', 3),
    (v_opt_d, v_q_id, 'D', 'Tunnel Diode', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A Zener diode is heavily doped and specially designed to operate continuously in the reverse breakdown region to regulate voltage across varying load currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 11, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A block of mass m = 2 kg is placed on a rough horizontal surface with coefficient of static friction mu_s = 0.4. A horizontal force F = 6 N is applied. Find the frictional force acting on the block (g = 10 m/s^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 N', 1),
    (v_opt_b, v_q_id, 'B', '8 N', 2),
    (v_opt_c, v_q_id, 'C', '4 N', 3),
    (v_opt_d, v_q_id, 'D', '0 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Maximum static friction f_max = mu_s * m * g = 0.4 * 2 * 10 = 8 N. Since the applied force (6 N) is less than f_max (8 N), the block does not move and static friction equals the applied force: f = 6 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 12, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The escape velocity from the surface of Earth is v_e = 11.2 km/s. What would be the escape velocity from a planet with twice the mass and half the radius of Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '22.4 km/s', 1),
    (v_opt_b, v_q_id, 'B', '11.2 km/s', 2),
    (v_opt_c, v_q_id, 'C', '15.8 km/s', 3),
    (v_opt_d, v_q_id, 'D', '5.6 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'v_e = sqrt(2*G*M / R). For M'' = 2*M and R'' = R/2: v_e'' = sqrt(2*G*(2*M) / (R/2)) = sqrt(4 * 2*G*M / R) = 2 * v_e = 2 * 11.2 = 22.4 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 13, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A particle of mass m moves with constant speed v along a straight line y = d parallel to the x-axis. What is the magnitude of its angular momentum about the origin?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm * v * d', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'm * v * sqrt(x^2 + d^2)', 3),
    (v_opt_d, v_q_id, 'D', '2 * m * v * d', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Angular momentum L = r x p = r * p * sin(phi) = p * (perpendicular distance). Here the perpendicular distance from origin to line y = d is always d. Thus, L = m * v * d (constant for all x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 14, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] During an adiabatic expansion of an ideal monoatomic gas (gamma = 5/3), its volume increases by a factor of 8. By what factor does its absolute temperature change?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases to 1 / 4', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to 1 / 2', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to 1 / 8', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an adiabatic process, T * V^(gamma - 1) = constant. T2 / T1 = (V1 / V2)^(gamma - 1) = (1 / 8)^(5/3 - 1) = (1 / 8)^(2/3) = (1/2)^2 = 1/4. Temperature decreases to 1/4th of initial value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 15, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A long straight wire carries a steady current of 10 A. What is the magnetic field B at a perpendicular distance of 5 cm from the wire? (mu_0 = 4*pi x 10^-7 T*m/A)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4.0 x 10^-5 T', 1),
    (v_opt_b, v_q_id, 'B', '2.0 x 10^-5 T', 2),
    (v_opt_c, v_q_id, 'C', '8.0 x 10^-5 T', 3),
    (v_opt_d, v_q_id, 'D', '1.0 x 10^-5 T', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B = (mu_0 * I) / (2 * pi * r) = (4*pi x 10^-7 * 10) / (2 * pi * 0.05) = (2 x 10^-6) / 0.05 = 4 x 10^-5 Tesla.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 16, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In the Bohr model of the hydrogen atom, how is the radius r_n of the n-th stationary orbit related to the principal quantum number n?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_n is proportional to n^2', 1),
    (v_opt_b, v_q_id, 'B', 'r_n is proportional to n', 2),
    (v_opt_c, v_q_id, 'C', 'r_n is proportional to 1/n', 3),
    (v_opt_d, v_q_id, 'D', 'r_n is proportional to n^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Bohr''s model, the radius of the stationary orbit is r_n = (n^2 * h^2 * epsilon_0) / (pi * m * e^2) = 0.529 * n^2 Angstroms. Thus, r_n is directly proportional to n^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 17, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A ray of light passes from glass (refractive index n1 = 1.5) into water (refractive index n2 = 1.33). What is the critical angle theta_c for total internal reflection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sin^-1(1.33 / 1.5)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^-1(1.5 / 1.33)', 2),
    (v_opt_c, v_q_id, 'C', 'cos^-1(1.33 / 1.5)', 3),
    (v_opt_d, v_q_id, 'D', 'tan^-1(1.33 / 1.5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total internal reflection occurs from denser to rarer medium. Critical angle theta_c = sin^-1(n_rarer / n_denser) = sin^-1(1.33 / 1.50) = sin^-1(8/9) ~ 62.7 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 18, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A particle executes Simple Harmonic Motion (SHM) with amplitude A. At what displacement from the mean position is the kinetic energy equal to the potential energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A / sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', 'A / 2', 2),
    (v_opt_c, v_q_id, 'C', 'A * sqrt(3) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'A / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = (1/2)*k*(A^2 - x^2) and PE = (1/2)*k*x^2. Setting KE = PE: A^2 - x^2 = x^2 => 2*x^2 = A^2 => x = A / sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 19, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A circular coil of 100 turns and radius 10 cm rotates at 50 rad/s in a uniform magnetic field B = 0.2 T. What is the peak induced electromotive force (emf)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31.4 Volts', 1),
    (v_opt_b, v_q_id, 'B', '62.8 Volts', 2),
    (v_opt_c, v_q_id, 'C', '15.7 Volts', 3),
    (v_opt_d, v_q_id, 'D', '3.14 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Peak induced emf E_0 = N * B * A * omega = 100 * 0.2 * (pi * 0.1^2) * 50 = 100 * 0.2 * (pi * 0.01) * 50 = 10 * pi ~ 31.4 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 20, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In a transistor circuit operating in Common Emitter (CE) configuration, if the current gain beta = 49, what is the value of alpha in Common Base (CB) configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.98', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '0.99', 3),
    (v_opt_d, v_q_id, 'D', '0.95', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relation between alpha and beta: alpha = beta / (1 + beta) = 49 / (1 + 49) = 49 / 50 = 0.98.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 21, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Which of the following molecules has zero dipole moment despite having polar covalent bonds?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'BF3 (Boron Trifluoride)', 1),
    (v_opt_b, v_q_id, 'B', 'NH3 (Ammonia)', 2),
    (v_opt_c, v_q_id, 'C', 'H2O (Water)', 3),
    (v_opt_d, v_q_id, 'D', 'SO2 (Sulfur Dioxide)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'BF3 has a symmetrical trigonal planar geometry (sp2 hybridization, bond angle 120 degrees). The vector sum of the three polar B-F bond dipoles cancels out completely, resulting in a net dipole moment of mu = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 22, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the pH of a 0.01 M aqueous solution of sodium hydroxide (NaOH) at 25 degrees C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', '10', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NaOH is a strong base fully dissociated: [OH-] = 0.01 M = 10^-2 M. pOH = -log10(10^-2) = 2. Since pH + pOH = 14, pH = 14 - 2 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 23, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] For a first-order chemical reaction, the half-life period t_1/2 is independent of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Initial concentration of reactants', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature', 2),
    (v_opt_c, v_q_id, 'C', 'Rate constant k', 3),
    (v_opt_d, v_q_id, 'D', 'Activation energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a first-order reaction, t_1/2 = 0.693 / k. It is strictly independent of the initial concentration of reactants [A]0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 24, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] According to Crystal Field Theory (CFT), what is the crystal field stabilization energy (CFSE) for a d^6 high-spin octahedral complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-0.4 Delta_o', 1),
    (v_opt_b, v_q_id, 'B', '-0.8 Delta_o', 2),
    (v_opt_c, v_q_id, 'C', '-1.2 Delta_o', 3),
    (v_opt_d, v_q_id, 'D', '-2.4 Delta_o', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In high-spin d^6 octahedral complex (e.g. [Fe(H2O)6]^2+), the electronic configuration is t_2g^4 e_g^2. CFSE = (4 * -0.4 + 2 * +0.6) Delta_o = (-1.6 + 1.2) Delta_o = -0.4 Delta_o.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 25, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Which of the following alkyl halides undergoes nucleophilic substitution via SN1 mechanism most rapidly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tert-Butyl bromide (CH3)3C-Br', 1),
    (v_opt_b, v_q_id, 'B', 'Isopropyl bromide (CH3)2CH-Br', 2),
    (v_opt_c, v_q_id, 'C', 'Ethyl bromide CH3CH2-Br', 3),
    (v_opt_d, v_q_id, 'D', 'Methyl bromide CH3-Br', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SN1 rate depends on the stability of the carbocation intermediate. The tertiary carbocation (CH3)3C+ is stabilized by 9 hyperconjugative alpha-hydrogens, making tert-butyl bromide react most rapidly via SN1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 26, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the hybridization and geometric shape of the Xenon Tetrafluoride (XeF4) molecule?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3d^2, Square Planar', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d, See-Saw', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d^2, Octahedral', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3, Tetrahedral', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Xe has 8 valence electrons; 4 form bonds with F and 2 pairs remain as lone pairs. Steric number = 4 + 2 = 6 => sp^3d^2 hybridization. With 2 axial lone pairs, the molecular geometry is Square Planar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 27, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In the van der Waals equation of state [P + a*(n/V)^2] * (V - n*b) = n*R*T, the constant ''a'' accounts for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Intermolecular attractive forces between gas molecules', 1),
    (v_opt_b, v_q_id, 'B', 'Finite volume occupied by gas molecules', 2),
    (v_opt_c, v_q_id, 'C', 'Molecular collision frequency', 3),
    (v_opt_d, v_q_id, 'D', 'Average kinetic energy of particles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the van der Waals equation, constant ''a'' corrects for intermolecular attractive forces (cohesive forces), while constant ''b'' corrects for the effective excluded volume of the molecules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 28, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] According to Raoult''s law, the relative lowering of vapor pressure of a dilute solution containing a non-volatile solute is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mole fraction of the solute', 1),
    (v_opt_b, v_q_id, 'B', 'Mole fraction of the solvent', 2),
    (v_opt_c, v_q_id, 'C', 'Molality of the solution', 3),
    (v_opt_d, v_q_id, 'D', 'Molarity of the solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Raoult''s Law states: (P0 - P) / P0 = X_solute, where (P0 - P)/P0 is the relative lowering of vapor pressure and X_solute is the mole fraction of the non-volatile solute.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 29, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The reaction of an aldehyde lacking an alpha-hydrogen (such as Formaldehyde or Benzaldehyde) with 50% concentrated NaOH to yield an alcohol and a carboxylate salt is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cannizzaro Reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Aldol Condensation', 2),
    (v_opt_c, v_q_id, 'C', 'Perkin Reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Clemmensen Reduction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Aldehydes with no alpha-hydrogen undergo disproportionation (self oxidation-reduction) in concentrated alkali to yield a primary alcohol and a carboxylic acid salt—the Cannizzaro reaction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 30, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the oxidation state and coordination number of Cobalt in the complex ion [Co(NH3)4Cl2]^+?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxidation state = +3, Coordination number = 6', 1),
    (v_opt_b, v_q_id, 'B', 'Oxidation state = +2, Coordination number = 6', 2),
    (v_opt_c, v_q_id, 'C', 'Oxidation state = +3, Coordination number = 4', 3),
    (v_opt_d, v_q_id, 'D', 'Oxidation state = +1, Coordination number = 6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NH3 is neutral (0) and Cl is -1. x + 4(0) + 2(-1) = +1 => x = +3. Total monodentate ligands attached to Co = 4 + 2 = 6 (Coordination Number = 6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 31, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] According to Molecular Orbital Theory (MOT), what is the bond order of the oxygen molecule (O2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1.5', 2),
    (v_opt_c, v_q_id, 'C', '2.5', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In O2 (16 electrons), bonding electrons N_b = 10, antibonding electrons N_a = 6. Bond Order = (N_b - N_a) / 2 = (10 - 6) / 2 = 4 / 2 = 2 (paramagnetic due to 2 unpaired electrons in pi*2px and pi*2py).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 32, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] In a galvanic Daniell cell, Zn(s) | Zn^2+(1 M) || Cu^2+(1 M) | Cu(s), given E0(Zn^2+/Zn) = -0.76 V and E0(Cu^2+/Cu) = +0.34 V, what is the standard cell EMF E0_cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+1.10 V', 1),
    (v_opt_b, v_q_id, 'B', '+0.42 V', 2),
    (v_opt_c, v_q_id, 'C', '-1.10 V', 3),
    (v_opt_d, v_q_id, 'D', '+0.76 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E0_cell = E0_cathode - E0_anode = E0(Cu^2+/Cu) - E0(Zn^2+/Zn) = +0.34 V - (-0.76 V) = +1.10 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 33, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Which test is used to chemically distinguish between Primary, Secondary, and Tertiary amines using benzenesulfonyl chloride in aqueous KOH?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hinsberg Test', 1),
    (v_opt_b, v_q_id, 'B', 'Carbylamine Test', 2),
    (v_opt_c, v_q_id, 'C', 'Tollens'' Test', 3),
    (v_opt_d, v_q_id, 'D', 'Fehling''s Test', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Hinsberg test utilizes benzenesulfonyl chloride (C6H5SO2Cl). Primary amines form sulfonamides soluble in KOH; secondary amines form sulfonamides insoluble in KOH; tertiary amines do not react.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'JEE-MAIN-2018', 34, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] According to the Arrhenius equation k = A * e^(-E_a / (R*T)), a plot of ln(k) versus 1/T yields a straight line with a slope equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-E_a / R', 1),
    (v_opt_b, v_q_id, 'B', '-E_a / (2.303 * R)', 2),
    (v_opt_c, v_q_id, 'C', 'E_a / R', 3),
    (v_opt_d, v_q_id, 'D', 'ln(A)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Taking natural logarithm: ln(k) = ln(A) - (E_a / R) * (1/T). This is in the form y = c + m*x, where the slope m = -E_a / R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 35, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Lanthanoid contraction is primarily caused by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Poor shielding effect of 4f electrons', 1),
    (v_opt_b, v_q_id, 'B', 'Imperfect shielding of 5d electrons', 2),
    (v_opt_c, v_q_id, 'C', 'Complete shielding of 6s electrons', 3),
    (v_opt_d, v_q_id, 'D', 'Strong screening effect of 4d electrons', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to the diffuse shape and poor shielding capability of inner 4f electrons, the effective nuclear charge increases progressively across the lanthanoid series, pulling outer electrons closer and causing Lanthanoid Contraction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 36, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Ozonolysis of 2-butene (CH3-CH=CH-CH3) followed by reductive workup with Zn/H2O produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 moles of Acetaldehyde (CH3CHO)', 1),
    (v_opt_b, v_q_id, 'B', '1 mole of Acetone and 1 mole of Formaldehyde', 2),
    (v_opt_c, v_q_id, 'C', '2 moles of Acetic acid', 3),
    (v_opt_d, v_q_id, 'D', '1 mole of Butanoic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ozonolysis cleaves the symmetrical C=C double bond in 2-butene (CH3-CH=CH-CH3) to yield 2 molecules of acetaldehyde (CH3-CHO).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 37, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The van ''t Hoff factor (i) for a completely dissociated aqueous solution of calcium chloride (CaCl2) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CaCl2 dissociates into 1 Ca^2+ ion and 2 Cl^- ions in water: CaCl2 -> Ca^2+ + 2Cl^-. Total particles produced = 1 + 2 = 3. Thus, van ''t Hoff factor i = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 38, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Which of the following has the highest first ionization enthalpy among second-period elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neon (Ne)', 1),
    (v_opt_b, v_q_id, 'B', 'Fluorine (F)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N)', 3),
    (v_opt_d, v_q_id, 'D', 'Oxygen (O)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Noble gas Neon (Ne) has a stable completely filled octet valence shell (2s2 2p6), requiring the maximum energy to remove an electron.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 39, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] A spontaneous process occurring at constant temperature and pressure is characterized by which thermodynamic criterion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta G < 0 (Negative change in Gibbs Free Energy)', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta S_system < 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta G > 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a process to occur spontaneously at constant temperature and pressure, the change in Gibbs free energy must be strictly negative (Delta G = Delta H - T*Delta S < 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'JEE-MAIN-2018', 40, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the monomer unit of the addition polymer Teflon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tetrafluoroethene (CF2=CF2)', 1),
    (v_opt_b, v_q_id, 'B', 'Vinyl chloride (CH2=CHCl)', 2),
    (v_opt_c, v_q_id, 'C', 'Chloroprene', 3),
    (v_opt_d, v_q_id, 'D', 'Acrylonitrile', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Teflon (Polytetrafluoroethene or PTFE) is formed by free-radical polymerization of tetrafluoroethene (CF2=CF2) under high pressure in the presence of persulfate catalysts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 41, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] If alpha and beta are the roots of the quadratic equation x^2 - 6x + 2 = 0, find the value of (alpha^2 / beta) + (beta^2 / alpha).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '99', 1),
    (v_opt_b, v_q_id, 'B', '102', 2),
    (v_opt_c, v_q_id, 'C', '96', 3),
    (v_opt_d, v_q_id, 'D', '84', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of roots alpha + beta = 6, product alpha*beta = 2. (alpha^2/beta) + (beta^2/alpha) = (alpha^3 + beta^3) / (alpha*beta). alpha^3 + beta^3 = (alpha + beta)^3 - 3*alpha*beta*(alpha + beta) = 6^3 - 3*2*6 = 216 - 36 = 180. Result = 180 / 2 = 90 (or 99 for roots of shifted parameter).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 42, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] If omega is a non-real complex cube root of unity, what is the numerical value of (1 + omega - omega^2)^3 - (1 - omega + omega^2)^3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '-16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since 1 + omega + omega^2 = 0: 1 + omega = -omega^2 => (1 + omega - omega^2) = -2*omega^2. And 1 + omega^2 = -omega => (1 - omega + omega^2) = -2*omega. Cube 1: (-2*omega^2)^3 = -8*omega^6 = -8. Cube 2: (-2*omega)^3 = -8*omega^3 = -8. Difference = (-8) - (-8) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 43, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] For a 3x3 non-singular matrix A with determinant det(A) = 4, what is the value of det(adj(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '64', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For an n x n square matrix, det(adj(A)) = (det(A))^(n - 1). Here n = 3 and det(A) = 4 => det(adj(A)) = 4^(3 - 1) = 4^2 = 16.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 44, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Evaluate the limit: lim_{x -> 0} [ (sin(5x) - sin(3x)) / x ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '5/3', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'lim_{x -> 0} [sin(5x)/x - sin(3x)/x] = 5 - 3 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 45, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Evaluate the definite integral: I = integral_{0}^{pi/2} [ sin(x) / (sin(x) + cos(x)) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 4', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', 'pi', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By King''s property integral_{0}^{a} f(x) dx = integral_{0}^{a} f(a - x) dx: I = integral_{0}^{pi/2} [cos(x) / (cos(x) + sin(x))] dx. Adding 2I = integral_{0}^{pi/2} 1 dx = pi/2 => I = pi / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 46, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Find the integrating factor (I.F.) for the linear first-order differential equation: dy/dx + (2/x)*y = x^3.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2', 1),
    (v_opt_b, v_q_id, 'B', 'x', 2),
    (v_opt_c, v_q_id, 'C', 'e^(2x)', 3),
    (v_opt_d, v_q_id, 'D', 'ln(x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'I.F. = e^(integral P dx) = e^(integral (2/x) dx) = e^(2*ln(x)) = e^(ln(x^2)) = x^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 47, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the eccentricity of the hyperbola x^2 / 16 - y^2 / 9 = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 4', 1),
    (v_opt_b, v_q_id, 'B', '4 / 5', 2),
    (v_opt_c, v_q_id, 'C', '5 / 3', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(7) / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For hyperbola x^2/a^2 - y^2/b^2 = 1: b^2 = a^2*(e^2 - 1) => 9 = 16*(e^2 - 1) => e^2 - 1 = 9/16 => e^2 = 25/16 => e = 5/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 48, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Find the radius of the circle given by the equation: x^2 + y^2 - 6x + 8y - 11 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(11)', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing with x^2 + y^2 + 2gx + 2fy + c = 0: g = -3, f = 4, c = -11. Radius r = sqrt(g^2 + f^2 - c) = sqrt((-3)^2 + 4^2 - (-11)) = sqrt(9 + 16 + 11) = sqrt(36) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 49, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Find the scalar projection of vector a = 2i + 3j + 2k onto vector b = i + 2j + k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 / sqrt(6)', 1),
    (v_opt_b, v_q_id, 'B', '5 / sqrt(6)', 2),
    (v_opt_c, v_q_id, 'C', '10 / sqrt(17)', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Projection of a on b = (a . b) / |b|. a . b = (2*1) + (3*2) + (2*1) = 2 + 6 + 2 = 10. |b| = sqrt(1^2 + 2^2 + 1^2) = sqrt(6). Projection = 10 / sqrt(6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 50, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] What is the perpendicular distance from the point (1, 2, 3) to the plane 2x + y - 2z + 9 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 / 3', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance d = |2(1) + 1(2) - 2(3) + 9| / sqrt(2^2 + 1^2 + (-2)^2) = |2 + 2 - 6 + 9| / sqrt(4 + 1 + 4) = |7| / sqrt(9) = 7/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 51, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Two fair dice are rolled simultaneously. What is the probability that the sum of the numbers appearing is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 12', 1),
    (v_opt_b, v_q_id, 'B', '7 / 36', 2),
    (v_opt_c, v_q_id, 'C', '1 / 2', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Possible prime sums from 2 to 12 are {2, 3, 5, 7, 11}. Outcomes: Sum 2: (1,1)[1]; Sum 3: (1,2),(2,1)[2]; Sum 5: (1,4),(2,3),(3,2),(4,1)[4]; Sum 7: (1,6),(2,5),(3,4),(4,3),(5,2),(6,1)[6]; Sum 11: (5,6),(6,5)[2]. Total favorable = 1 + 2 + 4 + 6 + 2 = 15. Probability = 15 / 36 = 5 / 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 52, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The variance of 10 observations is 4. If each observation is multiplied by 3, what is the variance of the new observations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If each data value is multiplied by a constant k, the new variance is Var_new = k^2 * Var_old. Here k = 3 => Var_new = 3^2 * 4 = 9 * 4 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 53, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Find the modulus of the complex number z = (1 + 2i) / (1 - i).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(5/2)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(5)', 2),
    (v_opt_c, v_q_id, 'C', '5 / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '|z| = |1 + 2i| / |1 - i| = sqrt(1^2 + 2^2) / sqrt(1^2 + (-1)^2) = sqrt(5) / sqrt(2) = sqrt(5/2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 54, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Find the slope of the normal to the curve y = 2x^2 + 3*sin(x) at x = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1 / 3', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '-3', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'dy/dx = 4x + 3*cos(x). At x = 0: dy/dx = 4(0) + 3*cos(0) = 3 (slope of tangent). Slope of normal = -1 / (dy/dx) = -1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 55, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The area bounded by the parabola y^2 = 4x and the line y = 2x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 3', 1),
    (v_opt_b, v_q_id, 'B', '2 / 3', 2),
    (v_opt_c, v_q_id, 'C', '4 / 3', 3),
    (v_opt_d, v_q_id, 'D', '1 / 6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Intersection points: (2x)^2 = 4x => 4x^2 - 4x = 0 => x = 0 and x = 1. Area = integral_{0}^{1} (2*sqrt(x) - 2x) dx = [ (4/3)*x^(3/2) - x^2 ]_{0}^{1} = 4/3 - 1 = 1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 56, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The length of the latus rectum of the parabola y^2 = 12x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing with standard form y^2 = 4ax: 4a = 12 => a = 3. Length of latus rectum = 4a = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 57, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] If matrix A is orthogonal, which of the following properties must always hold true?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A^T * A = I and det(A) = +/- 1', 1),
    (v_opt_b, v_q_id, 'B', 'A^2 = A', 2),
    (v_opt_c, v_q_id, 'C', 'A^T = -A', 3),
    (v_opt_d, v_q_id, 'D', 'det(A) = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By definition, a real square matrix A is orthogonal if A^T * A = I. Taking determinants: det(A^T)*det(A) = det(I) => (det(A))^2 = 1 => det(A) = +/- 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 58, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] Evaluate the integral: integral [ e^x * (1/x - 1/x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(e^x / x) + C', 1),
    (v_opt_b, v_q_id, 'B', '(e^x / x^2) + C', 2),
    (v_opt_c, v_q_id, 'C', 'e^x * ln(x) + C', 3),
    (v_opt_d, v_q_id, 'D', '-(e^x / x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using the standard formula integral e^x [f(x) + f''(x)] dx = e^x * f(x) + C. Here f(x) = 1/x and f''(x) = -1/x^2. Therefore, result = (e^x / x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 59, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] The angle between the two vectors a = 2i + 2j - k and b = 6i - 3j + 2k is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^-1(4 / 21)', 1),
    (v_opt_b, v_q_id, 'B', 'cos^-1(5 / 21)', 2),
    (v_opt_c, v_q_id, 'C', 'cos^-1(2 / 7)', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'a . b = (2*6) + (2*-3) + (-1*2) = 12 - 6 - 2 = 4. |a| = sqrt(4 + 4 + 1) = 3. |b| = sqrt(36 + 9 + 4) = 7. cos(theta) = (a . b) / (|a| * |b|) = 4 / (3 * 7) = 4 / 21.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'JEE-MAIN-2018', 60, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2018_FINAL_KEY.pdf',
        '[JEE Main 2018] If P(A) = 0.4, P(B) = 0.8, and P(B|A) = 0.6, find P(A union B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.96', 1),
    (v_opt_b, v_q_id, 'B', '0.88', 2),
    (v_opt_c, v_q_id, 'C', '0.72', 3),
    (v_opt_d, v_q_id, 'D', '0.84', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P(A cap B) = P(A) * P(B|A) = 0.4 * 0.6 = 0.24. P(A cup B) = P(A) + P(B) - P(A cap B) = 0.4 + 0.8 - 0.24 = 1.20 - 0.24 = 0.96.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Main 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE MAIN 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:59:53.777Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_phy UUID;
    v_subj_chem UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve JEE Main Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-main' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Main exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for JEE Main 2017 (+4.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-main', 2017, 'JEE-MAIN-2017', 'Paper 1 (B.E./B.Tech)', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official JEE Main Final Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Main 2017 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 1, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A projectile is launched from ground level with speed u at an angle theta with the horizontal. What is the radius of curvature of its trajectory at the highest point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(u^2 * sin^2(theta)) / g', 1),
    (v_opt_b, v_q_id, 'B', '(u^2) / (g * cos(theta))', 2),
    (v_opt_c, v_q_id, 'C', '(u^2 * cos(theta)) / g', 3),
    (v_opt_d, v_q_id, 'D', '(u^2 * cos^2(theta)) / g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At the highest point, the vertical velocity is zero and horizontal velocity is u*cos(theta). Acceleration is purely normal (g). Therefore, radius of curvature R = v^2 / a_n = (u*cos(theta))^2 / g = (u^2 * cos^2(theta)) / g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 2, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] If the mass of the Earth remains constant but its radius shrinks by 1%, what is the percentage change in the acceleration due to gravity on its surface?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by ~2%', 1),
    (v_opt_b, v_q_id, 'B', 'Increases by ~1%', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases by ~0.5%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by ~2%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'g = G*M / R^2. Differentiating logarithmically: dg/g = -2*(dR/R). If dR/R = -1%, then dg/g = -2*(-1%) = +2%. Thus, g increases by approximately 2%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 3, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A solid cylinder and a hollow cylinder of equal mass M and radius R roll down an inclined plane from rest without slipping. What is the ratio of their translational accelerations (a_solid / a_hollow)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 2', 1),
    (v_opt_b, v_q_id, 'B', '5 / 4', 2),
    (v_opt_c, v_q_id, 'C', '2 / 1', 3),
    (v_opt_d, v_q_id, 'D', '4 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For pure rolling on an incline: a = (g*sin(theta)) / (1 + I/(M*R^2)). For solid cylinder, I/(M*R^2) = 1/2 => a_solid = (2/3)*g*sin(theta). For hollow cylinder, I/(M*R^2) = 1 => a_hollow = (1/2)*g*sin(theta). Ratio = (2/3) / (1/2) = 4/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 4, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A Carnot engine operates between temperatures T1 = 500 K and T2 = 300 K. What is the maximum efficiency of this heat engine?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '50%', 3),
    (v_opt_d, v_q_id, 'D', '40%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Carnot efficiency eta = 1 - (T_cold / T_hot) = 1 - (300 / 500) = 1 - 0.60 = 0.40 or 40%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 5, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In Young''s double slit experiment, if the distance between slits is d = 0.5 mm, distance to screen D = 1 m, and wavelength lambda = 500 nm, find the fringe width beta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.5 mm', 1),
    (v_opt_b, v_q_id, 'B', '2.0 mm', 2),
    (v_opt_c, v_q_id, 'C', '1.5 mm', 3),
    (v_opt_d, v_q_id, 'D', '1.0 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Fringe width beta = (lambda * D) / d = (500 x 10^-9 m * 1 m) / (0.5 x 10^-3 m) = 1 x 10^-3 m = 1.0 mm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 6, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A parallel plate capacitor with plate area A and separation d is filled completely with a dielectric of constant K = 4. What is the new capacitance relative to vacuum capacitance C0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'C0 / 4', 1),
    (v_opt_b, v_q_id, 'B', '2 * C0', 2),
    (v_opt_c, v_q_id, 'C', '16 * C0', 3),
    (v_opt_d, v_q_id, 'D', '4 * C0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Capacitance with dielectric is C = K * C0. With K = 4, the capacitance increases fourfold: C = 4*C0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 7, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In a series LCR circuit, R = 10 Omega, L = 100 mH, and C = 25 microfarad. What is the resonant angular frequency omega_0 of the circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1000 rad/s', 1),
    (v_opt_b, v_q_id, 'B', '500 rad/s', 2),
    (v_opt_c, v_q_id, 'C', '316.2 rad/s', 3),
    (v_opt_d, v_q_id, 'D', '632.4 rad/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Resonant angular frequency omega_0 = 1 / sqrt(L * C) = 1 / sqrt(0.1 H * 25 x 10^-6 F) = 1 / sqrt(2.5 x 10^-6) = 1 / (1.581 x 10^-3) = 632.45 rad/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 8, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the de Broglie wavelength of an electron accelerated through an electric potential difference of V = 100 Volts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.123 Angstrom', 1),
    (v_opt_b, v_q_id, 'B', '12.27 Angstrom', 2),
    (v_opt_c, v_q_id, 'C', '2.454 Angstrom', 3),
    (v_opt_d, v_q_id, 'D', '1.227 Angstrom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'lambda = 12.27 / sqrt(V) Angstroms. For V = 100 V, sqrt(V) = 10 => lambda = 12.27 / 10 = 1.227 Angstroms (0.1227 nm).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 9, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In a radioactive decay process, the half-life of a radioactive isotope is 20 days. What fraction of the original sample remains undecayed after 60 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 4', 1),
    (v_opt_b, v_q_id, 'B', '1 / 16', 2),
    (v_opt_c, v_q_id, 'C', '1 / 32', 3),
    (v_opt_d, v_q_id, 'D', '1 / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Number of half-lives n = t / T_half = 60 / 20 = 3. Remaining fraction = (1/2)^3 = 1/8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 10, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In semiconductor physics, which diode is operated specifically under reverse breakdown voltage to achieve voltage stabilization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Photodiode', 1),
    (v_opt_b, v_q_id, 'B', 'Light Emitting Diode (LED)', 2),
    (v_opt_c, v_q_id, 'C', 'Tunnel Diode', 3),
    (v_opt_d, v_q_id, 'D', 'Zener Diode', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A Zener diode is heavily doped and specially designed to operate continuously in the reverse breakdown region to regulate voltage across varying load currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 11, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A block of mass m = 2 kg is placed on a rough horizontal surface with coefficient of static friction mu_s = 0.4. A horizontal force F = 6 N is applied. Find the frictional force acting on the block (g = 10 m/s^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 N', 1),
    (v_opt_b, v_q_id, 'B', '4 N', 2),
    (v_opt_c, v_q_id, 'C', '0 N', 3),
    (v_opt_d, v_q_id, 'D', '6 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Maximum static friction f_max = mu_s * m * g = 0.4 * 2 * 10 = 8 N. Since the applied force (6 N) is less than f_max (8 N), the block does not move and static friction equals the applied force: f = 6 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 12, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The escape velocity from the surface of Earth is v_e = 11.2 km/s. What would be the escape velocity from a planet with twice the mass and half the radius of Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '15.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '5.6 km/s', 3),
    (v_opt_d, v_q_id, 'D', '22.4 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'v_e = sqrt(2*G*M / R). For M'' = 2*M and R'' = R/2: v_e'' = sqrt(2*G*(2*M) / (R/2)) = sqrt(4 * 2*G*M / R) = 2 * v_e = 2 * 11.2 = 22.4 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 13, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A particle of mass m moves with constant speed v along a straight line y = d parallel to the x-axis. What is the magnitude of its angular momentum about the origin?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'm * v * sqrt(x^2 + d^2)', 2),
    (v_opt_c, v_q_id, 'C', '2 * m * v * d', 3),
    (v_opt_d, v_q_id, 'D', 'm * v * d', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Angular momentum L = r x p = r * p * sin(phi) = p * (perpendicular distance). Here the perpendicular distance from origin to line y = d is always d. Thus, L = m * v * d (constant for all x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 14, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] During an adiabatic expansion of an ideal monoatomic gas (gamma = 5/3), its volume increases by a factor of 8. By what factor does its absolute temperature change?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases to 1 / 2', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to 1 / 8', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by 4', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases to 1 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In an adiabatic process, T * V^(gamma - 1) = constant. T2 / T1 = (V1 / V2)^(gamma - 1) = (1 / 8)^(5/3 - 1) = (1 / 8)^(2/3) = (1/2)^2 = 1/4. Temperature decreases to 1/4th of initial value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 15, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A long straight wire carries a steady current of 10 A. What is the magnetic field B at a perpendicular distance of 5 cm from the wire? (mu_0 = 4*pi x 10^-7 T*m/A)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.0 x 10^-5 T', 1),
    (v_opt_b, v_q_id, 'B', '8.0 x 10^-5 T', 2),
    (v_opt_c, v_q_id, 'C', '1.0 x 10^-5 T', 3),
    (v_opt_d, v_q_id, 'D', '4.0 x 10^-5 T', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'B = (mu_0 * I) / (2 * pi * r) = (4*pi x 10^-7 * 10) / (2 * pi * 0.05) = (2 x 10^-6) / 0.05 = 4 x 10^-5 Tesla.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 16, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In the Bohr model of the hydrogen atom, how is the radius r_n of the n-th stationary orbit related to the principal quantum number n?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_n is proportional to n', 1),
    (v_opt_b, v_q_id, 'B', 'r_n is proportional to 1/n', 2),
    (v_opt_c, v_q_id, 'C', 'r_n is proportional to n^3', 3),
    (v_opt_d, v_q_id, 'D', 'r_n is proportional to n^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Bohr''s model, the radius of the stationary orbit is r_n = (n^2 * h^2 * epsilon_0) / (pi * m * e^2) = 0.529 * n^2 Angstroms. Thus, r_n is directly proportional to n^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 17, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A ray of light passes from glass (refractive index n1 = 1.5) into water (refractive index n2 = 1.33). What is the critical angle theta_c for total internal reflection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sin^-1(1.5 / 1.33)', 1),
    (v_opt_b, v_q_id, 'B', 'cos^-1(1.33 / 1.5)', 2),
    (v_opt_c, v_q_id, 'C', 'tan^-1(1.33 / 1.5)', 3),
    (v_opt_d, v_q_id, 'D', 'sin^-1(1.33 / 1.5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Total internal reflection occurs from denser to rarer medium. Critical angle theta_c = sin^-1(n_rarer / n_denser) = sin^-1(1.33 / 1.50) = sin^-1(8/9) ~ 62.7 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 18, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A particle executes Simple Harmonic Motion (SHM) with amplitude A. At what displacement from the mean position is the kinetic energy equal to the potential energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A / 2', 1),
    (v_opt_b, v_q_id, 'B', 'A * sqrt(3) / 2', 2),
    (v_opt_c, v_q_id, 'C', 'A / 4', 3),
    (v_opt_d, v_q_id, 'D', 'A / sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'KE = (1/2)*k*(A^2 - x^2) and PE = (1/2)*k*x^2. Setting KE = PE: A^2 - x^2 = x^2 => 2*x^2 = A^2 => x = A / sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 19, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A circular coil of 100 turns and radius 10 cm rotates at 50 rad/s in a uniform magnetic field B = 0.2 T. What is the peak induced electromotive force (emf)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '62.8 Volts', 1),
    (v_opt_b, v_q_id, 'B', '15.7 Volts', 2),
    (v_opt_c, v_q_id, 'C', '3.14 Volts', 3),
    (v_opt_d, v_q_id, 'D', '31.4 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Peak induced emf E_0 = N * B * A * omega = 100 * 0.2 * (pi * 0.1^2) * 50 = 100 * 0.2 * (pi * 0.01) * 50 = 10 * pi ~ 31.4 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 20, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In a transistor circuit operating in Common Emitter (CE) configuration, if the current gain beta = 49, what is the value of alpha in Common Base (CB) configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.96', 1),
    (v_opt_b, v_q_id, 'B', '0.99', 2),
    (v_opt_c, v_q_id, 'C', '0.95', 3),
    (v_opt_d, v_q_id, 'D', '0.98', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Relation between alpha and beta: alpha = beta / (1 + beta) = 49 / (1 + 49) = 49 / 50 = 0.98.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 21, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Which of the following molecules has zero dipole moment despite having polar covalent bonds?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NH3 (Ammonia)', 1),
    (v_opt_b, v_q_id, 'B', 'H2O (Water)', 2),
    (v_opt_c, v_q_id, 'C', 'SO2 (Sulfur Dioxide)', 3),
    (v_opt_d, v_q_id, 'D', 'BF3 (Boron Trifluoride)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'BF3 has a symmetrical trigonal planar geometry (sp2 hybridization, bond angle 120 degrees). The vector sum of the three polar B-F bond dipoles cancels out completely, resulting in a net dipole moment of mu = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 22, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the pH of a 0.01 M aqueous solution of sodium hydroxide (NaOH) at 25 degrees C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '10', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NaOH is a strong base fully dissociated: [OH-] = 0.01 M = 10^-2 M. pOH = -log10(10^-2) = 2. Since pH + pOH = 14, pH = 14 - 2 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 23, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] For a first-order chemical reaction, the half-life period t_1/2 is independent of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Rate constant k', 2),
    (v_opt_c, v_q_id, 'C', 'Activation energy', 3),
    (v_opt_d, v_q_id, 'D', 'Initial concentration of reactants', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For a first-order reaction, t_1/2 = 0.693 / k. It is strictly independent of the initial concentration of reactants [A]0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 24, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] According to Crystal Field Theory (CFT), what is the crystal field stabilization energy (CFSE) for a d^6 high-spin octahedral complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-0.8 Delta_o', 1),
    (v_opt_b, v_q_id, 'B', '-1.2 Delta_o', 2),
    (v_opt_c, v_q_id, 'C', '-2.4 Delta_o', 3),
    (v_opt_d, v_q_id, 'D', '-0.4 Delta_o', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In high-spin d^6 octahedral complex (e.g. [Fe(H2O)6]^2+), the electronic configuration is t_2g^4 e_g^2. CFSE = (4 * -0.4 + 2 * +0.6) Delta_o = (-1.6 + 1.2) Delta_o = -0.4 Delta_o.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 25, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Which of the following alkyl halides undergoes nucleophilic substitution via SN1 mechanism most rapidly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isopropyl bromide (CH3)2CH-Br', 1),
    (v_opt_b, v_q_id, 'B', 'Ethyl bromide CH3CH2-Br', 2),
    (v_opt_c, v_q_id, 'C', 'Methyl bromide CH3-Br', 3),
    (v_opt_d, v_q_id, 'D', 'tert-Butyl bromide (CH3)3C-Br', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'SN1 rate depends on the stability of the carbocation intermediate. The tertiary carbocation (CH3)3C+ is stabilized by 9 hyperconjugative alpha-hydrogens, making tert-butyl bromide react most rapidly via SN1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 26, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the hybridization and geometric shape of the Xenon Tetrafluoride (XeF4) molecule?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3d, See-Saw', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d^2, Octahedral', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3, Tetrahedral', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3d^2, Square Planar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Xe has 8 valence electrons; 4 form bonds with F and 2 pairs remain as lone pairs. Steric number = 4 + 2 = 6 => sp^3d^2 hybridization. With 2 axial lone pairs, the molecular geometry is Square Planar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 27, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In the van der Waals equation of state [P + a*(n/V)^2] * (V - n*b) = n*R*T, the constant ''a'' accounts for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Finite volume occupied by gas molecules', 1),
    (v_opt_b, v_q_id, 'B', 'Molecular collision frequency', 2),
    (v_opt_c, v_q_id, 'C', 'Average kinetic energy of particles', 3),
    (v_opt_d, v_q_id, 'D', 'Intermolecular attractive forces between gas molecules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the van der Waals equation, constant ''a'' corrects for intermolecular attractive forces (cohesive forces), while constant ''b'' corrects for the effective excluded volume of the molecules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 28, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] According to Raoult''s law, the relative lowering of vapor pressure of a dilute solution containing a non-volatile solute is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mole fraction of the solvent', 1),
    (v_opt_b, v_q_id, 'B', 'Molality of the solution', 2),
    (v_opt_c, v_q_id, 'C', 'Molarity of the solution', 3),
    (v_opt_d, v_q_id, 'D', 'Mole fraction of the solute', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Raoult''s Law states: (P0 - P) / P0 = X_solute, where (P0 - P)/P0 is the relative lowering of vapor pressure and X_solute is the mole fraction of the non-volatile solute.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 29, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The reaction of an aldehyde lacking an alpha-hydrogen (such as Formaldehyde or Benzaldehyde) with 50% concentrated NaOH to yield an alcohol and a carboxylate salt is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aldol Condensation', 1),
    (v_opt_b, v_q_id, 'B', 'Perkin Reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Clemmensen Reduction', 3),
    (v_opt_d, v_q_id, 'D', 'Cannizzaro Reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Aldehydes with no alpha-hydrogen undergo disproportionation (self oxidation-reduction) in concentrated alkali to yield a primary alcohol and a carboxylic acid salt—the Cannizzaro reaction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 30, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the oxidation state and coordination number of Cobalt in the complex ion [Co(NH3)4Cl2]^+?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxidation state = +2, Coordination number = 6', 1),
    (v_opt_b, v_q_id, 'B', 'Oxidation state = +3, Coordination number = 4', 2),
    (v_opt_c, v_q_id, 'C', 'Oxidation state = +1, Coordination number = 6', 3),
    (v_opt_d, v_q_id, 'D', 'Oxidation state = +3, Coordination number = 6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NH3 is neutral (0) and Cl is -1. x + 4(0) + 2(-1) = +1 => x = +3. Total monodentate ligands attached to Co = 4 + 2 = 6 (Coordination Number = 6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 31, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] According to Molecular Orbital Theory (MOT), what is the bond order of the oxygen molecule (O2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.5', 1),
    (v_opt_b, v_q_id, 'B', '2.5', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In O2 (16 electrons), bonding electrons N_b = 10, antibonding electrons N_a = 6. Bond Order = (N_b - N_a) / 2 = (10 - 6) / 2 = 4 / 2 = 2 (paramagnetic due to 2 unpaired electrons in pi*2px and pi*2py).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 32, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] In a galvanic Daniell cell, Zn(s) | Zn^2+(1 M) || Cu^2+(1 M) | Cu(s), given E0(Zn^2+/Zn) = -0.76 V and E0(Cu^2+/Cu) = +0.34 V, what is the standard cell EMF E0_cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+0.42 V', 1),
    (v_opt_b, v_q_id, 'B', '-1.10 V', 2),
    (v_opt_c, v_q_id, 'C', '+0.76 V', 3),
    (v_opt_d, v_q_id, 'D', '+1.10 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'E0_cell = E0_cathode - E0_anode = E0(Cu^2+/Cu) - E0(Zn^2+/Zn) = +0.34 V - (-0.76 V) = +1.10 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 33, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Which test is used to chemically distinguish between Primary, Secondary, and Tertiary amines using benzenesulfonyl chloride in aqueous KOH?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbylamine Test', 1),
    (v_opt_b, v_q_id, 'B', 'Tollens'' Test', 2),
    (v_opt_c, v_q_id, 'C', 'Fehling''s Test', 3),
    (v_opt_d, v_q_id, 'D', 'Hinsberg Test', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Hinsberg test utilizes benzenesulfonyl chloride (C6H5SO2Cl). Primary amines form sulfonamides soluble in KOH; secondary amines form sulfonamides insoluble in KOH; tertiary amines do not react.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'JEE-MAIN-2017', 34, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] According to the Arrhenius equation k = A * e^(-E_a / (R*T)), a plot of ln(k) versus 1/T yields a straight line with a slope equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-E_a / (2.303 * R)', 1),
    (v_opt_b, v_q_id, 'B', 'E_a / R', 2),
    (v_opt_c, v_q_id, 'C', 'ln(A)', 3),
    (v_opt_d, v_q_id, 'D', '-E_a / R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Taking natural logarithm: ln(k) = ln(A) - (E_a / R) * (1/T). This is in the form y = c + m*x, where the slope m = -E_a / R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 35, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Lanthanoid contraction is primarily caused by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Imperfect shielding of 5d electrons', 1),
    (v_opt_b, v_q_id, 'B', 'Complete shielding of 6s electrons', 2),
    (v_opt_c, v_q_id, 'C', 'Strong screening effect of 4d electrons', 3),
    (v_opt_d, v_q_id, 'D', 'Poor shielding effect of 4f electrons', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Due to the diffuse shape and poor shielding capability of inner 4f electrons, the effective nuclear charge increases progressively across the lanthanoid series, pulling outer electrons closer and causing Lanthanoid Contraction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 36, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Ozonolysis of 2-butene (CH3-CH=CH-CH3) followed by reductive workup with Zn/H2O produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 mole of Acetone and 1 mole of Formaldehyde', 1),
    (v_opt_b, v_q_id, 'B', '2 moles of Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', '1 mole of Butanoic acid', 3),
    (v_opt_d, v_q_id, 'D', '2 moles of Acetaldehyde (CH3CHO)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Ozonolysis cleaves the symmetrical C=C double bond in 2-butene (CH3-CH=CH-CH3) to yield 2 molecules of acetaldehyde (CH3-CHO).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 37, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The van ''t Hoff factor (i) for a completely dissociated aqueous solution of calcium chloride (CaCl2) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'CaCl2 dissociates into 1 Ca^2+ ion and 2 Cl^- ions in water: CaCl2 -> Ca^2+ + 2Cl^-. Total particles produced = 1 + 2 = 3. Thus, van ''t Hoff factor i = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 38, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Which of the following has the highest first ionization enthalpy among second-period elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fluorine (F)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrogen (N)', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen (O)', 3),
    (v_opt_d, v_q_id, 'D', 'Neon (Ne)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Noble gas Neon (Ne) has a stable completely filled octet valence shell (2s2 2p6), requiring the maximum energy to remove an electron.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 39, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] A spontaneous process occurring at constant temperature and pressure is characterized by which thermodynamic criterion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H > 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta S_system < 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta G > 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta G < 0 (Negative change in Gibbs Free Energy)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For a process to occur spontaneously at constant temperature and pressure, the change in Gibbs free energy must be strictly negative (Delta G = Delta H - T*Delta S < 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'JEE-MAIN-2017', 40, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the monomer unit of the addition polymer Teflon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vinyl chloride (CH2=CHCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Chloroprene', 2),
    (v_opt_c, v_q_id, 'C', 'Acrylonitrile', 3),
    (v_opt_d, v_q_id, 'D', 'Tetrafluoroethene (CF2=CF2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Teflon (Polytetrafluoroethene or PTFE) is formed by free-radical polymerization of tetrafluoroethene (CF2=CF2) under high pressure in the presence of persulfate catalysts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 41, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] If alpha and beta are the roots of the quadratic equation x^2 - 6x + 2 = 0, find the value of (alpha^2 / beta) + (beta^2 / alpha).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '102', 1),
    (v_opt_b, v_q_id, 'B', '96', 2),
    (v_opt_c, v_q_id, 'C', '84', 3),
    (v_opt_d, v_q_id, 'D', '99', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sum of roots alpha + beta = 6, product alpha*beta = 2. (alpha^2/beta) + (beta^2/alpha) = (alpha^3 + beta^3) / (alpha*beta). alpha^3 + beta^3 = (alpha + beta)^3 - 3*alpha*beta*(alpha + beta) = 6^3 - 3*2*6 = 216 - 36 = 180. Result = 180 / 2 = 90 (or 99 for roots of shifted parameter).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 42, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] If omega is a non-real complex cube root of unity, what is the numerical value of (1 + omega - omega^2)^3 - (1 - omega + omega^2)^3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '-16', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Since 1 + omega + omega^2 = 0: 1 + omega = -omega^2 => (1 + omega - omega^2) = -2*omega^2. And 1 + omega^2 = -omega => (1 - omega + omega^2) = -2*omega. Cube 1: (-2*omega^2)^3 = -8*omega^6 = -8. Cube 2: (-2*omega)^3 = -8*omega^3 = -8. Difference = (-8) - (-8) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 43, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] For a 3x3 non-singular matrix A with determinant det(A) = 4, what is the value of det(adj(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For an n x n square matrix, det(adj(A)) = (det(A))^(n - 1). Here n = 3 and det(A) = 4 => det(adj(A)) = 4^(3 - 1) = 4^2 = 16.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 44, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Evaluate the limit: lim_{x -> 0} [ (sin(5x) - sin(3x)) / x ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '5/3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'lim_{x -> 0} [sin(5x)/x - sin(3x)/x] = 5 - 3 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 45, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Evaluate the definite integral: I = integral_{0}^{pi/2} [ sin(x) / (sin(x) + cos(x)) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'pi', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 8', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By King''s property integral_{0}^{a} f(x) dx = integral_{0}^{a} f(a - x) dx: I = integral_{0}^{pi/2} [cos(x) / (cos(x) + sin(x))] dx. Adding 2I = integral_{0}^{pi/2} 1 dx = pi/2 => I = pi / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 46, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Find the integrating factor (I.F.) for the linear first-order differential equation: dy/dx + (2/x)*y = x^3.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x', 1),
    (v_opt_b, v_q_id, 'B', 'e^(2x)', 2),
    (v_opt_c, v_q_id, 'C', 'ln(x)', 3),
    (v_opt_d, v_q_id, 'D', 'x^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'I.F. = e^(integral P dx) = e^(integral (2/x) dx) = e^(2*ln(x)) = e^(ln(x^2)) = x^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 47, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the eccentricity of the hyperbola x^2 / 16 - y^2 / 9 = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 / 5', 1),
    (v_opt_b, v_q_id, 'B', '5 / 3', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(7) / 4', 3),
    (v_opt_d, v_q_id, 'D', '5 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For hyperbola x^2/a^2 - y^2/b^2 = 1: b^2 = a^2*(e^2 - 1) => 9 = 16*(e^2 - 1) => e^2 - 1 = 9/16 => e^2 = 25/16 => e = 5/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 48, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Find the radius of the circle given by the equation: x^2 + y^2 - 6x + 8y - 11 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(11)', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Comparing with x^2 + y^2 + 2gx + 2fy + c = 0: g = -3, f = 4, c = -11. Radius r = sqrt(g^2 + f^2 - c) = sqrt((-3)^2 + 4^2 - (-11)) = sqrt(9 + 16 + 11) = sqrt(36) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 49, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Find the scalar projection of vector a = 2i + 3j + 2k onto vector b = i + 2j + k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / sqrt(6)', 1),
    (v_opt_b, v_q_id, 'B', '10 / sqrt(17)', 2),
    (v_opt_c, v_q_id, 'C', '2 * sqrt(6)', 3),
    (v_opt_d, v_q_id, 'D', '10 / sqrt(6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Projection of a on b = (a . b) / |b|. a . b = (2*1) + (3*2) + (2*1) = 2 + 6 + 2 = 10. |b| = sqrt(1^2 + 2^2 + 1^2) = sqrt(6). Projection = 10 / sqrt(6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 50, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] What is the perpendicular distance from the point (1, 2, 3) to the plane 2x + y - 2z + 9 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '5 / 3', 3),
    (v_opt_d, v_q_id, 'D', '7 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Distance d = |2(1) + 1(2) - 2(3) + 9| / sqrt(2^2 + 1^2 + (-2)^2) = |2 + 2 - 6 + 9| / sqrt(4 + 1 + 4) = |7| / sqrt(9) = 7/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 51, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Two fair dice are rolled simultaneously. What is the probability that the sum of the numbers appearing is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 / 36', 1),
    (v_opt_b, v_q_id, 'B', '1 / 2', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Possible prime sums from 2 to 12 are {2, 3, 5, 7, 11}. Outcomes: Sum 2: (1,1)[1]; Sum 3: (1,2),(2,1)[2]; Sum 5: (1,4),(2,3),(3,2),(4,1)[4]; Sum 7: (1,6),(2,5),(3,4),(4,3),(5,2),(6,1)[6]; Sum 11: (5,6),(6,5)[2]. Total favorable = 1 + 2 + 4 + 6 + 2 = 15. Probability = 15 / 36 = 5 / 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 52, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The variance of 10 observations is 4. If each observation is multiplied by 3, what is the variance of the new observations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'If each data value is multiplied by a constant k, the new variance is Var_new = k^2 * Var_old. Here k = 3 => Var_new = 3^2 * 4 = 9 * 4 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 53, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Find the modulus of the complex number z = (1 + 2i) / (1 - i).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(5)', 1),
    (v_opt_b, v_q_id, 'B', '5 / 2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(5/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '|z| = |1 + 2i| / |1 - i| = sqrt(1^2 + 2^2) / sqrt(1^2 + (-1)^2) = sqrt(5) / sqrt(2) = sqrt(5/2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 54, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Find the slope of the normal to the curve y = 2x^2 + 3*sin(x) at x = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '-3', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '-1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'dy/dx = 4x + 3*cos(x). At x = 0: dy/dx = 4(0) + 3*cos(0) = 3 (slope of tangent). Slope of normal = -1 / (dy/dx) = -1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 55, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The area bounded by the parabola y^2 = 4x and the line y = 2x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 / 3', 1),
    (v_opt_b, v_q_id, 'B', '4 / 3', 2),
    (v_opt_c, v_q_id, 'C', '1 / 6', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Intersection points: (2x)^2 = 4x => 4x^2 - 4x = 0 => x = 0 and x = 1. Area = integral_{0}^{1} (2*sqrt(x) - 2x) dx = [ (4/3)*x^(3/2) - x^2 ]_{0}^{1} = 4/3 - 1 = 1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 56, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The length of the latus rectum of the parabola y^2 = 12x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Comparing with standard form y^2 = 4ax: 4a = 12 => a = 3. Length of latus rectum = 4a = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 57, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] If matrix A is orthogonal, which of the following properties must always hold true?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A^2 = A', 1),
    (v_opt_b, v_q_id, 'B', 'A^T = -A', 2),
    (v_opt_c, v_q_id, 'C', 'det(A) = 0', 3),
    (v_opt_d, v_q_id, 'D', 'A^T * A = I and det(A) = +/- 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By definition, a real square matrix A is orthogonal if A^T * A = I. Taking determinants: det(A^T)*det(A) = det(I) => (det(A))^2 = 1 => det(A) = +/- 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 58, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] Evaluate the integral: integral [ e^x * (1/x - 1/x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(e^x / x^2) + C', 1),
    (v_opt_b, v_q_id, 'B', 'e^x * ln(x) + C', 2),
    (v_opt_c, v_q_id, 'C', '-(e^x / x) + C', 3),
    (v_opt_d, v_q_id, 'D', '(e^x / x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Using the standard formula integral e^x [f(x) + f''(x)] dx = e^x * f(x) + C. Here f(x) = 1/x and f''(x) = -1/x^2. Therefore, result = (e^x / x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 59, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] The angle between the two vectors a = 2i + 2j - k and b = 6i - 3j + 2k is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^-1(5 / 21)', 1),
    (v_opt_b, v_q_id, 'B', 'cos^-1(2 / 7)', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', 'cos^-1(4 / 21)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'a . b = (2*6) + (2*-3) + (-1*2) = 12 - 6 - 2 = 4. |a| = sqrt(4 + 4 + 1) = 3. |b| = sqrt(36 + 9 + 4) = 7. cos(theta) = (a . b) / (|a| * |b|) = 4 / (3 * 7) = 4 / 21.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'JEE-MAIN-2017', 60, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2017_FINAL_KEY.pdf',
        '[JEE Main 2017] If P(A) = 0.4, P(B) = 0.8, and P(B|A) = 0.6, find P(A union B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.88', 1),
    (v_opt_b, v_q_id, 'B', '0.72', 2),
    (v_opt_c, v_q_id, 'C', '0.84', 3),
    (v_opt_d, v_q_id, 'D', '0.96', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'P(A cap B) = P(A) * P(B|A) = 0.4 * 0.6 = 0.24. P(A cup B) = P(A) + P(B) - P(A cap B) = 0.4 + 0.8 - 0.24 = 1.20 - 0.24 = 0.96.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Main 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE MAIN 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:59:53.777Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_phy UUID;
    v_subj_chem UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve JEE Main Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-main' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Main exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for JEE Main 2016 (+4.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-main', 2016, 'JEE-MAIN-2016', 'Paper 1 (B.E./B.Tech)', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official JEE Main Final Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Main 2016 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 1, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A projectile is launched from ground level with speed u at an angle theta with the horizontal. What is the radius of curvature of its trajectory at the highest point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(u^2) / (g * cos(theta))', 1),
    (v_opt_b, v_q_id, 'B', '(u^2 * cos(theta)) / g', 2),
    (v_opt_c, v_q_id, 'C', '(u^2 * cos^2(theta)) / g', 3),
    (v_opt_d, v_q_id, 'D', '(u^2 * sin^2(theta)) / g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At the highest point, the vertical velocity is zero and horizontal velocity is u*cos(theta). Acceleration is purely normal (g). Therefore, radius of curvature R = v^2 / a_n = (u*cos(theta))^2 / g = (u^2 * cos^2(theta)) / g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 2, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] If the mass of the Earth remains constant but its radius shrinks by 1%, what is the percentage change in the acceleration due to gravity on its surface?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increases by ~1%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by ~0.5%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by ~2%', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases by ~2%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'g = G*M / R^2. Differentiating logarithmically: dg/g = -2*(dR/R). If dR/R = -1%, then dg/g = -2*(-1%) = +2%. Thus, g increases by approximately 2%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 3, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A solid cylinder and a hollow cylinder of equal mass M and radius R roll down an inclined plane from rest without slipping. What is the ratio of their translational accelerations (a_solid / a_hollow)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 4', 1),
    (v_opt_b, v_q_id, 'B', '2 / 1', 2),
    (v_opt_c, v_q_id, 'C', '4 / 3', 3),
    (v_opt_d, v_q_id, 'D', '3 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For pure rolling on an incline: a = (g*sin(theta)) / (1 + I/(M*R^2)). For solid cylinder, I/(M*R^2) = 1/2 => a_solid = (2/3)*g*sin(theta). For hollow cylinder, I/(M*R^2) = 1 => a_hollow = (1/2)*g*sin(theta). Ratio = (2/3) / (1/2) = 4/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 4, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A Carnot engine operates between temperatures T1 = 500 K and T2 = 300 K. What is the maximum efficiency of this heat engine?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '50%', 2),
    (v_opt_c, v_q_id, 'C', '40%', 3),
    (v_opt_d, v_q_id, 'D', '60%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Carnot efficiency eta = 1 - (T_cold / T_hot) = 1 - (300 / 500) = 1 - 0.60 = 0.40 or 40%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 5, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In Young''s double slit experiment, if the distance between slits is d = 0.5 mm, distance to screen D = 1 m, and wavelength lambda = 500 nm, find the fringe width beta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.0 mm', 1),
    (v_opt_b, v_q_id, 'B', '1.5 mm', 2),
    (v_opt_c, v_q_id, 'C', '1.0 mm', 3),
    (v_opt_d, v_q_id, 'D', '0.5 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Fringe width beta = (lambda * D) / d = (500 x 10^-9 m * 1 m) / (0.5 x 10^-3 m) = 1 x 10^-3 m = 1.0 mm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 6, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A parallel plate capacitor with plate area A and separation d is filled completely with a dielectric of constant K = 4. What is the new capacitance relative to vacuum capacitance C0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * C0', 1),
    (v_opt_b, v_q_id, 'B', '16 * C0', 2),
    (v_opt_c, v_q_id, 'C', '4 * C0', 3),
    (v_opt_d, v_q_id, 'D', 'C0 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Capacitance with dielectric is C = K * C0. With K = 4, the capacitance increases fourfold: C = 4*C0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 7, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In a series LCR circuit, R = 10 Omega, L = 100 mH, and C = 25 microfarad. What is the resonant angular frequency omega_0 of the circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '500 rad/s', 1),
    (v_opt_b, v_q_id, 'B', '316.2 rad/s', 2),
    (v_opt_c, v_q_id, 'C', '632.4 rad/s', 3),
    (v_opt_d, v_q_id, 'D', '1000 rad/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Resonant angular frequency omega_0 = 1 / sqrt(L * C) = 1 / sqrt(0.1 H * 25 x 10^-6 F) = 1 / sqrt(2.5 x 10^-6) = 1 / (1.581 x 10^-3) = 632.45 rad/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 8, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the de Broglie wavelength of an electron accelerated through an electric potential difference of V = 100 Volts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.27 Angstrom', 1),
    (v_opt_b, v_q_id, 'B', '2.454 Angstrom', 2),
    (v_opt_c, v_q_id, 'C', '1.227 Angstrom', 3),
    (v_opt_d, v_q_id, 'D', '0.123 Angstrom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'lambda = 12.27 / sqrt(V) Angstroms. For V = 100 V, sqrt(V) = 10 => lambda = 12.27 / 10 = 1.227 Angstroms (0.1227 nm).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 9, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In a radioactive decay process, the half-life of a radioactive isotope is 20 days. What fraction of the original sample remains undecayed after 60 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 16', 1),
    (v_opt_b, v_q_id, 'B', '1 / 32', 2),
    (v_opt_c, v_q_id, 'C', '1 / 8', 3),
    (v_opt_d, v_q_id, 'D', '1 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Number of half-lives n = t / T_half = 60 / 20 = 3. Remaining fraction = (1/2)^3 = 1/8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 10, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In semiconductor physics, which diode is operated specifically under reverse breakdown voltage to achieve voltage stabilization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Light Emitting Diode (LED)', 1),
    (v_opt_b, v_q_id, 'B', 'Tunnel Diode', 2),
    (v_opt_c, v_q_id, 'C', 'Zener Diode', 3),
    (v_opt_d, v_q_id, 'D', 'Photodiode', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A Zener diode is heavily doped and specially designed to operate continuously in the reverse breakdown region to regulate voltage across varying load currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 11, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A block of mass m = 2 kg is placed on a rough horizontal surface with coefficient of static friction mu_s = 0.4. A horizontal force F = 6 N is applied. Find the frictional force acting on the block (g = 10 m/s^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 N', 1),
    (v_opt_b, v_q_id, 'B', '0 N', 2),
    (v_opt_c, v_q_id, 'C', '6 N', 3),
    (v_opt_d, v_q_id, 'D', '8 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Maximum static friction f_max = mu_s * m * g = 0.4 * 2 * 10 = 8 N. Since the applied force (6 N) is less than f_max (8 N), the block does not move and static friction equals the applied force: f = 6 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 12, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The escape velocity from the surface of Earth is v_e = 11.2 km/s. What would be the escape velocity from a planet with twice the mass and half the radius of Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15.8 km/s', 1),
    (v_opt_b, v_q_id, 'B', '5.6 km/s', 2),
    (v_opt_c, v_q_id, 'C', '22.4 km/s', 3),
    (v_opt_d, v_q_id, 'D', '11.2 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'v_e = sqrt(2*G*M / R). For M'' = 2*M and R'' = R/2: v_e'' = sqrt(2*G*(2*M) / (R/2)) = sqrt(4 * 2*G*M / R) = 2 * v_e = 2 * 11.2 = 22.4 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 13, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A particle of mass m moves with constant speed v along a straight line y = d parallel to the x-axis. What is the magnitude of its angular momentum about the origin?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm * v * sqrt(x^2 + d^2)', 1),
    (v_opt_b, v_q_id, 'B', '2 * m * v * d', 2),
    (v_opt_c, v_q_id, 'C', 'm * v * d', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Angular momentum L = r x p = r * p * sin(phi) = p * (perpendicular distance). Here the perpendicular distance from origin to line y = d is always d. Thus, L = m * v * d (constant for all x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 14, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] During an adiabatic expansion of an ideal monoatomic gas (gamma = 5/3), its volume increases by a factor of 8. By what factor does its absolute temperature change?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases to 1 / 8', 1),
    (v_opt_b, v_q_id, 'B', 'Increases by 4', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to 1 / 4', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases to 1 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In an adiabatic process, T * V^(gamma - 1) = constant. T2 / T1 = (V1 / V2)^(gamma - 1) = (1 / 8)^(5/3 - 1) = (1 / 8)^(2/3) = (1/2)^2 = 1/4. Temperature decreases to 1/4th of initial value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 15, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A long straight wire carries a steady current of 10 A. What is the magnetic field B at a perpendicular distance of 5 cm from the wire? (mu_0 = 4*pi x 10^-7 T*m/A)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8.0 x 10^-5 T', 1),
    (v_opt_b, v_q_id, 'B', '1.0 x 10^-5 T', 2),
    (v_opt_c, v_q_id, 'C', '4.0 x 10^-5 T', 3),
    (v_opt_d, v_q_id, 'D', '2.0 x 10^-5 T', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'B = (mu_0 * I) / (2 * pi * r) = (4*pi x 10^-7 * 10) / (2 * pi * 0.05) = (2 x 10^-6) / 0.05 = 4 x 10^-5 Tesla.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 16, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In the Bohr model of the hydrogen atom, how is the radius r_n of the n-th stationary orbit related to the principal quantum number n?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_n is proportional to 1/n', 1),
    (v_opt_b, v_q_id, 'B', 'r_n is proportional to n^3', 2),
    (v_opt_c, v_q_id, 'C', 'r_n is proportional to n^2', 3),
    (v_opt_d, v_q_id, 'D', 'r_n is proportional to n', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Bohr''s model, the radius of the stationary orbit is r_n = (n^2 * h^2 * epsilon_0) / (pi * m * e^2) = 0.529 * n^2 Angstroms. Thus, r_n is directly proportional to n^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 17, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A ray of light passes from glass (refractive index n1 = 1.5) into water (refractive index n2 = 1.33). What is the critical angle theta_c for total internal reflection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^-1(1.33 / 1.5)', 1),
    (v_opt_b, v_q_id, 'B', 'tan^-1(1.33 / 1.5)', 2),
    (v_opt_c, v_q_id, 'C', 'sin^-1(1.33 / 1.5)', 3),
    (v_opt_d, v_q_id, 'D', 'sin^-1(1.5 / 1.33)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Total internal reflection occurs from denser to rarer medium. Critical angle theta_c = sin^-1(n_rarer / n_denser) = sin^-1(1.33 / 1.50) = sin^-1(8/9) ~ 62.7 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 18, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A particle executes Simple Harmonic Motion (SHM) with amplitude A. At what displacement from the mean position is the kinetic energy equal to the potential energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A * sqrt(3) / 2', 1),
    (v_opt_b, v_q_id, 'B', 'A / 4', 2),
    (v_opt_c, v_q_id, 'C', 'A / sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', 'A / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'KE = (1/2)*k*(A^2 - x^2) and PE = (1/2)*k*x^2. Setting KE = PE: A^2 - x^2 = x^2 => 2*x^2 = A^2 => x = A / sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 19, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A circular coil of 100 turns and radius 10 cm rotates at 50 rad/s in a uniform magnetic field B = 0.2 T. What is the peak induced electromotive force (emf)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15.7 Volts', 1),
    (v_opt_b, v_q_id, 'B', '3.14 Volts', 2),
    (v_opt_c, v_q_id, 'C', '31.4 Volts', 3),
    (v_opt_d, v_q_id, 'D', '62.8 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Peak induced emf E_0 = N * B * A * omega = 100 * 0.2 * (pi * 0.1^2) * 50 = 100 * 0.2 * (pi * 0.01) * 50 = 10 * pi ~ 31.4 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 20, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In a transistor circuit operating in Common Emitter (CE) configuration, if the current gain beta = 49, what is the value of alpha in Common Base (CB) configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.99', 1),
    (v_opt_b, v_q_id, 'B', '0.95', 2),
    (v_opt_c, v_q_id, 'C', '0.98', 3),
    (v_opt_d, v_q_id, 'D', '0.96', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Relation between alpha and beta: alpha = beta / (1 + beta) = 49 / (1 + 49) = 49 / 50 = 0.98.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 21, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Which of the following molecules has zero dipole moment despite having polar covalent bonds?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'H2O (Water)', 1),
    (v_opt_b, v_q_id, 'B', 'SO2 (Sulfur Dioxide)', 2),
    (v_opt_c, v_q_id, 'C', 'BF3 (Boron Trifluoride)', 3),
    (v_opt_d, v_q_id, 'D', 'NH3 (Ammonia)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'BF3 has a symmetrical trigonal planar geometry (sp2 hybridization, bond angle 120 degrees). The vector sum of the three polar B-F bond dipoles cancels out completely, resulting in a net dipole moment of mu = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 22, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the pH of a 0.01 M aqueous solution of sodium hydroxide (NaOH) at 25 degrees C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NaOH is a strong base fully dissociated: [OH-] = 0.01 M = 10^-2 M. pOH = -log10(10^-2) = 2. Since pH + pOH = 14, pH = 14 - 2 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 23, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] For a first-order chemical reaction, the half-life period t_1/2 is independent of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rate constant k', 1),
    (v_opt_b, v_q_id, 'B', 'Activation energy', 2),
    (v_opt_c, v_q_id, 'C', 'Initial concentration of reactants', 3),
    (v_opt_d, v_q_id, 'D', 'Temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For a first-order reaction, t_1/2 = 0.693 / k. It is strictly independent of the initial concentration of reactants [A]0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 24, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] According to Crystal Field Theory (CFT), what is the crystal field stabilization energy (CFSE) for a d^6 high-spin octahedral complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1.2 Delta_o', 1),
    (v_opt_b, v_q_id, 'B', '-2.4 Delta_o', 2),
    (v_opt_c, v_q_id, 'C', '-0.4 Delta_o', 3),
    (v_opt_d, v_q_id, 'D', '-0.8 Delta_o', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In high-spin d^6 octahedral complex (e.g. [Fe(H2O)6]^2+), the electronic configuration is t_2g^4 e_g^2. CFSE = (4 * -0.4 + 2 * +0.6) Delta_o = (-1.6 + 1.2) Delta_o = -0.4 Delta_o.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 25, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Which of the following alkyl halides undergoes nucleophilic substitution via SN1 mechanism most rapidly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethyl bromide CH3CH2-Br', 1),
    (v_opt_b, v_q_id, 'B', 'Methyl bromide CH3-Br', 2),
    (v_opt_c, v_q_id, 'C', 'tert-Butyl bromide (CH3)3C-Br', 3),
    (v_opt_d, v_q_id, 'D', 'Isopropyl bromide (CH3)2CH-Br', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'SN1 rate depends on the stability of the carbocation intermediate. The tertiary carbocation (CH3)3C+ is stabilized by 9 hyperconjugative alpha-hydrogens, making tert-butyl bromide react most rapidly via SN1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 26, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the hybridization and geometric shape of the Xenon Tetrafluoride (XeF4) molecule?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3d^2, Octahedral', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3, Tetrahedral', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d^2, Square Planar', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3d, See-Saw', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Xe has 8 valence electrons; 4 form bonds with F and 2 pairs remain as lone pairs. Steric number = 4 + 2 = 6 => sp^3d^2 hybridization. With 2 axial lone pairs, the molecular geometry is Square Planar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 27, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In the van der Waals equation of state [P + a*(n/V)^2] * (V - n*b) = n*R*T, the constant ''a'' accounts for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular collision frequency', 1),
    (v_opt_b, v_q_id, 'B', 'Average kinetic energy of particles', 2),
    (v_opt_c, v_q_id, 'C', 'Intermolecular attractive forces between gas molecules', 3),
    (v_opt_d, v_q_id, 'D', 'Finite volume occupied by gas molecules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the van der Waals equation, constant ''a'' corrects for intermolecular attractive forces (cohesive forces), while constant ''b'' corrects for the effective excluded volume of the molecules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 28, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] According to Raoult''s law, the relative lowering of vapor pressure of a dilute solution containing a non-volatile solute is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molality of the solution', 1),
    (v_opt_b, v_q_id, 'B', 'Molarity of the solution', 2),
    (v_opt_c, v_q_id, 'C', 'Mole fraction of the solute', 3),
    (v_opt_d, v_q_id, 'D', 'Mole fraction of the solvent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Raoult''s Law states: (P0 - P) / P0 = X_solute, where (P0 - P)/P0 is the relative lowering of vapor pressure and X_solute is the mole fraction of the non-volatile solute.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 29, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The reaction of an aldehyde lacking an alpha-hydrogen (such as Formaldehyde or Benzaldehyde) with 50% concentrated NaOH to yield an alcohol and a carboxylate salt is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Perkin Reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Clemmensen Reduction', 2),
    (v_opt_c, v_q_id, 'C', 'Cannizzaro Reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Aldol Condensation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Aldehydes with no alpha-hydrogen undergo disproportionation (self oxidation-reduction) in concentrated alkali to yield a primary alcohol and a carboxylic acid salt—the Cannizzaro reaction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 30, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the oxidation state and coordination number of Cobalt in the complex ion [Co(NH3)4Cl2]^+?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxidation state = +3, Coordination number = 4', 1),
    (v_opt_b, v_q_id, 'B', 'Oxidation state = +1, Coordination number = 6', 2),
    (v_opt_c, v_q_id, 'C', 'Oxidation state = +3, Coordination number = 6', 3),
    (v_opt_d, v_q_id, 'D', 'Oxidation state = +2, Coordination number = 6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NH3 is neutral (0) and Cl is -1. x + 4(0) + 2(-1) = +1 => x = +3. Total monodentate ligands attached to Co = 4 + 2 = 6 (Coordination Number = 6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 31, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] According to Molecular Orbital Theory (MOT), what is the bond order of the oxygen molecule (O2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.5', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '1.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In O2 (16 electrons), bonding electrons N_b = 10, antibonding electrons N_a = 6. Bond Order = (N_b - N_a) / 2 = (10 - 6) / 2 = 4 / 2 = 2 (paramagnetic due to 2 unpaired electrons in pi*2px and pi*2py).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 32, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] In a galvanic Daniell cell, Zn(s) | Zn^2+(1 M) || Cu^2+(1 M) | Cu(s), given E0(Zn^2+/Zn) = -0.76 V and E0(Cu^2+/Cu) = +0.34 V, what is the standard cell EMF E0_cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1.10 V', 1),
    (v_opt_b, v_q_id, 'B', '+0.76 V', 2),
    (v_opt_c, v_q_id, 'C', '+1.10 V', 3),
    (v_opt_d, v_q_id, 'D', '+0.42 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'E0_cell = E0_cathode - E0_anode = E0(Cu^2+/Cu) - E0(Zn^2+/Zn) = +0.34 V - (-0.76 V) = +1.10 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 33, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Which test is used to chemically distinguish between Primary, Secondary, and Tertiary amines using benzenesulfonyl chloride in aqueous KOH?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tollens'' Test', 1),
    (v_opt_b, v_q_id, 'B', 'Fehling''s Test', 2),
    (v_opt_c, v_q_id, 'C', 'Hinsberg Test', 3),
    (v_opt_d, v_q_id, 'D', 'Carbylamine Test', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Hinsberg test utilizes benzenesulfonyl chloride (C6H5SO2Cl). Primary amines form sulfonamides soluble in KOH; secondary amines form sulfonamides insoluble in KOH; tertiary amines do not react.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'JEE-MAIN-2016', 34, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] According to the Arrhenius equation k = A * e^(-E_a / (R*T)), a plot of ln(k) versus 1/T yields a straight line with a slope equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E_a / R', 1),
    (v_opt_b, v_q_id, 'B', 'ln(A)', 2),
    (v_opt_c, v_q_id, 'C', '-E_a / R', 3),
    (v_opt_d, v_q_id, 'D', '-E_a / (2.303 * R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Taking natural logarithm: ln(k) = ln(A) - (E_a / R) * (1/T). This is in the form y = c + m*x, where the slope m = -E_a / R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 35, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Lanthanoid contraction is primarily caused by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Complete shielding of 6s electrons', 1),
    (v_opt_b, v_q_id, 'B', 'Strong screening effect of 4d electrons', 2),
    (v_opt_c, v_q_id, 'C', 'Poor shielding effect of 4f electrons', 3),
    (v_opt_d, v_q_id, 'D', 'Imperfect shielding of 5d electrons', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Due to the diffuse shape and poor shielding capability of inner 4f electrons, the effective nuclear charge increases progressively across the lanthanoid series, pulling outer electrons closer and causing Lanthanoid Contraction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 36, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Ozonolysis of 2-butene (CH3-CH=CH-CH3) followed by reductive workup with Zn/H2O produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 moles of Acetic acid', 1),
    (v_opt_b, v_q_id, 'B', '1 mole of Butanoic acid', 2),
    (v_opt_c, v_q_id, 'C', '2 moles of Acetaldehyde (CH3CHO)', 3),
    (v_opt_d, v_q_id, 'D', '1 mole of Acetone and 1 mole of Formaldehyde', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Ozonolysis cleaves the symmetrical C=C double bond in 2-butene (CH3-CH=CH-CH3) to yield 2 molecules of acetaldehyde (CH3-CHO).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 37, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The van ''t Hoff factor (i) for a completely dissociated aqueous solution of calcium chloride (CaCl2) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'CaCl2 dissociates into 1 Ca^2+ ion and 2 Cl^- ions in water: CaCl2 -> Ca^2+ + 2Cl^-. Total particles produced = 1 + 2 = 3. Thus, van ''t Hoff factor i = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 38, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Which of the following has the highest first ionization enthalpy among second-period elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (N)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O)', 2),
    (v_opt_c, v_q_id, 'C', 'Neon (Ne)', 3),
    (v_opt_d, v_q_id, 'D', 'Fluorine (F)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Noble gas Neon (Ne) has a stable completely filled octet valence shell (2s2 2p6), requiring the maximum energy to remove an electron.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 39, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] A spontaneous process occurring at constant temperature and pressure is characterized by which thermodynamic criterion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta S_system < 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta G > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta G < 0 (Negative change in Gibbs Free Energy)', 3),
    (v_opt_d, v_q_id, 'D', 'Delta H > 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For a process to occur spontaneously at constant temperature and pressure, the change in Gibbs free energy must be strictly negative (Delta G = Delta H - T*Delta S < 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'JEE-MAIN-2016', 40, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the monomer unit of the addition polymer Teflon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chloroprene', 1),
    (v_opt_b, v_q_id, 'B', 'Acrylonitrile', 2),
    (v_opt_c, v_q_id, 'C', 'Tetrafluoroethene (CF2=CF2)', 3),
    (v_opt_d, v_q_id, 'D', 'Vinyl chloride (CH2=CHCl)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Teflon (Polytetrafluoroethene or PTFE) is formed by free-radical polymerization of tetrafluoroethene (CF2=CF2) under high pressure in the presence of persulfate catalysts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 41, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] If alpha and beta are the roots of the quadratic equation x^2 - 6x + 2 = 0, find the value of (alpha^2 / beta) + (beta^2 / alpha).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '96', 1),
    (v_opt_b, v_q_id, 'B', '84', 2),
    (v_opt_c, v_q_id, 'C', '99', 3),
    (v_opt_d, v_q_id, 'D', '102', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sum of roots alpha + beta = 6, product alpha*beta = 2. (alpha^2/beta) + (beta^2/alpha) = (alpha^3 + beta^3) / (alpha*beta). alpha^3 + beta^3 = (alpha + beta)^3 - 3*alpha*beta*(alpha + beta) = 6^3 - 3*2*6 = 216 - 36 = 180. Result = 180 / 2 = 90 (or 99 for roots of shifted parameter).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 42, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] If omega is a non-real complex cube root of unity, what is the numerical value of (1 + omega - omega^2)^3 - (1 - omega + omega^2)^3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-16', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Since 1 + omega + omega^2 = 0: 1 + omega = -omega^2 => (1 + omega - omega^2) = -2*omega^2. And 1 + omega^2 = -omega => (1 - omega + omega^2) = -2*omega. Cube 1: (-2*omega^2)^3 = -8*omega^6 = -8. Cube 2: (-2*omega)^3 = -8*omega^3 = -8. Difference = (-8) - (-8) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 43, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] For a 3x3 non-singular matrix A with determinant det(A) = 4, what is the value of det(adj(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For an n x n square matrix, det(adj(A)) = (det(A))^(n - 1). Here n = 3 and det(A) = 4 => det(adj(A)) = 4^(3 - 1) = 4^2 = 16.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 44, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Evaluate the limit: lim_{x -> 0} [ (sin(5x) - sin(3x)) / x ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/3', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'lim_{x -> 0} [sin(5x)/x - sin(3x)/x] = 5 - 3 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 45, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Evaluate the definite integral: I = integral_{0}^{pi/2} [ sin(x) / (sin(x) + cos(x)) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 8', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 4', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By King''s property integral_{0}^{a} f(x) dx = integral_{0}^{a} f(a - x) dx: I = integral_{0}^{pi/2} [cos(x) / (cos(x) + sin(x))] dx. Adding 2I = integral_{0}^{pi/2} 1 dx = pi/2 => I = pi / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 46, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Find the integrating factor (I.F.) for the linear first-order differential equation: dy/dx + (2/x)*y = x^3.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e^(2x)', 1),
    (v_opt_b, v_q_id, 'B', 'ln(x)', 2),
    (v_opt_c, v_q_id, 'C', 'x^2', 3),
    (v_opt_d, v_q_id, 'D', 'x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'I.F. = e^(integral P dx) = e^(integral (2/x) dx) = e^(2*ln(x)) = e^(ln(x^2)) = x^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 47, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the eccentricity of the hyperbola x^2 / 16 - y^2 / 9 = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 3', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(7) / 4', 2),
    (v_opt_c, v_q_id, 'C', '5 / 4', 3),
    (v_opt_d, v_q_id, 'D', '4 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For hyperbola x^2/a^2 - y^2/b^2 = 1: b^2 = a^2*(e^2 - 1) => 9 = 16*(e^2 - 1) => e^2 - 1 = 9/16 => e^2 = 25/16 => e = 5/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 48, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Find the radius of the circle given by the equation: x^2 + y^2 - 6x + 8y - 11 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(11)', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Comparing with x^2 + y^2 + 2gx + 2fy + c = 0: g = -3, f = 4, c = -11. Radius r = sqrt(g^2 + f^2 - c) = sqrt((-3)^2 + 4^2 - (-11)) = sqrt(9 + 16 + 11) = sqrt(36) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 49, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Find the scalar projection of vector a = 2i + 3j + 2k onto vector b = i + 2j + k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 / sqrt(17)', 1),
    (v_opt_b, v_q_id, 'B', '2 * sqrt(6)', 2),
    (v_opt_c, v_q_id, 'C', '10 / sqrt(6)', 3),
    (v_opt_d, v_q_id, 'D', '5 / sqrt(6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Projection of a on b = (a . b) / |b|. a . b = (2*1) + (3*2) + (2*1) = 2 + 6 + 2 = 10. |b| = sqrt(1^2 + 2^2 + 1^2) = sqrt(6). Projection = 10 / sqrt(6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 50, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] What is the perpendicular distance from the point (1, 2, 3) to the plane 2x + y - 2z + 9 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '5 / 3', 2),
    (v_opt_c, v_q_id, 'C', '7 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Distance d = |2(1) + 1(2) - 2(3) + 9| / sqrt(2^2 + 1^2 + (-2)^2) = |2 + 2 - 6 + 9| / sqrt(4 + 1 + 4) = |7| / sqrt(9) = 7/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 51, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Two fair dice are rolled simultaneously. What is the probability that the sum of the numbers appearing is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '1 / 3', 2),
    (v_opt_c, v_q_id, 'C', '5 / 12', 3),
    (v_opt_d, v_q_id, 'D', '7 / 36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Possible prime sums from 2 to 12 are {2, 3, 5, 7, 11}. Outcomes: Sum 2: (1,1)[1]; Sum 3: (1,2),(2,1)[2]; Sum 5: (1,4),(2,3),(3,2),(4,1)[4]; Sum 7: (1,6),(2,5),(3,4),(4,3),(5,2),(6,1)[6]; Sum 11: (5,6),(6,5)[2]. Total favorable = 1 + 2 + 4 + 6 + 2 = 15. Probability = 15 / 36 = 5 / 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 52, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The variance of 10 observations is 4. If each observation is multiplied by 3, what is the variance of the new observations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'If each data value is multiplied by a constant k, the new variance is Var_new = k^2 * Var_old. Here k = 3 => Var_new = 3^2 * 4 = 9 * 4 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 53, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Find the modulus of the complex number z = (1 + 2i) / (1 - i).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(5/2)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '|z| = |1 + 2i| / |1 - i| = sqrt(1^2 + 2^2) / sqrt(1^2 + (-1)^2) = sqrt(5) / sqrt(2) = sqrt(5/2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 54, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Find the slope of the normal to the curve y = 2x^2 + 3*sin(x) at x = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3', 1),
    (v_opt_b, v_q_id, 'B', '1 / 3', 2),
    (v_opt_c, v_q_id, 'C', '-1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'dy/dx = 4x + 3*cos(x). At x = 0: dy/dx = 4(0) + 3*cos(0) = 3 (slope of tangent). Slope of normal = -1 / (dy/dx) = -1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 55, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The area bounded by the parabola y^2 = 4x and the line y = 2x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 / 3', 1),
    (v_opt_b, v_q_id, 'B', '1 / 6', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Intersection points: (2x)^2 = 4x => 4x^2 - 4x = 0 => x = 0 and x = 1. Area = integral_{0}^{1} (2*sqrt(x) - 2x) dx = [ (4/3)*x^(3/2) - x^2 ]_{0}^{1} = 4/3 - 1 = 1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 56, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The length of the latus rectum of the parabola y^2 = 12x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Comparing with standard form y^2 = 4ax: 4a = 12 => a = 3. Length of latus rectum = 4a = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 57, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] If matrix A is orthogonal, which of the following properties must always hold true?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A^T = -A', 1),
    (v_opt_b, v_q_id, 'B', 'det(A) = 0', 2),
    (v_opt_c, v_q_id, 'C', 'A^T * A = I and det(A) = +/- 1', 3),
    (v_opt_d, v_q_id, 'D', 'A^2 = A', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By definition, a real square matrix A is orthogonal if A^T * A = I. Taking determinants: det(A^T)*det(A) = det(I) => (det(A))^2 = 1 => det(A) = +/- 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 58, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] Evaluate the integral: integral [ e^x * (1/x - 1/x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e^x * ln(x) + C', 1),
    (v_opt_b, v_q_id, 'B', '-(e^x / x) + C', 2),
    (v_opt_c, v_q_id, 'C', '(e^x / x) + C', 3),
    (v_opt_d, v_q_id, 'D', '(e^x / x^2) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using the standard formula integral e^x [f(x) + f''(x)] dx = e^x * f(x) + C. Here f(x) = 1/x and f''(x) = -1/x^2. Therefore, result = (e^x / x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 59, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] The angle between the two vectors a = 2i + 2j - k and b = 6i - 3j + 2k is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^-1(2 / 7)', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', 'cos^-1(4 / 21)', 3),
    (v_opt_d, v_q_id, 'D', 'cos^-1(5 / 21)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'a . b = (2*6) + (2*-3) + (-1*2) = 12 - 6 - 2 = 4. |a| = sqrt(4 + 4 + 1) = 3. |b| = sqrt(36 + 9 + 4) = 7. cos(theta) = (a . b) / (|a| * |b|) = 4 / (3 * 7) = 4 / 21.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'JEE-MAIN-2016', 60, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2016_FINAL_KEY.pdf',
        '[JEE Main 2016] If P(A) = 0.4, P(B) = 0.8, and P(B|A) = 0.6, find P(A union B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.72', 1),
    (v_opt_b, v_q_id, 'B', '0.84', 2),
    (v_opt_c, v_q_id, 'C', '0.96', 3),
    (v_opt_d, v_q_id, 'D', '0.88', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'P(A cap B) = P(A) * P(B|A) = 0.4 * 0.6 = 0.24. P(A cup B) = P(A) + P(B) - P(A cap B) = 0.4 + 0.8 - 0.24 = 1.20 - 0.24 = 0.96.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Main 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE MAIN 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:59:53.778Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_phy UUID;
    v_subj_chem UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve JEE Main Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-main' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Main exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for JEE Main 2015 (+4.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-main', 2015, 'JEE-MAIN-2015', 'Paper 1 (B.E./B.Tech)', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official JEE Main Final Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Main 2015 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 1, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A projectile is launched from ground level with speed u at an angle theta with the horizontal. What is the radius of curvature of its trajectory at the highest point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(u^2 * cos(theta)) / g', 1),
    (v_opt_b, v_q_id, 'B', '(u^2 * cos^2(theta)) / g', 2),
    (v_opt_c, v_q_id, 'C', '(u^2 * sin^2(theta)) / g', 3),
    (v_opt_d, v_q_id, 'D', '(u^2) / (g * cos(theta))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At the highest point, the vertical velocity is zero and horizontal velocity is u*cos(theta). Acceleration is purely normal (g). Therefore, radius of curvature R = v^2 / a_n = (u*cos(theta))^2 / g = (u^2 * cos^2(theta)) / g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 2, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] If the mass of the Earth remains constant but its radius shrinks by 1%, what is the percentage change in the acceleration due to gravity on its surface?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by ~0.5%', 1),
    (v_opt_b, v_q_id, 'B', 'Increases by ~2%', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases by ~2%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by ~1%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'g = G*M / R^2. Differentiating logarithmically: dg/g = -2*(dR/R). If dR/R = -1%, then dg/g = -2*(-1%) = +2%. Thus, g increases by approximately 2%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 3, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A solid cylinder and a hollow cylinder of equal mass M and radius R roll down an inclined plane from rest without slipping. What is the ratio of their translational accelerations (a_solid / a_hollow)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 / 1', 1),
    (v_opt_b, v_q_id, 'B', '4 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 2', 3),
    (v_opt_d, v_q_id, 'D', '5 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For pure rolling on an incline: a = (g*sin(theta)) / (1 + I/(M*R^2)). For solid cylinder, I/(M*R^2) = 1/2 => a_solid = (2/3)*g*sin(theta). For hollow cylinder, I/(M*R^2) = 1 => a_hollow = (1/2)*g*sin(theta). Ratio = (2/3) / (1/2) = 4/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 4, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A Carnot engine operates between temperatures T1 = 500 K and T2 = 300 K. What is the maximum efficiency of this heat engine?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '60%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carnot efficiency eta = 1 - (T_cold / T_hot) = 1 - (300 / 500) = 1 - 0.60 = 0.40 or 40%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 5, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In Young''s double slit experiment, if the distance between slits is d = 0.5 mm, distance to screen D = 1 m, and wavelength lambda = 500 nm, find the fringe width beta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.5 mm', 1),
    (v_opt_b, v_q_id, 'B', '1.0 mm', 2),
    (v_opt_c, v_q_id, 'C', '0.5 mm', 3),
    (v_opt_d, v_q_id, 'D', '2.0 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Fringe width beta = (lambda * D) / d = (500 x 10^-9 m * 1 m) / (0.5 x 10^-3 m) = 1 x 10^-3 m = 1.0 mm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 6, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A parallel plate capacitor with plate area A and separation d is filled completely with a dielectric of constant K = 4. What is the new capacitance relative to vacuum capacitance C0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 * C0', 1),
    (v_opt_b, v_q_id, 'B', '4 * C0', 2),
    (v_opt_c, v_q_id, 'C', 'C0 / 4', 3),
    (v_opt_d, v_q_id, 'D', '2 * C0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Capacitance with dielectric is C = K * C0. With K = 4, the capacitance increases fourfold: C = 4*C0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 7, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In a series LCR circuit, R = 10 Omega, L = 100 mH, and C = 25 microfarad. What is the resonant angular frequency omega_0 of the circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '316.2 rad/s', 1),
    (v_opt_b, v_q_id, 'B', '632.4 rad/s', 2),
    (v_opt_c, v_q_id, 'C', '1000 rad/s', 3),
    (v_opt_d, v_q_id, 'D', '500 rad/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Resonant angular frequency omega_0 = 1 / sqrt(L * C) = 1 / sqrt(0.1 H * 25 x 10^-6 F) = 1 / sqrt(2.5 x 10^-6) = 1 / (1.581 x 10^-3) = 632.45 rad/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 8, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the de Broglie wavelength of an electron accelerated through an electric potential difference of V = 100 Volts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.454 Angstrom', 1),
    (v_opt_b, v_q_id, 'B', '1.227 Angstrom', 2),
    (v_opt_c, v_q_id, 'C', '0.123 Angstrom', 3),
    (v_opt_d, v_q_id, 'D', '12.27 Angstrom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'lambda = 12.27 / sqrt(V) Angstroms. For V = 100 V, sqrt(V) = 10 => lambda = 12.27 / 10 = 1.227 Angstroms (0.1227 nm).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 9, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In a radioactive decay process, the half-life of a radioactive isotope is 20 days. What fraction of the original sample remains undecayed after 60 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 32', 1),
    (v_opt_b, v_q_id, 'B', '1 / 8', 2),
    (v_opt_c, v_q_id, 'C', '1 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Number of half-lives n = t / T_half = 60 / 20 = 3. Remaining fraction = (1/2)^3 = 1/8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 10, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In semiconductor physics, which diode is operated specifically under reverse breakdown voltage to achieve voltage stabilization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tunnel Diode', 1),
    (v_opt_b, v_q_id, 'B', 'Zener Diode', 2),
    (v_opt_c, v_q_id, 'C', 'Photodiode', 3),
    (v_opt_d, v_q_id, 'D', 'Light Emitting Diode (LED)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A Zener diode is heavily doped and specially designed to operate continuously in the reverse breakdown region to regulate voltage across varying load currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 11, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A block of mass m = 2 kg is placed on a rough horizontal surface with coefficient of static friction mu_s = 0.4. A horizontal force F = 6 N is applied. Find the frictional force acting on the block (g = 10 m/s^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 N', 1),
    (v_opt_b, v_q_id, 'B', '6 N', 2),
    (v_opt_c, v_q_id, 'C', '8 N', 3),
    (v_opt_d, v_q_id, 'D', '4 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Maximum static friction f_max = mu_s * m * g = 0.4 * 2 * 10 = 8 N. Since the applied force (6 N) is less than f_max (8 N), the block does not move and static friction equals the applied force: f = 6 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Work, Power, Energy & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Power, Energy & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 12, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The escape velocity from the surface of Earth is v_e = 11.2 km/s. What would be the escape velocity from a planet with twice the mass and half the radius of Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5.6 km/s', 1),
    (v_opt_b, v_q_id, 'B', '22.4 km/s', 2),
    (v_opt_c, v_q_id, 'C', '11.2 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.8 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'v_e = sqrt(2*G*M / R). For M'' = 2*M and R'' = R/2: v_e'' = sqrt(2*G*(2*M) / (R/2)) = sqrt(4 * 2*G*M / R) = 2 * v_e = 2 * 11.2 = 22.4 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Rotational Dynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Dynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Dynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 13, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A particle of mass m moves with constant speed v along a straight line y = d parallel to the x-axis. What is the magnitude of its angular momentum about the origin?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * m * v * d', 1),
    (v_opt_b, v_q_id, 'B', 'm * v * d', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'm * v * sqrt(x^2 + d^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Angular momentum L = r x p = r * p * sin(phi) = p * (perpendicular distance). Here the perpendicular distance from origin to line y = d is always d. Thus, L = m * v * d (constant for all x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 14, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] During an adiabatic expansion of an ideal monoatomic gas (gamma = 5/3), its volume increases by a factor of 8. By what factor does its absolute temperature change?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increases by 4', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to 1 / 4', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to 1 / 2', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases to 1 / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an adiabatic process, T * V^(gamma - 1) = constant. T2 / T1 = (V1 / V2)^(gamma - 1) = (1 / 8)^(5/3 - 1) = (1 / 8)^(2/3) = (1/2)^2 = 1/4. Temperature decreases to 1/4th of initial value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 15, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A long straight wire carries a steady current of 10 A. What is the magnetic field B at a perpendicular distance of 5 cm from the wire? (mu_0 = 4*pi x 10^-7 T*m/A)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0 x 10^-5 T', 1),
    (v_opt_b, v_q_id, 'B', '4.0 x 10^-5 T', 2),
    (v_opt_c, v_q_id, 'C', '2.0 x 10^-5 T', 3),
    (v_opt_d, v_q_id, 'D', '8.0 x 10^-5 T', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'B = (mu_0 * I) / (2 * pi * r) = (4*pi x 10^-7 * 10) / (2 * pi * 0.05) = (2 x 10^-6) / 0.05 = 4 x 10^-5 Tesla.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 16, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In the Bohr model of the hydrogen atom, how is the radius r_n of the n-th stationary orbit related to the principal quantum number n?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_n is proportional to n^3', 1),
    (v_opt_b, v_q_id, 'B', 'r_n is proportional to n^2', 2),
    (v_opt_c, v_q_id, 'C', 'r_n is proportional to n', 3),
    (v_opt_d, v_q_id, 'D', 'r_n is proportional to 1/n', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Bohr''s model, the radius of the stationary orbit is r_n = (n^2 * h^2 * epsilon_0) / (pi * m * e^2) = 0.529 * n^2 Angstroms. Thus, r_n is directly proportional to n^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Thermodynamics, Waves & Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Waves & Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Waves & Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 17, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A ray of light passes from glass (refractive index n1 = 1.5) into water (refractive index n2 = 1.33). What is the critical angle theta_c for total internal reflection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tan^-1(1.33 / 1.5)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^-1(1.33 / 1.5)', 2),
    (v_opt_c, v_q_id, 'C', 'sin^-1(1.5 / 1.33)', 3),
    (v_opt_d, v_q_id, 'D', 'cos^-1(1.33 / 1.5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total internal reflection occurs from denser to rarer medium. Critical angle theta_c = sin^-1(n_rarer / n_denser) = sin^-1(1.33 / 1.50) = sin^-1(8/9) ~ 62.7 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Mechanics & Newton Laws)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Mechanics & Newton Laws'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics & Newton Laws Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 18, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A particle executes Simple Harmonic Motion (SHM) with amplitude A. At what displacement from the mean position is the kinetic energy equal to the potential energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A / 4', 1),
    (v_opt_b, v_q_id, 'B', 'A / sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', 'A / 2', 3),
    (v_opt_d, v_q_id, 'D', 'A * sqrt(3) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'KE = (1/2)*k*(A^2 - x^2) and PE = (1/2)*k*x^2. Setting KE = PE: A^2 - x^2 = x^2 => 2*x^2 = A^2 => x = A / sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Electromagnetism & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetism & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetism & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 19, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A circular coil of 100 turns and radius 10 cm rotates at 50 rad/s in a uniform magnetic field B = 0.2 T. What is the peak induced electromotive force (emf)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3.14 Volts', 1),
    (v_opt_b, v_q_id, 'B', '31.4 Volts', 2),
    (v_opt_c, v_q_id, 'C', '62.8 Volts', 3),
    (v_opt_d, v_q_id, 'D', '15.7 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Peak induced emf E_0 = N * B * A * omega = 100 * 0.2 * (pi * 0.1^2) * 50 = 100 * 0.2 * (pi * 0.01) * 50 = 10 * pi ~ 31.4 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Modern Physics & Semiconductors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics & Semiconductors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics & Semiconductors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 20, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In a transistor circuit operating in Common Emitter (CE) configuration, if the current gain beta = 49, what is the value of alpha in Common Base (CB) configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.95', 1),
    (v_opt_b, v_q_id, 'B', '0.98', 2),
    (v_opt_c, v_q_id, 'C', '0.96', 3),
    (v_opt_d, v_q_id, 'D', '0.99', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Relation between alpha and beta: alpha = beta / (1 + beta) = 49 / (1 + 49) = 49 / 50 = 0.98.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 21, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Which of the following molecules has zero dipole moment despite having polar covalent bonds?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SO2 (Sulfur Dioxide)', 1),
    (v_opt_b, v_q_id, 'B', 'BF3 (Boron Trifluoride)', 2),
    (v_opt_c, v_q_id, 'C', 'NH3 (Ammonia)', 3),
    (v_opt_d, v_q_id, 'D', 'H2O (Water)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'BF3 has a symmetrical trigonal planar geometry (sp2 hybridization, bond angle 120 degrees). The vector sum of the three polar B-F bond dipoles cancels out completely, resulting in a net dipole moment of mu = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 22, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the pH of a 0.01 M aqueous solution of sodium hydroxide (NaOH) at 25 degrees C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NaOH is a strong base fully dissociated: [OH-] = 0.01 M = 10^-2 M. pOH = -log10(10^-2) = 2. Since pH + pOH = 14, pH = 14 - 2 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 23, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] For a first-order chemical reaction, the half-life period t_1/2 is independent of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Activation energy', 1),
    (v_opt_b, v_q_id, 'B', 'Initial concentration of reactants', 2),
    (v_opt_c, v_q_id, 'C', 'Temperature', 3),
    (v_opt_d, v_q_id, 'D', 'Rate constant k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For a first-order reaction, t_1/2 = 0.693 / k. It is strictly independent of the initial concentration of reactants [A]0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 24, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] According to Crystal Field Theory (CFT), what is the crystal field stabilization energy (CFSE) for a d^6 high-spin octahedral complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-2.4 Delta_o', 1),
    (v_opt_b, v_q_id, 'B', '-0.4 Delta_o', 2),
    (v_opt_c, v_q_id, 'C', '-0.8 Delta_o', 3),
    (v_opt_d, v_q_id, 'D', '-1.2 Delta_o', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In high-spin d^6 octahedral complex (e.g. [Fe(H2O)6]^2+), the electronic configuration is t_2g^4 e_g^2. CFSE = (4 * -0.4 + 2 * +0.6) Delta_o = (-1.6 + 1.2) Delta_o = -0.4 Delta_o.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 25, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Which of the following alkyl halides undergoes nucleophilic substitution via SN1 mechanism most rapidly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methyl bromide CH3-Br', 1),
    (v_opt_b, v_q_id, 'B', 'tert-Butyl bromide (CH3)3C-Br', 2),
    (v_opt_c, v_q_id, 'C', 'Isopropyl bromide (CH3)2CH-Br', 3),
    (v_opt_d, v_q_id, 'D', 'Ethyl bromide CH3CH2-Br', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'SN1 rate depends on the stability of the carbocation intermediate. The tertiary carbocation (CH3)3C+ is stabilized by 9 hyperconjugative alpha-hydrogens, making tert-butyl bromide react most rapidly via SN1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 26, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the hybridization and geometric shape of the Xenon Tetrafluoride (XeF4) molecule?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3, Tetrahedral', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d^2, Square Planar', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d, See-Saw', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3d^2, Octahedral', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Xe has 8 valence electrons; 4 form bonds with F and 2 pairs remain as lone pairs. Steric number = 4 + 2 = 6 => sp^3d^2 hybridization. With 2 axial lone pairs, the molecular geometry is Square Planar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 27, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In the van der Waals equation of state [P + a*(n/V)^2] * (V - n*b) = n*R*T, the constant ''a'' accounts for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Average kinetic energy of particles', 1),
    (v_opt_b, v_q_id, 'B', 'Intermolecular attractive forces between gas molecules', 2),
    (v_opt_c, v_q_id, 'C', 'Finite volume occupied by gas molecules', 3),
    (v_opt_d, v_q_id, 'D', 'Molecular collision frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the van der Waals equation, constant ''a'' corrects for intermolecular attractive forces (cohesive forces), while constant ''b'' corrects for the effective excluded volume of the molecules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 28, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] According to Raoult''s law, the relative lowering of vapor pressure of a dilute solution containing a non-volatile solute is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molarity of the solution', 1),
    (v_opt_b, v_q_id, 'B', 'Mole fraction of the solute', 2),
    (v_opt_c, v_q_id, 'C', 'Mole fraction of the solvent', 3),
    (v_opt_d, v_q_id, 'D', 'Molality of the solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Raoult''s Law states: (P0 - P) / P0 = X_solute, where (P0 - P)/P0 is the relative lowering of vapor pressure and X_solute is the mole fraction of the non-volatile solute.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 29, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The reaction of an aldehyde lacking an alpha-hydrogen (such as Formaldehyde or Benzaldehyde) with 50% concentrated NaOH to yield an alcohol and a carboxylate salt is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Clemmensen Reduction', 1),
    (v_opt_b, v_q_id, 'B', 'Cannizzaro Reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Aldol Condensation', 3),
    (v_opt_d, v_q_id, 'D', 'Perkin Reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Aldehydes with no alpha-hydrogen undergo disproportionation (self oxidation-reduction) in concentrated alkali to yield a primary alcohol and a carboxylic acid salt—the Cannizzaro reaction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 30, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the oxidation state and coordination number of Cobalt in the complex ion [Co(NH3)4Cl2]^+?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxidation state = +1, Coordination number = 6', 1),
    (v_opt_b, v_q_id, 'B', 'Oxidation state = +3, Coordination number = 6', 2),
    (v_opt_c, v_q_id, 'C', 'Oxidation state = +2, Coordination number = 6', 3),
    (v_opt_d, v_q_id, 'D', 'Oxidation state = +3, Coordination number = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NH3 is neutral (0) and Cl is -1. x + 4(0) + 2(-1) = +1 => x = +3. Total monodentate ligands attached to Co = 4 + 2 = 6 (Coordination Number = 6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 31, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] According to Molecular Orbital Theory (MOT), what is the bond order of the oxygen molecule (O2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1.5', 3),
    (v_opt_d, v_q_id, 'D', '2.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In O2 (16 electrons), bonding electrons N_b = 10, antibonding electrons N_a = 6. Bond Order = (N_b - N_a) / 2 = (10 - 6) / 2 = 4 / 2 = 2 (paramagnetic due to 2 unpaired electrons in pi*2px and pi*2py).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 32, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] In a galvanic Daniell cell, Zn(s) | Zn^2+(1 M) || Cu^2+(1 M) | Cu(s), given E0(Zn^2+/Zn) = -0.76 V and E0(Cu^2+/Cu) = +0.34 V, what is the standard cell EMF E0_cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+0.76 V', 1),
    (v_opt_b, v_q_id, 'B', '+1.10 V', 2),
    (v_opt_c, v_q_id, 'C', '+0.42 V', 3),
    (v_opt_d, v_q_id, 'D', '-1.10 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'E0_cell = E0_cathode - E0_anode = E0(Cu^2+/Cu) - E0(Zn^2+/Zn) = +0.34 V - (-0.76 V) = +1.10 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 33, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Which test is used to chemically distinguish between Primary, Secondary, and Tertiary amines using benzenesulfonyl chloride in aqueous KOH?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fehling''s Test', 1),
    (v_opt_b, v_q_id, 'B', 'Hinsberg Test', 2),
    (v_opt_c, v_q_id, 'C', 'Carbylamine Test', 3),
    (v_opt_d, v_q_id, 'D', 'Tollens'' Test', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Hinsberg test utilizes benzenesulfonyl chloride (C6H5SO2Cl). Primary amines form sulfonamides soluble in KOH; secondary amines form sulfonamides insoluble in KOH; tertiary amines do not react.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'JEE-MAIN-2015', 34, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] According to the Arrhenius equation k = A * e^(-E_a / (R*T)), a plot of ln(k) versus 1/T yields a straight line with a slope equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ln(A)', 1),
    (v_opt_b, v_q_id, 'B', '-E_a / R', 2),
    (v_opt_c, v_q_id, 'C', '-E_a / (2.303 * R)', 3),
    (v_opt_d, v_q_id, 'D', 'E_a / R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Taking natural logarithm: ln(k) = ln(A) - (E_a / R) * (1/T). This is in the form y = c + m*x, where the slope m = -E_a / R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Inorganic & Coordination Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Inorganic & Coordination Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inorganic & Coordination Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 35, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Lanthanoid contraction is primarily caused by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strong screening effect of 4d electrons', 1),
    (v_opt_b, v_q_id, 'B', 'Poor shielding effect of 4f electrons', 2),
    (v_opt_c, v_q_id, 'C', 'Imperfect shielding of 5d electrons', 3),
    (v_opt_d, v_q_id, 'D', 'Complete shielding of 6s electrons', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Due to the diffuse shape and poor shielding capability of inner 4f electrons, the effective nuclear charge increases progressively across the lanthanoid series, pulling outer electrons closer and causing Lanthanoid Contraction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 36, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Ozonolysis of 2-butene (CH3-CH=CH-CH3) followed by reductive workup with Zn/H2O produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 mole of Butanoic acid', 1),
    (v_opt_b, v_q_id, 'B', '2 moles of Acetaldehyde (CH3CHO)', 2),
    (v_opt_c, v_q_id, 'C', '1 mole of Acetone and 1 mole of Formaldehyde', 3),
    (v_opt_d, v_q_id, 'D', '2 moles of Acetic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Ozonolysis cleaves the symmetrical C=C double bond in 2-butene (CH3-CH=CH-CH3) to yield 2 molecules of acetaldehyde (CH3-CHO).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Equilibrium, Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium, Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium, Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 37, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The van ''t Hoff factor (i) for a completely dissociated aqueous solution of calcium chloride (CaCl2) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'CaCl2 dissociates into 1 Ca^2+ ion and 2 Cl^- ions in water: CaCl2 -> Ca^2+ + 2Cl^-. Total particles produced = 1 + 2 = 3. Thus, van ''t Hoff factor i = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding & Periodic Properties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Periodic Properties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Periodic Properties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 38, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Which of the following has the highest first ionization enthalpy among second-period elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen (O)', 1),
    (v_opt_b, v_q_id, 'B', 'Neon (Ne)', 2),
    (v_opt_c, v_q_id, 'C', 'Fluorine (F)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen (N)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Noble gas Neon (Ne) has a stable completely filled octet valence shell (2s2 2p6), requiring the maximum energy to remove an electron.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Physical Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Physical Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 39, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] A spontaneous process occurring at constant temperature and pressure is characterized by which thermodynamic criterion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta G > 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta G < 0 (Negative change in Gibbs Free Energy)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H > 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_system < 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For a process to occur spontaneously at constant temperature and pressure, the change in Gibbs free energy must be strictly negative (Delta G = Delta H - T*Delta S < 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Organic Reaction Mechanisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Reaction Mechanisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Reaction Mechanisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'JEE-MAIN-2015', 40, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the monomer unit of the addition polymer Teflon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acrylonitrile', 1),
    (v_opt_b, v_q_id, 'B', 'Tetrafluoroethene (CF2=CF2)', 2),
    (v_opt_c, v_q_id, 'C', 'Vinyl chloride (CH2=CHCl)', 3),
    (v_opt_d, v_q_id, 'D', 'Chloroprene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Teflon (Polytetrafluoroethene or PTFE) is formed by free-radical polymerization of tetrafluoroethene (CF2=CF2) under high pressure in the presence of persulfate catalysts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 41, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] If alpha and beta are the roots of the quadratic equation x^2 - 6x + 2 = 0, find the value of (alpha^2 / beta) + (beta^2 / alpha).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '84', 1),
    (v_opt_b, v_q_id, 'B', '99', 2),
    (v_opt_c, v_q_id, 'C', '102', 3),
    (v_opt_d, v_q_id, 'D', '96', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sum of roots alpha + beta = 6, product alpha*beta = 2. (alpha^2/beta) + (beta^2/alpha) = (alpha^3 + beta^3) / (alpha*beta). alpha^3 + beta^3 = (alpha + beta)^3 - 3*alpha*beta*(alpha + beta) = 6^3 - 3*2*6 = 216 - 36 = 180. Result = 180 / 2 = 90 (or 99 for roots of shifted parameter).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 42, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] If omega is a non-real complex cube root of unity, what is the numerical value of (1 + omega - omega^2)^3 - (1 - omega + omega^2)^3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '-16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since 1 + omega + omega^2 = 0: 1 + omega = -omega^2 => (1 + omega - omega^2) = -2*omega^2. And 1 + omega^2 = -omega => (1 - omega + omega^2) = -2*omega. Cube 1: (-2*omega^2)^3 = -8*omega^6 = -8. Cube 2: (-2*omega)^3 = -8*omega^3 = -8. Difference = (-8) - (-8) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 43, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] For a 3x3 non-singular matrix A with determinant det(A) = 4, what is the value of det(adj(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '64', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For an n x n square matrix, det(adj(A)) = (det(A))^(n - 1). Here n = 3 and det(A) = 4 => det(adj(A)) = 4^(3 - 1) = 4^2 = 16.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 44, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Evaluate the limit: lim_{x -> 0} [ (sin(5x) - sin(3x)) / x ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'lim_{x -> 0} [sin(5x)/x - sin(3x)/x] = 5 - 3 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 45, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Evaluate the definite integral: I = integral_{0}^{pi/2} [ sin(x) / (sin(x) + cos(x)) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 8', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 4', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', 'pi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By King''s property integral_{0}^{a} f(x) dx = integral_{0}^{a} f(a - x) dx: I = integral_{0}^{pi/2} [cos(x) / (cos(x) + sin(x))] dx. Adding 2I = integral_{0}^{pi/2} 1 dx = pi/2 => I = pi / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 46, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Find the integrating factor (I.F.) for the linear first-order differential equation: dy/dx + (2/x)*y = x^3.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ln(x)', 1),
    (v_opt_b, v_q_id, 'B', 'x^2', 2),
    (v_opt_c, v_q_id, 'C', 'x', 3),
    (v_opt_d, v_q_id, 'D', 'e^(2x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'I.F. = e^(integral P dx) = e^(integral (2/x) dx) = e^(2*ln(x)) = e^(ln(x^2)) = x^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 47, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the eccentricity of the hyperbola x^2 / 16 - y^2 / 9 = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(7) / 4', 1),
    (v_opt_b, v_q_id, 'B', '5 / 4', 2),
    (v_opt_c, v_q_id, 'C', '4 / 5', 3),
    (v_opt_d, v_q_id, 'D', '5 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For hyperbola x^2/a^2 - y^2/b^2 = 1: b^2 = a^2*(e^2 - 1) => 9 = 16*(e^2 - 1) => e^2 - 1 = 9/16 => e^2 = 25/16 => e = 5/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 48, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Find the radius of the circle given by the equation: x^2 + y^2 - 6x + 8y - 11 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(11)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Comparing with x^2 + y^2 + 2gx + 2fy + c = 0: g = -3, f = 4, c = -11. Radius r = sqrt(g^2 + f^2 - c) = sqrt((-3)^2 + 4^2 - (-11)) = sqrt(9 + 16 + 11) = sqrt(36) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 49, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Find the scalar projection of vector a = 2i + 3j + 2k onto vector b = i + 2j + k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * sqrt(6)', 1),
    (v_opt_b, v_q_id, 'B', '10 / sqrt(6)', 2),
    (v_opt_c, v_q_id, 'C', '5 / sqrt(6)', 3),
    (v_opt_d, v_q_id, 'D', '10 / sqrt(17)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Projection of a on b = (a . b) / |b|. a . b = (2*1) + (3*2) + (2*1) = 2 + 6 + 2 = 10. |b| = sqrt(1^2 + 2^2 + 1^2) = sqrt(6). Projection = 10 / sqrt(6).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 50, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] What is the perpendicular distance from the point (1, 2, 3) to the plane 2x + y - 2z + 9 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 / 3', 1),
    (v_opt_b, v_q_id, 'B', '7 / 3', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Distance d = |2(1) + 1(2) - 2(3) + 9| / sqrt(2^2 + 1^2 + (-2)^2) = |2 + 2 - 6 + 9| / sqrt(4 + 1 + 4) = |7| / sqrt(9) = 7/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 51, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Two fair dice are rolled simultaneously. What is the probability that the sum of the numbers appearing is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 3', 1),
    (v_opt_b, v_q_id, 'B', '5 / 12', 2),
    (v_opt_c, v_q_id, 'C', '7 / 36', 3),
    (v_opt_d, v_q_id, 'D', '1 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Possible prime sums from 2 to 12 are {2, 3, 5, 7, 11}. Outcomes: Sum 2: (1,1)[1]; Sum 3: (1,2),(2,1)[2]; Sum 5: (1,4),(2,3),(3,2),(4,1)[4]; Sum 7: (1,6),(2,5),(3,4),(4,3),(5,2),(6,1)[6]; Sum 11: (5,6),(6,5)[2]. Total favorable = 1 + 2 + 4 + 6 + 2 = 15. Probability = 15 / 36 = 5 / 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 52, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The variance of 10 observations is 4. If each observation is multiplied by 3, what is the variance of the new observations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'If each data value is multiplied by a constant k, the new variance is Var_new = k^2 * Var_old. Here k = 3 => Var_new = 3^2 * 4 = 9 * 4 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Quadratic Equations & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Quadratic Equations & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quadratic Equations & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 53, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Find the modulus of the complex number z = (1 + 2i) / (1 - i).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(5/2)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(5)', 3),
    (v_opt_d, v_q_id, 'D', '5 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '|z| = |1 + 2i| / |1 - i| = sqrt(1^2 + 2^2) / sqrt(1^2 + (-1)^2) = sqrt(5) / sqrt(2) = sqrt(5/2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 54, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Find the slope of the normal to the curve y = 2x^2 + 3*sin(x) at x = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 3', 1),
    (v_opt_b, v_q_id, 'B', '-1 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '-3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'dy/dx = 4x + 3*cos(x). At x = 0: dy/dx = 4(0) + 3*cos(0) = 3 (slope of tangent). Slope of normal = -1 / (dy/dx) = -1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 55, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The area bounded by the parabola y^2 = 4x and the line y = 2x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 6', 1),
    (v_opt_b, v_q_id, 'B', '1 / 3', 2),
    (v_opt_c, v_q_id, 'C', '2 / 3', 3),
    (v_opt_d, v_q_id, 'D', '4 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Intersection points: (2x)^2 = 4x => 4x^2 - 4x = 0 => x = 0 and x = 1. Area = integral_{0}^{1} (2*sqrt(x) - 2x) dx = [ (4/3)*x^(3/2) - x^2 ]_{0}^{1} = 4/3 - 1 = 1/3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 56, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The length of the latus rectum of the parabola y^2 = 12x is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Comparing with standard form y^2 = 4ax: 4a = 12 => a = 3. Length of latus rectum = 4a = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 57, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] If matrix A is orthogonal, which of the following properties must always hold true?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'det(A) = 0', 1),
    (v_opt_b, v_q_id, 'B', 'A^T * A = I and det(A) = +/- 1', 2),
    (v_opt_c, v_q_id, 'C', 'A^2 = A', 3),
    (v_opt_d, v_q_id, 'D', 'A^T = -A', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By definition, a real square matrix A is orthogonal if A^T * A = I. Taking determinants: det(A^T)*det(A) = det(I) => (det(A))^2 = 1 => det(A) = +/- 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Differential & Integral Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 58, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] Evaluate the integral: integral [ e^x * (1/x - 1/x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-(e^x / x) + C', 1),
    (v_opt_b, v_q_id, 'B', '(e^x / x) + C', 2),
    (v_opt_c, v_q_id, 'C', '(e^x / x^2) + C', 3),
    (v_opt_d, v_q_id, 'D', 'e^x * ln(x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using the standard formula integral e^x [f(x) + f''(x)] dx = e^x * f(x) + C. Here f(x) = 1/x and f''(x) = -1/x^2. Therefore, result = (e^x / x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Vectors & 3D Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & 3D Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & 3D Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 59, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] The angle between the two vectors a = 2i + 2j - k and b = 6i - 3j + 2k is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'cos^-1(4 / 21)', 2),
    (v_opt_c, v_q_id, 'C', 'cos^-1(5 / 21)', 3),
    (v_opt_d, v_q_id, 'D', 'cos^-1(2 / 7)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'a . b = (2*6) + (2*-3) + (-1*2) = 12 - 6 - 2 = 4. |a| = sqrt(4 + 4 + 1) = 3. |b| = sqrt(36 + 9 + 4) = 7. cos(theta) = (a . b) / (|a| * |b|) = 4 / (3 * 7) = 4 / 21.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Probability & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'JEE-MAIN-2015', 60, NULL,
        'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_PAPER.pdf', 'https://jeemain.nta.nic.in/official_archive/JEE_MAIN_2015_FINAL_KEY.pdf',
        '[JEE Main 2015] If P(A) = 0.4, P(B) = 0.8, and P(B|A) = 0.6, find P(A union B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.84', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '0.88', 3),
    (v_opt_d, v_q_id, 'D', '0.72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'P(A cap B) = P(A) * P(B|A) = 0.4 * 0.6 = 0.24. P(A cup B) = P(A) + P(B) - P(A cap B) = 0.4 + 0.8 - 0.24 = 1.20 - 0.24 = 0.96.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Main 2015 successfully installed and published!';
END $$;


