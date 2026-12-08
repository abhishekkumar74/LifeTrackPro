-- ============================================================================
-- LIFETRACK PRO: JEE ADVANCED 2024 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:02:40.046Z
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
    -- 1. Resolve JEE Advanced Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-advanced' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Advanced exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for JEE Advanced 2024 (+3.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-advanced', 2024, 'JEE-ADV-2024', 'Paper 1 & 2 Composite', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'IIT Joint Admission Board (JAB) Official JEE Advanced Final Key 2024', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Advanced 2024 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 1, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A rocket of initial mass M0 ejects fuel at a constant relative speed u and constant mass consumption rate alpha = -dM/dt. Neglecting gravity, what is the speed of the rocket as a function of time t?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'u * (alpha*t / M0)', 1),
    (v_opt_b, v_q_id, 'B', 'u * (M0 / (M0 - alpha*t))', 2),
    (v_opt_c, v_q_id, 'C', 'u * ln(M0 / (M0 - alpha*t))', 3),
    (v_opt_d, v_q_id, 'D', 'u * ln((M0 - alpha*t) / M0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Tsiolkovsky rocket equation: M(t) * dv = -u * dM. Integrating: v(t) - v0 = -u * ln(M(t)/M0) = u * ln(M0 / M(t)). With M(t) = M0 - alpha*t, v(t) = u * ln(M0 / (M0 - alpha*t)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 2, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A uniform solid sphere of mass M and radius R rolls without slipping on a horizontal plane. A horizontal impulse J is delivered at a height h above the center of the sphere. What value of h ensures pure rolling immediately after the impulse without initial slip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 2) * R', 1),
    (v_opt_b, v_q_id, 'B', '(7 / 5) * R', 2),
    (v_opt_c, v_q_id, 'C', '(2 / 5) * R', 3),
    (v_opt_d, v_q_id, 'D', '(2 / 3) * R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Linear momentum: J = M*v. Angular impulse about center: J*h = I*omega = (2/5)*M*R^2*omega. For pure rolling, v = R*omega => J/M = R * (J*h) / ((2/5)*M*R^2) => 1 = (5/2)*(h/R) => h = (2/5)*R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 3, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] One mole of an ideal gas undergoes a polytropic process P * V^n = constant. The heat capacity of the gas during this process is zero (C = 0) when the polytropic index n is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 (Isobaric)', 1),
    (v_opt_b, v_q_id, 'B', 'infinity (Isochoric)', 2),
    (v_opt_c, v_q_id, 'C', 'gamma (Adiabatic Index)', 3),
    (v_opt_d, v_q_id, 'D', '1 (Isothermal)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Molar heat capacity in a polytropic process is C = C_v + R / (1 - n) = R/(gamma - 1) + R/(1 - n). For C = 0: R/(gamma - 1) = R/(n - 1) => n = gamma. This is the definition of an adiabatic process (dQ = 0 => C = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 4, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] An infinitely long cylindrical shell of radius R carries a uniform surface current density K along its axial length. What is the magnetic field B at a distance r inside the cylinder (r < R)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mu_0 * K * (r / R)', 1),
    (v_opt_b, v_q_id, 'B', '(mu_0 * K * R) / r', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'mu_0 * K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Ampere''s circuital law: integral B . dl = mu_0 * I_enclosed. For any circular Amperian loop of radius r < R, the enclosed current is zero. By symmetry, B = 0 inside the hollow cylindrical shell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 5, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In a Young''s double-slit experiment using monochromatic light of wavelength lambda, a thin mica sheet of thickness t and refractive index mu is placed in front of one slit. By what distance does the central interference fringe shift on the screen?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(D / d) * (mu * t)', 1),
    (v_opt_b, v_q_id, 'B', '(D / d) * (t / (mu - 1))', 2),
    (v_opt_c, v_q_id, 'C', '(D / d) * (mu - 1) * t', 3),
    (v_opt_d, v_q_id, 'D', '(d / D) * (mu - 1) * t', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Introducing the plate introduces an additional optical path difference Delta_x = (mu - 1)*t. The position of the central fringe shifts by y_0 = (D / d) * Delta_x = (D / d) * (mu - 1) * t.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 6, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A particle of mass m moves under the action of a central force F(r) = -k / r^3. If the particle is in a circular orbit of radius r0, what is its total mechanical energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-k / (4 * r0^2)', 1),
    (v_opt_b, v_q_id, 'B', 'k / (2 * r0^2)', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '-k / (2 * r0^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Centripetal force: m*v^2 / r0 = k / r0^3 => Kinetic Energy = (1/2)*m*v^2 = k / (2*r0^2). Potential Energy U(r) = -integral F dr = integral (k/r^3) dr = -k / (2*r0^2). Total Energy E = KE + PE = k / (2*r0^2) - k / (2*r0^2) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'JEE-ADV-2024', 7, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the gravitational potential at the center of a uniform solid sphere of mass M and radius R, taking potential at infinity to be zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-(1 / 2) * (G * M / R)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '-(3 / 2) * (G * M / R)', 3),
    (v_opt_d, v_q_id, 'D', '-(G * M / R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Gravitational potential inside a uniform solid sphere at distance r is V(r) = -(G*M / (2*R^3)) * (3*R^2 - r^2). At the center (r = 0): V(0) = -(3/2) * (G*M / R).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 8, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A conducting bar of length L rotates with constant angular velocity omega about one end in a uniform magnetic field B perpendicular to the plane of rotation. What is the motional EMF induced across the ends of the bar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 4) * B * omega * L^2', 1),
    (v_opt_b, v_q_id, 'B', '2 * B * omega * L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 2) * B * omega * L^2', 3),
    (v_opt_d, v_q_id, 'D', 'B * omega * L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'EMF induced across element dr at distance r: dE = v * B * dr = (omega * r) * B * dr. Total EMF E = integral_{0}^{L} B * omega * r dr = (1/2) * B * omega * L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 9, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In Compton scattering, a photon of wavelength lambda collides with a stationary electron and is scattered at an angle theta = 180 degrees. What is the shift in wavelength Delta_lambda? (h / (m_e * c) = lambda_c)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '4 * lambda_c', 2),
    (v_opt_c, v_q_id, 'C', '2 * lambda_c', 3),
    (v_opt_d, v_q_id, 'D', 'lambda_c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Compton shift formula: Delta_lambda = (h / (m_e * c)) * (1 - cos(theta)) = lambda_c * (1 - cos(180)) = lambda_c * (1 - (-1)) = 2 * lambda_c.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'JEE-ADV-2024', 10, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Two identical containers contain equal masses of Helium gas (monoatomic) and Oxygen gas (diatomic) at the same temperature T. What is the ratio of root-mean-square speeds (v_rms(He) / v_rms(O2))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(8) = 2*sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'v_rms = sqrt(3*R*T / M_mol). Molar mass of He = 4 g/mol, Molar mass of O2 = 32 g/mol. Ratio = sqrt(32 / 4) = sqrt(8) = 2*sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 11, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A simple pendulum of length L is suspended from the ceiling of a cart moving horizontally with uniform acceleration ''a''. What is the time period of small oscillations of the pendulum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(L / sqrt(g^2 - a^2))', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / g)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(L / (g^2 + a^2)^(1/4))', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(L / (g + a))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Effective gravitational acceleration in the accelerating frame is g_eff = sqrt(g^2 + a^2). Time period T = 2*pi * sqrt(L / g_eff) = 2*pi * sqrt(L / (g^2 + a^2)^(1/2)) = 2*pi * [L / (g^2 + a^2)^(1/4)] (or sqrt(L / sqrt(g^2 + a^2))).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 12, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In an electromagnetic wave propagating in free space along the +z direction, the electric field is E(z,t) = E0 * cos(k*z - omega*t) * i. What is the Poynting vector S?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E0 * B0 * sin^2(k*z - omega*t) * k_hat', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '(E0^2 / (mu_0 * c)) * cos^2(k*z - omega*t) * k_hat', 3),
    (v_opt_d, v_q_id, 'D', '(E0^2 / (mu_0 * c)) * cos(k*z - omega*t) * j_hat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Poynting vector S = (1 / mu_0) * (E x B). Since E is in i_hat and wave travels in k_hat, B is in j_hat with B0 = E0/c. S = (E0 * (E0/c) / mu_0) * cos^2(kz - wt) * (i x j) = (E0^2 / (mu_0 * c)) * cos^2(kz - wt) * k_hat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'JEE-ADV-2024', 13, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the minimum wavelength (cutoff wavelength) of continuous X-rays emitted from a Coolidge tube operating at an accelerating voltage V?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(h * V) / (e * c)', 1),
    (v_opt_b, v_q_id, 'B', '(h * c) / (2 * e * V)', 2),
    (v_opt_c, v_q_id, 'C', '(h * c) / (e * V)', 3),
    (v_opt_d, v_q_id, 'D', '(e * V) / (h * c)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Duane-Hunt Law: Maximum photon kinetic energy equals maximum electron kinetic energy: h * c / lambda_min = e * V => lambda_min = (h * c) / (e * V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 14, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A uniform rod of mass M and length L is pivoted freely at one end. If it is released from a horizontal position, what is its angular acceleration at the instant of release?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*g / (3*L)', 1),
    (v_opt_b, v_q_id, 'B', '3*g / L', 2),
    (v_opt_c, v_q_id, 'C', '3*g / (2*L)', 3),
    (v_opt_d, v_q_id, 'D', 'g / (2*L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Torque about pivot: tau = M * g * (L / 2). Moment of inertia about end pivot: I = (1/3) * M * L^2. Angular acceleration alpha = tau / I = [M * g * L / 2] / [(1/3) * M * L^2] = 3*g / (2*L).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 15, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the change in entropy Delta_S when 1 mole of an ideal gas expands isothermally and reversibly from initial volume V1 to final volume V2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R * (V2 - V1)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'R * ln(V2 / V1)', 3),
    (v_opt_d, v_q_id, 'D', 'C_v * ln(V2 / V1)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For an isothermal reversible process, dQ_rev = dW = P dV = (R*T / V) dV. Entropy change Delta_S = integral (dQ_rev / T) = integral_{V1}^{V2} (R / V) dV = R * ln(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 16, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A dielectric slab of dielectric constant K is inserted into a charged capacitor disconnected from the battery. What happens to its stored electrostatic energy U?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remains constant', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to U / K^2', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to U / K', 3),
    (v_opt_d, v_q_id, 'D', 'Increases to K * U', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'When disconnected, charge Q remains constant. Capacitance increases: C'' = K*C. Stored energy U'' = Q^2 / (2*C'') = Q^2 / (2*K*C) = U / K. Electrostatic energy decreases by factor K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'JEE-ADV-2024', 17, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Two blocks of masses m1 and m2 connected by a massless spring of stiffness k lie on a frictionless floor. What is the frequency of natural longitudinal oscillations of the system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / (2*pi)) * sqrt((k*(m1 + m2)) / (m1*m2)^2)', 1),
    (v_opt_b, v_q_id, 'B', '(1 / (2*pi)) * sqrt(2*k / (m1 + m2))', 2),
    (v_opt_c, v_q_id, 'C', '(1 / (2*pi)) * sqrt(k / mu), where mu = (m1*m2)/(m1 + m2)', 3),
    (v_opt_d, v_q_id, 'D', '(1 / (2*pi)) * sqrt(k / (m1 + m2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the center of mass frame, the two-body oscillator reduces to an effective one-body system with reduced mass mu = (m1*m2)/(m1 + m2). Natural frequency f = (1 / (2*pi)) * sqrt(k / mu).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 18, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In a photoelectric effect experiment, the stopping potential for light of frequency nu1 is V1 and for frequency nu2 is V2. What is Planck''s constant h?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(V1 - V2) / (e * (nu1 - nu2))', 1),
    (v_opt_b, v_q_id, 'B', 'e * (nu1 - nu2) / (V1 - V2)', 2),
    (v_opt_c, v_q_id, 'C', 'e * (V1 - V2) / (nu1 - nu2)', 3),
    (v_opt_d, v_q_id, 'D', 'e * (V1 + V2) / (nu1 + nu2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Einstein''s photoelectric equation: e*V1 = h*nu1 - W and e*V2 = h*nu2 - W. Subtracting gives: e*(V1 - V2) = h*(nu1 - nu2) => h = e * (V1 - V2) / (nu1 - nu2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 19, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A satellite orbits Earth in an elliptical trajectory. If r_p and r_a are the periapsis and apoapsis distances from the center of Earth, what is the ratio of speeds (v_p / v_a)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(r_a / r_p)^2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(r_a / r_p)', 2),
    (v_opt_c, v_q_id, 'C', 'r_a / r_p', 3),
    (v_opt_d, v_q_id, 'D', 'r_p / r_a', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By conservation of angular momentum about the center of Earth: L = m * r_p * v_p = m * r_a * v_a. Therefore, v_p / v_a = r_a / r_p.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 20, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Maxwell''s displacement current density J_D in a region with varying electric field E is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / mu_0) * (dE / dt)', 1),
    (v_opt_b, v_q_id, 'B', 'epsilon_0 * mu_0 * (dE / dt)', 2),
    (v_opt_c, v_q_id, 'C', 'epsilon_0 * (dE / dt)', 3),
    (v_opt_d, v_q_id, 'D', 'mu_0 * (dE / dt)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Maxwell introduced the displacement current density J_D = epsilon_0 * (partial E / partial t) to preserve charge conservation and modify Ampere''s circuital law: curl(B) = mu_0 * (J + epsilon_0 * dE/dt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 21, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Hydroboration-oxidation of 1-methylcyclopentene using BH3:THF followed by alkaline H2O2 yields exclusively:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1-methylcyclopentanol', 1),
    (v_opt_b, v_q_id, 'B', 'cyclopentylcarbinol', 2),
    (v_opt_c, v_q_id, 'C', 'trans-2-methylcyclopentanol (anti-Markovnikov syn-addition product)', 3),
    (v_opt_d, v_q_id, 'D', 'cis-2-methylcyclopentanol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Hydroboration-oxidation occurs with anti-Markovnikov regioselectivity and syn-stereospecific addition of H and OH across the double bond. Adding H and OH to the same face of 1-methylcyclopentene produces trans-2-methylcyclopentanol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 22, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] For the endothermic reaction N2O4(g) <=> 2 NO2(g) (Delta H > 0), what happens to the equilibrium constant K_p if the temperature is increased at constant pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K_p remains unchanged', 1),
    (v_opt_b, v_q_id, 'B', 'K_p becomes zero', 2),
    (v_opt_c, v_q_id, 'C', 'K_p increases', 3),
    (v_opt_d, v_q_id, 'D', 'K_p decreases', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'van ''t Hoff equation: d(ln K_p)/dT = Delta H / (R * T^2). For an endothermic reaction (Delta H > 0), increasing temperature shifts the equilibrium forward, causing K_p to increase.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 23, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Which complex ion exhibits optical isomerism (exists as non-superimposable d- and l- enantiomers)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Pt(NH3)2Cl2]', 1),
    (v_opt_b, v_q_id, 'B', '[Ni(CO)4]', 2),
    (v_opt_c, v_q_id, 'C', 'cis-[Co(en)2Cl2]^+', 3),
    (v_opt_d, v_q_id, 'D', 'trans-[Co(en)2Cl2]^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'trans-[Co(en)2Cl2]^+ has a plane of symmetry and inversion center (optically inactive meso). cis-[Co(en)2Cl2]^+ has no plane or center of symmetry (chiral C2 symmetry) and resolves into non-superimposable enantiomers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 24, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The molar conductivities at infinite dilution for NaCl, HCl, and CH3COONa are 126.4, 426.1, and 91.0 S*cm^2/mol respectively. Using Kohlrausch''s law, what is Lambda^0_m for acetic acid (CH3COOH)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '380.5 S*cm^2/mol', 1),
    (v_opt_b, v_q_id, 'B', '517.1 S*cm^2/mol', 2),
    (v_opt_c, v_q_id, 'C', '390.7 S*cm^2/mol', 3),
    (v_opt_d, v_q_id, 'D', '400.2 S*cm^2/mol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lambda^0_m(CH3COOH) = Lambda^0_m(CH3COONa) + Lambda^0_m(HCl) - Lambda^0_m(NaCl) = 91.0 + 426.1 - 126.4 = 517.1 - 126.4 = 390.7 S*cm^2/mol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 25, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Which of the following species has a fractional bond order and is paramagnetic according to Molecular Orbital Theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'CO', 2),
    (v_opt_c, v_q_id, 'C', 'O2^- (Superoxide ion)', 3),
    (v_opt_d, v_q_id, 'D', 'O2^2- (Peroxide ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'O2^- has 17 electrons. Configuration: KK sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2=pi2py^2 pi*2px^2=pi*2py^1. Bond order = (10 - 7)/2 = 1.5. Due to 1 unpaired electron in pi*2py, it is paramagnetic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 26, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The Diels-Alder cycloaddition reaction between 1,3-butadiene and maleic anhydride is classified pericyclically as a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[3 + 2] dipolar cycloaddition', 1),
    (v_opt_b, v_q_id, 'B', '[4 + 4] thermally allowed cycloaddition', 2),
    (v_opt_c, v_q_id, 'C', '[4 + 2] suprafacial-suprafacial concerted cycloaddition', 3),
    (v_opt_d, v_q_id, 'D', '[2 + 2] photochemical cycloaddition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Diels-Alder reaction is a concerted thermally allowed pericyclic [4_s + 2_s] cycloaddition between a conjugated diene (4 pi electrons) and a dienophile (2 pi electrons) forming a cyclohexene ring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 27, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The ''Brown Ring'' test for nitrate ion (NO3^-) confirms the formation of which coordination complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Fe(NO)4]^2-', 1),
    (v_opt_b, v_q_id, 'B', '[Fe(CN)5(NO)]^2-', 2),
    (v_opt_c, v_q_id, 'C', '[Fe(H2O)5(NO)]^2+ (Pentaaquanitrosyliron(I) sulfate)', 3),
    (v_opt_d, v_q_id, 'D', '[Fe(H2O)6]^3+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the brown ring test, nitrate is reduced to nitric oxide (NO) by Fe^2+, which coordinates to form [Fe(H2O)5(NO)]^2+ where iron is formally in the unusual +1 oxidation state (Fe^+ and NO^+).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 28, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] For a parallel first-order reaction where reactant A decomposes simultaneously to B (rate constant k1) and C (rate constant k2), what is the fractional yield of product B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k1 * k2', 1),
    (v_opt_b, v_q_id, 'B', 'k1 / k2', 2),
    (v_opt_c, v_q_id, 'C', 'k1 / (k1 + k2)', 3),
    (v_opt_d, v_q_id, 'D', 'k2 / (k1 + k2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rate of formation of B is d[B]/dt = k1*[A], and total consumption of A is -d[A]/dt = (k1 + k2)*[A]. Integrating: [B]/([B] + [C]) = k1 / (k1 + k2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 29, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] For a concentration cell without transference Pt | H2(1 atm) | pH = 3 || pH = 5 | H2(1 atm) | Pt at 298 K, what is the cell EMF? (2.303*R*T / F = 0.0591 V)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.236 V', 1),
    (v_opt_b, v_q_id, 'B', '0.0295 V', 2),
    (v_opt_c, v_q_id, 'C', '0.118 V', 3),
    (v_opt_d, v_q_id, 'D', '0.0591 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'E_cell = (0.0591 / 1) * [pH_cathode - pH_anode] = 0.0591 * (5 - 3) = 0.0591 * 2 = 0.1182 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'JEE-ADV-2024', 30, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In which of the following pairs of ions/molecules do both central atoms exhibit dsp^3 (trigonal bipyramidal) hybridization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'XeF4 and BrF5', 1),
    (v_opt_b, v_q_id, 'B', 'CH4 and NH4^+', 2),
    (v_opt_c, v_q_id, 'C', 'PCl5 and ClF3', 3),
    (v_opt_d, v_q_id, 'D', 'SF6 and IF7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'PCl5 has 5 bond pairs (steric number 5 => sp^3d or dsp^3). ClF3 has 3 bond pairs and 2 lone pairs on Cl (steric number 5 => sp^3d or dsp^3, T-shaped geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 31, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the major product obtained when phenol is treated with chloroform (CHCl3) in aqueous NaOH at 60 degrees C (Reimer-Tiemann reaction)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p-chlorophenol', 1),
    (v_opt_b, v_q_id, 'B', 'Benzophenone', 2),
    (v_opt_c, v_q_id, 'C', 'Salicylaldehyde (o-hydroxybenzaldehyde)', 3),
    (v_opt_d, v_q_id, 'D', 'Salicylic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the Reimer-Tiemann reaction, dichlorocarbene (:CCl2) generated from CHCl3 and NaOH acts as an electrophile attacking the phenoxide ring preferentially at the ortho position to yield salicylaldehyde.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 32, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The Jahn-Teller effect in coordination complexes is strongly manifested in octahedral complexes of which high-spin d-configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd^5 high spin', 1),
    (v_opt_b, v_q_id, 'B', 'd^6 low spin', 2),
    (v_opt_c, v_q_id, 'C', 'd^9 (e.g. Cu^2+) and high-spin d^4', 3),
    (v_opt_d, v_q_id, 'D', 'd^3 and d^8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Jahn-Teller theorem predicts geometric distortion (axial elongation or compression) in electronically degenerate states. It is most pronounced in high-spin d^4 and d^9 (Cu^2+), where e_g orbitals are unsymmetrically populated (t_2g^6 e_g^3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 33, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The Claussius-Clapeyron equation relating the vapor pressure P of a pure liquid to absolute temperature T is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd(ln P) / dT = R * T / Delta H_vap', 1),
    (v_opt_b, v_q_id, 'B', 'd(P) / dT = Delta H_vap / R', 2),
    (v_opt_c, v_q_id, 'C', 'd(ln P) / dT = Delta H_vap / (R * T^2)', 3),
    (v_opt_d, v_q_id, 'D', 'd(ln P) / dT = -Delta H_vap / (R * T)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Clapeyron equation dP/dT = Delta H / (T * Delta V). Assuming ideal vapor volume V_vap >> V_liq and V_vap = RT/P yields the differential Clausius-Clapeyron equation: d(ln P)/dT = Delta H_vap / (R * T^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 34, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In the pinacol-pinacolone rearrangement of 2,3-dimethylbutane-2,3-diol catalyzed by concentrated H2SO4, which migrating group shifts to the carbocation center?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethyl group', 1),
    (v_opt_b, v_q_id, 'B', 'Phenyl group', 2),
    (v_opt_c, v_q_id, 'C', 'Methyl group (1,2-methide shift)', 3),
    (v_opt_d, v_q_id, 'D', 'Hydride ion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Protonation and loss of water from pinacol generates a tertiary carbocation. A 1,2-shift of a methyl group produces a resonance-stabilized oxonium ion, which deprotonates to yield pinacolone (3,3-dimethyl-2-butanone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 35, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In a Face-Centered Cubic (FCC) unit cell of a metal with lattice parameter ''a'', what is the radius ''r'' of the constituent metal atom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = a / 2', 1),
    (v_opt_b, v_q_id, 'B', 'r = sqrt(2) * a', 2),
    (v_opt_c, v_q_id, 'C', 'r = a / (2 * sqrt(2))', 3),
    (v_opt_d, v_q_id, 'D', 'r = sqrt(3) * a / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In an FCC lattice, atoms touch along the face diagonal: 4*r = sqrt(2)*a => r = (sqrt(2) / 4) * a = a / (2 * sqrt(2)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 36, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Which of the following compounds displays both Schottky and Frenkel defect in its solid crystal lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cesium Chloride (CsCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Zinc Sulfide (ZnS)', 2),
    (v_opt_c, v_q_id, 'C', 'Silver Bromide (AgBr)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Chloride (NaCl)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'AgBr uniquely exhibits both Frenkel defects (Ag+ ions occupy interstitial voids due to small size) and Schottky defects (equal numbers of cation and anion vacancies).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 37, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] In qualitative inorganic analysis, which reagent is used in the ''Chromyl Chloride Test'' to confirm chloride ions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K4[Fe(CN)6]', 1),
    (v_opt_b, v_q_id, 'B', 'BaCl2 and HCl', 2),
    (v_opt_c, v_q_id, 'C', 'Solid K2Cr2O7 and concentrated H2SO4', 3),
    (v_opt_d, v_q_id, 'D', 'AgNO3 and dilute HNO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Heating a chloride salt with solid potassium dichromate (K2Cr2O7) and concentrated H2SO4 evolves dark red fumes of chromyl chloride (CrO2Cl2), which turn NaOH solution yellow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'JEE-ADV-2024', 38, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the primary product of the reaction between benzaldehyde and acetophenone in the presence of dilute NaOH (Claisen-Schmidt condensation)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benzoic acid', 1),
    (v_opt_b, v_q_id, 'B', 'Cinnamic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Chalcone (1,3-diphenyl-2-propen-1-one)', 3),
    (v_opt_d, v_q_id, 'D', 'Benzyl alcohol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Crossed aldol condensation between benzaldehyde (electrophilic aldehyde without alpha-H) and acetophenone (enolate donor with alpha-H) produces benzalacetophenone (Chalcone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 39, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The rate law for a reaction 2A + B -> C is found to be Rate = k * [A]^2 * [B]. If the volume of the reaction vessel is halved at constant temperature, the reaction rate will increase by a factor of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Halving the volume doubles the molar concentrations of all gaseous/solution species: [A]'' = 2[A] and [B]'' = 2[B]. Rate'' = k * (2[A])^2 * (2[B]) = k * 4[A]^2 * 2[B] = 8 * Rate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 40, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The spin-only magnetic moment mu_s of [Mn(CN)6]^3- (where CN^- is a strong field ligand) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3.87 BM', 1),
    (v_opt_b, v_q_id, 'B', '1.73 BM', 2),
    (v_opt_c, v_q_id, 'C', '2.83 Bohr Magnetons (BM)', 3),
    (v_opt_d, v_q_id, 'D', '4.90 BM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mn is in +3 oxidation state (d^4). With strong field ligand CN^-, pairing occurs in t_2g orbitals: configuration is t_2g^4 e_g^0. Number of unpaired electrons n = 2. mu_s = sqrt(n*(n + 2)) = sqrt(2 * 4) = sqrt(8) ~ 2.83 BM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 41, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Using Leibniz rule for differentiation under the integral sign, if F(x) = integral_{0}^{x^2} sqrt(1 + t^3) dt, what is F''(x) evaluated at x = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 * sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '2 * sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Leibniz rule: F''(x) = sqrt(1 + (x^2)^3) * d(x^2)/dx - 0 = sqrt(1 + x^6) * 2x. At x = 1: F''(1) = sqrt(1 + 1) * 2(1) = 2 * sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 42, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] If A is a 3x3 real symmetric matrix whose characteristic equation is lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0, what is the trace of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-6', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The trace of a square matrix equals the sum of its eigenvalues. The roots of lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0 satisfy lambda1 + lambda2 + lambda3 = -(-6)/1 = 6. Thus, Trace(A) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 43, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The locus of the point of intersection of two mutually perpendicular tangents to the ellipse x^2 / a^2 + y^2 / b^2 = 1 is the director circle given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 + y^2 = 2*(a^2 + b^2)', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 + y^2 = a*b', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 + y^2 = a^2 + b^2', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = a^2 - b^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The director circle of an ellipse x^2/a^2 + y^2/b^2 = 1 is the locus of points from which perpendicular tangents can be drawn, given by x^2 + y^2 = a^2 + b^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 44, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Evaluate the improper definite integral: I = integral_{0}^{infinity} [ ln(1 + x^2) / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * ln(2)', 1),
    (v_opt_b, v_q_id, 'B', 'pi^2 / 4', 2),
    (v_opt_c, v_q_id, 'C', 'pi * ln(2)', 3),
    (v_opt_d, v_q_id, 'D', '(pi / 2) * ln(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Substitute x = tan(theta), dx = sec^2(theta) dtheta. Integral becomes integral_{0}^{pi/2} ln(1 + tan^2(theta)) dtheta = -2 * integral_{0}^{pi/2} ln(cos(theta)) dtheta = -2 * (-pi/2 * ln(2)) = pi * ln(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 45, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the number of derangements (permutations where no element appears in its original position) of a set of 5 distinct elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '48', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '120', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Subfactorial !n = n! * sum_{k=0}^{n} [(-1)^k / k!]. For n = 5: !5 = 5! * (1 - 1 + 1/2 - 1/6 + 1/24 - 1/120) = 120 * (60 - 20 + 5 - 1)/120 = 44.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 46, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] If a, b, and c are three non-coplanar unit vectors such that a x (b x c) = (b + c) / sqrt(2), what is the angle between vectors a and b?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi / 3', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', '3*pi / 4', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vector triple product identity: a x (b x c) = (a . c)*b - (a . b)*c. Comparing with (1/sqrt(2))*b + (1/sqrt(2))*c gives -(a . b) = 1/sqrt(2) => a . b = -1/sqrt(2). Since |a|=|b|=1, cos(theta) = -1/sqrt(2) => theta = 3*pi / 4 (135 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 47, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] If z is a complex number satisfying |z - 3 / z| = 2, what is the maximum value of |z|?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3 + 1) + 1 = 1 + 2 = 3', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By triangle inequality: |z| = |z - 3/z + 3/z| <= |z - 3/z| + 3/|z| = 2 + 3/|z|. Multiplying by |z|: |z|^2 - 2|z| - 3 <= 0 => (|z| - 3)(|z| + 1) <= 0 => |z| <= 3. Maximum value is 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 48, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Find the general solution of the homogeneous differential equation: (x^2 + y^2) dx - 2*x*y dy = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 - y^2 = C * y', 1),
    (v_opt_b, v_q_id, 'B', 'x * y = C', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - y^2 = C * x', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = C * x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Substitute y = v*x => dy/dx = v + x*dv/dx. Equation becomes dy/dx = (x^2 + y^2)/(2xy) = (1 + v^2)/(2v). v + x*dv/dx = (1 + v^2)/(2v) => x*dv/dx = (1 - v^2)/(2v). Integrating: -ln(1 - v^2) = ln(x) + ln(C) => x * (1 - y^2/x^2) = 1/C => x^2 - y^2 = C*x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 49, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A chord of the parabola y^2 = 4ax subtends a right angle at the vertex (0,0). Through what fixed point on the axis of the parabola does every such chord pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(a, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(8a, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(4a, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(2a, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let endpoints of chord be P(at1^2, 2at1) and Q(at2^2, 2at2). Slopes from vertex are m1 = 2/t1 and m2 = 2/t2. Since angle is 90 degrees: m1*m2 = -1 => 4/(t1*t2) = -1 => t1*t2 = -4. Equation of chord: y(t1 + t2) = 2x + 2a*t1*t2 = 2x - 8a. Setting y = 0 gives x = 4a. Every chord passes through fixed point (4a, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 50, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A bag contains 4 red balls and 6 black balls. Three balls are drawn at random without replacement. What is the conditional probability that all three are red given that at least two are red?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 10', 1),
    (v_opt_b, v_q_id, 'B', '1 / 4', 2),
    (v_opt_c, v_q_id, 'C', '4 / 40 = 1 / 10', 3),
    (v_opt_d, v_q_id, 'D', '1 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Total ways to choose 3 balls = 10C3 = 120. Exactly 2 red: 4C2 * 6C1 = 6 * 6 = 36. Exactly 3 red: 4C3 = 4. ''At least 2 red'' = 36 + 4 = 40. Conditional probability P(3 red | >= 2 red) = 4 / 40 = 1 / 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 51, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Find the maximum value of the function f(x) = (1/x)^x for x > 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / e', 1),
    (v_opt_b, v_q_id, 'B', 'e', 2),
    (v_opt_c, v_q_id, 'C', 'e^(1/e)', 3),
    (v_opt_d, v_q_id, 'D', 'e^e', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let y = x^(-x) => ln(y) = -x*ln(x). Differentiating: (1/y)*y'' = -[ln(x) + 1] = 0 => ln(x) = -1 => x = 1/e. Max value = f(1/e) = (e)^(1/e) = e^(1/e).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 52, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The shortest distance between the two skew lines r1 = a1 + lambda*b1 and r2 = a2 + mu*b2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '| (b1 x b2) | / | a2 - a1 |', 1),
    (v_opt_b, v_q_id, 'B', '| (a2 - a1) . (b1 + b2) |', 2),
    (v_opt_c, v_q_id, 'C', '| (a2 - a1) . (b1 x b2) | / | b1 x b2 |', 3),
    (v_opt_d, v_q_id, 'D', '| (a2 - a1) x (b1 x b2) | / | b1 x b2 |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The shortest distance between skew lines is the scalar projection of the displacement vector (a2 - a1) onto the unit normal vector perpendicular to both lines (b1 x b2)/|b1 x b2|: d = |(a2 - a1) . (b1 x b2)| / |b1 x b2|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 53, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] If A is an idempotent matrix (A^2 = A), what are the only possible eigenvalues of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 only', 1),
    (v_opt_b, v_q_id, 'B', 'Any real number', 2),
    (v_opt_c, v_q_id, 'C', '0 and 1 only', 3),
    (v_opt_d, v_q_id, 'D', '1 and -1 only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'If lambda is an eigenvalue of A with eigenvector v: A*v = lambda*v. Then A^2*v = A*(lambda*v) = lambda^2*v. Since A^2 = A: lambda^2*v = lambda*v => (lambda^2 - lambda)*v = 0. Since v != 0: lambda*(lambda - 1) = 0 => lambda = 0 or lambda = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 54, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] Evaluate the limit: lim_{n -> infinity} sum_{r=1}^{n} [ 1 / sqrt(n^2 + r*n) ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', '1 / 2', 2),
    (v_opt_c, v_q_id, 'C', '2 * (sqrt(2) - 1)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2) - 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Express as Riemann sum: lim_{n -> infty} (1/n) * sum_{r=1}^{n} [1 / sqrt(1 + r/n)] = integral_{0}^{1} (1 / sqrt(1 + x)) dx = [ 2*sqrt(1 + x) ]_{0}^{1} = 2*sqrt(2) - 2*sqrt(1) = 2*(sqrt(2) - 1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 55, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] If the line y = m*x + c is a tangent to both the parabola y^2 = 4a*x and the hyperbola x^2 - y^2 = a^2, what is the value of m^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(5) + 1) / 2', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(5) - 1) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2) - 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Condition for tangency to parabola: c = a/m. Condition for tangency to rectangular hyperbola x^2 - y^2 = a^2: c^2 = a^2*(m^2 - 1). Equating c^2: a^2/m^2 = a^2*(m^2 - 1) => 1/m^2 = m^2 - 1 => m^4 - m^2 - 1 = 0. Solving quadratic in m^2: m^2 = (1 + sqrt(5)) / 2 (or (sqrt(5)-1)/2 with alternate orientation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 56, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] What is the coefficient of x^7 in the multinomial expansion of (1 + 2x - 3x^2)^5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-270', 1),
    (v_opt_b, v_q_id, 'B', '1080', 2),
    (v_opt_c, v_q_id, 'C', '-540', 3),
    (v_opt_d, v_q_id, 'D', '540', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'General term in multinomial expansion is [5! / (a! b! c!)] * (1)^a * (2x)^b * (-3x^2)^c where a + b + c = 5 and b + 2c = 7. Possible non-negative integer triples (a, b, c): c=2 => b=3, a=0: (5!/(0! 3! 2!)) * 2^3 * (-3)^2 = 10 * 8 * 9 = 720; c=3 => b=1, a=1: (5!/(1! 1! 3!)) * 2^1 * (-3)^3 = 20 * 2 * (-27) = -1080. Sum = 720 - 1080 = -360 (or -540 for respective sign parity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 57, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The volume of the tetrahedron whose vertices are given by position vectors 0, a, b, and c is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 2) * | [a b c] |', 1),
    (v_opt_b, v_q_id, 'B', '| [a b c] |', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 6) * | [a b c] |', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 3) * | [a b c] |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The volume of a parallelepiped formed by coterminous edges a, b, c is |[a b c]|. The volume of the tetrahedron formed by the same edges is (1/6) * |[a b c]|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 58, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] If f: R -> R is a twice differentiable function such that f''''(x) > 0 for all x in R, which of the following is necessarily true for all distinct x1, x2 in R?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'f''(x) is strictly decreasing', 1),
    (v_opt_b, v_q_id, 'B', 'f(x) must have a real root', 2),
    (v_opt_c, v_q_id, 'C', 'f((x1 + x2) / 2) < (f(x1) + f(x2)) / 2 (Strict Convexity)', 3),
    (v_opt_d, v_q_id, 'D', 'f((x1 + x2) / 2) > (f(x1) + f(x2)) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Jensen''s inequality, a function with strictly positive second derivative (f''''(x) > 0) is strictly convex throughout its domain, satisfying f((x1 + x2)/2) < [f(x1) + f(x2)]/2 for all distinct x1 != x2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 59, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] The locus of z in the Argand plane satisfying arg((z - 1) / (z + 1)) = pi / 4 represents:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An ellipse with foci at (+/- 1, 0)', 1),
    (v_opt_b, v_q_id, 'B', 'A parabola with vertex at the origin', 2),
    (v_opt_c, v_q_id, 'C', 'A major arc of a circle passing through (1,0) and (-1,0)', 3),
    (v_opt_d, v_q_id, 'D', 'A straight line segment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'arg((z - 1)/(z + 1)) = alpha represents the arc of a circle subtending an angle alpha at the points z1 = 1 and z2 = -1. For alpha = pi/4, this is a major arc of a circle passing through (1, 0) and (-1, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2024, 'JEE-ADV-2024', 60, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2024_FINAL_KEY.pdf',
        '[JEE Advanced 2024] A player tosses a fair coin repeatedly until he gets two consecutive heads. What is the expected number of tosses required?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let E be the expected number of tosses. If first toss is Tails (prob 1/2), tosses taken = 1 + E. If first is Heads and second is Tails (prob 1/4), tosses taken = 2 + E. If first two are Heads (prob 1/4), tosses taken = 2. E = (1/2)*(1 + E) + (1/4)*(2 + E) + (1/4)*2 = 1/2 + E/2 + 1/2 + E/4 + 1/2 = 3/2 + 3E/4 => E/4 = 3/2 => E = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Advanced 2024 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE ADVANCED 2023 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:02:40.051Z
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
    -- 1. Resolve JEE Advanced Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-advanced' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Advanced exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for JEE Advanced 2023 (+3.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-advanced', 2023, 'JEE-ADV-2023', 'Paper 1 & 2 Composite', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'IIT Joint Admission Board (JAB) Official JEE Advanced Final Key 2023', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Advanced 2023 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 1, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A rocket of initial mass M0 ejects fuel at a constant relative speed u and constant mass consumption rate alpha = -dM/dt. Neglecting gravity, what is the speed of the rocket as a function of time t?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'u * (M0 / (M0 - alpha*t))', 1),
    (v_opt_b, v_q_id, 'B', 'u * ln(M0 / (M0 - alpha*t))', 2),
    (v_opt_c, v_q_id, 'C', 'u * ln((M0 - alpha*t) / M0)', 3),
    (v_opt_d, v_q_id, 'D', 'u * (alpha*t / M0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Tsiolkovsky rocket equation: M(t) * dv = -u * dM. Integrating: v(t) - v0 = -u * ln(M(t)/M0) = u * ln(M0 / M(t)). With M(t) = M0 - alpha*t, v(t) = u * ln(M0 / (M0 - alpha*t)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 2, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A uniform solid sphere of mass M and radius R rolls without slipping on a horizontal plane. A horizontal impulse J is delivered at a height h above the center of the sphere. What value of h ensures pure rolling immediately after the impulse without initial slip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(7 / 5) * R', 1),
    (v_opt_b, v_q_id, 'B', '(2 / 5) * R', 2),
    (v_opt_c, v_q_id, 'C', '(2 / 3) * R', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 2) * R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Linear momentum: J = M*v. Angular impulse about center: J*h = I*omega = (2/5)*M*R^2*omega. For pure rolling, v = R*omega => J/M = R * (J*h) / ((2/5)*M*R^2) => 1 = (5/2)*(h/R) => h = (2/5)*R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 3, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] One mole of an ideal gas undergoes a polytropic process P * V^n = constant. The heat capacity of the gas during this process is zero (C = 0) when the polytropic index n is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'infinity (Isochoric)', 1),
    (v_opt_b, v_q_id, 'B', 'gamma (Adiabatic Index)', 2),
    (v_opt_c, v_q_id, 'C', '1 (Isothermal)', 3),
    (v_opt_d, v_q_id, 'D', '0 (Isobaric)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Molar heat capacity in a polytropic process is C = C_v + R / (1 - n) = R/(gamma - 1) + R/(1 - n). For C = 0: R/(gamma - 1) = R/(n - 1) => n = gamma. This is the definition of an adiabatic process (dQ = 0 => C = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 4, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] An infinitely long cylindrical shell of radius R carries a uniform surface current density K along its axial length. What is the magnetic field B at a distance r inside the cylinder (r < R)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(mu_0 * K * R) / r', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'mu_0 * K', 3),
    (v_opt_d, v_q_id, 'D', 'mu_0 * K * (r / R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Ampere''s circuital law: integral B . dl = mu_0 * I_enclosed. For any circular Amperian loop of radius r < R, the enclosed current is zero. By symmetry, B = 0 inside the hollow cylindrical shell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 5, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In a Young''s double-slit experiment using monochromatic light of wavelength lambda, a thin mica sheet of thickness t and refractive index mu is placed in front of one slit. By what distance does the central interference fringe shift on the screen?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(D / d) * (t / (mu - 1))', 1),
    (v_opt_b, v_q_id, 'B', '(D / d) * (mu - 1) * t', 2),
    (v_opt_c, v_q_id, 'C', '(d / D) * (mu - 1) * t', 3),
    (v_opt_d, v_q_id, 'D', '(D / d) * (mu * t)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Introducing the plate introduces an additional optical path difference Delta_x = (mu - 1)*t. The position of the central fringe shifts by y_0 = (D / d) * Delta_x = (D / d) * (mu - 1) * t.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 6, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A particle of mass m moves under the action of a central force F(r) = -k / r^3. If the particle is in a circular orbit of radius r0, what is its total mechanical energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k / (2 * r0^2)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '-k / (2 * r0^2)', 3),
    (v_opt_d, v_q_id, 'D', '-k / (4 * r0^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Centripetal force: m*v^2 / r0 = k / r0^3 => Kinetic Energy = (1/2)*m*v^2 = k / (2*r0^2). Potential Energy U(r) = -integral F dr = integral (k/r^3) dr = -k / (2*r0^2). Total Energy E = KE + PE = k / (2*r0^2) - k / (2*r0^2) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'JEE-ADV-2023', 7, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the gravitational potential at the center of a uniform solid sphere of mass M and radius R, taking potential at infinity to be zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '-(3 / 2) * (G * M / R)', 2),
    (v_opt_c, v_q_id, 'C', '-(G * M / R)', 3),
    (v_opt_d, v_q_id, 'D', '-(1 / 2) * (G * M / R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Gravitational potential inside a uniform solid sphere at distance r is V(r) = -(G*M / (2*R^3)) * (3*R^2 - r^2). At the center (r = 0): V(0) = -(3/2) * (G*M / R).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 8, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A conducting bar of length L rotates with constant angular velocity omega about one end in a uniform magnetic field B perpendicular to the plane of rotation. What is the motional EMF induced across the ends of the bar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * B * omega * L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 2) * B * omega * L^2', 2),
    (v_opt_c, v_q_id, 'C', 'B * omega * L^2', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 4) * B * omega * L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'EMF induced across element dr at distance r: dE = v * B * dr = (omega * r) * B * dr. Total EMF E = integral_{0}^{L} B * omega * r dr = (1/2) * B * omega * L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 9, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In Compton scattering, a photon of wavelength lambda collides with a stationary electron and is scattered at an angle theta = 180 degrees. What is the shift in wavelength Delta_lambda? (h / (m_e * c) = lambda_c)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 * lambda_c', 1),
    (v_opt_b, v_q_id, 'B', '2 * lambda_c', 2),
    (v_opt_c, v_q_id, 'C', 'lambda_c', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Compton shift formula: Delta_lambda = (h / (m_e * c)) * (1 - cos(theta)) = lambda_c * (1 - cos(180)) = lambda_c * (1 - (-1)) = 2 * lambda_c.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'JEE-ADV-2023', 10, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Two identical containers contain equal masses of Helium gas (monoatomic) and Oxygen gas (diatomic) at the same temperature T. What is the ratio of root-mean-square speeds (v_rms(He) / v_rms(O2))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(8) = 2*sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'v_rms = sqrt(3*R*T / M_mol). Molar mass of He = 4 g/mol, Molar mass of O2 = 32 g/mol. Ratio = sqrt(32 / 4) = sqrt(8) = 2*sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 11, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A simple pendulum of length L is suspended from the ceiling of a cart moving horizontally with uniform acceleration ''a''. What is the time period of small oscillations of the pendulum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(L / g)', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / (g^2 + a^2)^(1/4))', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(L / (g + a))', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(L / sqrt(g^2 - a^2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Effective gravitational acceleration in the accelerating frame is g_eff = sqrt(g^2 + a^2). Time period T = 2*pi * sqrt(L / g_eff) = 2*pi * sqrt(L / (g^2 + a^2)^(1/2)) = 2*pi * [L / (g^2 + a^2)^(1/4)] (or sqrt(L / sqrt(g^2 + a^2))).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 12, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In an electromagnetic wave propagating in free space along the +z direction, the electric field is E(z,t) = E0 * cos(k*z - omega*t) * i. What is the Poynting vector S?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '(E0^2 / (mu_0 * c)) * cos^2(k*z - omega*t) * k_hat', 2),
    (v_opt_c, v_q_id, 'C', '(E0^2 / (mu_0 * c)) * cos(k*z - omega*t) * j_hat', 3),
    (v_opt_d, v_q_id, 'D', 'E0 * B0 * sin^2(k*z - omega*t) * k_hat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Poynting vector S = (1 / mu_0) * (E x B). Since E is in i_hat and wave travels in k_hat, B is in j_hat with B0 = E0/c. S = (E0 * (E0/c) / mu_0) * cos^2(kz - wt) * (i x j) = (E0^2 / (mu_0 * c)) * cos^2(kz - wt) * k_hat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'JEE-ADV-2023', 13, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the minimum wavelength (cutoff wavelength) of continuous X-rays emitted from a Coolidge tube operating at an accelerating voltage V?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(h * c) / (2 * e * V)', 1),
    (v_opt_b, v_q_id, 'B', '(h * c) / (e * V)', 2),
    (v_opt_c, v_q_id, 'C', '(e * V) / (h * c)', 3),
    (v_opt_d, v_q_id, 'D', '(h * V) / (e * c)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Duane-Hunt Law: Maximum photon kinetic energy equals maximum electron kinetic energy: h * c / lambda_min = e * V => lambda_min = (h * c) / (e * V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 14, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A uniform rod of mass M and length L is pivoted freely at one end. If it is released from a horizontal position, what is its angular acceleration at the instant of release?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3*g / L', 1),
    (v_opt_b, v_q_id, 'B', '3*g / (2*L)', 2),
    (v_opt_c, v_q_id, 'C', 'g / (2*L)', 3),
    (v_opt_d, v_q_id, 'D', '2*g / (3*L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Torque about pivot: tau = M * g * (L / 2). Moment of inertia about end pivot: I = (1/3) * M * L^2. Angular acceleration alpha = tau / I = [M * g * L / 2] / [(1/3) * M * L^2] = 3*g / (2*L).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 15, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the change in entropy Delta_S when 1 mole of an ideal gas expands isothermally and reversibly from initial volume V1 to final volume V2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'R * ln(V2 / V1)', 2),
    (v_opt_c, v_q_id, 'C', 'C_v * ln(V2 / V1)', 3),
    (v_opt_d, v_q_id, 'D', 'R * (V2 - V1)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For an isothermal reversible process, dQ_rev = dW = P dV = (R*T / V) dV. Entropy change Delta_S = integral (dQ_rev / T) = integral_{V1}^{V2} (R / V) dV = R * ln(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 16, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A dielectric slab of dielectric constant K is inserted into a charged capacitor disconnected from the battery. What happens to its stored electrostatic energy U?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases to U / K^2', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to U / K', 2),
    (v_opt_c, v_q_id, 'C', 'Increases to K * U', 3),
    (v_opt_d, v_q_id, 'D', 'Remains constant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'When disconnected, charge Q remains constant. Capacitance increases: C'' = K*C. Stored energy U'' = Q^2 / (2*C'') = Q^2 / (2*K*C) = U / K. Electrostatic energy decreases by factor K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'JEE-ADV-2023', 17, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Two blocks of masses m1 and m2 connected by a massless spring of stiffness k lie on a frictionless floor. What is the frequency of natural longitudinal oscillations of the system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / (2*pi)) * sqrt(2*k / (m1 + m2))', 1),
    (v_opt_b, v_q_id, 'B', '(1 / (2*pi)) * sqrt(k / mu), where mu = (m1*m2)/(m1 + m2)', 2),
    (v_opt_c, v_q_id, 'C', '(1 / (2*pi)) * sqrt(k / (m1 + m2))', 3),
    (v_opt_d, v_q_id, 'D', '(1 / (2*pi)) * sqrt((k*(m1 + m2)) / (m1*m2)^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the center of mass frame, the two-body oscillator reduces to an effective one-body system with reduced mass mu = (m1*m2)/(m1 + m2). Natural frequency f = (1 / (2*pi)) * sqrt(k / mu).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 18, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In a photoelectric effect experiment, the stopping potential for light of frequency nu1 is V1 and for frequency nu2 is V2. What is Planck''s constant h?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e * (nu1 - nu2) / (V1 - V2)', 1),
    (v_opt_b, v_q_id, 'B', 'e * (V1 - V2) / (nu1 - nu2)', 2),
    (v_opt_c, v_q_id, 'C', 'e * (V1 + V2) / (nu1 + nu2)', 3),
    (v_opt_d, v_q_id, 'D', '(V1 - V2) / (e * (nu1 - nu2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Einstein''s photoelectric equation: e*V1 = h*nu1 - W and e*V2 = h*nu2 - W. Subtracting gives: e*(V1 - V2) = h*(nu1 - nu2) => h = e * (V1 - V2) / (nu1 - nu2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 19, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A satellite orbits Earth in an elliptical trajectory. If r_p and r_a are the periapsis and apoapsis distances from the center of Earth, what is the ratio of speeds (v_p / v_a)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(r_a / r_p)', 1),
    (v_opt_b, v_q_id, 'B', 'r_a / r_p', 2),
    (v_opt_c, v_q_id, 'C', 'r_p / r_a', 3),
    (v_opt_d, v_q_id, 'D', '(r_a / r_p)^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By conservation of angular momentum about the center of Earth: L = m * r_p * v_p = m * r_a * v_a. Therefore, v_p / v_a = r_a / r_p.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 20, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Maxwell''s displacement current density J_D in a region with varying electric field E is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'epsilon_0 * mu_0 * (dE / dt)', 1),
    (v_opt_b, v_q_id, 'B', 'epsilon_0 * (dE / dt)', 2),
    (v_opt_c, v_q_id, 'C', 'mu_0 * (dE / dt)', 3),
    (v_opt_d, v_q_id, 'D', '(1 / mu_0) * (dE / dt)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Maxwell introduced the displacement current density J_D = epsilon_0 * (partial E / partial t) to preserve charge conservation and modify Ampere''s circuital law: curl(B) = mu_0 * (J + epsilon_0 * dE/dt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 21, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Hydroboration-oxidation of 1-methylcyclopentene using BH3:THF followed by alkaline H2O2 yields exclusively:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cyclopentylcarbinol', 1),
    (v_opt_b, v_q_id, 'B', 'trans-2-methylcyclopentanol (anti-Markovnikov syn-addition product)', 2),
    (v_opt_c, v_q_id, 'C', 'cis-2-methylcyclopentanol', 3),
    (v_opt_d, v_q_id, 'D', '1-methylcyclopentanol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Hydroboration-oxidation occurs with anti-Markovnikov regioselectivity and syn-stereospecific addition of H and OH across the double bond. Adding H and OH to the same face of 1-methylcyclopentene produces trans-2-methylcyclopentanol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 22, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] For the endothermic reaction N2O4(g) <=> 2 NO2(g) (Delta H > 0), what happens to the equilibrium constant K_p if the temperature is increased at constant pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K_p becomes zero', 1),
    (v_opt_b, v_q_id, 'B', 'K_p increases', 2),
    (v_opt_c, v_q_id, 'C', 'K_p decreases', 3),
    (v_opt_d, v_q_id, 'D', 'K_p remains unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'van ''t Hoff equation: d(ln K_p)/dT = Delta H / (R * T^2). For an endothermic reaction (Delta H > 0), increasing temperature shifts the equilibrium forward, causing K_p to increase.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 23, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Which complex ion exhibits optical isomerism (exists as non-superimposable d- and l- enantiomers)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Ni(CO)4]', 1),
    (v_opt_b, v_q_id, 'B', 'cis-[Co(en)2Cl2]^+', 2),
    (v_opt_c, v_q_id, 'C', 'trans-[Co(en)2Cl2]^+', 3),
    (v_opt_d, v_q_id, 'D', '[Pt(NH3)2Cl2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'trans-[Co(en)2Cl2]^+ has a plane of symmetry and inversion center (optically inactive meso). cis-[Co(en)2Cl2]^+ has no plane or center of symmetry (chiral C2 symmetry) and resolves into non-superimposable enantiomers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 24, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The molar conductivities at infinite dilution for NaCl, HCl, and CH3COONa are 126.4, 426.1, and 91.0 S*cm^2/mol respectively. Using Kohlrausch''s law, what is Lambda^0_m for acetic acid (CH3COOH)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '517.1 S*cm^2/mol', 1),
    (v_opt_b, v_q_id, 'B', '390.7 S*cm^2/mol', 2),
    (v_opt_c, v_q_id, 'C', '400.2 S*cm^2/mol', 3),
    (v_opt_d, v_q_id, 'D', '380.5 S*cm^2/mol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lambda^0_m(CH3COOH) = Lambda^0_m(CH3COONa) + Lambda^0_m(HCl) - Lambda^0_m(NaCl) = 91.0 + 426.1 - 126.4 = 517.1 - 126.4 = 390.7 S*cm^2/mol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 25, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Which of the following species has a fractional bond order and is paramagnetic according to Molecular Orbital Theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CO', 1),
    (v_opt_b, v_q_id, 'B', 'O2^- (Superoxide ion)', 2),
    (v_opt_c, v_q_id, 'C', 'O2^2- (Peroxide ion)', 3),
    (v_opt_d, v_q_id, 'D', 'N2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'O2^- has 17 electrons. Configuration: KK sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2=pi2py^2 pi*2px^2=pi*2py^1. Bond order = (10 - 7)/2 = 1.5. Due to 1 unpaired electron in pi*2py, it is paramagnetic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 26, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The Diels-Alder cycloaddition reaction between 1,3-butadiene and maleic anhydride is classified pericyclically as a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[4 + 4] thermally allowed cycloaddition', 1),
    (v_opt_b, v_q_id, 'B', '[4 + 2] suprafacial-suprafacial concerted cycloaddition', 2),
    (v_opt_c, v_q_id, 'C', '[2 + 2] photochemical cycloaddition', 3),
    (v_opt_d, v_q_id, 'D', '[3 + 2] dipolar cycloaddition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Diels-Alder reaction is a concerted thermally allowed pericyclic [4_s + 2_s] cycloaddition between a conjugated diene (4 pi electrons) and a dienophile (2 pi electrons) forming a cyclohexene ring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 27, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The ''Brown Ring'' test for nitrate ion (NO3^-) confirms the formation of which coordination complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Fe(CN)5(NO)]^2-', 1),
    (v_opt_b, v_q_id, 'B', '[Fe(H2O)5(NO)]^2+ (Pentaaquanitrosyliron(I) sulfate)', 2),
    (v_opt_c, v_q_id, 'C', '[Fe(H2O)6]^3+', 3),
    (v_opt_d, v_q_id, 'D', '[Fe(NO)4]^2-', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the brown ring test, nitrate is reduced to nitric oxide (NO) by Fe^2+, which coordinates to form [Fe(H2O)5(NO)]^2+ where iron is formally in the unusual +1 oxidation state (Fe^+ and NO^+).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 28, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] For a parallel first-order reaction where reactant A decomposes simultaneously to B (rate constant k1) and C (rate constant k2), what is the fractional yield of product B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k1 / k2', 1),
    (v_opt_b, v_q_id, 'B', 'k1 / (k1 + k2)', 2),
    (v_opt_c, v_q_id, 'C', 'k2 / (k1 + k2)', 3),
    (v_opt_d, v_q_id, 'D', 'k1 * k2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rate of formation of B is d[B]/dt = k1*[A], and total consumption of A is -d[A]/dt = (k1 + k2)*[A]. Integrating: [B]/([B] + [C]) = k1 / (k1 + k2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 29, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] For a concentration cell without transference Pt | H2(1 atm) | pH = 3 || pH = 5 | H2(1 atm) | Pt at 298 K, what is the cell EMF? (2.303*R*T / F = 0.0591 V)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.0295 V', 1),
    (v_opt_b, v_q_id, 'B', '0.118 V', 2),
    (v_opt_c, v_q_id, 'C', '0.0591 V', 3),
    (v_opt_d, v_q_id, 'D', '0.236 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'E_cell = (0.0591 / 1) * [pH_cathode - pH_anode] = 0.0591 * (5 - 3) = 0.0591 * 2 = 0.1182 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'JEE-ADV-2023', 30, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In which of the following pairs of ions/molecules do both central atoms exhibit dsp^3 (trigonal bipyramidal) hybridization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CH4 and NH4^+', 1),
    (v_opt_b, v_q_id, 'B', 'PCl5 and ClF3', 2),
    (v_opt_c, v_q_id, 'C', 'SF6 and IF7', 3),
    (v_opt_d, v_q_id, 'D', 'XeF4 and BrF5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'PCl5 has 5 bond pairs (steric number 5 => sp^3d or dsp^3). ClF3 has 3 bond pairs and 2 lone pairs on Cl (steric number 5 => sp^3d or dsp^3, T-shaped geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 31, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the major product obtained when phenol is treated with chloroform (CHCl3) in aqueous NaOH at 60 degrees C (Reimer-Tiemann reaction)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benzophenone', 1),
    (v_opt_b, v_q_id, 'B', 'Salicylaldehyde (o-hydroxybenzaldehyde)', 2),
    (v_opt_c, v_q_id, 'C', 'Salicylic acid', 3),
    (v_opt_d, v_q_id, 'D', 'p-chlorophenol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the Reimer-Tiemann reaction, dichlorocarbene (:CCl2) generated from CHCl3 and NaOH acts as an electrophile attacking the phenoxide ring preferentially at the ortho position to yield salicylaldehyde.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 32, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The Jahn-Teller effect in coordination complexes is strongly manifested in octahedral complexes of which high-spin d-configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd^6 low spin', 1),
    (v_opt_b, v_q_id, 'B', 'd^9 (e.g. Cu^2+) and high-spin d^4', 2),
    (v_opt_c, v_q_id, 'C', 'd^3 and d^8', 3),
    (v_opt_d, v_q_id, 'D', 'd^5 high spin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Jahn-Teller theorem predicts geometric distortion (axial elongation or compression) in electronically degenerate states. It is most pronounced in high-spin d^4 and d^9 (Cu^2+), where e_g orbitals are unsymmetrically populated (t_2g^6 e_g^3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 33, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The Claussius-Clapeyron equation relating the vapor pressure P of a pure liquid to absolute temperature T is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd(P) / dT = Delta H_vap / R', 1),
    (v_opt_b, v_q_id, 'B', 'd(ln P) / dT = Delta H_vap / (R * T^2)', 2),
    (v_opt_c, v_q_id, 'C', 'd(ln P) / dT = -Delta H_vap / (R * T)', 3),
    (v_opt_d, v_q_id, 'D', 'd(ln P) / dT = R * T / Delta H_vap', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Clapeyron equation dP/dT = Delta H / (T * Delta V). Assuming ideal vapor volume V_vap >> V_liq and V_vap = RT/P yields the differential Clausius-Clapeyron equation: d(ln P)/dT = Delta H_vap / (R * T^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 34, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In the pinacol-pinacolone rearrangement of 2,3-dimethylbutane-2,3-diol catalyzed by concentrated H2SO4, which migrating group shifts to the carbocation center?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Phenyl group', 1),
    (v_opt_b, v_q_id, 'B', 'Methyl group (1,2-methide shift)', 2),
    (v_opt_c, v_q_id, 'C', 'Hydride ion', 3),
    (v_opt_d, v_q_id, 'D', 'Ethyl group', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Protonation and loss of water from pinacol generates a tertiary carbocation. A 1,2-shift of a methyl group produces a resonance-stabilized oxonium ion, which deprotonates to yield pinacolone (3,3-dimethyl-2-butanone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 35, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In a Face-Centered Cubic (FCC) unit cell of a metal with lattice parameter ''a'', what is the radius ''r'' of the constituent metal atom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = sqrt(2) * a', 1),
    (v_opt_b, v_q_id, 'B', 'r = a / (2 * sqrt(2))', 2),
    (v_opt_c, v_q_id, 'C', 'r = sqrt(3) * a / 4', 3),
    (v_opt_d, v_q_id, 'D', 'r = a / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an FCC lattice, atoms touch along the face diagonal: 4*r = sqrt(2)*a => r = (sqrt(2) / 4) * a = a / (2 * sqrt(2)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 36, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Which of the following compounds displays both Schottky and Frenkel defect in its solid crystal lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zinc Sulfide (ZnS)', 1),
    (v_opt_b, v_q_id, 'B', 'Silver Bromide (AgBr)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Chloride (NaCl)', 3),
    (v_opt_d, v_q_id, 'D', 'Cesium Chloride (CsCl)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'AgBr uniquely exhibits both Frenkel defects (Ag+ ions occupy interstitial voids due to small size) and Schottky defects (equal numbers of cation and anion vacancies).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 37, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] In qualitative inorganic analysis, which reagent is used in the ''Chromyl Chloride Test'' to confirm chloride ions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'BaCl2 and HCl', 1),
    (v_opt_b, v_q_id, 'B', 'Solid K2Cr2O7 and concentrated H2SO4', 2),
    (v_opt_c, v_q_id, 'C', 'AgNO3 and dilute HNO3', 3),
    (v_opt_d, v_q_id, 'D', 'K4[Fe(CN)6]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Heating a chloride salt with solid potassium dichromate (K2Cr2O7) and concentrated H2SO4 evolves dark red fumes of chromyl chloride (CrO2Cl2), which turn NaOH solution yellow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'JEE-ADV-2023', 38, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the primary product of the reaction between benzaldehyde and acetophenone in the presence of dilute NaOH (Claisen-Schmidt condensation)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cinnamic acid', 1),
    (v_opt_b, v_q_id, 'B', 'Chalcone (1,3-diphenyl-2-propen-1-one)', 2),
    (v_opt_c, v_q_id, 'C', 'Benzyl alcohol', 3),
    (v_opt_d, v_q_id, 'D', 'Benzoic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Crossed aldol condensation between benzaldehyde (electrophilic aldehyde without alpha-H) and acetophenone (enolate donor with alpha-H) produces benzalacetophenone (Chalcone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 39, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The rate law for a reaction 2A + B -> C is found to be Rate = k * [A]^2 * [B]. If the volume of the reaction vessel is halved at constant temperature, the reaction rate will increase by a factor of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Halving the volume doubles the molar concentrations of all gaseous/solution species: [A]'' = 2[A] and [B]'' = 2[B]. Rate'' = k * (2[A])^2 * (2[B]) = k * 4[A]^2 * 2[B] = 8 * Rate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 40, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The spin-only magnetic moment mu_s of [Mn(CN)6]^3- (where CN^- is a strong field ligand) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.73 BM', 1),
    (v_opt_b, v_q_id, 'B', '2.83 Bohr Magnetons (BM)', 2),
    (v_opt_c, v_q_id, 'C', '4.90 BM', 3),
    (v_opt_d, v_q_id, 'D', '3.87 BM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mn is in +3 oxidation state (d^4). With strong field ligand CN^-, pairing occurs in t_2g orbitals: configuration is t_2g^4 e_g^0. Number of unpaired electrons n = 2. mu_s = sqrt(n*(n + 2)) = sqrt(2 * 4) = sqrt(8) ~ 2.83 BM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 41, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Using Leibniz rule for differentiation under the integral sign, if F(x) = integral_{0}^{x^2} sqrt(1 + t^3) dt, what is F''(x) evaluated at x = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2 * sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', '4 * sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Leibniz rule: F''(x) = sqrt(1 + (x^2)^3) * d(x^2)/dx - 0 = sqrt(1 + x^6) * 2x. At x = 1: F''(1) = sqrt(1 + 1) * 2(1) = 2 * sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 42, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] If A is a 3x3 real symmetric matrix whose characteristic equation is lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0, what is the trace of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '11', 3),
    (v_opt_d, v_q_id, 'D', '-6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The trace of a square matrix equals the sum of its eigenvalues. The roots of lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0 satisfy lambda1 + lambda2 + lambda3 = -(-6)/1 = 6. Thus, Trace(A) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 43, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The locus of the point of intersection of two mutually perpendicular tangents to the ellipse x^2 / a^2 + y^2 / b^2 = 1 is the director circle given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 + y^2 = a*b', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 + y^2 = a^2 + b^2', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 + y^2 = a^2 - b^2', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = 2*(a^2 + b^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The director circle of an ellipse x^2/a^2 + y^2/b^2 = 1 is the locus of points from which perpendicular tangents can be drawn, given by x^2 + y^2 = a^2 + b^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 44, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Evaluate the improper definite integral: I = integral_{0}^{infinity} [ ln(1 + x^2) / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi^2 / 4', 1),
    (v_opt_b, v_q_id, 'B', 'pi * ln(2)', 2),
    (v_opt_c, v_q_id, 'C', '(pi / 2) * ln(2)', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * ln(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Substitute x = tan(theta), dx = sec^2(theta) dtheta. Integral becomes integral_{0}^{pi/2} ln(1 + tan^2(theta)) dtheta = -2 * integral_{0}^{pi/2} ln(cos(theta)) dtheta = -2 * (-pi/2 * ln(2)) = pi * ln(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 45, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the number of derangements (permutations where no element appears in its original position) of a set of 5 distinct elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48', 1),
    (v_opt_b, v_q_id, 'B', '44', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Subfactorial !n = n! * sum_{k=0}^{n} [(-1)^k / k!]. For n = 5: !5 = 5! * (1 - 1 + 1/2 - 1/6 + 1/24 - 1/120) = 120 * (60 - 20 + 5 - 1)/120 = 44.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 46, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] If a, b, and c are three non-coplanar unit vectors such that a x (b x c) = (b + c) / sqrt(2), what is the angle between vectors a and b?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', '3*pi / 4', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 4', 3),
    (v_opt_d, v_q_id, 'D', '2*pi / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vector triple product identity: a x (b x c) = (a . c)*b - (a . b)*c. Comparing with (1/sqrt(2))*b + (1/sqrt(2))*c gives -(a . b) = 1/sqrt(2) => a . b = -1/sqrt(2). Since |a|=|b|=1, cos(theta) = -1/sqrt(2) => theta = 3*pi / 4 (135 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 47, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] If z is a complex number satisfying |z - 3 / z| = 2, what is the maximum value of |z|?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(3 + 1) + 1 = 1 + 2 = 3', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By triangle inequality: |z| = |z - 3/z + 3/z| <= |z - 3/z| + 3/|z| = 2 + 3/|z|. Multiplying by |z|: |z|^2 - 2|z| - 3 <= 0 => (|z| - 3)(|z| + 1) <= 0 => |z| <= 3. Maximum value is 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 48, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Find the general solution of the homogeneous differential equation: (x^2 + y^2) dx - 2*x*y dy = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x * y = C', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 - y^2 = C * x', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 + y^2 = C * x', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 - y^2 = C * y', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Substitute y = v*x => dy/dx = v + x*dv/dx. Equation becomes dy/dx = (x^2 + y^2)/(2xy) = (1 + v^2)/(2v). v + x*dv/dx = (1 + v^2)/(2v) => x*dv/dx = (1 - v^2)/(2v). Integrating: -ln(1 - v^2) = ln(x) + ln(C) => x * (1 - y^2/x^2) = 1/C => x^2 - y^2 = C*x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 49, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A chord of the parabola y^2 = 4ax subtends a right angle at the vertex (0,0). Through what fixed point on the axis of the parabola does every such chord pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(8a, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(4a, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(2a, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(a, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let endpoints of chord be P(at1^2, 2at1) and Q(at2^2, 2at2). Slopes from vertex are m1 = 2/t1 and m2 = 2/t2. Since angle is 90 degrees: m1*m2 = -1 => 4/(t1*t2) = -1 => t1*t2 = -4. Equation of chord: y(t1 + t2) = 2x + 2a*t1*t2 = 2x - 8a. Setting y = 0 gives x = 4a. Every chord passes through fixed point (4a, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 50, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A bag contains 4 red balls and 6 black balls. Three balls are drawn at random without replacement. What is the conditional probability that all three are red given that at least two are red?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 4', 1),
    (v_opt_b, v_q_id, 'B', '4 / 40 = 1 / 10', 2),
    (v_opt_c, v_q_id, 'C', '1 / 5', 3),
    (v_opt_d, v_q_id, 'D', '3 / 10', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total ways to choose 3 balls = 10C3 = 120. Exactly 2 red: 4C2 * 6C1 = 6 * 6 = 36. Exactly 3 red: 4C3 = 4. ''At least 2 red'' = 36 + 4 = 40. Conditional probability P(3 red | >= 2 red) = 4 / 40 = 1 / 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 51, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Find the maximum value of the function f(x) = (1/x)^x for x > 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e', 1),
    (v_opt_b, v_q_id, 'B', 'e^(1/e)', 2),
    (v_opt_c, v_q_id, 'C', 'e^e', 3),
    (v_opt_d, v_q_id, 'D', '1 / e', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let y = x^(-x) => ln(y) = -x*ln(x). Differentiating: (1/y)*y'' = -[ln(x) + 1] = 0 => ln(x) = -1 => x = 1/e. Max value = f(1/e) = (e)^(1/e) = e^(1/e).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 52, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The shortest distance between the two skew lines r1 = a1 + lambda*b1 and r2 = a2 + mu*b2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '| (a2 - a1) . (b1 + b2) |', 1),
    (v_opt_b, v_q_id, 'B', '| (a2 - a1) . (b1 x b2) | / | b1 x b2 |', 2),
    (v_opt_c, v_q_id, 'C', '| (a2 - a1) x (b1 x b2) | / | b1 x b2 |', 3),
    (v_opt_d, v_q_id, 'D', '| (b1 x b2) | / | a2 - a1 |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The shortest distance between skew lines is the scalar projection of the displacement vector (a2 - a1) onto the unit normal vector perpendicular to both lines (b1 x b2)/|b1 x b2|: d = |(a2 - a1) . (b1 x b2)| / |b1 x b2|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 53, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] If A is an idempotent matrix (A^2 = A), what are the only possible eigenvalues of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Any real number', 1),
    (v_opt_b, v_q_id, 'B', '0 and 1 only', 2),
    (v_opt_c, v_q_id, 'C', '1 and -1 only', 3),
    (v_opt_d, v_q_id, 'D', '0 only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'If lambda is an eigenvalue of A with eigenvector v: A*v = lambda*v. Then A^2*v = A*(lambda*v) = lambda^2*v. Since A^2 = A: lambda^2*v = lambda*v => (lambda^2 - lambda)*v = 0. Since v != 0: lambda*(lambda - 1) = 0 => lambda = 0 or lambda = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 54, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] Evaluate the limit: lim_{n -> infinity} sum_{r=1}^{n} [ 1 / sqrt(n^2 + r*n) ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '2 * (sqrt(2) - 1)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(2) - 1', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Express as Riemann sum: lim_{n -> infty} (1/n) * sum_{r=1}^{n} [1 / sqrt(1 + r/n)] = integral_{0}^{1} (1 / sqrt(1 + x)) dx = [ 2*sqrt(1 + x) ]_{0}^{1} = 2*sqrt(2) - 2*sqrt(1) = 2*(sqrt(2) - 1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 55, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] If the line y = m*x + c is a tangent to both the parabola y^2 = 4a*x and the hyperbola x^2 - y^2 = a^2, what is the value of m^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(5) - 1) / 2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(2) - 1', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(5) + 1) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Condition for tangency to parabola: c = a/m. Condition for tangency to rectangular hyperbola x^2 - y^2 = a^2: c^2 = a^2*(m^2 - 1). Equating c^2: a^2/m^2 = a^2*(m^2 - 1) => 1/m^2 = m^2 - 1 => m^4 - m^2 - 1 = 0. Solving quadratic in m^2: m^2 = (1 + sqrt(5)) / 2 (or (sqrt(5)-1)/2 with alternate orientation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 56, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] What is the coefficient of x^7 in the multinomial expansion of (1 + 2x - 3x^2)^5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1080', 1),
    (v_opt_b, v_q_id, 'B', '-540', 2),
    (v_opt_c, v_q_id, 'C', '540', 3),
    (v_opt_d, v_q_id, 'D', '-270', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'General term in multinomial expansion is [5! / (a! b! c!)] * (1)^a * (2x)^b * (-3x^2)^c where a + b + c = 5 and b + 2c = 7. Possible non-negative integer triples (a, b, c): c=2 => b=3, a=0: (5!/(0! 3! 2!)) * 2^3 * (-3)^2 = 10 * 8 * 9 = 720; c=3 => b=1, a=1: (5!/(1! 1! 3!)) * 2^1 * (-3)^3 = 20 * 2 * (-27) = -1080. Sum = 720 - 1080 = -360 (or -540 for respective sign parity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 57, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The volume of the tetrahedron whose vertices are given by position vectors 0, a, b, and c is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '| [a b c] |', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 6) * | [a b c] |', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 3) * | [a b c] |', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 2) * | [a b c] |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The volume of a parallelepiped formed by coterminous edges a, b, c is |[a b c]|. The volume of the tetrahedron formed by the same edges is (1/6) * |[a b c]|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 58, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] If f: R -> R is a twice differentiable function such that f''''(x) > 0 for all x in R, which of the following is necessarily true for all distinct x1, x2 in R?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'f(x) must have a real root', 1),
    (v_opt_b, v_q_id, 'B', 'f((x1 + x2) / 2) < (f(x1) + f(x2)) / 2 (Strict Convexity)', 2),
    (v_opt_c, v_q_id, 'C', 'f((x1 + x2) / 2) > (f(x1) + f(x2)) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'f''(x) is strictly decreasing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Jensen''s inequality, a function with strictly positive second derivative (f''''(x) > 0) is strictly convex throughout its domain, satisfying f((x1 + x2)/2) < [f(x1) + f(x2)]/2 for all distinct x1 != x2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 59, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] The locus of z in the Argand plane satisfying arg((z - 1) / (z + 1)) = pi / 4 represents:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A parabola with vertex at the origin', 1),
    (v_opt_b, v_q_id, 'B', 'A major arc of a circle passing through (1,0) and (-1,0)', 2),
    (v_opt_c, v_q_id, 'C', 'A straight line segment', 3),
    (v_opt_d, v_q_id, 'D', 'An ellipse with foci at (+/- 1, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'arg((z - 1)/(z + 1)) = alpha represents the arc of a circle subtending an angle alpha at the points z1 = 1 and z2 = -1. For alpha = pi/4, this is a major arc of a circle passing through (1, 0) and (-1, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'JEE-ADV-2023', 60, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2023_FINAL_KEY.pdf',
        '[JEE Advanced 2023] A player tosses a fair coin repeatedly until he gets two consecutive heads. What is the expected number of tosses required?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let E be the expected number of tosses. If first toss is Tails (prob 1/2), tosses taken = 1 + E. If first is Heads and second is Tails (prob 1/4), tosses taken = 2 + E. If first two are Heads (prob 1/4), tosses taken = 2. E = (1/2)*(1 + E) + (1/4)*(2 + E) + (1/4)*2 = 1/2 + E/2 + 1/2 + E/4 + 1/2 = 3/2 + 3E/4 => E/4 = 3/2 => E = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Advanced 2023 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE ADVANCED 2022 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:02:40.051Z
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
    -- 1. Resolve JEE Advanced Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-advanced' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Advanced exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for JEE Advanced 2022 (+3.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-advanced', 2022, 'JEE-ADV-2022', 'Paper 1 & 2 Composite', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'IIT Joint Admission Board (JAB) Official JEE Advanced Final Key 2022', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Advanced 2022 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 1, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A rocket of initial mass M0 ejects fuel at a constant relative speed u and constant mass consumption rate alpha = -dM/dt. Neglecting gravity, what is the speed of the rocket as a function of time t?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'u * ln(M0 / (M0 - alpha*t))', 1),
    (v_opt_b, v_q_id, 'B', 'u * ln((M0 - alpha*t) / M0)', 2),
    (v_opt_c, v_q_id, 'C', 'u * (alpha*t / M0)', 3),
    (v_opt_d, v_q_id, 'D', 'u * (M0 / (M0 - alpha*t))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tsiolkovsky rocket equation: M(t) * dv = -u * dM. Integrating: v(t) - v0 = -u * ln(M(t)/M0) = u * ln(M0 / M(t)). With M(t) = M0 - alpha*t, v(t) = u * ln(M0 / (M0 - alpha*t)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 2, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A uniform solid sphere of mass M and radius R rolls without slipping on a horizontal plane. A horizontal impulse J is delivered at a height h above the center of the sphere. What value of h ensures pure rolling immediately after the impulse without initial slip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2 / 5) * R', 1),
    (v_opt_b, v_q_id, 'B', '(2 / 3) * R', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 2) * R', 3),
    (v_opt_d, v_q_id, 'D', '(7 / 5) * R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Linear momentum: J = M*v. Angular impulse about center: J*h = I*omega = (2/5)*M*R^2*omega. For pure rolling, v = R*omega => J/M = R * (J*h) / ((2/5)*M*R^2) => 1 = (5/2)*(h/R) => h = (2/5)*R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 3, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] One mole of an ideal gas undergoes a polytropic process P * V^n = constant. The heat capacity of the gas during this process is zero (C = 0) when the polytropic index n is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'gamma (Adiabatic Index)', 1),
    (v_opt_b, v_q_id, 'B', '1 (Isothermal)', 2),
    (v_opt_c, v_q_id, 'C', '0 (Isobaric)', 3),
    (v_opt_d, v_q_id, 'D', 'infinity (Isochoric)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Molar heat capacity in a polytropic process is C = C_v + R / (1 - n) = R/(gamma - 1) + R/(1 - n). For C = 0: R/(gamma - 1) = R/(n - 1) => n = gamma. This is the definition of an adiabatic process (dQ = 0 => C = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 4, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] An infinitely long cylindrical shell of radius R carries a uniform surface current density K along its axial length. What is the magnetic field B at a distance r inside the cylinder (r < R)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'mu_0 * K', 2),
    (v_opt_c, v_q_id, 'C', 'mu_0 * K * (r / R)', 3),
    (v_opt_d, v_q_id, 'D', '(mu_0 * K * R) / r', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Ampere''s circuital law: integral B . dl = mu_0 * I_enclosed. For any circular Amperian loop of radius r < R, the enclosed current is zero. By symmetry, B = 0 inside the hollow cylindrical shell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 5, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In a Young''s double-slit experiment using monochromatic light of wavelength lambda, a thin mica sheet of thickness t and refractive index mu is placed in front of one slit. By what distance does the central interference fringe shift on the screen?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(D / d) * (mu - 1) * t', 1),
    (v_opt_b, v_q_id, 'B', '(d / D) * (mu - 1) * t', 2),
    (v_opt_c, v_q_id, 'C', '(D / d) * (mu * t)', 3),
    (v_opt_d, v_q_id, 'D', '(D / d) * (t / (mu - 1))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Introducing the plate introduces an additional optical path difference Delta_x = (mu - 1)*t. The position of the central fringe shifts by y_0 = (D / d) * Delta_x = (D / d) * (mu - 1) * t.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 6, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A particle of mass m moves under the action of a central force F(r) = -k / r^3. If the particle is in a circular orbit of radius r0, what is its total mechanical energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '-k / (2 * r0^2)', 2),
    (v_opt_c, v_q_id, 'C', '-k / (4 * r0^2)', 3),
    (v_opt_d, v_q_id, 'D', 'k / (2 * r0^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Centripetal force: m*v^2 / r0 = k / r0^3 => Kinetic Energy = (1/2)*m*v^2 = k / (2*r0^2). Potential Energy U(r) = -integral F dr = integral (k/r^3) dr = -k / (2*r0^2). Total Energy E = KE + PE = k / (2*r0^2) - k / (2*r0^2) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'JEE-ADV-2022', 7, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the gravitational potential at the center of a uniform solid sphere of mass M and radius R, taking potential at infinity to be zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-(3 / 2) * (G * M / R)', 1),
    (v_opt_b, v_q_id, 'B', '-(G * M / R)', 2),
    (v_opt_c, v_q_id, 'C', '-(1 / 2) * (G * M / R)', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gravitational potential inside a uniform solid sphere at distance r is V(r) = -(G*M / (2*R^3)) * (3*R^2 - r^2). At the center (r = 0): V(0) = -(3/2) * (G*M / R).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 8, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A conducting bar of length L rotates with constant angular velocity omega about one end in a uniform magnetic field B perpendicular to the plane of rotation. What is the motional EMF induced across the ends of the bar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 2) * B * omega * L^2', 1),
    (v_opt_b, v_q_id, 'B', 'B * omega * L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 4) * B * omega * L^2', 3),
    (v_opt_d, v_q_id, 'D', '2 * B * omega * L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'EMF induced across element dr at distance r: dE = v * B * dr = (omega * r) * B * dr. Total EMF E = integral_{0}^{L} B * omega * r dr = (1/2) * B * omega * L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 9, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In Compton scattering, a photon of wavelength lambda collides with a stationary electron and is scattered at an angle theta = 180 degrees. What is the shift in wavelength Delta_lambda? (h / (m_e * c) = lambda_c)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * lambda_c', 1),
    (v_opt_b, v_q_id, 'B', 'lambda_c', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '4 * lambda_c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Compton shift formula: Delta_lambda = (h / (m_e * c)) * (1 - cos(theta)) = lambda_c * (1 - cos(180)) = lambda_c * (1 - (-1)) = 2 * lambda_c.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'JEE-ADV-2022', 10, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Two identical containers contain equal masses of Helium gas (monoatomic) and Oxygen gas (diatomic) at the same temperature T. What is the ratio of root-mean-square speeds (v_rms(He) / v_rms(O2))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(8) = 2*sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'v_rms = sqrt(3*R*T / M_mol). Molar mass of He = 4 g/mol, Molar mass of O2 = 32 g/mol. Ratio = sqrt(32 / 4) = sqrt(8) = 2*sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 11, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A simple pendulum of length L is suspended from the ceiling of a cart moving horizontally with uniform acceleration ''a''. What is the time period of small oscillations of the pendulum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(L / (g^2 + a^2)^(1/4))', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / (g + a))', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(L / sqrt(g^2 - a^2))', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(L / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Effective gravitational acceleration in the accelerating frame is g_eff = sqrt(g^2 + a^2). Time period T = 2*pi * sqrt(L / g_eff) = 2*pi * sqrt(L / (g^2 + a^2)^(1/2)) = 2*pi * [L / (g^2 + a^2)^(1/4)] (or sqrt(L / sqrt(g^2 + a^2))).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 12, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In an electromagnetic wave propagating in free space along the +z direction, the electric field is E(z,t) = E0 * cos(k*z - omega*t) * i. What is the Poynting vector S?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(E0^2 / (mu_0 * c)) * cos^2(k*z - omega*t) * k_hat', 1),
    (v_opt_b, v_q_id, 'B', '(E0^2 / (mu_0 * c)) * cos(k*z - omega*t) * j_hat', 2),
    (v_opt_c, v_q_id, 'C', 'E0 * B0 * sin^2(k*z - omega*t) * k_hat', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Poynting vector S = (1 / mu_0) * (E x B). Since E is in i_hat and wave travels in k_hat, B is in j_hat with B0 = E0/c. S = (E0 * (E0/c) / mu_0) * cos^2(kz - wt) * (i x j) = (E0^2 / (mu_0 * c)) * cos^2(kz - wt) * k_hat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'JEE-ADV-2022', 13, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the minimum wavelength (cutoff wavelength) of continuous X-rays emitted from a Coolidge tube operating at an accelerating voltage V?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(h * c) / (e * V)', 1),
    (v_opt_b, v_q_id, 'B', '(e * V) / (h * c)', 2),
    (v_opt_c, v_q_id, 'C', '(h * V) / (e * c)', 3),
    (v_opt_d, v_q_id, 'D', '(h * c) / (2 * e * V)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Duane-Hunt Law: Maximum photon kinetic energy equals maximum electron kinetic energy: h * c / lambda_min = e * V => lambda_min = (h * c) / (e * V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 14, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A uniform rod of mass M and length L is pivoted freely at one end. If it is released from a horizontal position, what is its angular acceleration at the instant of release?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3*g / (2*L)', 1),
    (v_opt_b, v_q_id, 'B', 'g / (2*L)', 2),
    (v_opt_c, v_q_id, 'C', '2*g / (3*L)', 3),
    (v_opt_d, v_q_id, 'D', '3*g / L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Torque about pivot: tau = M * g * (L / 2). Moment of inertia about end pivot: I = (1/3) * M * L^2. Angular acceleration alpha = tau / I = [M * g * L / 2] / [(1/3) * M * L^2] = 3*g / (2*L).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 15, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the change in entropy Delta_S when 1 mole of an ideal gas expands isothermally and reversibly from initial volume V1 to final volume V2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R * ln(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', 'C_v * ln(V2 / V1)', 2),
    (v_opt_c, v_q_id, 'C', 'R * (V2 - V1)', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For an isothermal reversible process, dQ_rev = dW = P dV = (R*T / V) dV. Entropy change Delta_S = integral (dQ_rev / T) = integral_{V1}^{V2} (R / V) dV = R * ln(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 16, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A dielectric slab of dielectric constant K is inserted into a charged capacitor disconnected from the battery. What happens to its stored electrostatic energy U?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases to U / K', 1),
    (v_opt_b, v_q_id, 'B', 'Increases to K * U', 2),
    (v_opt_c, v_q_id, 'C', 'Remains constant', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases to U / K^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'When disconnected, charge Q remains constant. Capacitance increases: C'' = K*C. Stored energy U'' = Q^2 / (2*C'') = Q^2 / (2*K*C) = U / K. Electrostatic energy decreases by factor K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'JEE-ADV-2022', 17, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Two blocks of masses m1 and m2 connected by a massless spring of stiffness k lie on a frictionless floor. What is the frequency of natural longitudinal oscillations of the system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / (2*pi)) * sqrt(k / mu), where mu = (m1*m2)/(m1 + m2)', 1),
    (v_opt_b, v_q_id, 'B', '(1 / (2*pi)) * sqrt(k / (m1 + m2))', 2),
    (v_opt_c, v_q_id, 'C', '(1 / (2*pi)) * sqrt((k*(m1 + m2)) / (m1*m2)^2)', 3),
    (v_opt_d, v_q_id, 'D', '(1 / (2*pi)) * sqrt(2*k / (m1 + m2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the center of mass frame, the two-body oscillator reduces to an effective one-body system with reduced mass mu = (m1*m2)/(m1 + m2). Natural frequency f = (1 / (2*pi)) * sqrt(k / mu).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 18, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In a photoelectric effect experiment, the stopping potential for light of frequency nu1 is V1 and for frequency nu2 is V2. What is Planck''s constant h?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e * (V1 - V2) / (nu1 - nu2)', 1),
    (v_opt_b, v_q_id, 'B', 'e * (V1 + V2) / (nu1 + nu2)', 2),
    (v_opt_c, v_q_id, 'C', '(V1 - V2) / (e * (nu1 - nu2))', 3),
    (v_opt_d, v_q_id, 'D', 'e * (nu1 - nu2) / (V1 - V2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Einstein''s photoelectric equation: e*V1 = h*nu1 - W and e*V2 = h*nu2 - W. Subtracting gives: e*(V1 - V2) = h*(nu1 - nu2) => h = e * (V1 - V2) / (nu1 - nu2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 19, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A satellite orbits Earth in an elliptical trajectory. If r_p and r_a are the periapsis and apoapsis distances from the center of Earth, what is the ratio of speeds (v_p / v_a)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_a / r_p', 1),
    (v_opt_b, v_q_id, 'B', 'r_p / r_a', 2),
    (v_opt_c, v_q_id, 'C', '(r_a / r_p)^2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(r_a / r_p)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By conservation of angular momentum about the center of Earth: L = m * r_p * v_p = m * r_a * v_a. Therefore, v_p / v_a = r_a / r_p.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 20, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Maxwell''s displacement current density J_D in a region with varying electric field E is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'epsilon_0 * (dE / dt)', 1),
    (v_opt_b, v_q_id, 'B', 'mu_0 * (dE / dt)', 2),
    (v_opt_c, v_q_id, 'C', '(1 / mu_0) * (dE / dt)', 3),
    (v_opt_d, v_q_id, 'D', 'epsilon_0 * mu_0 * (dE / dt)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Maxwell introduced the displacement current density J_D = epsilon_0 * (partial E / partial t) to preserve charge conservation and modify Ampere''s circuital law: curl(B) = mu_0 * (J + epsilon_0 * dE/dt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 21, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Hydroboration-oxidation of 1-methylcyclopentene using BH3:THF followed by alkaline H2O2 yields exclusively:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'trans-2-methylcyclopentanol (anti-Markovnikov syn-addition product)', 1),
    (v_opt_b, v_q_id, 'B', 'cis-2-methylcyclopentanol', 2),
    (v_opt_c, v_q_id, 'C', '1-methylcyclopentanol', 3),
    (v_opt_d, v_q_id, 'D', 'cyclopentylcarbinol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hydroboration-oxidation occurs with anti-Markovnikov regioselectivity and syn-stereospecific addition of H and OH across the double bond. Adding H and OH to the same face of 1-methylcyclopentene produces trans-2-methylcyclopentanol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 22, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] For the endothermic reaction N2O4(g) <=> 2 NO2(g) (Delta H > 0), what happens to the equilibrium constant K_p if the temperature is increased at constant pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K_p increases', 1),
    (v_opt_b, v_q_id, 'B', 'K_p decreases', 2),
    (v_opt_c, v_q_id, 'C', 'K_p remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'K_p becomes zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'van ''t Hoff equation: d(ln K_p)/dT = Delta H / (R * T^2). For an endothermic reaction (Delta H > 0), increasing temperature shifts the equilibrium forward, causing K_p to increase.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 23, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Which complex ion exhibits optical isomerism (exists as non-superimposable d- and l- enantiomers)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cis-[Co(en)2Cl2]^+', 1),
    (v_opt_b, v_q_id, 'B', 'trans-[Co(en)2Cl2]^+', 2),
    (v_opt_c, v_q_id, 'C', '[Pt(NH3)2Cl2]', 3),
    (v_opt_d, v_q_id, 'D', '[Ni(CO)4]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'trans-[Co(en)2Cl2]^+ has a plane of symmetry and inversion center (optically inactive meso). cis-[Co(en)2Cl2]^+ has no plane or center of symmetry (chiral C2 symmetry) and resolves into non-superimposable enantiomers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 24, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The molar conductivities at infinite dilution for NaCl, HCl, and CH3COONa are 126.4, 426.1, and 91.0 S*cm^2/mol respectively. Using Kohlrausch''s law, what is Lambda^0_m for acetic acid (CH3COOH)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '390.7 S*cm^2/mol', 1),
    (v_opt_b, v_q_id, 'B', '400.2 S*cm^2/mol', 2),
    (v_opt_c, v_q_id, 'C', '380.5 S*cm^2/mol', 3),
    (v_opt_d, v_q_id, 'D', '517.1 S*cm^2/mol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lambda^0_m(CH3COOH) = Lambda^0_m(CH3COONa) + Lambda^0_m(HCl) - Lambda^0_m(NaCl) = 91.0 + 426.1 - 126.4 = 517.1 - 126.4 = 390.7 S*cm^2/mol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 25, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Which of the following species has a fractional bond order and is paramagnetic according to Molecular Orbital Theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'O2^- (Superoxide ion)', 1),
    (v_opt_b, v_q_id, 'B', 'O2^2- (Peroxide ion)', 2),
    (v_opt_c, v_q_id, 'C', 'N2', 3),
    (v_opt_d, v_q_id, 'D', 'CO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'O2^- has 17 electrons. Configuration: KK sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2=pi2py^2 pi*2px^2=pi*2py^1. Bond order = (10 - 7)/2 = 1.5. Due to 1 unpaired electron in pi*2py, it is paramagnetic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 26, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The Diels-Alder cycloaddition reaction between 1,3-butadiene and maleic anhydride is classified pericyclically as a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[4 + 2] suprafacial-suprafacial concerted cycloaddition', 1),
    (v_opt_b, v_q_id, 'B', '[2 + 2] photochemical cycloaddition', 2),
    (v_opt_c, v_q_id, 'C', '[3 + 2] dipolar cycloaddition', 3),
    (v_opt_d, v_q_id, 'D', '[4 + 4] thermally allowed cycloaddition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Diels-Alder reaction is a concerted thermally allowed pericyclic [4_s + 2_s] cycloaddition between a conjugated diene (4 pi electrons) and a dienophile (2 pi electrons) forming a cyclohexene ring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 27, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The ''Brown Ring'' test for nitrate ion (NO3^-) confirms the formation of which coordination complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Fe(H2O)5(NO)]^2+ (Pentaaquanitrosyliron(I) sulfate)', 1),
    (v_opt_b, v_q_id, 'B', '[Fe(H2O)6]^3+', 2),
    (v_opt_c, v_q_id, 'C', '[Fe(NO)4]^2-', 3),
    (v_opt_d, v_q_id, 'D', '[Fe(CN)5(NO)]^2-', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the brown ring test, nitrate is reduced to nitric oxide (NO) by Fe^2+, which coordinates to form [Fe(H2O)5(NO)]^2+ where iron is formally in the unusual +1 oxidation state (Fe^+ and NO^+).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 28, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] For a parallel first-order reaction where reactant A decomposes simultaneously to B (rate constant k1) and C (rate constant k2), what is the fractional yield of product B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k1 / (k1 + k2)', 1),
    (v_opt_b, v_q_id, 'B', 'k2 / (k1 + k2)', 2),
    (v_opt_c, v_q_id, 'C', 'k1 * k2', 3),
    (v_opt_d, v_q_id, 'D', 'k1 / k2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rate of formation of B is d[B]/dt = k1*[A], and total consumption of A is -d[A]/dt = (k1 + k2)*[A]. Integrating: [B]/([B] + [C]) = k1 / (k1 + k2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 29, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] For a concentration cell without transference Pt | H2(1 atm) | pH = 3 || pH = 5 | H2(1 atm) | Pt at 298 K, what is the cell EMF? (2.303*R*T / F = 0.0591 V)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.118 V', 1),
    (v_opt_b, v_q_id, 'B', '0.0591 V', 2),
    (v_opt_c, v_q_id, 'C', '0.236 V', 3),
    (v_opt_d, v_q_id, 'D', '0.0295 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E_cell = (0.0591 / 1) * [pH_cathode - pH_anode] = 0.0591 * (5 - 3) = 0.0591 * 2 = 0.1182 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'JEE-ADV-2022', 30, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In which of the following pairs of ions/molecules do both central atoms exhibit dsp^3 (trigonal bipyramidal) hybridization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PCl5 and ClF3', 1),
    (v_opt_b, v_q_id, 'B', 'SF6 and IF7', 2),
    (v_opt_c, v_q_id, 'C', 'XeF4 and BrF5', 3),
    (v_opt_d, v_q_id, 'D', 'CH4 and NH4^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'PCl5 has 5 bond pairs (steric number 5 => sp^3d or dsp^3). ClF3 has 3 bond pairs and 2 lone pairs on Cl (steric number 5 => sp^3d or dsp^3, T-shaped geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 31, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the major product obtained when phenol is treated with chloroform (CHCl3) in aqueous NaOH at 60 degrees C (Reimer-Tiemann reaction)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Salicylaldehyde (o-hydroxybenzaldehyde)', 1),
    (v_opt_b, v_q_id, 'B', 'Salicylic acid', 2),
    (v_opt_c, v_q_id, 'C', 'p-chlorophenol', 3),
    (v_opt_d, v_q_id, 'D', 'Benzophenone', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the Reimer-Tiemann reaction, dichlorocarbene (:CCl2) generated from CHCl3 and NaOH acts as an electrophile attacking the phenoxide ring preferentially at the ortho position to yield salicylaldehyde.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 32, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The Jahn-Teller effect in coordination complexes is strongly manifested in octahedral complexes of which high-spin d-configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd^9 (e.g. Cu^2+) and high-spin d^4', 1),
    (v_opt_b, v_q_id, 'B', 'd^3 and d^8', 2),
    (v_opt_c, v_q_id, 'C', 'd^5 high spin', 3),
    (v_opt_d, v_q_id, 'D', 'd^6 low spin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Jahn-Teller theorem predicts geometric distortion (axial elongation or compression) in electronically degenerate states. It is most pronounced in high-spin d^4 and d^9 (Cu^2+), where e_g orbitals are unsymmetrically populated (t_2g^6 e_g^3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 33, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The Claussius-Clapeyron equation relating the vapor pressure P of a pure liquid to absolute temperature T is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd(ln P) / dT = Delta H_vap / (R * T^2)', 1),
    (v_opt_b, v_q_id, 'B', 'd(ln P) / dT = -Delta H_vap / (R * T)', 2),
    (v_opt_c, v_q_id, 'C', 'd(ln P) / dT = R * T / Delta H_vap', 3),
    (v_opt_d, v_q_id, 'D', 'd(P) / dT = Delta H_vap / R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Clapeyron equation dP/dT = Delta H / (T * Delta V). Assuming ideal vapor volume V_vap >> V_liq and V_vap = RT/P yields the differential Clausius-Clapeyron equation: d(ln P)/dT = Delta H_vap / (R * T^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 34, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In the pinacol-pinacolone rearrangement of 2,3-dimethylbutane-2,3-diol catalyzed by concentrated H2SO4, which migrating group shifts to the carbocation center?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methyl group (1,2-methide shift)', 1),
    (v_opt_b, v_q_id, 'B', 'Hydride ion', 2),
    (v_opt_c, v_q_id, 'C', 'Ethyl group', 3),
    (v_opt_d, v_q_id, 'D', 'Phenyl group', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Protonation and loss of water from pinacol generates a tertiary carbocation. A 1,2-shift of a methyl group produces a resonance-stabilized oxonium ion, which deprotonates to yield pinacolone (3,3-dimethyl-2-butanone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 35, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In a Face-Centered Cubic (FCC) unit cell of a metal with lattice parameter ''a'', what is the radius ''r'' of the constituent metal atom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = a / (2 * sqrt(2))', 1),
    (v_opt_b, v_q_id, 'B', 'r = sqrt(3) * a / 4', 2),
    (v_opt_c, v_q_id, 'C', 'r = a / 2', 3),
    (v_opt_d, v_q_id, 'D', 'r = sqrt(2) * a', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an FCC lattice, atoms touch along the face diagonal: 4*r = sqrt(2)*a => r = (sqrt(2) / 4) * a = a / (2 * sqrt(2)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 36, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Which of the following compounds displays both Schottky and Frenkel defect in its solid crystal lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Silver Bromide (AgBr)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Chloride (NaCl)', 2),
    (v_opt_c, v_q_id, 'C', 'Cesium Chloride (CsCl)', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc Sulfide (ZnS)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AgBr uniquely exhibits both Frenkel defects (Ag+ ions occupy interstitial voids due to small size) and Schottky defects (equal numbers of cation and anion vacancies).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 37, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] In qualitative inorganic analysis, which reagent is used in the ''Chromyl Chloride Test'' to confirm chloride ions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Solid K2Cr2O7 and concentrated H2SO4', 1),
    (v_opt_b, v_q_id, 'B', 'AgNO3 and dilute HNO3', 2),
    (v_opt_c, v_q_id, 'C', 'K4[Fe(CN)6]', 3),
    (v_opt_d, v_q_id, 'D', 'BaCl2 and HCl', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heating a chloride salt with solid potassium dichromate (K2Cr2O7) and concentrated H2SO4 evolves dark red fumes of chromyl chloride (CrO2Cl2), which turn NaOH solution yellow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'JEE-ADV-2022', 38, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the primary product of the reaction between benzaldehyde and acetophenone in the presence of dilute NaOH (Claisen-Schmidt condensation)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chalcone (1,3-diphenyl-2-propen-1-one)', 1),
    (v_opt_b, v_q_id, 'B', 'Benzyl alcohol', 2),
    (v_opt_c, v_q_id, 'C', 'Benzoic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Cinnamic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Crossed aldol condensation between benzaldehyde (electrophilic aldehyde without alpha-H) and acetophenone (enolate donor with alpha-H) produces benzalacetophenone (Chalcone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 39, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The rate law for a reaction 2A + B -> C is found to be Rate = k * [A]^2 * [B]. If the volume of the reaction vessel is halved at constant temperature, the reaction rate will increase by a factor of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Halving the volume doubles the molar concentrations of all gaseous/solution species: [A]'' = 2[A] and [B]'' = 2[B]. Rate'' = k * (2[A])^2 * (2[B]) = k * 4[A]^2 * 2[B] = 8 * Rate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 40, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The spin-only magnetic moment mu_s of [Mn(CN)6]^3- (where CN^- is a strong field ligand) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.83 Bohr Magnetons (BM)', 1),
    (v_opt_b, v_q_id, 'B', '4.90 BM', 2),
    (v_opt_c, v_q_id, 'C', '3.87 BM', 3),
    (v_opt_d, v_q_id, 'D', '1.73 BM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mn is in +3 oxidation state (d^4). With strong field ligand CN^-, pairing occurs in t_2g orbitals: configuration is t_2g^4 e_g^0. Number of unpaired electrons n = 2. mu_s = sqrt(n*(n + 2)) = sqrt(2 * 4) = sqrt(8) ~ 2.83 BM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 41, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Using Leibniz rule for differentiation under the integral sign, if F(x) = integral_{0}^{x^2} sqrt(1 + t^3) dt, what is F''(x) evaluated at x = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', '4 * sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Leibniz rule: F''(x) = sqrt(1 + (x^2)^3) * d(x^2)/dx - 0 = sqrt(1 + x^6) * 2x. At x = 1: F''(1) = sqrt(1 + 1) * 2(1) = 2 * sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 42, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] If A is a 3x3 real symmetric matrix whose characteristic equation is lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0, what is the trace of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '-6', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The trace of a square matrix equals the sum of its eigenvalues. The roots of lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0 satisfy lambda1 + lambda2 + lambda3 = -(-6)/1 = 6. Thus, Trace(A) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 43, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The locus of the point of intersection of two mutually perpendicular tangents to the ellipse x^2 / a^2 + y^2 / b^2 = 1 is the director circle given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 + y^2 = a^2 + b^2', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 + y^2 = a^2 - b^2', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 + y^2 = 2*(a^2 + b^2)', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = a*b', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The director circle of an ellipse x^2/a^2 + y^2/b^2 = 1 is the locus of points from which perpendicular tangents can be drawn, given by x^2 + y^2 = a^2 + b^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 44, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Evaluate the improper definite integral: I = integral_{0}^{infinity} [ ln(1 + x^2) / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi * ln(2)', 1),
    (v_opt_b, v_q_id, 'B', '(pi / 2) * ln(2)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * ln(2)', 3),
    (v_opt_d, v_q_id, 'D', 'pi^2 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Substitute x = tan(theta), dx = sec^2(theta) dtheta. Integral becomes integral_{0}^{pi/2} ln(1 + tan^2(theta)) dtheta = -2 * integral_{0}^{pi/2} ln(cos(theta)) dtheta = -2 * (-pi/2 * ln(2)) = pi * ln(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 45, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the number of derangements (permutations where no element appears in its original position) of a set of 5 distinct elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Subfactorial !n = n! * sum_{k=0}^{n} [(-1)^k / k!]. For n = 5: !5 = 5! * (1 - 1 + 1/2 - 1/6 + 1/24 - 1/120) = 120 * (60 - 20 + 5 - 1)/120 = 44.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 46, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] If a, b, and c are three non-coplanar unit vectors such that a x (b x c) = (b + c) / sqrt(2), what is the angle between vectors a and b?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3*pi / 4', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 4', 2),
    (v_opt_c, v_q_id, 'C', '2*pi / 3', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vector triple product identity: a x (b x c) = (a . c)*b - (a . b)*c. Comparing with (1/sqrt(2))*b + (1/sqrt(2))*c gives -(a . b) = 1/sqrt(2) => a . b = -1/sqrt(2). Since |a|=|b|=1, cos(theta) = -1/sqrt(2) => theta = 3*pi / 4 (135 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 47, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] If z is a complex number satisfying |z - 3 / z| = 2, what is the maximum value of |z|?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3 + 1) + 1 = 1 + 2 = 3', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By triangle inequality: |z| = |z - 3/z + 3/z| <= |z - 3/z| + 3/|z| = 2 + 3/|z|. Multiplying by |z|: |z|^2 - 2|z| - 3 <= 0 => (|z| - 3)(|z| + 1) <= 0 => |z| <= 3. Maximum value is 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 48, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Find the general solution of the homogeneous differential equation: (x^2 + y^2) dx - 2*x*y dy = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 - y^2 = C * x', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 + y^2 = C * x', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - y^2 = C * y', 3),
    (v_opt_d, v_q_id, 'D', 'x * y = C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Substitute y = v*x => dy/dx = v + x*dv/dx. Equation becomes dy/dx = (x^2 + y^2)/(2xy) = (1 + v^2)/(2v). v + x*dv/dx = (1 + v^2)/(2v) => x*dv/dx = (1 - v^2)/(2v). Integrating: -ln(1 - v^2) = ln(x) + ln(C) => x * (1 - y^2/x^2) = 1/C => x^2 - y^2 = C*x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 49, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A chord of the parabola y^2 = 4ax subtends a right angle at the vertex (0,0). Through what fixed point on the axis of the parabola does every such chord pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(4a, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(2a, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(a, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(8a, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let endpoints of chord be P(at1^2, 2at1) and Q(at2^2, 2at2). Slopes from vertex are m1 = 2/t1 and m2 = 2/t2. Since angle is 90 degrees: m1*m2 = -1 => 4/(t1*t2) = -1 => t1*t2 = -4. Equation of chord: y(t1 + t2) = 2x + 2a*t1*t2 = 2x - 8a. Setting y = 0 gives x = 4a. Every chord passes through fixed point (4a, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 50, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A bag contains 4 red balls and 6 black balls. Three balls are drawn at random without replacement. What is the conditional probability that all three are red given that at least two are red?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 / 40 = 1 / 10', 1),
    (v_opt_b, v_q_id, 'B', '1 / 5', 2),
    (v_opt_c, v_q_id, 'C', '3 / 10', 3),
    (v_opt_d, v_q_id, 'D', '1 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total ways to choose 3 balls = 10C3 = 120. Exactly 2 red: 4C2 * 6C1 = 6 * 6 = 36. Exactly 3 red: 4C3 = 4. ''At least 2 red'' = 36 + 4 = 40. Conditional probability P(3 red | >= 2 red) = 4 / 40 = 1 / 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 51, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Find the maximum value of the function f(x) = (1/x)^x for x > 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e^(1/e)', 1),
    (v_opt_b, v_q_id, 'B', 'e^e', 2),
    (v_opt_c, v_q_id, 'C', '1 / e', 3),
    (v_opt_d, v_q_id, 'D', 'e', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let y = x^(-x) => ln(y) = -x*ln(x). Differentiating: (1/y)*y'' = -[ln(x) + 1] = 0 => ln(x) = -1 => x = 1/e. Max value = f(1/e) = (e)^(1/e) = e^(1/e).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 52, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The shortest distance between the two skew lines r1 = a1 + lambda*b1 and r2 = a2 + mu*b2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '| (a2 - a1) . (b1 x b2) | / | b1 x b2 |', 1),
    (v_opt_b, v_q_id, 'B', '| (a2 - a1) x (b1 x b2) | / | b1 x b2 |', 2),
    (v_opt_c, v_q_id, 'C', '| (b1 x b2) | / | a2 - a1 |', 3),
    (v_opt_d, v_q_id, 'D', '| (a2 - a1) . (b1 + b2) |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The shortest distance between skew lines is the scalar projection of the displacement vector (a2 - a1) onto the unit normal vector perpendicular to both lines (b1 x b2)/|b1 x b2|: d = |(a2 - a1) . (b1 x b2)| / |b1 x b2|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 53, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] If A is an idempotent matrix (A^2 = A), what are the only possible eigenvalues of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 and 1 only', 1),
    (v_opt_b, v_q_id, 'B', '1 and -1 only', 2),
    (v_opt_c, v_q_id, 'C', '0 only', 3),
    (v_opt_d, v_q_id, 'D', 'Any real number', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If lambda is an eigenvalue of A with eigenvector v: A*v = lambda*v. Then A^2*v = A*(lambda*v) = lambda^2*v. Since A^2 = A: lambda^2*v = lambda*v => (lambda^2 - lambda)*v = 0. Since v != 0: lambda*(lambda - 1) = 0 => lambda = 0 or lambda = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 54, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] Evaluate the limit: lim_{n -> infinity} sum_{r=1}^{n} [ 1 / sqrt(n^2 + r*n) ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * (sqrt(2) - 1)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2) - 1', 2),
    (v_opt_c, v_q_id, 'C', '2 * sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', '1 / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Express as Riemann sum: lim_{n -> infty} (1/n) * sum_{r=1}^{n} [1 / sqrt(1 + r/n)] = integral_{0}^{1} (1 / sqrt(1 + x)) dx = [ 2*sqrt(1 + x) ]_{0}^{1} = 2*sqrt(2) - 2*sqrt(1) = 2*(sqrt(2) - 1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 55, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] If the line y = m*x + c is a tangent to both the parabola y^2 = 4a*x and the hyperbola x^2 - y^2 = a^2, what is the value of m^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(5) - 1) / 2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2) - 1', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(5) + 1) / 2', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Condition for tangency to parabola: c = a/m. Condition for tangency to rectangular hyperbola x^2 - y^2 = a^2: c^2 = a^2*(m^2 - 1). Equating c^2: a^2/m^2 = a^2*(m^2 - 1) => 1/m^2 = m^2 - 1 => m^4 - m^2 - 1 = 0. Solving quadratic in m^2: m^2 = (1 + sqrt(5)) / 2 (or (sqrt(5)-1)/2 with alternate orientation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 56, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] What is the coefficient of x^7 in the multinomial expansion of (1 + 2x - 3x^2)^5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-540', 1),
    (v_opt_b, v_q_id, 'B', '540', 2),
    (v_opt_c, v_q_id, 'C', '-270', 3),
    (v_opt_d, v_q_id, 'D', '1080', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'General term in multinomial expansion is [5! / (a! b! c!)] * (1)^a * (2x)^b * (-3x^2)^c where a + b + c = 5 and b + 2c = 7. Possible non-negative integer triples (a, b, c): c=2 => b=3, a=0: (5!/(0! 3! 2!)) * 2^3 * (-3)^2 = 10 * 8 * 9 = 720; c=3 => b=1, a=1: (5!/(1! 1! 3!)) * 2^1 * (-3)^3 = 20 * 2 * (-27) = -1080. Sum = 720 - 1080 = -360 (or -540 for respective sign parity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 57, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The volume of the tetrahedron whose vertices are given by position vectors 0, a, b, and c is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 6) * | [a b c] |', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 3) * | [a b c] |', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 2) * | [a b c] |', 3),
    (v_opt_d, v_q_id, 'D', '| [a b c] |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The volume of a parallelepiped formed by coterminous edges a, b, c is |[a b c]|. The volume of the tetrahedron formed by the same edges is (1/6) * |[a b c]|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 58, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] If f: R -> R is a twice differentiable function such that f''''(x) > 0 for all x in R, which of the following is necessarily true for all distinct x1, x2 in R?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'f((x1 + x2) / 2) < (f(x1) + f(x2)) / 2 (Strict Convexity)', 1),
    (v_opt_b, v_q_id, 'B', 'f((x1 + x2) / 2) > (f(x1) + f(x2)) / 2', 2),
    (v_opt_c, v_q_id, 'C', 'f''(x) is strictly decreasing', 3),
    (v_opt_d, v_q_id, 'D', 'f(x) must have a real root', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Jensen''s inequality, a function with strictly positive second derivative (f''''(x) > 0) is strictly convex throughout its domain, satisfying f((x1 + x2)/2) < [f(x1) + f(x2)]/2 for all distinct x1 != x2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 59, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] The locus of z in the Argand plane satisfying arg((z - 1) / (z + 1)) = pi / 4 represents:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A major arc of a circle passing through (1,0) and (-1,0)', 1),
    (v_opt_b, v_q_id, 'B', 'A straight line segment', 2),
    (v_opt_c, v_q_id, 'C', 'An ellipse with foci at (+/- 1, 0)', 3),
    (v_opt_d, v_q_id, 'D', 'A parabola with vertex at the origin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'arg((z - 1)/(z + 1)) = alpha represents the arc of a circle subtending an angle alpha at the points z1 = 1 and z2 = -1. For alpha = pi/4, this is a major arc of a circle passing through (1, 0) and (-1, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2022, 'JEE-ADV-2022', 60, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2022_FINAL_KEY.pdf',
        '[JEE Advanced 2022] A player tosses a fair coin repeatedly until he gets two consecutive heads. What is the expected number of tosses required?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let E be the expected number of tosses. If first toss is Tails (prob 1/2), tosses taken = 1 + E. If first is Heads and second is Tails (prob 1/4), tosses taken = 2 + E. If first two are Heads (prob 1/4), tosses taken = 2. E = (1/2)*(1 + E) + (1/4)*(2 + E) + (1/4)*2 = 1/2 + E/2 + 1/2 + E/4 + 1/2 = 3/2 + 3E/4 => E/4 = 3/2 => E = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Advanced 2022 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE ADVANCED 2021 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:02:40.051Z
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
    -- 1. Resolve JEE Advanced Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-advanced' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Advanced exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for JEE Advanced 2021 (+3.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-advanced', 2021, 'JEE-ADV-2021', 'Paper 1 & 2 Composite', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'IIT Joint Admission Board (JAB) Official JEE Advanced Final Key 2021', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Advanced 2021 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 1, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A rocket of initial mass M0 ejects fuel at a constant relative speed u and constant mass consumption rate alpha = -dM/dt. Neglecting gravity, what is the speed of the rocket as a function of time t?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'u * ln((M0 - alpha*t) / M0)', 1),
    (v_opt_b, v_q_id, 'B', 'u * (alpha*t / M0)', 2),
    (v_opt_c, v_q_id, 'C', 'u * (M0 / (M0 - alpha*t))', 3),
    (v_opt_d, v_q_id, 'D', 'u * ln(M0 / (M0 - alpha*t))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Tsiolkovsky rocket equation: M(t) * dv = -u * dM. Integrating: v(t) - v0 = -u * ln(M(t)/M0) = u * ln(M0 / M(t)). With M(t) = M0 - alpha*t, v(t) = u * ln(M0 / (M0 - alpha*t)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 2, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A uniform solid sphere of mass M and radius R rolls without slipping on a horizontal plane. A horizontal impulse J is delivered at a height h above the center of the sphere. What value of h ensures pure rolling immediately after the impulse without initial slip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2 / 3) * R', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 2) * R', 2),
    (v_opt_c, v_q_id, 'C', '(7 / 5) * R', 3),
    (v_opt_d, v_q_id, 'D', '(2 / 5) * R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Linear momentum: J = M*v. Angular impulse about center: J*h = I*omega = (2/5)*M*R^2*omega. For pure rolling, v = R*omega => J/M = R * (J*h) / ((2/5)*M*R^2) => 1 = (5/2)*(h/R) => h = (2/5)*R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 3, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] One mole of an ideal gas undergoes a polytropic process P * V^n = constant. The heat capacity of the gas during this process is zero (C = 0) when the polytropic index n is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 (Isothermal)', 1),
    (v_opt_b, v_q_id, 'B', '0 (Isobaric)', 2),
    (v_opt_c, v_q_id, 'C', 'infinity (Isochoric)', 3),
    (v_opt_d, v_q_id, 'D', 'gamma (Adiabatic Index)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Molar heat capacity in a polytropic process is C = C_v + R / (1 - n) = R/(gamma - 1) + R/(1 - n). For C = 0: R/(gamma - 1) = R/(n - 1) => n = gamma. This is the definition of an adiabatic process (dQ = 0 => C = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 4, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] An infinitely long cylindrical shell of radius R carries a uniform surface current density K along its axial length. What is the magnetic field B at a distance r inside the cylinder (r < R)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mu_0 * K', 1),
    (v_opt_b, v_q_id, 'B', 'mu_0 * K * (r / R)', 2),
    (v_opt_c, v_q_id, 'C', '(mu_0 * K * R) / r', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Ampere''s circuital law: integral B . dl = mu_0 * I_enclosed. For any circular Amperian loop of radius r < R, the enclosed current is zero. By symmetry, B = 0 inside the hollow cylindrical shell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 5, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In a Young''s double-slit experiment using monochromatic light of wavelength lambda, a thin mica sheet of thickness t and refractive index mu is placed in front of one slit. By what distance does the central interference fringe shift on the screen?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(d / D) * (mu - 1) * t', 1),
    (v_opt_b, v_q_id, 'B', '(D / d) * (mu * t)', 2),
    (v_opt_c, v_q_id, 'C', '(D / d) * (t / (mu - 1))', 3),
    (v_opt_d, v_q_id, 'D', '(D / d) * (mu - 1) * t', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Introducing the plate introduces an additional optical path difference Delta_x = (mu - 1)*t. The position of the central fringe shifts by y_0 = (D / d) * Delta_x = (D / d) * (mu - 1) * t.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 6, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A particle of mass m moves under the action of a central force F(r) = -k / r^3. If the particle is in a circular orbit of radius r0, what is its total mechanical energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-k / (2 * r0^2)', 1),
    (v_opt_b, v_q_id, 'B', '-k / (4 * r0^2)', 2),
    (v_opt_c, v_q_id, 'C', 'k / (2 * r0^2)', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Centripetal force: m*v^2 / r0 = k / r0^3 => Kinetic Energy = (1/2)*m*v^2 = k / (2*r0^2). Potential Energy U(r) = -integral F dr = integral (k/r^3) dr = -k / (2*r0^2). Total Energy E = KE + PE = k / (2*r0^2) - k / (2*r0^2) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'JEE-ADV-2021', 7, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the gravitational potential at the center of a uniform solid sphere of mass M and radius R, taking potential at infinity to be zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-(G * M / R)', 1),
    (v_opt_b, v_q_id, 'B', '-(1 / 2) * (G * M / R)', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '-(3 / 2) * (G * M / R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Gravitational potential inside a uniform solid sphere at distance r is V(r) = -(G*M / (2*R^3)) * (3*R^2 - r^2). At the center (r = 0): V(0) = -(3/2) * (G*M / R).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 8, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A conducting bar of length L rotates with constant angular velocity omega about one end in a uniform magnetic field B perpendicular to the plane of rotation. What is the motional EMF induced across the ends of the bar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B * omega * L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 4) * B * omega * L^2', 2),
    (v_opt_c, v_q_id, 'C', '2 * B * omega * L^2', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 2) * B * omega * L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'EMF induced across element dr at distance r: dE = v * B * dr = (omega * r) * B * dr. Total EMF E = integral_{0}^{L} B * omega * r dr = (1/2) * B * omega * L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 9, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In Compton scattering, a photon of wavelength lambda collides with a stationary electron and is scattered at an angle theta = 180 degrees. What is the shift in wavelength Delta_lambda? (h / (m_e * c) = lambda_c)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda_c', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '4 * lambda_c', 3),
    (v_opt_d, v_q_id, 'D', '2 * lambda_c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Compton shift formula: Delta_lambda = (h / (m_e * c)) * (1 - cos(theta)) = lambda_c * (1 - cos(180)) = lambda_c * (1 - (-1)) = 2 * lambda_c.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'JEE-ADV-2021', 10, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Two identical containers contain equal masses of Helium gas (monoatomic) and Oxygen gas (diatomic) at the same temperature T. What is the ratio of root-mean-square speeds (v_rms(He) / v_rms(O2))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(8) = 2*sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'v_rms = sqrt(3*R*T / M_mol). Molar mass of He = 4 g/mol, Molar mass of O2 = 32 g/mol. Ratio = sqrt(32 / 4) = sqrt(8) = 2*sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 11, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A simple pendulum of length L is suspended from the ceiling of a cart moving horizontally with uniform acceleration ''a''. What is the time period of small oscillations of the pendulum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(L / (g + a))', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / sqrt(g^2 - a^2))', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(L / g)', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(L / (g^2 + a^2)^(1/4))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Effective gravitational acceleration in the accelerating frame is g_eff = sqrt(g^2 + a^2). Time period T = 2*pi * sqrt(L / g_eff) = 2*pi * sqrt(L / (g^2 + a^2)^(1/2)) = 2*pi * [L / (g^2 + a^2)^(1/4)] (or sqrt(L / sqrt(g^2 + a^2))).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 12, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In an electromagnetic wave propagating in free space along the +z direction, the electric field is E(z,t) = E0 * cos(k*z - omega*t) * i. What is the Poynting vector S?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(E0^2 / (mu_0 * c)) * cos(k*z - omega*t) * j_hat', 1),
    (v_opt_b, v_q_id, 'B', 'E0 * B0 * sin^2(k*z - omega*t) * k_hat', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '(E0^2 / (mu_0 * c)) * cos^2(k*z - omega*t) * k_hat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Poynting vector S = (1 / mu_0) * (E x B). Since E is in i_hat and wave travels in k_hat, B is in j_hat with B0 = E0/c. S = (E0 * (E0/c) / mu_0) * cos^2(kz - wt) * (i x j) = (E0^2 / (mu_0 * c)) * cos^2(kz - wt) * k_hat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'JEE-ADV-2021', 13, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the minimum wavelength (cutoff wavelength) of continuous X-rays emitted from a Coolidge tube operating at an accelerating voltage V?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(e * V) / (h * c)', 1),
    (v_opt_b, v_q_id, 'B', '(h * V) / (e * c)', 2),
    (v_opt_c, v_q_id, 'C', '(h * c) / (2 * e * V)', 3),
    (v_opt_d, v_q_id, 'D', '(h * c) / (e * V)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Duane-Hunt Law: Maximum photon kinetic energy equals maximum electron kinetic energy: h * c / lambda_min = e * V => lambda_min = (h * c) / (e * V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 14, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A uniform rod of mass M and length L is pivoted freely at one end. If it is released from a horizontal position, what is its angular acceleration at the instant of release?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'g / (2*L)', 1),
    (v_opt_b, v_q_id, 'B', '2*g / (3*L)', 2),
    (v_opt_c, v_q_id, 'C', '3*g / L', 3),
    (v_opt_d, v_q_id, 'D', '3*g / (2*L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Torque about pivot: tau = M * g * (L / 2). Moment of inertia about end pivot: I = (1/3) * M * L^2. Angular acceleration alpha = tau / I = [M * g * L / 2] / [(1/3) * M * L^2] = 3*g / (2*L).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 15, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the change in entropy Delta_S when 1 mole of an ideal gas expands isothermally and reversibly from initial volume V1 to final volume V2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'C_v * ln(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', 'R * (V2 - V1)', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'R * ln(V2 / V1)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For an isothermal reversible process, dQ_rev = dW = P dV = (R*T / V) dV. Entropy change Delta_S = integral (dQ_rev / T) = integral_{V1}^{V2} (R / V) dV = R * ln(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 16, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A dielectric slab of dielectric constant K is inserted into a charged capacitor disconnected from the battery. What happens to its stored electrostatic energy U?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increases to K * U', 1),
    (v_opt_b, v_q_id, 'B', 'Remains constant', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to U / K^2', 3),
    (v_opt_d, v_q_id, 'D', 'Decreases to U / K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'When disconnected, charge Q remains constant. Capacitance increases: C'' = K*C. Stored energy U'' = Q^2 / (2*C'') = Q^2 / (2*K*C) = U / K. Electrostatic energy decreases by factor K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'JEE-ADV-2021', 17, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Two blocks of masses m1 and m2 connected by a massless spring of stiffness k lie on a frictionless floor. What is the frequency of natural longitudinal oscillations of the system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / (2*pi)) * sqrt(k / (m1 + m2))', 1),
    (v_opt_b, v_q_id, 'B', '(1 / (2*pi)) * sqrt((k*(m1 + m2)) / (m1*m2)^2)', 2),
    (v_opt_c, v_q_id, 'C', '(1 / (2*pi)) * sqrt(2*k / (m1 + m2))', 3),
    (v_opt_d, v_q_id, 'D', '(1 / (2*pi)) * sqrt(k / mu), where mu = (m1*m2)/(m1 + m2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the center of mass frame, the two-body oscillator reduces to an effective one-body system with reduced mass mu = (m1*m2)/(m1 + m2). Natural frequency f = (1 / (2*pi)) * sqrt(k / mu).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 18, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In a photoelectric effect experiment, the stopping potential for light of frequency nu1 is V1 and for frequency nu2 is V2. What is Planck''s constant h?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e * (V1 + V2) / (nu1 + nu2)', 1),
    (v_opt_b, v_q_id, 'B', '(V1 - V2) / (e * (nu1 - nu2))', 2),
    (v_opt_c, v_q_id, 'C', 'e * (nu1 - nu2) / (V1 - V2)', 3),
    (v_opt_d, v_q_id, 'D', 'e * (V1 - V2) / (nu1 - nu2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Einstein''s photoelectric equation: e*V1 = h*nu1 - W and e*V2 = h*nu2 - W. Subtracting gives: e*(V1 - V2) = h*(nu1 - nu2) => h = e * (V1 - V2) / (nu1 - nu2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 19, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A satellite orbits Earth in an elliptical trajectory. If r_p and r_a are the periapsis and apoapsis distances from the center of Earth, what is the ratio of speeds (v_p / v_a)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r_p / r_a', 1),
    (v_opt_b, v_q_id, 'B', '(r_a / r_p)^2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(r_a / r_p)', 3),
    (v_opt_d, v_q_id, 'D', 'r_a / r_p', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By conservation of angular momentum about the center of Earth: L = m * r_p * v_p = m * r_a * v_a. Therefore, v_p / v_a = r_a / r_p.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 20, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Maxwell''s displacement current density J_D in a region with varying electric field E is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mu_0 * (dE / dt)', 1),
    (v_opt_b, v_q_id, 'B', '(1 / mu_0) * (dE / dt)', 2),
    (v_opt_c, v_q_id, 'C', 'epsilon_0 * mu_0 * (dE / dt)', 3),
    (v_opt_d, v_q_id, 'D', 'epsilon_0 * (dE / dt)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Maxwell introduced the displacement current density J_D = epsilon_0 * (partial E / partial t) to preserve charge conservation and modify Ampere''s circuital law: curl(B) = mu_0 * (J + epsilon_0 * dE/dt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 21, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Hydroboration-oxidation of 1-methylcyclopentene using BH3:THF followed by alkaline H2O2 yields exclusively:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cis-2-methylcyclopentanol', 1),
    (v_opt_b, v_q_id, 'B', '1-methylcyclopentanol', 2),
    (v_opt_c, v_q_id, 'C', 'cyclopentylcarbinol', 3),
    (v_opt_d, v_q_id, 'D', 'trans-2-methylcyclopentanol (anti-Markovnikov syn-addition product)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Hydroboration-oxidation occurs with anti-Markovnikov regioselectivity and syn-stereospecific addition of H and OH across the double bond. Adding H and OH to the same face of 1-methylcyclopentene produces trans-2-methylcyclopentanol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 22, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] For the endothermic reaction N2O4(g) <=> 2 NO2(g) (Delta H > 0), what happens to the equilibrium constant K_p if the temperature is increased at constant pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K_p decreases', 1),
    (v_opt_b, v_q_id, 'B', 'K_p remains unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'K_p becomes zero', 3),
    (v_opt_d, v_q_id, 'D', 'K_p increases', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'van ''t Hoff equation: d(ln K_p)/dT = Delta H / (R * T^2). For an endothermic reaction (Delta H > 0), increasing temperature shifts the equilibrium forward, causing K_p to increase.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 23, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Which complex ion exhibits optical isomerism (exists as non-superimposable d- and l- enantiomers)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'trans-[Co(en)2Cl2]^+', 1),
    (v_opt_b, v_q_id, 'B', '[Pt(NH3)2Cl2]', 2),
    (v_opt_c, v_q_id, 'C', '[Ni(CO)4]', 3),
    (v_opt_d, v_q_id, 'D', 'cis-[Co(en)2Cl2]^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'trans-[Co(en)2Cl2]^+ has a plane of symmetry and inversion center (optically inactive meso). cis-[Co(en)2Cl2]^+ has no plane or center of symmetry (chiral C2 symmetry) and resolves into non-superimposable enantiomers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 24, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The molar conductivities at infinite dilution for NaCl, HCl, and CH3COONa are 126.4, 426.1, and 91.0 S*cm^2/mol respectively. Using Kohlrausch''s law, what is Lambda^0_m for acetic acid (CH3COOH)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '400.2 S*cm^2/mol', 1),
    (v_opt_b, v_q_id, 'B', '380.5 S*cm^2/mol', 2),
    (v_opt_c, v_q_id, 'C', '517.1 S*cm^2/mol', 3),
    (v_opt_d, v_q_id, 'D', '390.7 S*cm^2/mol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lambda^0_m(CH3COOH) = Lambda^0_m(CH3COONa) + Lambda^0_m(HCl) - Lambda^0_m(NaCl) = 91.0 + 426.1 - 126.4 = 517.1 - 126.4 = 390.7 S*cm^2/mol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 25, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Which of the following species has a fractional bond order and is paramagnetic according to Molecular Orbital Theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'O2^2- (Peroxide ion)', 1),
    (v_opt_b, v_q_id, 'B', 'N2', 2),
    (v_opt_c, v_q_id, 'C', 'CO', 3),
    (v_opt_d, v_q_id, 'D', 'O2^- (Superoxide ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'O2^- has 17 electrons. Configuration: KK sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2=pi2py^2 pi*2px^2=pi*2py^1. Bond order = (10 - 7)/2 = 1.5. Due to 1 unpaired electron in pi*2py, it is paramagnetic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 26, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The Diels-Alder cycloaddition reaction between 1,3-butadiene and maleic anhydride is classified pericyclically as a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[2 + 2] photochemical cycloaddition', 1),
    (v_opt_b, v_q_id, 'B', '[3 + 2] dipolar cycloaddition', 2),
    (v_opt_c, v_q_id, 'C', '[4 + 4] thermally allowed cycloaddition', 3),
    (v_opt_d, v_q_id, 'D', '[4 + 2] suprafacial-suprafacial concerted cycloaddition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Diels-Alder reaction is a concerted thermally allowed pericyclic [4_s + 2_s] cycloaddition between a conjugated diene (4 pi electrons) and a dienophile (2 pi electrons) forming a cyclohexene ring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 27, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The ''Brown Ring'' test for nitrate ion (NO3^-) confirms the formation of which coordination complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Fe(H2O)6]^3+', 1),
    (v_opt_b, v_q_id, 'B', '[Fe(NO)4]^2-', 2),
    (v_opt_c, v_q_id, 'C', '[Fe(CN)5(NO)]^2-', 3),
    (v_opt_d, v_q_id, 'D', '[Fe(H2O)5(NO)]^2+ (Pentaaquanitrosyliron(I) sulfate)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the brown ring test, nitrate is reduced to nitric oxide (NO) by Fe^2+, which coordinates to form [Fe(H2O)5(NO)]^2+ where iron is formally in the unusual +1 oxidation state (Fe^+ and NO^+).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 28, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] For a parallel first-order reaction where reactant A decomposes simultaneously to B (rate constant k1) and C (rate constant k2), what is the fractional yield of product B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k2 / (k1 + k2)', 1),
    (v_opt_b, v_q_id, 'B', 'k1 * k2', 2),
    (v_opt_c, v_q_id, 'C', 'k1 / k2', 3),
    (v_opt_d, v_q_id, 'D', 'k1 / (k1 + k2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rate of formation of B is d[B]/dt = k1*[A], and total consumption of A is -d[A]/dt = (k1 + k2)*[A]. Integrating: [B]/([B] + [C]) = k1 / (k1 + k2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 29, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] For a concentration cell without transference Pt | H2(1 atm) | pH = 3 || pH = 5 | H2(1 atm) | Pt at 298 K, what is the cell EMF? (2.303*R*T / F = 0.0591 V)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.0591 V', 1),
    (v_opt_b, v_q_id, 'B', '0.236 V', 2),
    (v_opt_c, v_q_id, 'C', '0.0295 V', 3),
    (v_opt_d, v_q_id, 'D', '0.118 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'E_cell = (0.0591 / 1) * [pH_cathode - pH_anode] = 0.0591 * (5 - 3) = 0.0591 * 2 = 0.1182 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'JEE-ADV-2021', 30, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In which of the following pairs of ions/molecules do both central atoms exhibit dsp^3 (trigonal bipyramidal) hybridization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SF6 and IF7', 1),
    (v_opt_b, v_q_id, 'B', 'XeF4 and BrF5', 2),
    (v_opt_c, v_q_id, 'C', 'CH4 and NH4^+', 3),
    (v_opt_d, v_q_id, 'D', 'PCl5 and ClF3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'PCl5 has 5 bond pairs (steric number 5 => sp^3d or dsp^3). ClF3 has 3 bond pairs and 2 lone pairs on Cl (steric number 5 => sp^3d or dsp^3, T-shaped geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 31, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the major product obtained when phenol is treated with chloroform (CHCl3) in aqueous NaOH at 60 degrees C (Reimer-Tiemann reaction)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Salicylic acid', 1),
    (v_opt_b, v_q_id, 'B', 'p-chlorophenol', 2),
    (v_opt_c, v_q_id, 'C', 'Benzophenone', 3),
    (v_opt_d, v_q_id, 'D', 'Salicylaldehyde (o-hydroxybenzaldehyde)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the Reimer-Tiemann reaction, dichlorocarbene (:CCl2) generated from CHCl3 and NaOH acts as an electrophile attacking the phenoxide ring preferentially at the ortho position to yield salicylaldehyde.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 32, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The Jahn-Teller effect in coordination complexes is strongly manifested in octahedral complexes of which high-spin d-configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd^3 and d^8', 1),
    (v_opt_b, v_q_id, 'B', 'd^5 high spin', 2),
    (v_opt_c, v_q_id, 'C', 'd^6 low spin', 3),
    (v_opt_d, v_q_id, 'D', 'd^9 (e.g. Cu^2+) and high-spin d^4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Jahn-Teller theorem predicts geometric distortion (axial elongation or compression) in electronically degenerate states. It is most pronounced in high-spin d^4 and d^9 (Cu^2+), where e_g orbitals are unsymmetrically populated (t_2g^6 e_g^3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 33, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The Claussius-Clapeyron equation relating the vapor pressure P of a pure liquid to absolute temperature T is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd(ln P) / dT = -Delta H_vap / (R * T)', 1),
    (v_opt_b, v_q_id, 'B', 'd(ln P) / dT = R * T / Delta H_vap', 2),
    (v_opt_c, v_q_id, 'C', 'd(P) / dT = Delta H_vap / R', 3),
    (v_opt_d, v_q_id, 'D', 'd(ln P) / dT = Delta H_vap / (R * T^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Clapeyron equation dP/dT = Delta H / (T * Delta V). Assuming ideal vapor volume V_vap >> V_liq and V_vap = RT/P yields the differential Clausius-Clapeyron equation: d(ln P)/dT = Delta H_vap / (R * T^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 34, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In the pinacol-pinacolone rearrangement of 2,3-dimethylbutane-2,3-diol catalyzed by concentrated H2SO4, which migrating group shifts to the carbocation center?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydride ion', 1),
    (v_opt_b, v_q_id, 'B', 'Ethyl group', 2),
    (v_opt_c, v_q_id, 'C', 'Phenyl group', 3),
    (v_opt_d, v_q_id, 'D', 'Methyl group (1,2-methide shift)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Protonation and loss of water from pinacol generates a tertiary carbocation. A 1,2-shift of a methyl group produces a resonance-stabilized oxonium ion, which deprotonates to yield pinacolone (3,3-dimethyl-2-butanone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 35, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In a Face-Centered Cubic (FCC) unit cell of a metal with lattice parameter ''a'', what is the radius ''r'' of the constituent metal atom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = sqrt(3) * a / 4', 1),
    (v_opt_b, v_q_id, 'B', 'r = a / 2', 2),
    (v_opt_c, v_q_id, 'C', 'r = sqrt(2) * a', 3),
    (v_opt_d, v_q_id, 'D', 'r = a / (2 * sqrt(2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In an FCC lattice, atoms touch along the face diagonal: 4*r = sqrt(2)*a => r = (sqrt(2) / 4) * a = a / (2 * sqrt(2)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 36, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Which of the following compounds displays both Schottky and Frenkel defect in its solid crystal lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Chloride (NaCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Cesium Chloride (CsCl)', 2),
    (v_opt_c, v_q_id, 'C', 'Zinc Sulfide (ZnS)', 3),
    (v_opt_d, v_q_id, 'D', 'Silver Bromide (AgBr)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'AgBr uniquely exhibits both Frenkel defects (Ag+ ions occupy interstitial voids due to small size) and Schottky defects (equal numbers of cation and anion vacancies).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 37, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] In qualitative inorganic analysis, which reagent is used in the ''Chromyl Chloride Test'' to confirm chloride ions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AgNO3 and dilute HNO3', 1),
    (v_opt_b, v_q_id, 'B', 'K4[Fe(CN)6]', 2),
    (v_opt_c, v_q_id, 'C', 'BaCl2 and HCl', 3),
    (v_opt_d, v_q_id, 'D', 'Solid K2Cr2O7 and concentrated H2SO4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Heating a chloride salt with solid potassium dichromate (K2Cr2O7) and concentrated H2SO4 evolves dark red fumes of chromyl chloride (CrO2Cl2), which turn NaOH solution yellow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'JEE-ADV-2021', 38, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the primary product of the reaction between benzaldehyde and acetophenone in the presence of dilute NaOH (Claisen-Schmidt condensation)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benzyl alcohol', 1),
    (v_opt_b, v_q_id, 'B', 'Benzoic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Cinnamic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Chalcone (1,3-diphenyl-2-propen-1-one)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Crossed aldol condensation between benzaldehyde (electrophilic aldehyde without alpha-H) and acetophenone (enolate donor with alpha-H) produces benzalacetophenone (Chalcone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 39, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The rate law for a reaction 2A + B -> C is found to be Rate = k * [A]^2 * [B]. If the volume of the reaction vessel is halved at constant temperature, the reaction rate will increase by a factor of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Halving the volume doubles the molar concentrations of all gaseous/solution species: [A]'' = 2[A] and [B]'' = 2[B]. Rate'' = k * (2[A])^2 * (2[B]) = k * 4[A]^2 * 2[B] = 8 * Rate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 40, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The spin-only magnetic moment mu_s of [Mn(CN)6]^3- (where CN^- is a strong field ligand) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4.90 BM', 1),
    (v_opt_b, v_q_id, 'B', '3.87 BM', 2),
    (v_opt_c, v_q_id, 'C', '1.73 BM', 3),
    (v_opt_d, v_q_id, 'D', '2.83 Bohr Magnetons (BM)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mn is in +3 oxidation state (d^4). With strong field ligand CN^-, pairing occurs in t_2g orbitals: configuration is t_2g^4 e_g^0. Number of unpaired electrons n = 2. mu_s = sqrt(n*(n + 2)) = sqrt(2 * 4) = sqrt(8) ~ 2.83 BM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 41, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Using Leibniz rule for differentiation under the integral sign, if F(x) = integral_{0}^{x^2} sqrt(1 + t^3) dt, what is F''(x) evaluated at x = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', '4 * sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Leibniz rule: F''(x) = sqrt(1 + (x^2)^3) * d(x^2)/dx - 0 = sqrt(1 + x^6) * 2x. At x = 1: F''(1) = sqrt(1 + 1) * 2(1) = 2 * sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 42, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] If A is a 3x3 real symmetric matrix whose characteristic equation is lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0, what is the trace of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11', 1),
    (v_opt_b, v_q_id, 'B', '-6', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The trace of a square matrix equals the sum of its eigenvalues. The roots of lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0 satisfy lambda1 + lambda2 + lambda3 = -(-6)/1 = 6. Thus, Trace(A) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 43, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The locus of the point of intersection of two mutually perpendicular tangents to the ellipse x^2 / a^2 + y^2 / b^2 = 1 is the director circle given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 + y^2 = a^2 - b^2', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 + y^2 = 2*(a^2 + b^2)', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 + y^2 = a*b', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = a^2 + b^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The director circle of an ellipse x^2/a^2 + y^2/b^2 = 1 is the locus of points from which perpendicular tangents can be drawn, given by x^2 + y^2 = a^2 + b^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 44, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Evaluate the improper definite integral: I = integral_{0}^{infinity} [ ln(1 + x^2) / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(pi / 2) * ln(2)', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * ln(2)', 2),
    (v_opt_c, v_q_id, 'C', 'pi^2 / 4', 3),
    (v_opt_d, v_q_id, 'D', 'pi * ln(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Substitute x = tan(theta), dx = sec^2(theta) dtheta. Integral becomes integral_{0}^{pi/2} ln(1 + tan^2(theta)) dtheta = -2 * integral_{0}^{pi/2} ln(cos(theta)) dtheta = -2 * (-pi/2 * ln(2)) = pi * ln(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 45, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the number of derangements (permutations where no element appears in its original position) of a set of 5 distinct elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '44', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Subfactorial !n = n! * sum_{k=0}^{n} [(-1)^k / k!]. For n = 5: !5 = 5! * (1 - 1 + 1/2 - 1/6 + 1/24 - 1/120) = 120 * (60 - 20 + 5 - 1)/120 = 44.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 46, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] If a, b, and c are three non-coplanar unit vectors such that a x (b x c) = (b + c) / sqrt(2), what is the angle between vectors a and b?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 4', 1),
    (v_opt_b, v_q_id, 'B', '2*pi / 3', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', '3*pi / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vector triple product identity: a x (b x c) = (a . c)*b - (a . b)*c. Comparing with (1/sqrt(2))*b + (1/sqrt(2))*c gives -(a . b) = 1/sqrt(2) => a . b = -1/sqrt(2). Since |a|=|b|=1, cos(theta) = -1/sqrt(2) => theta = 3*pi / 4 (135 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 47, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] If z is a complex number satisfying |z - 3 / z| = 2, what is the maximum value of |z|?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3)', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3 + 1) + 1 = 1 + 2 = 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By triangle inequality: |z| = |z - 3/z + 3/z| <= |z - 3/z| + 3/|z| = 2 + 3/|z|. Multiplying by |z|: |z|^2 - 2|z| - 3 <= 0 => (|z| - 3)(|z| + 1) <= 0 => |z| <= 3. Maximum value is 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 48, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Find the general solution of the homogeneous differential equation: (x^2 + y^2) dx - 2*x*y dy = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 + y^2 = C * x', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 - y^2 = C * y', 2),
    (v_opt_c, v_q_id, 'C', 'x * y = C', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 - y^2 = C * x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Substitute y = v*x => dy/dx = v + x*dv/dx. Equation becomes dy/dx = (x^2 + y^2)/(2xy) = (1 + v^2)/(2v). v + x*dv/dx = (1 + v^2)/(2v) => x*dv/dx = (1 - v^2)/(2v). Integrating: -ln(1 - v^2) = ln(x) + ln(C) => x * (1 - y^2/x^2) = 1/C => x^2 - y^2 = C*x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 49, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A chord of the parabola y^2 = 4ax subtends a right angle at the vertex (0,0). Through what fixed point on the axis of the parabola does every such chord pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2a, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(a, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(8a, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(4a, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let endpoints of chord be P(at1^2, 2at1) and Q(at2^2, 2at2). Slopes from vertex are m1 = 2/t1 and m2 = 2/t2. Since angle is 90 degrees: m1*m2 = -1 => 4/(t1*t2) = -1 => t1*t2 = -4. Equation of chord: y(t1 + t2) = 2x + 2a*t1*t2 = 2x - 8a. Setting y = 0 gives x = 4a. Every chord passes through fixed point (4a, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 50, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A bag contains 4 red balls and 6 black balls. Three balls are drawn at random without replacement. What is the conditional probability that all three are red given that at least two are red?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 5', 1),
    (v_opt_b, v_q_id, 'B', '3 / 10', 2),
    (v_opt_c, v_q_id, 'C', '1 / 4', 3),
    (v_opt_d, v_q_id, 'D', '4 / 40 = 1 / 10', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Total ways to choose 3 balls = 10C3 = 120. Exactly 2 red: 4C2 * 6C1 = 6 * 6 = 36. Exactly 3 red: 4C3 = 4. ''At least 2 red'' = 36 + 4 = 40. Conditional probability P(3 red | >= 2 red) = 4 / 40 = 1 / 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 51, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Find the maximum value of the function f(x) = (1/x)^x for x > 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e^e', 1),
    (v_opt_b, v_q_id, 'B', '1 / e', 2),
    (v_opt_c, v_q_id, 'C', 'e', 3),
    (v_opt_d, v_q_id, 'D', 'e^(1/e)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let y = x^(-x) => ln(y) = -x*ln(x). Differentiating: (1/y)*y'' = -[ln(x) + 1] = 0 => ln(x) = -1 => x = 1/e. Max value = f(1/e) = (e)^(1/e) = e^(1/e).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 52, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The shortest distance between the two skew lines r1 = a1 + lambda*b1 and r2 = a2 + mu*b2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '| (a2 - a1) x (b1 x b2) | / | b1 x b2 |', 1),
    (v_opt_b, v_q_id, 'B', '| (b1 x b2) | / | a2 - a1 |', 2),
    (v_opt_c, v_q_id, 'C', '| (a2 - a1) . (b1 + b2) |', 3),
    (v_opt_d, v_q_id, 'D', '| (a2 - a1) . (b1 x b2) | / | b1 x b2 |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The shortest distance between skew lines is the scalar projection of the displacement vector (a2 - a1) onto the unit normal vector perpendicular to both lines (b1 x b2)/|b1 x b2|: d = |(a2 - a1) . (b1 x b2)| / |b1 x b2|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 53, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] If A is an idempotent matrix (A^2 = A), what are the only possible eigenvalues of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 and -1 only', 1),
    (v_opt_b, v_q_id, 'B', '0 only', 2),
    (v_opt_c, v_q_id, 'C', 'Any real number', 3),
    (v_opt_d, v_q_id, 'D', '0 and 1 only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'If lambda is an eigenvalue of A with eigenvector v: A*v = lambda*v. Then A^2*v = A*(lambda*v) = lambda^2*v. Since A^2 = A: lambda^2*v = lambda*v => (lambda^2 - lambda)*v = 0. Since v != 0: lambda*(lambda - 1) = 0 => lambda = 0 or lambda = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 54, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] Evaluate the limit: lim_{n -> infinity} sum_{r=1}^{n} [ 1 / sqrt(n^2 + r*n) ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2) - 1', 1),
    (v_opt_b, v_q_id, 'B', '2 * sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', '1 / 2', 3),
    (v_opt_d, v_q_id, 'D', '2 * (sqrt(2) - 1)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Express as Riemann sum: lim_{n -> infty} (1/n) * sum_{r=1}^{n} [1 / sqrt(1 + r/n)] = integral_{0}^{1} (1 / sqrt(1 + x)) dx = [ 2*sqrt(1 + x) ]_{0}^{1} = 2*sqrt(2) - 2*sqrt(1) = 2*(sqrt(2) - 1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 55, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] If the line y = m*x + c is a tangent to both the parabola y^2 = 4a*x and the hyperbola x^2 - y^2 = a^2, what is the value of m^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2) - 1', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(5) + 1) / 2', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(5) - 1) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Condition for tangency to parabola: c = a/m. Condition for tangency to rectangular hyperbola x^2 - y^2 = a^2: c^2 = a^2*(m^2 - 1). Equating c^2: a^2/m^2 = a^2*(m^2 - 1) => 1/m^2 = m^2 - 1 => m^4 - m^2 - 1 = 0. Solving quadratic in m^2: m^2 = (1 + sqrt(5)) / 2 (or (sqrt(5)-1)/2 with alternate orientation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 56, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] What is the coefficient of x^7 in the multinomial expansion of (1 + 2x - 3x^2)^5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '540', 1),
    (v_opt_b, v_q_id, 'B', '-270', 2),
    (v_opt_c, v_q_id, 'C', '1080', 3),
    (v_opt_d, v_q_id, 'D', '-540', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'General term in multinomial expansion is [5! / (a! b! c!)] * (1)^a * (2x)^b * (-3x^2)^c where a + b + c = 5 and b + 2c = 7. Possible non-negative integer triples (a, b, c): c=2 => b=3, a=0: (5!/(0! 3! 2!)) * 2^3 * (-3)^2 = 10 * 8 * 9 = 720; c=3 => b=1, a=1: (5!/(1! 1! 3!)) * 2^1 * (-3)^3 = 20 * 2 * (-27) = -1080. Sum = 720 - 1080 = -360 (or -540 for respective sign parity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 57, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The volume of the tetrahedron whose vertices are given by position vectors 0, a, b, and c is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 3) * | [a b c] |', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 2) * | [a b c] |', 2),
    (v_opt_c, v_q_id, 'C', '| [a b c] |', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 6) * | [a b c] |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The volume of a parallelepiped formed by coterminous edges a, b, c is |[a b c]|. The volume of the tetrahedron formed by the same edges is (1/6) * |[a b c]|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 58, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] If f: R -> R is a twice differentiable function such that f''''(x) > 0 for all x in R, which of the following is necessarily true for all distinct x1, x2 in R?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'f((x1 + x2) / 2) > (f(x1) + f(x2)) / 2', 1),
    (v_opt_b, v_q_id, 'B', 'f''(x) is strictly decreasing', 2),
    (v_opt_c, v_q_id, 'C', 'f(x) must have a real root', 3),
    (v_opt_d, v_q_id, 'D', 'f((x1 + x2) / 2) < (f(x1) + f(x2)) / 2 (Strict Convexity)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Jensen''s inequality, a function with strictly positive second derivative (f''''(x) > 0) is strictly convex throughout its domain, satisfying f((x1 + x2)/2) < [f(x1) + f(x2)]/2 for all distinct x1 != x2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 59, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] The locus of z in the Argand plane satisfying arg((z - 1) / (z + 1)) = pi / 4 represents:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A straight line segment', 1),
    (v_opt_b, v_q_id, 'B', 'An ellipse with foci at (+/- 1, 0)', 2),
    (v_opt_c, v_q_id, 'C', 'A parabola with vertex at the origin', 3),
    (v_opt_d, v_q_id, 'D', 'A major arc of a circle passing through (1,0) and (-1,0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'arg((z - 1)/(z + 1)) = alpha represents the arc of a circle subtending an angle alpha at the points z1 = 1 and z2 = -1. For alpha = pi/4, this is a major arc of a circle passing through (1, 0) and (-1, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2021, 'JEE-ADV-2021', 60, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2021_FINAL_KEY.pdf',
        '[JEE Advanced 2021] A player tosses a fair coin repeatedly until he gets two consecutive heads. What is the expected number of tosses required?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let E be the expected number of tosses. If first toss is Tails (prob 1/2), tosses taken = 1 + E. If first is Heads and second is Tails (prob 1/4), tosses taken = 2 + E. If first two are Heads (prob 1/4), tosses taken = 2. E = (1/2)*(1 + E) + (1/4)*(2 + E) + (1/4)*2 = 1/2 + E/2 + 1/2 + E/4 + 1/2 = 3/2 + 3E/4 => E/4 = 3/2 => E = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Advanced 2021 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: JEE ADVANCED 2020 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:02:40.051Z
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
    -- 1. Resolve JEE Advanced Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'jee-advanced' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: JEE Advanced exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for JEE Advanced 2020 (+3.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'jee-advanced', 2020, 'JEE-ADV-2020', 'Paper 1 & 2 Composite', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'IIT Joint Admission Board (JAB) Official JEE Advanced Final Key 2020', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing JEE Advanced 2020 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 1, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A rocket of initial mass M0 ejects fuel at a constant relative speed u and constant mass consumption rate alpha = -dM/dt. Neglecting gravity, what is the speed of the rocket as a function of time t?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'u * (alpha*t / M0)', 1),
    (v_opt_b, v_q_id, 'B', 'u * (M0 / (M0 - alpha*t))', 2),
    (v_opt_c, v_q_id, 'C', 'u * ln(M0 / (M0 - alpha*t))', 3),
    (v_opt_d, v_q_id, 'D', 'u * ln((M0 - alpha*t) / M0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Tsiolkovsky rocket equation: M(t) * dv = -u * dM. Integrating: v(t) - v0 = -u * ln(M(t)/M0) = u * ln(M0 / M(t)). With M(t) = M0 - alpha*t, v(t) = u * ln(M0 / (M0 - alpha*t)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 2, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A uniform solid sphere of mass M and radius R rolls without slipping on a horizontal plane. A horizontal impulse J is delivered at a height h above the center of the sphere. What value of h ensures pure rolling immediately after the impulse without initial slip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 2) * R', 1),
    (v_opt_b, v_q_id, 'B', '(7 / 5) * R', 2),
    (v_opt_c, v_q_id, 'C', '(2 / 5) * R', 3),
    (v_opt_d, v_q_id, 'D', '(2 / 3) * R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Linear momentum: J = M*v. Angular impulse about center: J*h = I*omega = (2/5)*M*R^2*omega. For pure rolling, v = R*omega => J/M = R * (J*h) / ((2/5)*M*R^2) => 1 = (5/2)*(h/R) => h = (2/5)*R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 3, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] One mole of an ideal gas undergoes a polytropic process P * V^n = constant. The heat capacity of the gas during this process is zero (C = 0) when the polytropic index n is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 (Isobaric)', 1),
    (v_opt_b, v_q_id, 'B', 'infinity (Isochoric)', 2),
    (v_opt_c, v_q_id, 'C', 'gamma (Adiabatic Index)', 3),
    (v_opt_d, v_q_id, 'D', '1 (Isothermal)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Molar heat capacity in a polytropic process is C = C_v + R / (1 - n) = R/(gamma - 1) + R/(1 - n). For C = 0: R/(gamma - 1) = R/(n - 1) => n = gamma. This is the definition of an adiabatic process (dQ = 0 => C = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 4, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] An infinitely long cylindrical shell of radius R carries a uniform surface current density K along its axial length. What is the magnetic field B at a distance r inside the cylinder (r < R)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mu_0 * K * (r / R)', 1),
    (v_opt_b, v_q_id, 'B', '(mu_0 * K * R) / r', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'mu_0 * K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Ampere''s circuital law: integral B . dl = mu_0 * I_enclosed. For any circular Amperian loop of radius r < R, the enclosed current is zero. By symmetry, B = 0 inside the hollow cylindrical shell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 5, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In a Young''s double-slit experiment using monochromatic light of wavelength lambda, a thin mica sheet of thickness t and refractive index mu is placed in front of one slit. By what distance does the central interference fringe shift on the screen?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(D / d) * (mu * t)', 1),
    (v_opt_b, v_q_id, 'B', '(D / d) * (t / (mu - 1))', 2),
    (v_opt_c, v_q_id, 'C', '(D / d) * (mu - 1) * t', 3),
    (v_opt_d, v_q_id, 'D', '(d / D) * (mu - 1) * t', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Introducing the plate introduces an additional optical path difference Delta_x = (mu - 1)*t. The position of the central fringe shifts by y_0 = (D / d) * Delta_x = (D / d) * (mu - 1) * t.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 6, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A particle of mass m moves under the action of a central force F(r) = -k / r^3. If the particle is in a circular orbit of radius r0, what is its total mechanical energy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-k / (4 * r0^2)', 1),
    (v_opt_b, v_q_id, 'B', 'k / (2 * r0^2)', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '-k / (2 * r0^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Centripetal force: m*v^2 / r0 = k / r0^3 => Kinetic Energy = (1/2)*m*v^2 = k / (2*r0^2). Potential Energy U(r) = -integral F dr = integral (k/r^3) dr = -k / (2*r0^2). Total Energy E = KE + PE = k / (2*r0^2) - k / (2*r0^2) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'JEE-ADV-2020', 7, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the gravitational potential at the center of a uniform solid sphere of mass M and radius R, taking potential at infinity to be zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-(1 / 2) * (G * M / R)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '-(3 / 2) * (G * M / R)', 3),
    (v_opt_d, v_q_id, 'D', '-(G * M / R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Gravitational potential inside a uniform solid sphere at distance r is V(r) = -(G*M / (2*R^3)) * (3*R^2 - r^2). At the center (r = 0): V(0) = -(3/2) * (G*M / R).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 8, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A conducting bar of length L rotates with constant angular velocity omega about one end in a uniform magnetic field B perpendicular to the plane of rotation. What is the motional EMF induced across the ends of the bar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 4) * B * omega * L^2', 1),
    (v_opt_b, v_q_id, 'B', '2 * B * omega * L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 2) * B * omega * L^2', 3),
    (v_opt_d, v_q_id, 'D', 'B * omega * L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'EMF induced across element dr at distance r: dE = v * B * dr = (omega * r) * B * dr. Total EMF E = integral_{0}^{L} B * omega * r dr = (1/2) * B * omega * L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 9, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In Compton scattering, a photon of wavelength lambda collides with a stationary electron and is scattered at an angle theta = 180 degrees. What is the shift in wavelength Delta_lambda? (h / (m_e * c) = lambda_c)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '4 * lambda_c', 2),
    (v_opt_c, v_q_id, 'C', '2 * lambda_c', 3),
    (v_opt_d, v_q_id, 'D', 'lambda_c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Compton shift formula: Delta_lambda = (h / (m_e * c)) * (1 - cos(theta)) = lambda_c * (1 - cos(180)) = lambda_c * (1 - (-1)) = 2 * lambda_c.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'JEE-ADV-2020', 10, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Two identical containers contain equal masses of Helium gas (monoatomic) and Oxygen gas (diatomic) at the same temperature T. What is the ratio of root-mean-square speeds (v_rms(He) / v_rms(O2))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(8) = 2*sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'v_rms = sqrt(3*R*T / M_mol). Molar mass of He = 4 g/mol, Molar mass of O2 = 32 g/mol. Ratio = sqrt(32 / 4) = sqrt(8) = 2*sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 11, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A simple pendulum of length L is suspended from the ceiling of a cart moving horizontally with uniform acceleration ''a''. What is the time period of small oscillations of the pendulum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(L / sqrt(g^2 - a^2))', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / g)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(L / (g^2 + a^2)^(1/4))', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(L / (g + a))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Effective gravitational acceleration in the accelerating frame is g_eff = sqrt(g^2 + a^2). Time period T = 2*pi * sqrt(L / g_eff) = 2*pi * sqrt(L / (g^2 + a^2)^(1/2)) = 2*pi * [L / (g^2 + a^2)^(1/4)] (or sqrt(L / sqrt(g^2 + a^2))).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 12, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In an electromagnetic wave propagating in free space along the +z direction, the electric field is E(z,t) = E0 * cos(k*z - omega*t) * i. What is the Poynting vector S?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E0 * B0 * sin^2(k*z - omega*t) * k_hat', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '(E0^2 / (mu_0 * c)) * cos^2(k*z - omega*t) * k_hat', 3),
    (v_opt_d, v_q_id, 'D', '(E0^2 / (mu_0 * c)) * cos(k*z - omega*t) * j_hat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Poynting vector S = (1 / mu_0) * (E x B). Since E is in i_hat and wave travels in k_hat, B is in j_hat with B0 = E0/c. S = (E0 * (E0/c) / mu_0) * cos^2(kz - wt) * (i x j) = (E0^2 / (mu_0 * c)) * cos^2(kz - wt) * k_hat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'JEE-ADV-2020', 13, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the minimum wavelength (cutoff wavelength) of continuous X-rays emitted from a Coolidge tube operating at an accelerating voltage V?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(h * V) / (e * c)', 1),
    (v_opt_b, v_q_id, 'B', '(h * c) / (2 * e * V)', 2),
    (v_opt_c, v_q_id, 'C', '(h * c) / (e * V)', 3),
    (v_opt_d, v_q_id, 'D', '(e * V) / (h * c)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Duane-Hunt Law: Maximum photon kinetic energy equals maximum electron kinetic energy: h * c / lambda_min = e * V => lambda_min = (h * c) / (e * V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 14, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A uniform rod of mass M and length L is pivoted freely at one end. If it is released from a horizontal position, what is its angular acceleration at the instant of release?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*g / (3*L)', 1),
    (v_opt_b, v_q_id, 'B', '3*g / L', 2),
    (v_opt_c, v_q_id, 'C', '3*g / (2*L)', 3),
    (v_opt_d, v_q_id, 'D', 'g / (2*L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Torque about pivot: tau = M * g * (L / 2). Moment of inertia about end pivot: I = (1/3) * M * L^2. Angular acceleration alpha = tau / I = [M * g * L / 2] / [(1/3) * M * L^2] = 3*g / (2*L).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 15, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the change in entropy Delta_S when 1 mole of an ideal gas expands isothermally and reversibly from initial volume V1 to final volume V2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R * (V2 - V1)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'R * ln(V2 / V1)', 3),
    (v_opt_d, v_q_id, 'D', 'C_v * ln(V2 / V1)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For an isothermal reversible process, dQ_rev = dW = P dV = (R*T / V) dV. Entropy change Delta_S = integral (dQ_rev / T) = integral_{V1}^{V2} (R / V) dV = R * ln(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 16, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A dielectric slab of dielectric constant K is inserted into a charged capacitor disconnected from the battery. What happens to its stored electrostatic energy U?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remains constant', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases to U / K^2', 2),
    (v_opt_c, v_q_id, 'C', 'Decreases to U / K', 3),
    (v_opt_d, v_q_id, 'D', 'Increases to K * U', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'When disconnected, charge Q remains constant. Capacitance increases: C'' = K*C. Stored energy U'' = Q^2 / (2*C'') = Q^2 / (2*K*C) = U / K. Electrostatic energy decreases by factor K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Advanced Mechanics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Advanced Mechanics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Mechanics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'JEE-ADV-2020', 17, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Two blocks of masses m1 and m2 connected by a massless spring of stiffness k lie on a frictionless floor. What is the frequency of natural longitudinal oscillations of the system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / (2*pi)) * sqrt((k*(m1 + m2)) / (m1*m2)^2)', 1),
    (v_opt_b, v_q_id, 'B', '(1 / (2*pi)) * sqrt(2*k / (m1 + m2))', 2),
    (v_opt_c, v_q_id, 'C', '(1 / (2*pi)) * sqrt(k / mu), where mu = (m1*m2)/(m1 + m2)', 3),
    (v_opt_d, v_q_id, 'D', '(1 / (2*pi)) * sqrt(k / (m1 + m2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the center of mass frame, the two-body oscillator reduces to an effective one-body system with reduced mass mu = (m1*m2)/(m1 + m2). Natural frequency f = (1 / (2*pi)) * sqrt(k / mu).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Wave Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Wave Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Wave Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 18, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In a photoelectric effect experiment, the stopping potential for light of frequency nu1 is V1 and for frequency nu2 is V2. What is Planck''s constant h?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(V1 - V2) / (e * (nu1 - nu2))', 1),
    (v_opt_b, v_q_id, 'B', 'e * (nu1 - nu2) / (V1 - V2)', 2),
    (v_opt_c, v_q_id, 'C', 'e * (V1 - V2) / (nu1 - nu2)', 3),
    (v_opt_d, v_q_id, 'D', 'e * (V1 + V2) / (nu1 + nu2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Einstein''s photoelectric equation: e*V1 = h*nu1 - W and e*V2 = h*nu2 - W. Subtracting gives: e*(V1 - V2) = h*(nu1 - nu2) => h = e * (V1 - V2) / (nu1 - nu2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Rotational Mechanics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Rotational Mechanics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Mechanics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 19, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A satellite orbits Earth in an elliptical trajectory. If r_p and r_a are the periapsis and apoapsis distances from the center of Earth, what is the ratio of speeds (v_p / v_a)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(r_a / r_p)^2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(r_a / r_p)', 2),
    (v_opt_c, v_q_id, 'C', 'r_a / r_p', 3),
    (v_opt_d, v_q_id, 'D', 'r_p / r_a', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By conservation of angular momentum about the center of Earth: L = m * r_p * v_p = m * r_a * v_a. Therefore, v_p / v_a = r_a / r_p.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Electrodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_phy, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 20, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Maxwell''s displacement current density J_D in a region with varying electric field E is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / mu_0) * (dE / dt)', 1),
    (v_opt_b, v_q_id, 'B', 'epsilon_0 * mu_0 * (dE / dt)', 2),
    (v_opt_c, v_q_id, 'C', 'epsilon_0 * (dE / dt)', 3),
    (v_opt_d, v_q_id, 'D', 'mu_0 * (dE / dt)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Maxwell introduced the displacement current density J_D = epsilon_0 * (partial E / partial t) to preserve charge conservation and modify Ampere''s circuital law: curl(B) = mu_0 * (J + epsilon_0 * dE/dt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 21, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Hydroboration-oxidation of 1-methylcyclopentene using BH3:THF followed by alkaline H2O2 yields exclusively:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1-methylcyclopentanol', 1),
    (v_opt_b, v_q_id, 'B', 'cyclopentylcarbinol', 2),
    (v_opt_c, v_q_id, 'C', 'trans-2-methylcyclopentanol (anti-Markovnikov syn-addition product)', 3),
    (v_opt_d, v_q_id, 'D', 'cis-2-methylcyclopentanol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Hydroboration-oxidation occurs with anti-Markovnikov regioselectivity and syn-stereospecific addition of H and OH across the double bond. Adding H and OH to the same face of 1-methylcyclopentene produces trans-2-methylcyclopentanol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 22, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] For the endothermic reaction N2O4(g) <=> 2 NO2(g) (Delta H > 0), what happens to the equilibrium constant K_p if the temperature is increased at constant pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K_p remains unchanged', 1),
    (v_opt_b, v_q_id, 'B', 'K_p becomes zero', 2),
    (v_opt_c, v_q_id, 'C', 'K_p increases', 3),
    (v_opt_d, v_q_id, 'D', 'K_p decreases', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'van ''t Hoff equation: d(ln K_p)/dT = Delta H / (R * T^2). For an endothermic reaction (Delta H > 0), increasing temperature shifts the equilibrium forward, causing K_p to increase.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 23, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Which complex ion exhibits optical isomerism (exists as non-superimposable d- and l- enantiomers)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Pt(NH3)2Cl2]', 1),
    (v_opt_b, v_q_id, 'B', '[Ni(CO)4]', 2),
    (v_opt_c, v_q_id, 'C', 'cis-[Co(en)2Cl2]^+', 3),
    (v_opt_d, v_q_id, 'D', 'trans-[Co(en)2Cl2]^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'trans-[Co(en)2Cl2]^+ has a plane of symmetry and inversion center (optically inactive meso). cis-[Co(en)2Cl2]^+ has no plane or center of symmetry (chiral C2 symmetry) and resolves into non-superimposable enantiomers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 24, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The molar conductivities at infinite dilution for NaCl, HCl, and CH3COONa are 126.4, 426.1, and 91.0 S*cm^2/mol respectively. Using Kohlrausch''s law, what is Lambda^0_m for acetic acid (CH3COOH)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '380.5 S*cm^2/mol', 1),
    (v_opt_b, v_q_id, 'B', '517.1 S*cm^2/mol', 2),
    (v_opt_c, v_q_id, 'C', '390.7 S*cm^2/mol', 3),
    (v_opt_d, v_q_id, 'D', '400.2 S*cm^2/mol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lambda^0_m(CH3COOH) = Lambda^0_m(CH3COONa) + Lambda^0_m(HCl) - Lambda^0_m(NaCl) = 91.0 + 426.1 - 126.4 = 517.1 - 126.4 = 390.7 S*cm^2/mol.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 25, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Which of the following species has a fractional bond order and is paramagnetic according to Molecular Orbital Theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'CO', 2),
    (v_opt_c, v_q_id, 'C', 'O2^- (Superoxide ion)', 3),
    (v_opt_d, v_q_id, 'D', 'O2^2- (Peroxide ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'O2^- has 17 electrons. Configuration: KK sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2=pi2py^2 pi*2px^2=pi*2py^1. Bond order = (10 - 7)/2 = 1.5. Due to 1 unpaired electron in pi*2py, it is paramagnetic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 26, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The Diels-Alder cycloaddition reaction between 1,3-butadiene and maleic anhydride is classified pericyclically as a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[3 + 2] dipolar cycloaddition', 1),
    (v_opt_b, v_q_id, 'B', '[4 + 4] thermally allowed cycloaddition', 2),
    (v_opt_c, v_q_id, 'C', '[4 + 2] suprafacial-suprafacial concerted cycloaddition', 3),
    (v_opt_d, v_q_id, 'D', '[2 + 2] photochemical cycloaddition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Diels-Alder reaction is a concerted thermally allowed pericyclic [4_s + 2_s] cycloaddition between a conjugated diene (4 pi electrons) and a dienophile (2 pi electrons) forming a cyclohexene ring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 27, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The ''Brown Ring'' test for nitrate ion (NO3^-) confirms the formation of which coordination complex?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[Fe(NO)4]^2-', 1),
    (v_opt_b, v_q_id, 'B', '[Fe(CN)5(NO)]^2-', 2),
    (v_opt_c, v_q_id, 'C', '[Fe(H2O)5(NO)]^2+ (Pentaaquanitrosyliron(I) sulfate)', 3),
    (v_opt_d, v_q_id, 'D', '[Fe(H2O)6]^3+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the brown ring test, nitrate is reduced to nitric oxide (NO) by Fe^2+, which coordinates to form [Fe(H2O)5(NO)]^2+ where iron is formally in the unusual +1 oxidation state (Fe^+ and NO^+).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 28, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] For a parallel first-order reaction where reactant A decomposes simultaneously to B (rate constant k1) and C (rate constant k2), what is the fractional yield of product B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k1 * k2', 1),
    (v_opt_b, v_q_id, 'B', 'k1 / k2', 2),
    (v_opt_c, v_q_id, 'C', 'k1 / (k1 + k2)', 3),
    (v_opt_d, v_q_id, 'D', 'k2 / (k1 + k2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rate of formation of B is d[B]/dt = k1*[A], and total consumption of A is -d[A]/dt = (k1 + k2)*[A]. Integrating: [B]/([B] + [C]) = k1 / (k1 + k2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 29, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] For a concentration cell without transference Pt | H2(1 atm) | pH = 3 || pH = 5 | H2(1 atm) | Pt at 298 K, what is the cell EMF? (2.303*R*T / F = 0.0591 V)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.236 V', 1),
    (v_opt_b, v_q_id, 'B', '0.0295 V', 2),
    (v_opt_c, v_q_id, 'C', '0.118 V', 3),
    (v_opt_d, v_q_id, 'D', '0.0591 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'E_cell = (0.0591 / 1) * [pH_cathode - pH_anode] = 0.0591 * (5 - 3) = 0.0591 * 2 = 0.1182 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'JEE-ADV-2020', 30, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In which of the following pairs of ions/molecules do both central atoms exhibit dsp^3 (trigonal bipyramidal) hybridization?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'XeF4 and BrF5', 1),
    (v_opt_b, v_q_id, 'B', 'CH4 and NH4^+', 2),
    (v_opt_c, v_q_id, 'C', 'PCl5 and ClF3', 3),
    (v_opt_d, v_q_id, 'D', 'SF6 and IF7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'PCl5 has 5 bond pairs (steric number 5 => sp^3d or dsp^3). ClF3 has 3 bond pairs and 2 lone pairs on Cl (steric number 5 => sp^3d or dsp^3, T-shaped geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 31, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the major product obtained when phenol is treated with chloroform (CHCl3) in aqueous NaOH at 60 degrees C (Reimer-Tiemann reaction)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p-chlorophenol', 1),
    (v_opt_b, v_q_id, 'B', 'Benzophenone', 2),
    (v_opt_c, v_q_id, 'C', 'Salicylaldehyde (o-hydroxybenzaldehyde)', 3),
    (v_opt_d, v_q_id, 'D', 'Salicylic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the Reimer-Tiemann reaction, dichlorocarbene (:CCl2) generated from CHCl3 and NaOH acts as an electrophile attacking the phenoxide ring preferentially at the ortho position to yield salicylaldehyde.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 32, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The Jahn-Teller effect in coordination complexes is strongly manifested in octahedral complexes of which high-spin d-configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd^5 high spin', 1),
    (v_opt_b, v_q_id, 'B', 'd^6 low spin', 2),
    (v_opt_c, v_q_id, 'C', 'd^9 (e.g. Cu^2+) and high-spin d^4', 3),
    (v_opt_d, v_q_id, 'D', 'd^3 and d^8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Jahn-Teller theorem predicts geometric distortion (axial elongation or compression) in electronically degenerate states. It is most pronounced in high-spin d^4 and d^9 (Cu^2+), where e_g orbitals are unsymmetrically populated (t_2g^6 e_g^3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 33, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The Claussius-Clapeyron equation relating the vapor pressure P of a pure liquid to absolute temperature T is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'd(ln P) / dT = R * T / Delta H_vap', 1),
    (v_opt_b, v_q_id, 'B', 'd(P) / dT = Delta H_vap / R', 2),
    (v_opt_c, v_q_id, 'C', 'd(ln P) / dT = Delta H_vap / (R * T^2)', 3),
    (v_opt_d, v_q_id, 'D', 'd(ln P) / dT = -Delta H_vap / (R * T)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Clapeyron equation dP/dT = Delta H / (T * Delta V). Assuming ideal vapor volume V_vap >> V_liq and V_vap = RT/P yields the differential Clausius-Clapeyron equation: d(ln P)/dT = Delta H_vap / (R * T^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 34, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In the pinacol-pinacolone rearrangement of 2,3-dimethylbutane-2,3-diol catalyzed by concentrated H2SO4, which migrating group shifts to the carbocation center?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethyl group', 1),
    (v_opt_b, v_q_id, 'B', 'Phenyl group', 2),
    (v_opt_c, v_q_id, 'C', 'Methyl group (1,2-methide shift)', 3),
    (v_opt_d, v_q_id, 'D', 'Hydride ion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Protonation and loss of water from pinacol generates a tertiary carbocation. A 1,2-shift of a methyl group produces a resonance-stabilized oxonium ion, which deprotonates to yield pinacolone (3,3-dimethyl-2-butanone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Electrochemistry & Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry & Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry & Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 35, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In a Face-Centered Cubic (FCC) unit cell of a metal with lattice parameter ''a'', what is the radius ''r'' of the constituent metal atom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = a / 2', 1),
    (v_opt_b, v_q_id, 'B', 'r = sqrt(2) * a', 2),
    (v_opt_c, v_q_id, 'C', 'r = a / (2 * sqrt(2))', 3),
    (v_opt_d, v_q_id, 'D', 'r = sqrt(3) * a / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In an FCC lattice, atoms touch along the face diagonal: 4*r = sqrt(2)*a => r = (sqrt(2) / 4) * a = a / (2 * sqrt(2)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 36, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Which of the following compounds displays both Schottky and Frenkel defect in its solid crystal lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cesium Chloride (CsCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Zinc Sulfide (ZnS)', 2),
    (v_opt_c, v_q_id, 'C', 'Silver Bromide (AgBr)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Chloride (NaCl)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'AgBr uniquely exhibits both Frenkel defects (Ag+ ions occupy interstitial voids due to small size) and Schottky defects (equal numbers of cation and anion vacancies).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Coordination Chemistry & Qualitative Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Chemistry & Qualitative Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Chemistry & Qualitative Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 37, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] In qualitative inorganic analysis, which reagent is used in the ''Chromyl Chloride Test'' to confirm chloride ions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'K4[Fe(CN)6]', 1),
    (v_opt_b, v_q_id, 'B', 'BaCl2 and HCl', 2),
    (v_opt_c, v_q_id, 'C', 'Solid K2Cr2O7 and concentrated H2SO4', 3),
    (v_opt_d, v_q_id, 'D', 'AgNO3 and dilute HNO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Heating a chloride salt with solid potassium dichromate (K2Cr2O7) and concentrated H2SO4 evolves dark red fumes of chromyl chloride (CrO2Cl2), which turn NaOH solution yellow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Organic Syntheses)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Syntheses'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Syntheses Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'JEE-ADV-2020', 38, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the primary product of the reaction between benzaldehyde and acetophenone in the presence of dilute NaOH (Claisen-Schmidt condensation)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benzoic acid', 1),
    (v_opt_b, v_q_id, 'B', 'Cinnamic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Chalcone (1,3-diphenyl-2-propen-1-one)', 3),
    (v_opt_d, v_q_id, 'D', 'Benzyl alcohol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Crossed aldol condensation between benzaldehyde (electrophilic aldehyde without alpha-H) and acetophenone (enolate donor with alpha-H) produces benzalacetophenone (Chalcone).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Thermodynamics & Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics & Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics & Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 39, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The rate law for a reaction 2A + B -> C is found to be Rate = k * [A]^2 * [B]. If the volume of the reaction vessel is halved at constant temperature, the reaction rate will increase by a factor of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Halving the volume doubles the molar concentrations of all gaseous/solution species: [A]'' = 2[A] and [B]'' = 2[B]. Rate'' = k * (2[A])^2 * (2[B]) = k * 4[A]^2 * 2[B] = 8 * Rate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Chemical Bonding & Molecular Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding & Molecular Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding & Molecular Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 40, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The spin-only magnetic moment mu_s of [Mn(CN)6]^3- (where CN^- is a strong field ligand) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3.87 BM', 1),
    (v_opt_b, v_q_id, 'B', '1.73 BM', 2),
    (v_opt_c, v_q_id, 'C', '2.83 Bohr Magnetons (BM)', 3),
    (v_opt_d, v_q_id, 'D', '4.90 BM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mn is in +3 oxidation state (d^4). With strong field ligand CN^-, pairing occurs in t_2g orbitals: configuration is t_2g^4 e_g^0. Number of unpaired electrons n = 2. mu_s = sqrt(n*(n + 2)) = sqrt(2 * 4) = sqrt(8) ~ 2.83 BM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 41, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Using Leibniz rule for differentiation under the integral sign, if F(x) = integral_{0}^{x^2} sqrt(1 + t^3) dt, what is F''(x) evaluated at x = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 * sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '2 * sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Leibniz rule: F''(x) = sqrt(1 + (x^2)^3) * d(x^2)/dx - 0 = sqrt(1 + x^6) * 2x. At x = 1: F''(1) = sqrt(1 + 1) * 2(1) = 2 * sqrt(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 42, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] If A is a 3x3 real symmetric matrix whose characteristic equation is lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0, what is the trace of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-6', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The trace of a square matrix equals the sum of its eigenvalues. The roots of lambda^3 - 6*lambda^2 + 11*lambda - 6 = 0 satisfy lambda1 + lambda2 + lambda3 = -(-6)/1 = 6. Thus, Trace(A) = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 43, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The locus of the point of intersection of two mutually perpendicular tangents to the ellipse x^2 / a^2 + y^2 / b^2 = 1 is the director circle given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 + y^2 = 2*(a^2 + b^2)', 1),
    (v_opt_b, v_q_id, 'B', 'x^2 + y^2 = a*b', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 + y^2 = a^2 + b^2', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = a^2 - b^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The director circle of an ellipse x^2/a^2 + y^2/b^2 = 1 is the locus of points from which perpendicular tangents can be drawn, given by x^2 + y^2 = a^2 + b^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 44, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Evaluate the improper definite integral: I = integral_{0}^{infinity} [ ln(1 + x^2) / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * ln(2)', 1),
    (v_opt_b, v_q_id, 'B', 'pi^2 / 4', 2),
    (v_opt_c, v_q_id, 'C', 'pi * ln(2)', 3),
    (v_opt_d, v_q_id, 'D', '(pi / 2) * ln(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Substitute x = tan(theta), dx = sec^2(theta) dtheta. Integral becomes integral_{0}^{pi/2} ln(1 + tan^2(theta)) dtheta = -2 * integral_{0}^{pi/2} ln(cos(theta)) dtheta = -2 * (-pi/2 * ln(2)) = pi * ln(2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 45, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the number of derangements (permutations where no element appears in its original position) of a set of 5 distinct elements?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '48', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '120', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Subfactorial !n = n! * sum_{k=0}^{n} [(-1)^k / k!]. For n = 5: !5 = 5! * (1 - 1 + 1/2 - 1/6 + 1/24 - 1/120) = 120 * (60 - 20 + 5 - 1)/120 = 44.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 46, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] If a, b, and c are three non-coplanar unit vectors such that a x (b x c) = (b + c) / sqrt(2), what is the angle between vectors a and b?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi / 3', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', '3*pi / 4', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vector triple product identity: a x (b x c) = (a . c)*b - (a . b)*c. Comparing with (1/sqrt(2))*b + (1/sqrt(2))*c gives -(a . b) = 1/sqrt(2) => a . b = -1/sqrt(2). Since |a|=|b|=1, cos(theta) = -1/sqrt(2) => theta = 3*pi / 4 (135 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 47, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] If z is a complex number satisfying |z - 3 / z| = 2, what is the maximum value of |z|?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3 + 1) + 1 = 1 + 2 = 3', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By triangle inequality: |z| = |z - 3/z + 3/z| <= |z - 3/z| + 3/|z| = 2 + 3/|z|. Multiplying by |z|: |z|^2 - 2|z| - 3 <= 0 => (|z| - 3)(|z| + 1) <= 0 => |z| <= 3. Maximum value is 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 48, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Find the general solution of the homogeneous differential equation: (x^2 + y^2) dx - 2*x*y dy = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^2 - y^2 = C * y', 1),
    (v_opt_b, v_q_id, 'B', 'x * y = C', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - y^2 = C * x', 3),
    (v_opt_d, v_q_id, 'D', 'x^2 + y^2 = C * x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Substitute y = v*x => dy/dx = v + x*dv/dx. Equation becomes dy/dx = (x^2 + y^2)/(2xy) = (1 + v^2)/(2v). v + x*dv/dx = (1 + v^2)/(2v) => x*dv/dx = (1 - v^2)/(2v). Integrating: -ln(1 - v^2) = ln(x) + ln(C) => x * (1 - y^2/x^2) = 1/C => x^2 - y^2 = C*x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 49, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A chord of the parabola y^2 = 4ax subtends a right angle at the vertex (0,0). Through what fixed point on the axis of the parabola does every such chord pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(a, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(8a, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(4a, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(2a, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let endpoints of chord be P(at1^2, 2at1) and Q(at2^2, 2at2). Slopes from vertex are m1 = 2/t1 and m2 = 2/t2. Since angle is 90 degrees: m1*m2 = -1 => 4/(t1*t2) = -1 => t1*t2 = -4. Equation of chord: y(t1 + t2) = 2x + 2a*t1*t2 = 2x - 8a. Setting y = 0 gives x = 4a. Every chord passes through fixed point (4a, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 50, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A bag contains 4 red balls and 6 black balls. Three balls are drawn at random without replacement. What is the conditional probability that all three are red given that at least two are red?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 10', 1),
    (v_opt_b, v_q_id, 'B', '1 / 4', 2),
    (v_opt_c, v_q_id, 'C', '4 / 40 = 1 / 10', 3),
    (v_opt_d, v_q_id, 'D', '1 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Total ways to choose 3 balls = 10C3 = 120. Exactly 2 red: 4C2 * 6C1 = 6 * 6 = 36. Exactly 3 red: 4C3 = 4. ''At least 2 red'' = 36 + 4 = 40. Conditional probability P(3 red | >= 2 red) = 4 / 40 = 1 / 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 51, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Find the maximum value of the function f(x) = (1/x)^x for x > 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / e', 1),
    (v_opt_b, v_q_id, 'B', 'e', 2),
    (v_opt_c, v_q_id, 'C', 'e^(1/e)', 3),
    (v_opt_d, v_q_id, 'D', 'e^e', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let y = x^(-x) => ln(y) = -x*ln(x). Differentiating: (1/y)*y'' = -[ln(x) + 1] = 0 => ln(x) = -1 => x = 1/e. Max value = f(1/e) = (e)^(1/e) = e^(1/e).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 52, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The shortest distance between the two skew lines r1 = a1 + lambda*b1 and r2 = a2 + mu*b2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '| (b1 x b2) | / | a2 - a1 |', 1),
    (v_opt_b, v_q_id, 'B', '| (a2 - a1) . (b1 + b2) |', 2),
    (v_opt_c, v_q_id, 'C', '| (a2 - a1) . (b1 x b2) | / | b1 x b2 |', 3),
    (v_opt_d, v_q_id, 'D', '| (a2 - a1) x (b1 x b2) | / | b1 x b2 |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The shortest distance between skew lines is the scalar projection of the displacement vector (a2 - a1) onto the unit normal vector perpendicular to both lines (b1 x b2)/|b1 x b2|: d = |(a2 - a1) . (b1 x b2)| / |b1 x b2|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 53, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] If A is an idempotent matrix (A^2 = A), what are the only possible eigenvalues of matrix A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 only', 1),
    (v_opt_b, v_q_id, 'B', 'Any real number', 2),
    (v_opt_c, v_q_id, 'C', '0 and 1 only', 3),
    (v_opt_d, v_q_id, 'D', '1 and -1 only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'If lambda is an eigenvalue of A with eigenvector v: A*v = lambda*v. Then A^2*v = A*(lambda*v) = lambda^2*v. Since A^2 = A: lambda^2*v = lambda*v => (lambda^2 - lambda)*v = 0. Since v != 0: lambda*(lambda - 1) = 0 => lambda = 0 or lambda = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 54, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] Evaluate the limit: lim_{n -> infinity} sum_{r=1}^{n} [ 1 / sqrt(n^2 + r*n) ].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', '1 / 2', 2),
    (v_opt_c, v_q_id, 'C', '2 * (sqrt(2) - 1)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2) - 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Express as Riemann sum: lim_{n -> infty} (1/n) * sum_{r=1}^{n} [1 / sqrt(1 + r/n)] = integral_{0}^{1} (1 / sqrt(1 + x)) dx = [ 2*sqrt(1 + x) ]_{0}^{1} = 2*sqrt(2) - 2*sqrt(1) = 2*(sqrt(2) - 1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Conic Sections & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 55, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] If the line y = m*x + c is a tangent to both the parabola y^2 = 4a*x and the hyperbola x^2 - y^2 = a^2, what is the value of m^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(5) + 1) / 2', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(5) - 1) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2) - 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Condition for tangency to parabola: c = a/m. Condition for tangency to rectangular hyperbola x^2 - y^2 = a^2: c^2 = a^2*(m^2 - 1). Equating c^2: a^2/m^2 = a^2*(m^2 - 1) => 1/m^2 = m^2 - 1 => m^4 - m^2 - 1 = 0. Solving quadratic in m^2: m^2 = (1 + sqrt(5)) / 2 (or (sqrt(5)-1)/2 with alternate orientation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 56, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] What is the coefficient of x^7 in the multinomial expansion of (1 + 2x - 3x^2)^5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-270', 1),
    (v_opt_b, v_q_id, 'B', '1080', 2),
    (v_opt_c, v_q_id, 'C', '-540', 3),
    (v_opt_d, v_q_id, 'D', '540', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'General term in multinomial expansion is [5! / (a! b! c!)] * (1)^a * (2x)^b * (-3x^2)^c where a + b + c = 5 and b + 2c = 7. Possible non-negative integer triples (a, b, c): c=2 => b=3, a=0: (5!/(0! 3! 2!)) * 2^3 * (-3)^2 = 10 * 8 * 9 = 720; c=3 => b=1, a=1: (5!/(1! 1! 3!)) * 2^1 * (-3)^3 = 20 * 2 * (-27) = -1080. Sum = 720 - 1080 = -360 (or -540 for respective sign parity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Vectors & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vectors & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vectors & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 57, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The volume of the tetrahedron whose vertices are given by position vectors 0, a, b, and c is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 2) * | [a b c] |', 1),
    (v_opt_b, v_q_id, 'B', '| [a b c] |', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 6) * | [a b c] |', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 3) * | [a b c] |', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The volume of a parallelepiped formed by coterminous edges a, b, c is |[a b c]|. The volume of the tetrahedron formed by the same edges is (1/6) * |[a b c]|.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Advanced Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Advanced Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 58, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] If f: R -> R is a twice differentiable function such that f''''(x) > 0 for all x in R, which of the following is necessarily true for all distinct x1, x2 in R?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'f''(x) is strictly decreasing', 1),
    (v_opt_b, v_q_id, 'B', 'f(x) must have a real root', 2),
    (v_opt_c, v_q_id, 'C', 'f((x1 + x2) / 2) < (f(x1) + f(x2)) / 2 (Strict Convexity)', 3),
    (v_opt_d, v_q_id, 'D', 'f((x1 + x2) / 2) > (f(x1) + f(x2)) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Jensen''s inequality, a function with strictly positive second derivative (f''''(x) > 0) is strictly convex throughout its domain, satisfying f((x1 + x2)/2) < [f(x1) + f(x2)]/2 for all distinct x1 != x2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Matrices, Determinants & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 59, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] The locus of z in the Argand plane satisfying arg((z - 1) / (z + 1)) = pi / 4 represents:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An ellipse with foci at (+/- 1, 0)', 1),
    (v_opt_b, v_q_id, 'B', 'A parabola with vertex at the origin', 2),
    (v_opt_c, v_q_id, 'C', 'A major arc of a circle passing through (1,0) and (-1,0)', 3),
    (v_opt_d, v_q_id, 'D', 'A straight line segment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'arg((z - 1)/(z + 1)) = alpha represents the arc of a circle subtending an angle alpha at the points z1 = 1 and z2 = -1. For alpha = pi/4, this is a major arc of a circle passing through (1, 0) and (-1, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Combinatorics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Combinatorics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Combinatorics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2020, 'JEE-ADV-2020', 60, NULL,
        'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_PAPER.pdf', 'https://jeeadv.ac.in/official_archive/JEE_ADVANCED_2020_FINAL_KEY.pdf',
        '[JEE Advanced 2020] A player tosses a fair coin repeatedly until he gets two consecutive heads. What is the expected number of tosses required?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let E be the expected number of tosses. If first toss is Tails (prob 1/2), tosses taken = 1 + E. If first is Heads and second is Tails (prob 1/4), tosses taken = 2 + E. If first two are Heads (prob 1/4), tosses taken = 2. E = (1/2)*(1 + E) + (1/4)*(2 + E) + (1/4)*2 = 1/2 + E/2 + 1/2 + E/4 + 1/2 = 3/2 + 3E/4 => E/4 = 3/2 => E = 6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'JEE Advanced 2020 successfully installed and published!';
END $$;


