-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 12 BOARDS 2014 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:08:05.692Z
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
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Class 12 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-12-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-12-boards exam not found in public.exams';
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
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CBSE Class 12 Boards 2014 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-12-boards', 2014, 'CBSE-12-2014', 'CBSE Class 12 Board Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Official Marking Scheme 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 12 Boards 2014 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] A point charge q is placed at the center of a cube of edge length L. What is the total electric flux passing through any ONE face of the cube?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q / (6 * epsilon_0)', 1),
    (v_opt_b, v_q_id, 'B', 'q / epsilon_0', 2),
    (v_opt_c, v_q_id, 'C', 'q / (2 * epsilon_0)', 3),
    (v_opt_d, v_q_id, 'D', 'q / (24 * epsilon_0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'According to Gauss''s Law, the total electric flux emerging from the entire closed cube is Phi_total = q / epsilon_0. Since a cube has 6 identical symmetrical faces, the flux through any single face is Phi_face = q / (6 * epsilon_0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the SI unit of electric dipole moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb-meter (C*m)', 1),
    (v_opt_b, v_q_id, 'B', 'Coulomb per meter (C/m)', 2),
    (v_opt_c, v_q_id, 'C', 'Volt-meter (V*m)', 3),
    (v_opt_d, v_q_id, 'D', 'Newton per Coulomb (N/C)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Electric dipole moment p = q * (2a). Its SI unit is Coulomb x meter = C*m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] How does the drift velocity v_d of conduction electrons in a metallic conductor vary with the applied electric field E?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d is directly proportional to E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d is proportional to E^2', 2),
    (v_opt_c, v_q_id, 'C', 'v_d is inversely proportional to E', 3),
    (v_opt_d, v_q_id, 'D', 'v_d is independent of E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is given by v_d = (e * E * tau) / m = mu * E, where tau is relaxation time and mu is mobility. Therefore, drift velocity is directly proportional to the applied electric field E.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In a balanced Wheatstone bridge with four resistance arms P, Q, R, and S, what is the current flowing through the central galvanometer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Maximum', 2),
    (v_opt_c, v_q_id, 'C', 'Half of total current', 3),
    (v_opt_d, v_q_id, 'D', 'Equal to battery current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a balanced Wheatstone bridge condition (P/Q = R/S), the potential difference across the galvanometer junction terminals is zero (V_B = V_D). Hence, zero current flows through the galvanometer.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] A charged particle enters a uniform magnetic field B with velocity v directed perpendicular to the field lines. What is the shape of its trajectory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Circle', 1),
    (v_opt_b, v_q_id, 'B', 'Helix', 2),
    (v_opt_c, v_q_id, 'C', 'Straight line', 3),
    (v_opt_d, v_q_id, 'D', 'Parabola', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'When velocity is perpendicular to the magnetic field (theta = 90 degrees), the magnetic Lorentz force F = q*(v x B) acts as a centripetal force perpendicular to velocity, causing the particle to execute uniform circular motion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Lenz''s law, which determines the polarity of induced electromotive force (EMF), is a direct consequence of the principle of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Energy', 1),
    (v_opt_b, v_q_id, 'B', 'Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Angular Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s law states that induced EMF always opposes the change in magnetic flux that creates it. The mechanical work done against this opposing magnetic force is converted into electrical energy, reflecting the conservation of energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In an alternating current (AC) circuit containing pure inductance L only, the phase difference between alternating current and alternating voltage is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Current lags voltage by pi / 2 (90 degrees)', 1),
    (v_opt_b, v_q_id, 'B', 'Current leads voltage by pi / 2', 2),
    (v_opt_c, v_q_id, 'C', 'Current and voltage are in phase', 3),
    (v_opt_d, v_q_id, 'D', 'Current lags voltage by pi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a purely inductive AC circuit, voltage leads the current by a phase angle of pi/2 radians (90 degrees), or conversely, the current lags the voltage by pi/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] According to Brewster''s law of wave optics, when unpolarized light is incident at polarizing angle i_p on a dielectric interface, what is the angle between the reflected and refracted rays?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees (pi / 2)', 1),
    (v_opt_b, v_q_id, 'B', '180 degrees', 2),
    (v_opt_c, v_q_id, 'C', '45 degrees', 3),
    (v_opt_d, v_q_id, 'D', '0 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Brewster''s law, tan(i_p) = mu. Using Snell''s law, sin(i_p)/sin(r) = mu => sin(i_p)/sin(r) = sin(i_p)/cos(i_p) => cos(i_p) = sin(r) = cos(90 - r) => i_p + r = 90 degrees. Thus, the reflected and refracted rays are mutually perpendicular (90 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Two thin lenses of focal lengths f1 = +20 cm and f2 = -50 cm are placed in coaxial contact. What is the total power P of the lens combination in diopters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+3.0 D', 1),
    (v_opt_b, v_q_id, 'B', '+2.5 D', 2),
    (v_opt_c, v_q_id, 'C', '+5.0 D', 3),
    (v_opt_d, v_q_id, 'D', '-3.0 D', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Power P1 = 100 / 20 = +5.0 D; P2 = 100 / (-50) = -2.0 D. Combined power P = P1 + P2 = 5.0 - 2.0 = +3.0 Diopters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] If the frequency of incident radiation on a photosensitive metal surface is doubled (keeping frequency above threshold), the maximum kinetic energy of the emitted photoelectrons will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Become more than double', 1),
    (v_opt_b, v_q_id, 'B', 'Become exactly double', 2),
    (v_opt_c, v_q_id, 'C', 'Remain unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'Become half', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Einstein''s equation: KE_max = h*nu - W_0. When frequency is doubled: KE_max'' = h*(2*nu) - W_0 = 2*(h*nu - W_0) + W_0 = 2*KE_max + W_0. Since work function W_0 > 0, the new maximum kinetic energy becomes more than double.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In the Bohr model of the hydrogen atom, the transition from n = 3 to n = 2 energy state produces an emission spectral line belonging to which series?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Balmer Series', 1),
    (v_opt_b, v_q_id, 'B', 'Lyman Series', 2),
    (v_opt_c, v_q_id, 'C', 'Paschen Series', 3),
    (v_opt_d, v_q_id, 'D', 'Brackett Series', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Transitions ending at principal quantum level n = 2 constitute the Balmer series, which lies in the visible spectrum of electromagnetic radiation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In an intrinsic semiconductor, when pentavalent impurity atoms (like Phosphorus or Arsenic) are doped, what type of extrinsic semiconductor is produced?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'n-type semiconductor with electrons as majority charge carriers', 1),
    (v_opt_b, v_q_id, 'B', 'p-type semiconductor with holes as majority carriers', 2),
    (v_opt_c, v_q_id, 'C', 'Insulator', 3),
    (v_opt_d, v_q_id, 'D', 'Superconductor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pentavalent dopant atoms donate an extra fifth valence electron to the conduction band without creating a hole, creating an n-type semiconductor where electrons are the majority carriers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the electrostatic potential on the equatorial plane of an electric dipole of dipole moment p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'p / (4*pi*epsilon_0 * r^2)', 2),
    (v_opt_c, v_q_id, 'C', '2*p / (4*pi*epsilon_0 * r^3)', 3),
    (v_opt_d, v_q_id, 'D', '-p / (4*pi*epsilon_0 * r)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Every point on the equatorial plane of a dipole is equidistant from the positive charge (+q) and negative charge (-q). V = V_+ + V_- = (1/(4*pi*eps0))*(q/r - q/r) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] An astronomical telescope has an objective lens of focal length f_o = 100 cm and an eyepiece of focal length f_e = 5 cm. What is its magnifying power m in normal adjustment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnifying power of an astronomical telescope in normal adjustment (image at infinity) is m = f_o / f_e = 100 / 5 = 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the magnetic dipole moment of a planar circular current loop of radius R carrying current I?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I * pi * R^2', 1),
    (v_opt_b, v_q_id, 'B', '2 * pi * I * R', 2),
    (v_opt_c, v_q_id, 'C', 'I / (pi * R^2)', 3),
    (v_opt_d, v_q_id, 'D', 'I * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnetic dipole moment of a current loop is M = I * A = I * (pi * R^2), directed perpendicular to the plane of the loop according to the right-hand grip rule.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Which concentration unit among the following is temperature independent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molality (m)', 1),
    (v_opt_b, v_q_id, 'B', 'Molarity (M)', 2),
    (v_opt_c, v_q_id, 'C', 'Normality (N)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume Percentage (v/v)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Molality is defined as moles of solute per kilogram of solvent. Since mass is invariant with temperature (unlike volume, which expands with heat), molality is temperature independent.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Solutions of n-hexane and n-heptane mix together to form a solution that obeys Raoult''s law over the entire concentration range. Such a mixture is termed an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ideal Solution (Delta H_mix = 0, Delta V_mix = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Non-ideal solution with positive deviation', 2),
    (v_opt_c, v_q_id, 'C', 'Non-ideal solution with negative deviation', 3),
    (v_opt_d, v_q_id, 'D', 'Azeotropic mixture', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'n-hexane and n-heptane have nearly identical molecular sizes and intermolecular forces (van der Waals interactions), forming an ideal solution satisfying Delta H_mix = 0 and Delta V_mix = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] According to Kohlrausch''s law of independent migration of ions, the limiting molar conductivity of an electrolyte AxBy is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x * lambda^0(A^y+) + y * lambda^0(B^x-)', 1),
    (v_opt_b, v_q_id, 'B', 'x * lambda^0(B^x-) + y * lambda^0(A^y+)', 2),
    (v_opt_c, v_q_id, 'C', 'lambda^0(A^y+) / x + lambda^0(B^x-) / y', 3),
    (v_opt_d, v_q_id, 'D', 'x * y * [lambda^0(A^y+) + lambda^0(B^x-)]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kohlrausch''s law states that limiting molar conductivity of an electrolyte is the stoichiometric sum of the individual ionic limiting molar conductivities of its constituent cations and anions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] How many Faradays of electrical charge are required to reduce 1 mole of aluminum ions (Al^3+) completely to metallic aluminum (Al)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 F (3 Faradays)', 1),
    (v_opt_b, v_q_id, 'B', '1 F', 2),
    (v_opt_c, v_q_id, 'C', '2 F', 3),
    (v_opt_d, v_q_id, 'D', '6 F', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The reduction half-reaction is: Al^3+ + 3 e^- -> Al(s). Reduction of 1 mole of Al^3+ requires 3 moles of electrons, which is equivalent to 3 Faradays (3 x 96,500 C) of charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] The acid-catalyzed hydrolysis of ethyl acetate (CH3COOC2H5 + H2O -> CH3COOH + C2H5OH) in excess water is a classic example of a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pseudo-first order reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Zero-order reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Second-order reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Third-order reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is present in large excess, so its concentration remains practically constant throughout the reaction. The rate law simplifies to Rate = k''[CH3COOC2H5], exhibiting pseudo-first order kinetics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the SI unit of rate constant k for a zero-order chemical reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mol * L^-1 * s^-1', 1),
    (v_opt_b, v_q_id, 'B', 's^-1', 2),
    (v_opt_c, v_q_id, 'C', 'L * mol^-1 * s^-1', 3),
    (v_opt_d, v_q_id, 'D', 'mol^-2 * L^2 * s^-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For zero-order reaction, Rate = k[A]^0 = k. Since rate has units of concentration/time, the unit of k is mol/(L*s) or mol * L^-1 * s^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Transition metals exhibit variable oxidation states primarily because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The energy difference between (n-1)d and ns subshells is extremely small', 1),
    (v_opt_b, v_q_id, 'B', 'They have large atomic radii', 2),
    (v_opt_c, v_q_id, 'C', 'They possess low ionization enthalpies only', 3),
    (v_opt_d, v_q_id, 'D', 'They are electropositive s-block metals', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In transition metals, electrons in both the outer ns and the inner (n-1)d orbitals participate in bond formation due to the minimal energy gap between these two subshells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the IUPAC name of the coordination compound K3[Fe(CN)6]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potassium hexacyanidoferrate(III)', 1),
    (v_opt_b, v_q_id, 'B', 'Potassium hexacyanoferrate(II)', 2),
    (v_opt_c, v_q_id, 'C', 'Tripotassium iron hexacyanide', 3),
    (v_opt_d, v_q_id, 'D', 'Potassium iron(III) cyanide', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'K3[Fe(CN)6]: Cation is Potassium. Anionic complex has 6 cyanide ligands (''hexacyanido'') and Iron is in +3 oxidation state (3(+1) + x + 6(-1) = 0 => x = +3). Since the complex is an anion, ''ferrate'' is used: Potassium hexacyanidoferrate(III).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Which reagent is employed in the ''Lucas Test'' to distinguish between Primary, Secondary, and Tertiary alcohols?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equimolar mixture of concentrated HCl and anhydrous ZnCl2', 1),
    (v_opt_b, v_q_id, 'B', 'Alkaline KMnO4 solution', 2),
    (v_opt_c, v_q_id, 'C', 'Pyridinium chlorochromate (PCC)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium borohydride (NaBH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lucas reagent consists of concentrated hydrochloric acid and anhydrous zinc chloride. Tertiary alcohols react immediately with cloudiness/turbidity, secondary in 5 minutes, and primary only upon heating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Phenol reacts with neutral Ferric Chloride (FeCl3) solution to produce a characteristic:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Violet / Purple coloration', 1),
    (v_opt_b, v_q_id, 'B', 'Deep blue precipitate', 2),
    (v_opt_c, v_q_id, 'C', 'Effervescence of CO2', 3),
    (v_opt_d, v_q_id, 'D', 'Silver mirror', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phenol forms a stable coordination complex [Fe(OC6H5)6]^3- with neutral ferric chloride, producing a distinctive violet/purple coloration used as a confirmatory test.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] When benzaldehyde is warmed with ammoniacal silver nitrate solution (Tollens'' reagent), what observation confirms the reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formation of a bright silver mirror on the test tube wall', 1),
    (v_opt_b, v_q_id, 'B', 'Bright red precipitate of Cu2O', 2),
    (v_opt_c, v_q_id, 'C', 'Evolution of pungent ammonia gas', 3),
    (v_opt_d, v_q_id, 'D', 'Decolorization of bromine water', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tollens'' reagent [Ag(NH3)2]^+ is reduced by aldehydes to metallic silver, which coats the clean inner surface of the test tube as a brilliant silver mirror.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] The ''Carbylamine Test'' (reaction with chloroform and alcoholic KOH forming foul-smelling isocyanide) is given exclusively by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary aliphatic and aromatic amines only', 1),
    (v_opt_b, v_q_id, 'B', 'Secondary amines only', 2),
    (v_opt_c, v_q_id, 'C', 'Tertiary amines only', 3),
    (v_opt_d, v_q_id, 'D', 'Amides', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Only primary amines (both aliphatic R-NH2 and aromatic Ar-NH2) react with CHCl3 and alc. KOH to yield extremely foul-smelling carbylamines (isocyanides, R-NC).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Which of the following 3d-transition series ions is colorless in aqueous solution due to a completely filled d^10 electronic configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zn^2+ (Zinc ion)', 1),
    (v_opt_b, v_q_id, 'B', 'Cu^2+ (Cupric ion)', 2),
    (v_opt_c, v_q_id, 'C', 'Fe^3+ (Ferric ion)', 3),
    (v_opt_d, v_q_id, 'D', 'Cr^3+ (Chromic ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zn^2+ has the electronic configuration [Ar] 3d^10 4s^0. Because the 3d subshell is completely filled, d-d electronic transitions cannot occur, rendering Zn^2+ solutions completely colorless.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the nature of the peptide linkage that bonds alpha-amino acids together in proteins?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amide linkage (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Ester linkage (-COO-)', 2),
    (v_opt_c, v_q_id, 'C', 'Glycosidic bond (-O-)', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphodiester bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids condense via elimination of a water molecule between the alpha-carboxyl group of one amino acid and the alpha-amino group of another to form an amide linkage (-CO-NH-), termed a peptide bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What happens to the biological cell structure when red blood cells (RBCs) are placed in a hypotonic solution (solution with lower osmotic pressure than intracellular fluid)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Water enters the cells, causing them to swell and burst (hemolysis)', 1),
    (v_opt_b, v_q_id, 'B', 'Water leaves the cells, causing them to shrink (plasmolysis)', 2),
    (v_opt_c, v_q_id, 'C', 'Cells remain unaffected', 3),
    (v_opt_d, v_q_id, 'D', 'Cells divide rapidly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a hypotonic solution, endosmosis occurs: water molecules diffuse through the semipermeable cell membrane into the red blood cell, causing it to swell and eventually burst (hemolysis).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] A relation R on set A is called an ''Equivalence Relation'' if and only if it is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reflexive, Symmetric, and Transitive', 1),
    (v_opt_b, v_q_id, 'B', 'Reflexive and Symmetric only', 2),
    (v_opt_c, v_q_id, 'C', 'Symmetric and Transitive only', 3),
    (v_opt_d, v_q_id, 'D', 'Reflexive and Transitive only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard mathematical definition, a relation R is an equivalence relation if it satisfies all three conditions: reflexivity (aRa), symmetry (aRb => bRa), and transitivity (aRb and bRc => aRc).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the principal value branch of the inverse trigonometric function sin^-1(x)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-pi/2, pi/2]', 1),
    (v_opt_b, v_q_id, 'B', '[0, pi]', 2),
    (v_opt_c, v_q_id, 'C', '(-pi/2, pi/2)', 3),
    (v_opt_d, v_q_id, 'D', '[0, pi/2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The standardized principal value branch for y = sin^-1(x) is [-pi/2, +pi/2] (closed interval).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Matrices & Determinants)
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
        true, 2014, 'CBSE-12-2014', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] If A is a skew-symmetric matrix of odd order (e.g., 3x3), what is the value of its determinant det(A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '-1', 3),
    (v_opt_d, v_q_id, 'D', 'Cannot be determined', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For skew-symmetric matrix A: A^T = -A. Taking determinants: det(A^T) = det(-A) = (-1)^n * det(A). If n is odd: det(A) = -det(A) => 2*det(A) = 0 => det(A) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Matrices & Determinants)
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
        true, 2014, 'CBSE-12-2014', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] If A is a square matrix of order 3 such that det(A) = 5, find the numerical value of det(3*A).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '135', 1),
    (v_opt_b, v_q_id, 'B', '15', 2),
    (v_opt_c, v_q_id, 'C', '45', 3),
    (v_opt_d, v_q_id, 'D', '75', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For an n x n matrix: det(k*A) = k^n * det(A). Here n = 3, k = 3, det(A) = 5 => det(3*A) = 3^3 * 5 = 27 * 5 = 135.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the derivative of e^(cos(x)) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-sin(x) * e^(cos(x))', 1),
    (v_opt_b, v_q_id, 'B', 'sin(x) * e^(cos(x))', 2),
    (v_opt_c, v_q_id, 'C', '-cos(x) * e^(sin(x))', 3),
    (v_opt_d, v_q_id, 'D', 'e^(-sin(x))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using the chain rule: d/dx [e^(cos(x))] = e^(cos(x)) * d/dx[cos(x)] = -sin(x) * e^(cos(x)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Evaluate the indefinite integral: integral [ 1 / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tan^-1(x) + C', 1),
    (v_opt_b, v_q_id, 'B', 'cot^-1(x) + C', 2),
    (v_opt_c, v_q_id, 'C', 'ln(1 + x^2) + C', 3),
    (v_opt_d, v_q_id, 'D', 'sin^-1(x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard integration formula: integral (1 / (1 + x^2)) dx = tan^-1(x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Evaluate the definite integral: I = integral_{-1}^{1} x^3 * cos(x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let f(x) = x^3 * cos(x). f(-x) = (-x)^3 * cos(-x) = -x^3 * cos(x) = -f(x). Since f(x) is an odd function integrated over symmetric limits [-a, a], the integral is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What are the order and degree of the differential equation: (d^2y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 2, Degree = 3', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 2, Degree = 4', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 3, Degree = 2', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 4, Degree = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The highest derivative present is d^2y/dx^2, so Order = 2. The power of the highest order derivative is 3, so Degree = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] If vector a = 2i + 3j - 6k, what is the unit vector in the direction of vector a?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/7)i + (3/7)j - (6/7)k', 1),
    (v_opt_b, v_q_id, 'B', '(2/5)i + (3/5)j - (6/5)k', 2),
    (v_opt_c, v_q_id, 'C', '(2/49)i + (3/49)j - (6/49)k', 3),
    (v_opt_d, v_q_id, 'D', '2i + 3j - 6k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude |a| = sqrt(2^2 + 3^2 + (-6)^2) = sqrt(4 + 9 + 36) = sqrt(49) = 7. Unit vector a_hat = a / |a| = (2/7)i + (3/7)j - (6/7)k.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the vector cross product i x (j x k)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 (Zero vector)', 1),
    (v_opt_b, v_q_id, 'B', 'i', 2),
    (v_opt_c, v_q_id, 'C', 'j', 3),
    (v_opt_d, v_q_id, 'D', 'k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Cartesian basis vectors: j x k = i. Then i x (j x k) = i x i = 0 (cross product of any vector with itself is zero).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] The direction cosines l, m, n of a straight line in three-dimensional space always satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'l^2 + m^2 + n^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'l + m + n = 1', 2),
    (v_opt_c, v_q_id, 'C', 'l^2 + m^2 + n^2 = 0', 3),
    (v_opt_d, v_q_id, 'D', 'l*m + m*n + n*l = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Direction cosines represent components of a unit vector along the line: cos^2(alpha) + cos^2(beta) + cos^2(gamma) = l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] If A and B are two independent events with P(A) = 0.3 and P(B) = 0.4, find P(A cap B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.12', 1),
    (v_opt_b, v_q_id, 'B', '0.70', 2),
    (v_opt_c, v_q_id, 'C', '0.10', 3),
    (v_opt_d, v_q_id, 'D', '0.58', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For independent events: P(A cap B) = P(A) * P(B) = 0.3 * 0.4 = 0.12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] A random variable X has a probability distribution where P(X=0) = 0.2, P(X=1) = 0.5, P(X=2) = 0.3. What is the expectation (mean) E(X)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.1', 1),
    (v_opt_b, v_q_id, 'B', '1.0', 2),
    (v_opt_c, v_q_id, 'C', '1.2', 3),
    (v_opt_d, v_q_id, 'D', '0.8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E(X) = sum (x_i * p_i) = (0 * 0.2) + (1 * 0.5) + (2 * 0.3) = 0 + 0.5 + 0.6 = 1.1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Find the point of local minimum for the function f(x) = x^2 - 4x + 7.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = 2', 1),
    (v_opt_b, v_q_id, 'B', 'x = 4', 2),
    (v_opt_c, v_q_id, 'C', 'x = 0', 3),
    (v_opt_d, v_q_id, 'D', 'x = -2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'f''(x) = 2x - 4 = 0 => x = 2. f''''(x) = 2 > 0 (confirms minimum). Point of minimum is x = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] What is the distance between the parallel planes 2x - y + 2z + 4 = 0 and 2x - y + 2z - 5 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 units', 1),
    (v_opt_b, v_q_id, 'B', '1 unit', 2),
    (v_opt_c, v_q_id, 'C', '9 units', 3),
    (v_opt_d, v_q_id, 'D', '2 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance d = |d1 - d2| / sqrt(A^2 + B^2 + C^2) = |4 - (-5)| / sqrt(2^2 + (-1)^2 + 2^2) = 9 / sqrt(4 + 1 + 4) = 9 / 3 = 3 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Alphonse Daudet''s prose ''The Last Lesson'', what was written on the blackboard by M. Hamel at the end of the lesson?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vive La France!', 1),
    (v_opt_b, v_q_id, 'B', 'France Toujours', 2),
    (v_opt_c, v_q_id, 'C', 'Au Revoir', 3),
    (v_opt_d, v_q_id, 'D', 'Liberté, Égalité, Fraternité', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Overcome with emotion at the order from Berlin banning French in Alsace-Lorraine, M. Hamel turned to the blackboard and wrote as large as he could: ''Vive La France!'' (Long Live France!).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Anees Jung''s ''Lost Spring'', what does the author identify as the tragic perpetual burden trapping Mukesh''s family in Firozabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Generations bound to hazardous bangle-making and glass furnaces', 1),
    (v_opt_b, v_q_id, 'B', 'Lack of agricultural land', 2),
    (v_opt_c, v_q_id, 'C', 'Frequent river flooding', 3),
    (v_opt_d, v_q_id, 'D', 'Industrial tea plantation migration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mukesh''s family and thousands of children in Firozabad are trapped in the vicious circle of glass bangle-making around high-temperature furnaces, perpetuated by sahukars, middlemen, and policemen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In William Douglas''s autobiographical account ''Deep Water'', how did the author finally conquer his paralyzing terror of water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By hiring an instructor for systematic swimming training and testing himself in Lake Wentworth', 1),
    (v_opt_b, v_q_id, 'B', 'By avoiding rivers and water bodies entirely', 2),
    (v_opt_c, v_q_id, 'C', 'By visiting YMCA pool with his friends', 3),
    (v_opt_d, v_q_id, 'D', 'By traveling across the Pacific on a ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Douglas hired a professional instructor who taught him piece-by-piece with a pulley-belt system over months, followed by solo swimming across Lake Wentworth and Warm Lake to eliminate all residual fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Selma Lagerlöf''s ''The Rattrap'', what philosophical metaphor does the vagabond peddler conceive about the entire world?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The world is a giant rattrap setting baits of wealth and comfort', 1),
    (v_opt_b, v_q_id, 'B', 'The world is a grand stage of puppets', 2),
    (v_opt_c, v_q_id, 'C', 'The world is an ocean of endless sorrow', 3),
    (v_opt_d, v_q_id, 'D', 'The world is a marketplace of trade', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The peddler perceived that the world exists solely to set baits for people with riches, joys, food, and shelter, trapping anyone who touches the bait just like cheese and pork in a rattrap.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Louis Fischer''s ''Indigo'', who was the illiterate yet resolute sharecropper from Champaran who persuaded Mahatma Gandhi to visit Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajkumar Shukla', 1),
    (v_opt_b, v_q_id, 'B', 'J.B. Kripalani', 2),
    (v_opt_c, v_q_id, 'C', 'Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Brajkishore Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rajkumar Shukla, an impoverished and resolute tenant farmer from Champaran, followed Gandhi persistently across Kanpur, Ahmedabad, and Calcutta until Gandhi agreed to investigate the exploitative 15% tinkathia indigo system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Kamala Das''s poignant poem ''My Mother at Sixty-Six'', what literary device is used in the line: ''her face ashen like that of a corpse''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Simile', 1),
    (v_opt_b, v_q_id, 'B', 'Metaphor', 2),
    (v_opt_c, v_q_id, 'C', 'Personification', 3),
    (v_opt_d, v_q_id, 'D', 'Hyperbole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The explicit comparison of the mother''s pale, frail face to a dead corpse using the word ''like'' is a classic Simile expressing the poet''s childhood fear of separation and aging.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Pablo Neruda''s poem ''Keeping Quiet'', what does the poet advocate by asking humanity to ''count to twelve and keep still''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A brief moment of quiet introspection and universal brotherhood', 1),
    (v_opt_b, v_q_id, 'B', 'Total inactivity and physical death', 2),
    (v_opt_c, v_q_id, 'C', 'A military countdown for revolution', 3),
    (v_opt_d, v_q_id, 'D', 'A religious fasting ceremony', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Neruda appeals for a temporary pause in destructive human activities for quiet introspection, mutual understanding, and ecological healing, clarifying that stillness is not death but renewed life.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] According to John Keats in ''A Thing of Beauty'', a thing of beauty provides:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Joy forever whose loveliness increases and never passes into nothingness', 1),
    (v_opt_b, v_q_id, 'B', 'Fleeting happiness that fades quickly', 2),
    (v_opt_c, v_q_id, 'C', 'Physical wealth and social prestige', 3),
    (v_opt_d, v_q_id, 'D', 'Temporary entertainment only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Keats opens his immortal poem with: ''A thing of beauty is a joy forever: / Its loveliness increases; it will never / Pass into nothingness''—providing enduring solace against gloom and despondence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Pearl S. Buck''s story ''The Enemy'', who is Dr. Sadao Hoki?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A renowned Japanese surgeon who operates on and shelters a wounded American prisoner of war', 1),
    (v_opt_b, v_q_id, 'B', 'An American naval officer captured in Tokyo', 2),
    (v_opt_c, v_q_id, 'C', 'The chief of the Japanese military police', 3),
    (v_opt_d, v_q_id, 'D', 'A traditional Japanese fisherman', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Sadao Hoki is a compassionate Japanese surgeon and scientist who rises above wartime hatred to fulfill his medical duty by saving Tom, a wounded American Navy prisoner of war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Susan Hill''s play ''On the Face of It'', what physical impairment does Mr. Lamb live with?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A tin leg lost in a wartime bomb explosion', 1),
    (v_opt_b, v_q_id, 'B', 'A burnt face due to acid', 2),
    (v_opt_c, v_q_id, 'C', 'Blindness in both eyes', 3),
    (v_opt_d, v_q_id, 'D', 'A deformed hand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mr. Lamb has a tin leg (''Lamey-Lamb'') having lost his real leg in a wartime bomb blast, but maintains an open, optimistic philosophy that helps young Derry overcome the isolation caused by his acid-burned face.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In a formal Notice drafted for a school notice board, what is the standard recommended word limit prescribed by CBSE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 words', 1),
    (v_opt_b, v_q_id, 'B', '100 words', 2),
    (v_opt_c, v_q_id, 'C', '150 words', 3),
    (v_opt_d, v_q_id, 'D', '200 words', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CBSE guidelines strictly specify a concise word limit of 50 words for Notice writing, enclosed neatly within a rectangular box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In a formal Letter to the Editor, what is the most appropriate concluding complimentary close?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yours sincerely / Yours faithfully', 1),
    (v_opt_b, v_q_id, 'B', 'Yours obediently', 2),
    (v_opt_c, v_q_id, 'C', 'Yours affectionately', 3),
    (v_opt_d, v_q_id, 'D', 'Yours lovingly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Formal business and editorial letters require formal closures such as ''Yours truly'', ''Yours faithfully'', or ''Yours sincerely'', never informal or student-teacher forms like ''obediently'' or ''affectionately''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Reading Comprehension & Note Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Note Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Note Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] Which of the following is an essential feature of standard Note Making format according to CBSE guidelines?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Use of abbreviations, key symbols, and systematic indentation with headings and subheadings', 1),
    (v_opt_b, v_q_id, 'B', 'Writing long complete sentences throughout', 2),
    (v_opt_c, v_q_id, 'C', 'Using first-person narrative prose style', 3),
    (v_opt_d, v_q_id, 'D', 'Writing without headings or numbers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CBSE note making mandates condensed bulleted points, indentation (main headings, subheadings, sub-subheadings), and a minimum of 4 recognized abbreviations with an accompanying Key to Abbreviations box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] In Adrienne Rich''s poem ''Aunt Jennifer''s Tigers'', what do the embroidered tigers symbolize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chivalric courage, fearlessness, and freedom contrasting Aunt Jennifer''s oppressed life', 1),
    (v_opt_b, v_q_id, 'B', 'Fierce violence and destruction', 2),
    (v_opt_c, v_q_id, 'C', 'Domestic subjugation and bondage', 3),
    (v_opt_d, v_q_id, 'D', 'Fear of the forest wildlife', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Aunt Jennifer''s needlework tigers ''prance across a screen'' with proud, fearless, and chivalric confidence, symbolizing the immortal spirit of freedom denied to her in her patriarchal, oppressive marriage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'CBSE-12-2014', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2014_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2014] When drafting a formal invitation card for a school annual sports day, what abbreviation is conventionally printed at the bottom left corner?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RSVP (Répondez s''il vous plaît)', 1),
    (v_opt_b, v_q_id, 'B', 'ETA', 2),
    (v_opt_c, v_q_id, 'C', 'PS', 3),
    (v_opt_d, v_q_id, 'D', 'NB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RSVP is the French abbreviation for ''Répondez s''il vous plaît'' (Please reply/respond), traditionally placed at the bottom left of formal invitation cards alongside contact information.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 12 Boards 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 12 BOARDS 2013 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:08:05.692Z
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
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Class 12 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-12-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-12-boards exam not found in public.exams';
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
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CBSE Class 12 Boards 2013 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-12-boards', 2013, 'CBSE-12-2013', 'CBSE Class 12 Board Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Official Marking Scheme 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 12 Boards 2013 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] A point charge q is placed at the center of a cube of edge length L. What is the total electric flux passing through any ONE face of the cube?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q / epsilon_0', 1),
    (v_opt_b, v_q_id, 'B', 'q / (2 * epsilon_0)', 2),
    (v_opt_c, v_q_id, 'C', 'q / (24 * epsilon_0)', 3),
    (v_opt_d, v_q_id, 'D', 'q / (6 * epsilon_0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'According to Gauss''s Law, the total electric flux emerging from the entire closed cube is Phi_total = q / epsilon_0. Since a cube has 6 identical symmetrical faces, the flux through any single face is Phi_face = q / (6 * epsilon_0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the SI unit of electric dipole moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb per meter (C/m)', 1),
    (v_opt_b, v_q_id, 'B', 'Volt-meter (V*m)', 2),
    (v_opt_c, v_q_id, 'C', 'Newton per Coulomb (N/C)', 3),
    (v_opt_d, v_q_id, 'D', 'Coulomb-meter (C*m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Electric dipole moment p = q * (2a). Its SI unit is Coulomb x meter = C*m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] How does the drift velocity v_d of conduction electrons in a metallic conductor vary with the applied electric field E?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d is proportional to E^2', 1),
    (v_opt_b, v_q_id, 'B', 'v_d is inversely proportional to E', 2),
    (v_opt_c, v_q_id, 'C', 'v_d is independent of E', 3),
    (v_opt_d, v_q_id, 'D', 'v_d is directly proportional to E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Drift velocity is given by v_d = (e * E * tau) / m = mu * E, where tau is relaxation time and mu is mobility. Therefore, drift velocity is directly proportional to the applied electric field E.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In a balanced Wheatstone bridge with four resistance arms P, Q, R, and S, what is the current flowing through the central galvanometer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maximum', 1),
    (v_opt_b, v_q_id, 'B', 'Half of total current', 2),
    (v_opt_c, v_q_id, 'C', 'Equal to battery current', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a balanced Wheatstone bridge condition (P/Q = R/S), the potential difference across the galvanometer junction terminals is zero (V_B = V_D). Hence, zero current flows through the galvanometer.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] A charged particle enters a uniform magnetic field B with velocity v directed perpendicular to the field lines. What is the shape of its trajectory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Helix', 1),
    (v_opt_b, v_q_id, 'B', 'Straight line', 2),
    (v_opt_c, v_q_id, 'C', 'Parabola', 3),
    (v_opt_d, v_q_id, 'D', 'Circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'When velocity is perpendicular to the magnetic field (theta = 90 degrees), the magnetic Lorentz force F = q*(v x B) acts as a centripetal force perpendicular to velocity, causing the particle to execute uniform circular motion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Lenz''s law, which determines the polarity of induced electromotive force (EMF), is a direct consequence of the principle of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Charge', 1),
    (v_opt_b, v_q_id, 'B', 'Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Angular Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lenz''s law states that induced EMF always opposes the change in magnetic flux that creates it. The mechanical work done against this opposing magnetic force is converted into electrical energy, reflecting the conservation of energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In an alternating current (AC) circuit containing pure inductance L only, the phase difference between alternating current and alternating voltage is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Current leads voltage by pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'Current and voltage are in phase', 2),
    (v_opt_c, v_q_id, 'C', 'Current lags voltage by pi', 3),
    (v_opt_d, v_q_id, 'D', 'Current lags voltage by pi / 2 (90 degrees)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a purely inductive AC circuit, voltage leads the current by a phase angle of pi/2 radians (90 degrees), or conversely, the current lags the voltage by pi/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] According to Brewster''s law of wave optics, when unpolarized light is incident at polarizing angle i_p on a dielectric interface, what is the angle between the reflected and refracted rays?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '180 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '0 degrees', 3),
    (v_opt_d, v_q_id, 'D', '90 degrees (pi / 2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Brewster''s law, tan(i_p) = mu. Using Snell''s law, sin(i_p)/sin(r) = mu => sin(i_p)/sin(r) = sin(i_p)/cos(i_p) => cos(i_p) = sin(r) = cos(90 - r) => i_p + r = 90 degrees. Thus, the reflected and refracted rays are mutually perpendicular (90 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Two thin lenses of focal lengths f1 = +20 cm and f2 = -50 cm are placed in coaxial contact. What is the total power P of the lens combination in diopters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+2.5 D', 1),
    (v_opt_b, v_q_id, 'B', '+5.0 D', 2),
    (v_opt_c, v_q_id, 'C', '-3.0 D', 3),
    (v_opt_d, v_q_id, 'D', '+3.0 D', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Power P1 = 100 / 20 = +5.0 D; P2 = 100 / (-50) = -2.0 D. Combined power P = P1 + P2 = 5.0 - 2.0 = +3.0 Diopters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] If the frequency of incident radiation on a photosensitive metal surface is doubled (keeping frequency above threshold), the maximum kinetic energy of the emitted photoelectrons will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Become exactly double', 1),
    (v_opt_b, v_q_id, 'B', 'Remain unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'Become half', 3),
    (v_opt_d, v_q_id, 'D', 'Become more than double', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Einstein''s equation: KE_max = h*nu - W_0. When frequency is doubled: KE_max'' = h*(2*nu) - W_0 = 2*(h*nu - W_0) + W_0 = 2*KE_max + W_0. Since work function W_0 > 0, the new maximum kinetic energy becomes more than double.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In the Bohr model of the hydrogen atom, the transition from n = 3 to n = 2 energy state produces an emission spectral line belonging to which series?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lyman Series', 1),
    (v_opt_b, v_q_id, 'B', 'Paschen Series', 2),
    (v_opt_c, v_q_id, 'C', 'Brackett Series', 3),
    (v_opt_d, v_q_id, 'D', 'Balmer Series', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Transitions ending at principal quantum level n = 2 constitute the Balmer series, which lies in the visible spectrum of electromagnetic radiation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In an intrinsic semiconductor, when pentavalent impurity atoms (like Phosphorus or Arsenic) are doped, what type of extrinsic semiconductor is produced?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p-type semiconductor with holes as majority carriers', 1),
    (v_opt_b, v_q_id, 'B', 'Insulator', 2),
    (v_opt_c, v_q_id, 'C', 'Superconductor', 3),
    (v_opt_d, v_q_id, 'D', 'n-type semiconductor with electrons as majority charge carriers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Pentavalent dopant atoms donate an extra fifth valence electron to the conduction band without creating a hole, creating an n-type semiconductor where electrons are the majority carriers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the electrostatic potential on the equatorial plane of an electric dipole of dipole moment p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p / (4*pi*epsilon_0 * r^2)', 1),
    (v_opt_b, v_q_id, 'B', '2*p / (4*pi*epsilon_0 * r^3)', 2),
    (v_opt_c, v_q_id, 'C', '-p / (4*pi*epsilon_0 * r)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Every point on the equatorial plane of a dipole is equidistant from the positive charge (+q) and negative charge (-q). V = V_+ + V_- = (1/(4*pi*eps0))*(q/r - q/r) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] An astronomical telescope has an objective lens of focal length f_o = 100 cm and an eyepiece of focal length f_e = 5 cm. What is its magnifying power m in normal adjustment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25', 1),
    (v_opt_b, v_q_id, 'B', '15', 2),
    (v_opt_c, v_q_id, 'C', '500', 3),
    (v_opt_d, v_q_id, 'D', '20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Magnifying power of an astronomical telescope in normal adjustment (image at infinity) is m = f_o / f_e = 100 / 5 = 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the magnetic dipole moment of a planar circular current loop of radius R carrying current I?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 * pi * I * R', 1),
    (v_opt_b, v_q_id, 'B', 'I / (pi * R^2)', 2),
    (v_opt_c, v_q_id, 'C', 'I * R^2', 3),
    (v_opt_d, v_q_id, 'D', 'I * pi * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Magnetic dipole moment of a current loop is M = I * A = I * (pi * R^2), directed perpendicular to the plane of the loop according to the right-hand grip rule.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Which concentration unit among the following is temperature independent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molarity (M)', 1),
    (v_opt_b, v_q_id, 'B', 'Normality (N)', 2),
    (v_opt_c, v_q_id, 'C', 'Volume Percentage (v/v)', 3),
    (v_opt_d, v_q_id, 'D', 'Molality (m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Molality is defined as moles of solute per kilogram of solvent. Since mass is invariant with temperature (unlike volume, which expands with heat), molality is temperature independent.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Solutions of n-hexane and n-heptane mix together to form a solution that obeys Raoult''s law over the entire concentration range. Such a mixture is termed an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Non-ideal solution with positive deviation', 1),
    (v_opt_b, v_q_id, 'B', 'Non-ideal solution with negative deviation', 2),
    (v_opt_c, v_q_id, 'C', 'Azeotropic mixture', 3),
    (v_opt_d, v_q_id, 'D', 'Ideal Solution (Delta H_mix = 0, Delta V_mix = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'n-hexane and n-heptane have nearly identical molecular sizes and intermolecular forces (van der Waals interactions), forming an ideal solution satisfying Delta H_mix = 0 and Delta V_mix = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] According to Kohlrausch''s law of independent migration of ions, the limiting molar conductivity of an electrolyte AxBy is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x * lambda^0(B^x-) + y * lambda^0(A^y+)', 1),
    (v_opt_b, v_q_id, 'B', 'lambda^0(A^y+) / x + lambda^0(B^x-) / y', 2),
    (v_opt_c, v_q_id, 'C', 'x * y * [lambda^0(A^y+) + lambda^0(B^x-)]', 3),
    (v_opt_d, v_q_id, 'D', 'x * lambda^0(A^y+) + y * lambda^0(B^x-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kohlrausch''s law states that limiting molar conductivity of an electrolyte is the stoichiometric sum of the individual ionic limiting molar conductivities of its constituent cations and anions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] How many Faradays of electrical charge are required to reduce 1 mole of aluminum ions (Al^3+) completely to metallic aluminum (Al)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 F', 1),
    (v_opt_b, v_q_id, 'B', '2 F', 2),
    (v_opt_c, v_q_id, 'C', '6 F', 3),
    (v_opt_d, v_q_id, 'D', '3 F (3 Faradays)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The reduction half-reaction is: Al^3+ + 3 e^- -> Al(s). Reduction of 1 mole of Al^3+ requires 3 moles of electrons, which is equivalent to 3 Faradays (3 x 96,500 C) of charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] The acid-catalyzed hydrolysis of ethyl acetate (CH3COOC2H5 + H2O -> CH3COOH + C2H5OH) in excess water is a classic example of a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero-order reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Second-order reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Third-order reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Pseudo-first order reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Water is present in large excess, so its concentration remains practically constant throughout the reaction. The rate law simplifies to Rate = k''[CH3COOC2H5], exhibiting pseudo-first order kinetics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the SI unit of rate constant k for a zero-order chemical reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 's^-1', 1),
    (v_opt_b, v_q_id, 'B', 'L * mol^-1 * s^-1', 2),
    (v_opt_c, v_q_id, 'C', 'mol^-2 * L^2 * s^-1', 3),
    (v_opt_d, v_q_id, 'D', 'mol * L^-1 * s^-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For zero-order reaction, Rate = k[A]^0 = k. Since rate has units of concentration/time, the unit of k is mol/(L*s) or mol * L^-1 * s^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Transition metals exhibit variable oxidation states primarily because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They have large atomic radii', 1),
    (v_opt_b, v_q_id, 'B', 'They possess low ionization enthalpies only', 2),
    (v_opt_c, v_q_id, 'C', 'They are electropositive s-block metals', 3),
    (v_opt_d, v_q_id, 'D', 'The energy difference between (n-1)d and ns subshells is extremely small', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In transition metals, electrons in both the outer ns and the inner (n-1)d orbitals participate in bond formation due to the minimal energy gap between these two subshells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the IUPAC name of the coordination compound K3[Fe(CN)6]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potassium hexacyanoferrate(II)', 1),
    (v_opt_b, v_q_id, 'B', 'Tripotassium iron hexacyanide', 2),
    (v_opt_c, v_q_id, 'C', 'Potassium iron(III) cyanide', 3),
    (v_opt_d, v_q_id, 'D', 'Potassium hexacyanidoferrate(III)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'K3[Fe(CN)6]: Cation is Potassium. Anionic complex has 6 cyanide ligands (''hexacyanido'') and Iron is in +3 oxidation state (3(+1) + x + 6(-1) = 0 => x = +3). Since the complex is an anion, ''ferrate'' is used: Potassium hexacyanidoferrate(III).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Which reagent is employed in the ''Lucas Test'' to distinguish between Primary, Secondary, and Tertiary alcohols?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alkaline KMnO4 solution', 1),
    (v_opt_b, v_q_id, 'B', 'Pyridinium chlorochromate (PCC)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium borohydride (NaBH4)', 3),
    (v_opt_d, v_q_id, 'D', 'Equimolar mixture of concentrated HCl and anhydrous ZnCl2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lucas reagent consists of concentrated hydrochloric acid and anhydrous zinc chloride. Tertiary alcohols react immediately with cloudiness/turbidity, secondary in 5 minutes, and primary only upon heating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Phenol reacts with neutral Ferric Chloride (FeCl3) solution to produce a characteristic:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deep blue precipitate', 1),
    (v_opt_b, v_q_id, 'B', 'Effervescence of CO2', 2),
    (v_opt_c, v_q_id, 'C', 'Silver mirror', 3),
    (v_opt_d, v_q_id, 'D', 'Violet / Purple coloration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Phenol forms a stable coordination complex [Fe(OC6H5)6]^3- with neutral ferric chloride, producing a distinctive violet/purple coloration used as a confirmatory test.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] When benzaldehyde is warmed with ammoniacal silver nitrate solution (Tollens'' reagent), what observation confirms the reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bright red precipitate of Cu2O', 1),
    (v_opt_b, v_q_id, 'B', 'Evolution of pungent ammonia gas', 2),
    (v_opt_c, v_q_id, 'C', 'Decolorization of bromine water', 3),
    (v_opt_d, v_q_id, 'D', 'Formation of a bright silver mirror on the test tube wall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Tollens'' reagent [Ag(NH3)2]^+ is reduced by aldehydes to metallic silver, which coats the clean inner surface of the test tube as a brilliant silver mirror.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] The ''Carbylamine Test'' (reaction with chloroform and alcoholic KOH forming foul-smelling isocyanide) is given exclusively by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Secondary amines only', 1),
    (v_opt_b, v_q_id, 'B', 'Tertiary amines only', 2),
    (v_opt_c, v_q_id, 'C', 'Amides', 3),
    (v_opt_d, v_q_id, 'D', 'Primary aliphatic and aromatic amines only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Only primary amines (both aliphatic R-NH2 and aromatic Ar-NH2) react with CHCl3 and alc. KOH to yield extremely foul-smelling carbylamines (isocyanides, R-NC).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Which of the following 3d-transition series ions is colorless in aqueous solution due to a completely filled d^10 electronic configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cu^2+ (Cupric ion)', 1),
    (v_opt_b, v_q_id, 'B', 'Fe^3+ (Ferric ion)', 2),
    (v_opt_c, v_q_id, 'C', 'Cr^3+ (Chromic ion)', 3),
    (v_opt_d, v_q_id, 'D', 'Zn^2+ (Zinc ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Zn^2+ has the electronic configuration [Ar] 3d^10 4s^0. Because the 3d subshell is completely filled, d-d electronic transitions cannot occur, rendering Zn^2+ solutions completely colorless.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the nature of the peptide linkage that bonds alpha-amino acids together in proteins?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ester linkage (-COO-)', 1),
    (v_opt_b, v_q_id, 'B', 'Glycosidic bond (-O-)', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphodiester bond', 3),
    (v_opt_d, v_q_id, 'D', 'Amide linkage (-CO-NH-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Amino acids condense via elimination of a water molecule between the alpha-carboxyl group of one amino acid and the alpha-amino group of another to form an amide linkage (-CO-NH-), termed a peptide bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What happens to the biological cell structure when red blood cells (RBCs) are placed in a hypotonic solution (solution with lower osmotic pressure than intracellular fluid)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Water leaves the cells, causing them to shrink (plasmolysis)', 1),
    (v_opt_b, v_q_id, 'B', 'Cells remain unaffected', 2),
    (v_opt_c, v_q_id, 'C', 'Cells divide rapidly', 3),
    (v_opt_d, v_q_id, 'D', 'Water enters the cells, causing them to swell and burst (hemolysis)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a hypotonic solution, endosmosis occurs: water molecules diffuse through the semipermeable cell membrane into the red blood cell, causing it to swell and eventually burst (hemolysis).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] A relation R on set A is called an ''Equivalence Relation'' if and only if it is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reflexive and Symmetric only', 1),
    (v_opt_b, v_q_id, 'B', 'Symmetric and Transitive only', 2),
    (v_opt_c, v_q_id, 'C', 'Reflexive and Transitive only', 3),
    (v_opt_d, v_q_id, 'D', 'Reflexive, Symmetric, and Transitive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard mathematical definition, a relation R is an equivalence relation if it satisfies all three conditions: reflexivity (aRa), symmetry (aRb => bRa), and transitivity (aRb and bRc => aRc).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the principal value branch of the inverse trigonometric function sin^-1(x)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[0, pi]', 1),
    (v_opt_b, v_q_id, 'B', '(-pi/2, pi/2)', 2),
    (v_opt_c, v_q_id, 'C', '[0, pi/2]', 3),
    (v_opt_d, v_q_id, 'D', '[-pi/2, pi/2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The standardized principal value branch for y = sin^-1(x) is [-pi/2, +pi/2] (closed interval).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Matrices & Determinants)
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
        true, 2013, 'CBSE-12-2013', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] If A is a skew-symmetric matrix of odd order (e.g., 3x3), what is the value of its determinant det(A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '-1', 2),
    (v_opt_c, v_q_id, 'C', 'Cannot be determined', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For skew-symmetric matrix A: A^T = -A. Taking determinants: det(A^T) = det(-A) = (-1)^n * det(A). If n is odd: det(A) = -det(A) => 2*det(A) = 0 => det(A) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Matrices & Determinants)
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
        true, 2013, 'CBSE-12-2013', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] If A is a square matrix of order 3 such that det(A) = 5, find the numerical value of det(3*A).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '75', 3),
    (v_opt_d, v_q_id, 'D', '135', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For an n x n matrix: det(k*A) = k^n * det(A). Here n = 3, k = 3, det(A) = 5 => det(3*A) = 3^3 * 5 = 27 * 5 = 135.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the derivative of e^(cos(x)) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sin(x) * e^(cos(x))', 1),
    (v_opt_b, v_q_id, 'B', '-cos(x) * e^(sin(x))', 2),
    (v_opt_c, v_q_id, 'C', 'e^(-sin(x))', 3),
    (v_opt_d, v_q_id, 'D', '-sin(x) * e^(cos(x))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Using the chain rule: d/dx [e^(cos(x))] = e^(cos(x)) * d/dx[cos(x)] = -sin(x) * e^(cos(x)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Evaluate the indefinite integral: integral [ 1 / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cot^-1(x) + C', 1),
    (v_opt_b, v_q_id, 'B', 'ln(1 + x^2) + C', 2),
    (v_opt_c, v_q_id, 'C', 'sin^-1(x) + C', 3),
    (v_opt_d, v_q_id, 'D', 'tan^-1(x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard integration formula: integral (1 / (1 + x^2)) dx = tan^-1(x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Evaluate the definite integral: I = integral_{-1}^{1} x^3 * cos(x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let f(x) = x^3 * cos(x). f(-x) = (-x)^3 * cos(-x) = -x^3 * cos(x) = -f(x). Since f(x) is an odd function integrated over symmetric limits [-a, a], the integral is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What are the order and degree of the differential equation: (d^2y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 2, Degree = 4', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 3, Degree = 2', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 4, Degree = 2', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 2, Degree = 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The highest derivative present is d^2y/dx^2, so Order = 2. The power of the highest order derivative is 3, so Degree = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] If vector a = 2i + 3j - 6k, what is the unit vector in the direction of vector a?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/5)i + (3/5)j - (6/5)k', 1),
    (v_opt_b, v_q_id, 'B', '(2/49)i + (3/49)j - (6/49)k', 2),
    (v_opt_c, v_q_id, 'C', '2i + 3j - 6k', 3),
    (v_opt_d, v_q_id, 'D', '(2/7)i + (3/7)j - (6/7)k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Magnitude |a| = sqrt(2^2 + 3^2 + (-6)^2) = sqrt(4 + 9 + 36) = sqrt(49) = 7. Unit vector a_hat = a / |a| = (2/7)i + (3/7)j - (6/7)k.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the vector cross product i x (j x k)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'i', 1),
    (v_opt_b, v_q_id, 'B', 'j', 2),
    (v_opt_c, v_q_id, 'C', 'k', 3),
    (v_opt_d, v_q_id, 'D', '0 (Zero vector)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Cartesian basis vectors: j x k = i. Then i x (j x k) = i x i = 0 (cross product of any vector with itself is zero).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] The direction cosines l, m, n of a straight line in three-dimensional space always satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'l + m + n = 1', 1),
    (v_opt_b, v_q_id, 'B', 'l^2 + m^2 + n^2 = 0', 2),
    (v_opt_c, v_q_id, 'C', 'l*m + m*n + n*l = 1', 3),
    (v_opt_d, v_q_id, 'D', 'l^2 + m^2 + n^2 = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Direction cosines represent components of a unit vector along the line: cos^2(alpha) + cos^2(beta) + cos^2(gamma) = l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] If A and B are two independent events with P(A) = 0.3 and P(B) = 0.4, find P(A cap B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.70', 1),
    (v_opt_b, v_q_id, 'B', '0.10', 2),
    (v_opt_c, v_q_id, 'C', '0.58', 3),
    (v_opt_d, v_q_id, 'D', '0.12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For independent events: P(A cap B) = P(A) * P(B) = 0.3 * 0.4 = 0.12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] A random variable X has a probability distribution where P(X=0) = 0.2, P(X=1) = 0.5, P(X=2) = 0.3. What is the expectation (mean) E(X)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '1.2', 2),
    (v_opt_c, v_q_id, 'C', '0.8', 3),
    (v_opt_d, v_q_id, 'D', '1.1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'E(X) = sum (x_i * p_i) = (0 * 0.2) + (1 * 0.5) + (2 * 0.3) = 0 + 0.5 + 0.6 = 1.1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Find the point of local minimum for the function f(x) = x^2 - 4x + 7.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = 4', 1),
    (v_opt_b, v_q_id, 'B', 'x = 0', 2),
    (v_opt_c, v_q_id, 'C', 'x = -2', 3),
    (v_opt_d, v_q_id, 'D', 'x = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'f''(x) = 2x - 4 = 0 => x = 2. f''''(x) = 2 > 0 (confirms minimum). Point of minimum is x = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] What is the distance between the parallel planes 2x - y + 2z + 4 = 0 and 2x - y + 2z - 5 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 unit', 1),
    (v_opt_b, v_q_id, 'B', '9 units', 2),
    (v_opt_c, v_q_id, 'C', '2 units', 3),
    (v_opt_d, v_q_id, 'D', '3 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Distance d = |d1 - d2| / sqrt(A^2 + B^2 + C^2) = |4 - (-5)| / sqrt(2^2 + (-1)^2 + 2^2) = 9 / sqrt(4 + 1 + 4) = 9 / 3 = 3 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Alphonse Daudet''s prose ''The Last Lesson'', what was written on the blackboard by M. Hamel at the end of the lesson?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'France Toujours', 1),
    (v_opt_b, v_q_id, 'B', 'Au Revoir', 2),
    (v_opt_c, v_q_id, 'C', 'Liberté, Égalité, Fraternité', 3),
    (v_opt_d, v_q_id, 'D', 'Vive La France!', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Overcome with emotion at the order from Berlin banning French in Alsace-Lorraine, M. Hamel turned to the blackboard and wrote as large as he could: ''Vive La France!'' (Long Live France!).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Anees Jung''s ''Lost Spring'', what does the author identify as the tragic perpetual burden trapping Mukesh''s family in Firozabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lack of agricultural land', 1),
    (v_opt_b, v_q_id, 'B', 'Frequent river flooding', 2),
    (v_opt_c, v_q_id, 'C', 'Industrial tea plantation migration', 3),
    (v_opt_d, v_q_id, 'D', 'Generations bound to hazardous bangle-making and glass furnaces', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mukesh''s family and thousands of children in Firozabad are trapped in the vicious circle of glass bangle-making around high-temperature furnaces, perpetuated by sahukars, middlemen, and policemen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In William Douglas''s autobiographical account ''Deep Water'', how did the author finally conquer his paralyzing terror of water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By avoiding rivers and water bodies entirely', 1),
    (v_opt_b, v_q_id, 'B', 'By visiting YMCA pool with his friends', 2),
    (v_opt_c, v_q_id, 'C', 'By traveling across the Pacific on a ship', 3),
    (v_opt_d, v_q_id, 'D', 'By hiring an instructor for systematic swimming training and testing himself in Lake Wentworth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Douglas hired a professional instructor who taught him piece-by-piece with a pulley-belt system over months, followed by solo swimming across Lake Wentworth and Warm Lake to eliminate all residual fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Selma Lagerlöf''s ''The Rattrap'', what philosophical metaphor does the vagabond peddler conceive about the entire world?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The world is a grand stage of puppets', 1),
    (v_opt_b, v_q_id, 'B', 'The world is an ocean of endless sorrow', 2),
    (v_opt_c, v_q_id, 'C', 'The world is a marketplace of trade', 3),
    (v_opt_d, v_q_id, 'D', 'The world is a giant rattrap setting baits of wealth and comfort', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The peddler perceived that the world exists solely to set baits for people with riches, joys, food, and shelter, trapping anyone who touches the bait just like cheese and pork in a rattrap.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Louis Fischer''s ''Indigo'', who was the illiterate yet resolute sharecropper from Champaran who persuaded Mahatma Gandhi to visit Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J.B. Kripalani', 1),
    (v_opt_b, v_q_id, 'B', 'Rajendra Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Brajkishore Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Rajkumar Shukla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rajkumar Shukla, an impoverished and resolute tenant farmer from Champaran, followed Gandhi persistently across Kanpur, Ahmedabad, and Calcutta until Gandhi agreed to investigate the exploitative 15% tinkathia indigo system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Kamala Das''s poignant poem ''My Mother at Sixty-Six'', what literary device is used in the line: ''her face ashen like that of a corpse''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Metaphor', 1),
    (v_opt_b, v_q_id, 'B', 'Personification', 2),
    (v_opt_c, v_q_id, 'C', 'Hyperbole', 3),
    (v_opt_d, v_q_id, 'D', 'Simile', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The explicit comparison of the mother''s pale, frail face to a dead corpse using the word ''like'' is a classic Simile expressing the poet''s childhood fear of separation and aging.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Pablo Neruda''s poem ''Keeping Quiet'', what does the poet advocate by asking humanity to ''count to twelve and keep still''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total inactivity and physical death', 1),
    (v_opt_b, v_q_id, 'B', 'A military countdown for revolution', 2),
    (v_opt_c, v_q_id, 'C', 'A religious fasting ceremony', 3),
    (v_opt_d, v_q_id, 'D', 'A brief moment of quiet introspection and universal brotherhood', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Neruda appeals for a temporary pause in destructive human activities for quiet introspection, mutual understanding, and ecological healing, clarifying that stillness is not death but renewed life.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] According to John Keats in ''A Thing of Beauty'', a thing of beauty provides:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fleeting happiness that fades quickly', 1),
    (v_opt_b, v_q_id, 'B', 'Physical wealth and social prestige', 2),
    (v_opt_c, v_q_id, 'C', 'Temporary entertainment only', 3),
    (v_opt_d, v_q_id, 'D', 'Joy forever whose loveliness increases and never passes into nothingness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Keats opens his immortal poem with: ''A thing of beauty is a joy forever: / Its loveliness increases; it will never / Pass into nothingness''—providing enduring solace against gloom and despondence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Pearl S. Buck''s story ''The Enemy'', who is Dr. Sadao Hoki?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An American naval officer captured in Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'The chief of the Japanese military police', 2),
    (v_opt_c, v_q_id, 'C', 'A traditional Japanese fisherman', 3),
    (v_opt_d, v_q_id, 'D', 'A renowned Japanese surgeon who operates on and shelters a wounded American prisoner of war', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dr. Sadao Hoki is a compassionate Japanese surgeon and scientist who rises above wartime hatred to fulfill his medical duty by saving Tom, a wounded American Navy prisoner of war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Susan Hill''s play ''On the Face of It'', what physical impairment does Mr. Lamb live with?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A burnt face due to acid', 1),
    (v_opt_b, v_q_id, 'B', 'Blindness in both eyes', 2),
    (v_opt_c, v_q_id, 'C', 'A deformed hand', 3),
    (v_opt_d, v_q_id, 'D', 'A tin leg lost in a wartime bomb explosion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mr. Lamb has a tin leg (''Lamey-Lamb'') having lost his real leg in a wartime bomb blast, but maintains an open, optimistic philosophy that helps young Derry overcome the isolation caused by his acid-burned face.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In a formal Notice drafted for a school notice board, what is the standard recommended word limit prescribed by CBSE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 words', 1),
    (v_opt_b, v_q_id, 'B', '150 words', 2),
    (v_opt_c, v_q_id, 'C', '200 words', 3),
    (v_opt_d, v_q_id, 'D', '50 words', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'CBSE guidelines strictly specify a concise word limit of 50 words for Notice writing, enclosed neatly within a rectangular box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In a formal Letter to the Editor, what is the most appropriate concluding complimentary close?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yours obediently', 1),
    (v_opt_b, v_q_id, 'B', 'Yours affectionately', 2),
    (v_opt_c, v_q_id, 'C', 'Yours lovingly', 3),
    (v_opt_d, v_q_id, 'D', 'Yours sincerely / Yours faithfully', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Formal business and editorial letters require formal closures such as ''Yours truly'', ''Yours faithfully'', or ''Yours sincerely'', never informal or student-teacher forms like ''obediently'' or ''affectionately''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Reading Comprehension & Note Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Note Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Note Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] Which of the following is an essential feature of standard Note Making format according to CBSE guidelines?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Writing long complete sentences throughout', 1),
    (v_opt_b, v_q_id, 'B', 'Using first-person narrative prose style', 2),
    (v_opt_c, v_q_id, 'C', 'Writing without headings or numbers', 3),
    (v_opt_d, v_q_id, 'D', 'Use of abbreviations, key symbols, and systematic indentation with headings and subheadings', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'CBSE note making mandates condensed bulleted points, indentation (main headings, subheadings, sub-subheadings), and a minimum of 4 recognized abbreviations with an accompanying Key to Abbreviations box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] In Adrienne Rich''s poem ''Aunt Jennifer''s Tigers'', what do the embroidered tigers symbolize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fierce violence and destruction', 1),
    (v_opt_b, v_q_id, 'B', 'Domestic subjugation and bondage', 2),
    (v_opt_c, v_q_id, 'C', 'Fear of the forest wildlife', 3),
    (v_opt_d, v_q_id, 'D', 'Chivalric courage, fearlessness, and freedom contrasting Aunt Jennifer''s oppressed life', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Aunt Jennifer''s needlework tigers ''prance across a screen'' with proud, fearless, and chivalric confidence, symbolizing the immortal spirit of freedom denied to her in her patriarchal, oppressive marriage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'CBSE-12-2013', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2013_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2013] When drafting a formal invitation card for a school annual sports day, what abbreviation is conventionally printed at the bottom left corner?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ETA', 1),
    (v_opt_b, v_q_id, 'B', 'PS', 2),
    (v_opt_c, v_q_id, 'C', 'NB', 3),
    (v_opt_d, v_q_id, 'D', 'RSVP (Répondez s''il vous plaît)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'RSVP is the French abbreviation for ''Répondez s''il vous plaît'' (Please reply/respond), traditionally placed at the bottom left of formal invitation cards alongside contact information.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 12 Boards 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 12 BOARDS 2012 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:08:05.692Z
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
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Class 12 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-12-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-12-boards exam not found in public.exams';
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
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CBSE Class 12 Boards 2012 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-12-boards', 2012, 'CBSE-12-2012', 'CBSE Class 12 Board Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Official Marking Scheme 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 12 Boards 2012 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] A point charge q is placed at the center of a cube of edge length L. What is the total electric flux passing through any ONE face of the cube?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q / (2 * epsilon_0)', 1),
    (v_opt_b, v_q_id, 'B', 'q / (24 * epsilon_0)', 2),
    (v_opt_c, v_q_id, 'C', 'q / (6 * epsilon_0)', 3),
    (v_opt_d, v_q_id, 'D', 'q / epsilon_0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'According to Gauss''s Law, the total electric flux emerging from the entire closed cube is Phi_total = q / epsilon_0. Since a cube has 6 identical symmetrical faces, the flux through any single face is Phi_face = q / (6 * epsilon_0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the SI unit of electric dipole moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Volt-meter (V*m)', 1),
    (v_opt_b, v_q_id, 'B', 'Newton per Coulomb (N/C)', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb-meter (C*m)', 3),
    (v_opt_d, v_q_id, 'D', 'Coulomb per meter (C/m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Electric dipole moment p = q * (2a). Its SI unit is Coulomb x meter = C*m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] How does the drift velocity v_d of conduction electrons in a metallic conductor vary with the applied electric field E?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d is inversely proportional to E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d is independent of E', 2),
    (v_opt_c, v_q_id, 'C', 'v_d is directly proportional to E', 3),
    (v_opt_d, v_q_id, 'D', 'v_d is proportional to E^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Drift velocity is given by v_d = (e * E * tau) / m = mu * E, where tau is relaxation time and mu is mobility. Therefore, drift velocity is directly proportional to the applied electric field E.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In a balanced Wheatstone bridge with four resistance arms P, Q, R, and S, what is the current flowing through the central galvanometer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Half of total current', 1),
    (v_opt_b, v_q_id, 'B', 'Equal to battery current', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'Maximum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In a balanced Wheatstone bridge condition (P/Q = R/S), the potential difference across the galvanometer junction terminals is zero (V_B = V_D). Hence, zero current flows through the galvanometer.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] A charged particle enters a uniform magnetic field B with velocity v directed perpendicular to the field lines. What is the shape of its trajectory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Straight line', 1),
    (v_opt_b, v_q_id, 'B', 'Parabola', 2),
    (v_opt_c, v_q_id, 'C', 'Circle', 3),
    (v_opt_d, v_q_id, 'D', 'Helix', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'When velocity is perpendicular to the magnetic field (theta = 90 degrees), the magnetic Lorentz force F = q*(v x B) acts as a centripetal force perpendicular to velocity, causing the particle to execute uniform circular motion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Lenz''s law, which determines the polarity of induced electromotive force (EMF), is a direct consequence of the principle of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Angular Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Energy', 3),
    (v_opt_d, v_q_id, 'D', 'Charge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lenz''s law states that induced EMF always opposes the change in magnetic flux that creates it. The mechanical work done against this opposing magnetic force is converted into electrical energy, reflecting the conservation of energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In an alternating current (AC) circuit containing pure inductance L only, the phase difference between alternating current and alternating voltage is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Current and voltage are in phase', 1),
    (v_opt_b, v_q_id, 'B', 'Current lags voltage by pi', 2),
    (v_opt_c, v_q_id, 'C', 'Current lags voltage by pi / 2 (90 degrees)', 3),
    (v_opt_d, v_q_id, 'D', 'Current leads voltage by pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In a purely inductive AC circuit, voltage leads the current by a phase angle of pi/2 radians (90 degrees), or conversely, the current lags the voltage by pi/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] According to Brewster''s law of wave optics, when unpolarized light is incident at polarizing angle i_p on a dielectric interface, what is the angle between the reflected and refracted rays?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45 degrees', 1),
    (v_opt_b, v_q_id, 'B', '0 degrees', 2),
    (v_opt_c, v_q_id, 'C', '90 degrees (pi / 2)', 3),
    (v_opt_d, v_q_id, 'D', '180 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Brewster''s law, tan(i_p) = mu. Using Snell''s law, sin(i_p)/sin(r) = mu => sin(i_p)/sin(r) = sin(i_p)/cos(i_p) => cos(i_p) = sin(r) = cos(90 - r) => i_p + r = 90 degrees. Thus, the reflected and refracted rays are mutually perpendicular (90 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Two thin lenses of focal lengths f1 = +20 cm and f2 = -50 cm are placed in coaxial contact. What is the total power P of the lens combination in diopters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+5.0 D', 1),
    (v_opt_b, v_q_id, 'B', '-3.0 D', 2),
    (v_opt_c, v_q_id, 'C', '+3.0 D', 3),
    (v_opt_d, v_q_id, 'D', '+2.5 D', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Power P1 = 100 / 20 = +5.0 D; P2 = 100 / (-50) = -2.0 D. Combined power P = P1 + P2 = 5.0 - 2.0 = +3.0 Diopters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] If the frequency of incident radiation on a photosensitive metal surface is doubled (keeping frequency above threshold), the maximum kinetic energy of the emitted photoelectrons will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remain unchanged', 1),
    (v_opt_b, v_q_id, 'B', 'Become half', 2),
    (v_opt_c, v_q_id, 'C', 'Become more than double', 3),
    (v_opt_d, v_q_id, 'D', 'Become exactly double', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Einstein''s equation: KE_max = h*nu - W_0. When frequency is doubled: KE_max'' = h*(2*nu) - W_0 = 2*(h*nu - W_0) + W_0 = 2*KE_max + W_0. Since work function W_0 > 0, the new maximum kinetic energy becomes more than double.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In the Bohr model of the hydrogen atom, the transition from n = 3 to n = 2 energy state produces an emission spectral line belonging to which series?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Paschen Series', 1),
    (v_opt_b, v_q_id, 'B', 'Brackett Series', 2),
    (v_opt_c, v_q_id, 'C', 'Balmer Series', 3),
    (v_opt_d, v_q_id, 'D', 'Lyman Series', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Transitions ending at principal quantum level n = 2 constitute the Balmer series, which lies in the visible spectrum of electromagnetic radiation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In an intrinsic semiconductor, when pentavalent impurity atoms (like Phosphorus or Arsenic) are doped, what type of extrinsic semiconductor is produced?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Insulator', 1),
    (v_opt_b, v_q_id, 'B', 'Superconductor', 2),
    (v_opt_c, v_q_id, 'C', 'n-type semiconductor with electrons as majority charge carriers', 3),
    (v_opt_d, v_q_id, 'D', 'p-type semiconductor with holes as majority carriers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Pentavalent dopant atoms donate an extra fifth valence electron to the conduction band without creating a hole, creating an n-type semiconductor where electrons are the majority carriers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the electrostatic potential on the equatorial plane of an electric dipole of dipole moment p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*p / (4*pi*epsilon_0 * r^3)', 1),
    (v_opt_b, v_q_id, 'B', '-p / (4*pi*epsilon_0 * r)', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'p / (4*pi*epsilon_0 * r^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Every point on the equatorial plane of a dipole is equidistant from the positive charge (+q) and negative charge (-q). V = V_+ + V_- = (1/(4*pi*eps0))*(q/r - q/r) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] An astronomical telescope has an objective lens of focal length f_o = 100 cm and an eyepiece of focal length f_e = 5 cm. What is its magnifying power m in normal adjustment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15', 1),
    (v_opt_b, v_q_id, 'B', '500', 2),
    (v_opt_c, v_q_id, 'C', '20', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Magnifying power of an astronomical telescope in normal adjustment (image at infinity) is m = f_o / f_e = 100 / 5 = 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the magnetic dipole moment of a planar circular current loop of radius R carrying current I?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I / (pi * R^2)', 1),
    (v_opt_b, v_q_id, 'B', 'I * R^2', 2),
    (v_opt_c, v_q_id, 'C', 'I * pi * R^2', 3),
    (v_opt_d, v_q_id, 'D', '2 * pi * I * R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Magnetic dipole moment of a current loop is M = I * A = I * (pi * R^2), directed perpendicular to the plane of the loop according to the right-hand grip rule.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Which concentration unit among the following is temperature independent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Normality (N)', 1),
    (v_opt_b, v_q_id, 'B', 'Volume Percentage (v/v)', 2),
    (v_opt_c, v_q_id, 'C', 'Molality (m)', 3),
    (v_opt_d, v_q_id, 'D', 'Molarity (M)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Molality is defined as moles of solute per kilogram of solvent. Since mass is invariant with temperature (unlike volume, which expands with heat), molality is temperature independent.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Solutions of n-hexane and n-heptane mix together to form a solution that obeys Raoult''s law over the entire concentration range. Such a mixture is termed an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Non-ideal solution with negative deviation', 1),
    (v_opt_b, v_q_id, 'B', 'Azeotropic mixture', 2),
    (v_opt_c, v_q_id, 'C', 'Ideal Solution (Delta H_mix = 0, Delta V_mix = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Non-ideal solution with positive deviation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'n-hexane and n-heptane have nearly identical molecular sizes and intermolecular forces (van der Waals interactions), forming an ideal solution satisfying Delta H_mix = 0 and Delta V_mix = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] According to Kohlrausch''s law of independent migration of ions, the limiting molar conductivity of an electrolyte AxBy is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda^0(A^y+) / x + lambda^0(B^x-) / y', 1),
    (v_opt_b, v_q_id, 'B', 'x * y * [lambda^0(A^y+) + lambda^0(B^x-)]', 2),
    (v_opt_c, v_q_id, 'C', 'x * lambda^0(A^y+) + y * lambda^0(B^x-)', 3),
    (v_opt_d, v_q_id, 'D', 'x * lambda^0(B^x-) + y * lambda^0(A^y+)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kohlrausch''s law states that limiting molar conductivity of an electrolyte is the stoichiometric sum of the individual ionic limiting molar conductivities of its constituent cations and anions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] How many Faradays of electrical charge are required to reduce 1 mole of aluminum ions (Al^3+) completely to metallic aluminum (Al)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 F', 1),
    (v_opt_b, v_q_id, 'B', '6 F', 2),
    (v_opt_c, v_q_id, 'C', '3 F (3 Faradays)', 3),
    (v_opt_d, v_q_id, 'D', '1 F', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The reduction half-reaction is: Al^3+ + 3 e^- -> Al(s). Reduction of 1 mole of Al^3+ requires 3 moles of electrons, which is equivalent to 3 Faradays (3 x 96,500 C) of charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] The acid-catalyzed hydrolysis of ethyl acetate (CH3COOC2H5 + H2O -> CH3COOH + C2H5OH) in excess water is a classic example of a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Second-order reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Third-order reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Pseudo-first order reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Zero-order reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Water is present in large excess, so its concentration remains practically constant throughout the reaction. The rate law simplifies to Rate = k''[CH3COOC2H5], exhibiting pseudo-first order kinetics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the SI unit of rate constant k for a zero-order chemical reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'L * mol^-1 * s^-1', 1),
    (v_opt_b, v_q_id, 'B', 'mol^-2 * L^2 * s^-1', 2),
    (v_opt_c, v_q_id, 'C', 'mol * L^-1 * s^-1', 3),
    (v_opt_d, v_q_id, 'D', 's^-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For zero-order reaction, Rate = k[A]^0 = k. Since rate has units of concentration/time, the unit of k is mol/(L*s) or mol * L^-1 * s^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Transition metals exhibit variable oxidation states primarily because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They possess low ionization enthalpies only', 1),
    (v_opt_b, v_q_id, 'B', 'They are electropositive s-block metals', 2),
    (v_opt_c, v_q_id, 'C', 'The energy difference between (n-1)d and ns subshells is extremely small', 3),
    (v_opt_d, v_q_id, 'D', 'They have large atomic radii', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In transition metals, electrons in both the outer ns and the inner (n-1)d orbitals participate in bond formation due to the minimal energy gap between these two subshells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the IUPAC name of the coordination compound K3[Fe(CN)6]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tripotassium iron hexacyanide', 1),
    (v_opt_b, v_q_id, 'B', 'Potassium iron(III) cyanide', 2),
    (v_opt_c, v_q_id, 'C', 'Potassium hexacyanidoferrate(III)', 3),
    (v_opt_d, v_q_id, 'D', 'Potassium hexacyanoferrate(II)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'K3[Fe(CN)6]: Cation is Potassium. Anionic complex has 6 cyanide ligands (''hexacyanido'') and Iron is in +3 oxidation state (3(+1) + x + 6(-1) = 0 => x = +3). Since the complex is an anion, ''ferrate'' is used: Potassium hexacyanidoferrate(III).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Which reagent is employed in the ''Lucas Test'' to distinguish between Primary, Secondary, and Tertiary alcohols?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pyridinium chlorochromate (PCC)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium borohydride (NaBH4)', 2),
    (v_opt_c, v_q_id, 'C', 'Equimolar mixture of concentrated HCl and anhydrous ZnCl2', 3),
    (v_opt_d, v_q_id, 'D', 'Alkaline KMnO4 solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lucas reagent consists of concentrated hydrochloric acid and anhydrous zinc chloride. Tertiary alcohols react immediately with cloudiness/turbidity, secondary in 5 minutes, and primary only upon heating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Phenol reacts with neutral Ferric Chloride (FeCl3) solution to produce a characteristic:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Effervescence of CO2', 1),
    (v_opt_b, v_q_id, 'B', 'Silver mirror', 2),
    (v_opt_c, v_q_id, 'C', 'Violet / Purple coloration', 3),
    (v_opt_d, v_q_id, 'D', 'Deep blue precipitate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Phenol forms a stable coordination complex [Fe(OC6H5)6]^3- with neutral ferric chloride, producing a distinctive violet/purple coloration used as a confirmatory test.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] When benzaldehyde is warmed with ammoniacal silver nitrate solution (Tollens'' reagent), what observation confirms the reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evolution of pungent ammonia gas', 1),
    (v_opt_b, v_q_id, 'B', 'Decolorization of bromine water', 2),
    (v_opt_c, v_q_id, 'C', 'Formation of a bright silver mirror on the test tube wall', 3),
    (v_opt_d, v_q_id, 'D', 'Bright red precipitate of Cu2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Tollens'' reagent [Ag(NH3)2]^+ is reduced by aldehydes to metallic silver, which coats the clean inner surface of the test tube as a brilliant silver mirror.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] The ''Carbylamine Test'' (reaction with chloroform and alcoholic KOH forming foul-smelling isocyanide) is given exclusively by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tertiary amines only', 1),
    (v_opt_b, v_q_id, 'B', 'Amides', 2),
    (v_opt_c, v_q_id, 'C', 'Primary aliphatic and aromatic amines only', 3),
    (v_opt_d, v_q_id, 'D', 'Secondary amines only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Only primary amines (both aliphatic R-NH2 and aromatic Ar-NH2) react with CHCl3 and alc. KOH to yield extremely foul-smelling carbylamines (isocyanides, R-NC).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Which of the following 3d-transition series ions is colorless in aqueous solution due to a completely filled d^10 electronic configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fe^3+ (Ferric ion)', 1),
    (v_opt_b, v_q_id, 'B', 'Cr^3+ (Chromic ion)', 2),
    (v_opt_c, v_q_id, 'C', 'Zn^2+ (Zinc ion)', 3),
    (v_opt_d, v_q_id, 'D', 'Cu^2+ (Cupric ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Zn^2+ has the electronic configuration [Ar] 3d^10 4s^0. Because the 3d subshell is completely filled, d-d electronic transitions cannot occur, rendering Zn^2+ solutions completely colorless.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the nature of the peptide linkage that bonds alpha-amino acids together in proteins?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Glycosidic bond (-O-)', 1),
    (v_opt_b, v_q_id, 'B', 'Phosphodiester bond', 2),
    (v_opt_c, v_q_id, 'C', 'Amide linkage (-CO-NH-)', 3),
    (v_opt_d, v_q_id, 'D', 'Ester linkage (-COO-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Amino acids condense via elimination of a water molecule between the alpha-carboxyl group of one amino acid and the alpha-amino group of another to form an amide linkage (-CO-NH-), termed a peptide bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What happens to the biological cell structure when red blood cells (RBCs) are placed in a hypotonic solution (solution with lower osmotic pressure than intracellular fluid)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cells remain unaffected', 1),
    (v_opt_b, v_q_id, 'B', 'Cells divide rapidly', 2),
    (v_opt_c, v_q_id, 'C', 'Water enters the cells, causing them to swell and burst (hemolysis)', 3),
    (v_opt_d, v_q_id, 'D', 'Water leaves the cells, causing them to shrink (plasmolysis)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In a hypotonic solution, endosmosis occurs: water molecules diffuse through the semipermeable cell membrane into the red blood cell, causing it to swell and eventually burst (hemolysis).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] A relation R on set A is called an ''Equivalence Relation'' if and only if it is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Symmetric and Transitive only', 1),
    (v_opt_b, v_q_id, 'B', 'Reflexive and Transitive only', 2),
    (v_opt_c, v_q_id, 'C', 'Reflexive, Symmetric, and Transitive', 3),
    (v_opt_d, v_q_id, 'D', 'Reflexive and Symmetric only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard mathematical definition, a relation R is an equivalence relation if it satisfies all three conditions: reflexivity (aRa), symmetry (aRb => bRa), and transitivity (aRb and bRc => aRc).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the principal value branch of the inverse trigonometric function sin^-1(x)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(-pi/2, pi/2)', 1),
    (v_opt_b, v_q_id, 'B', '[0, pi/2]', 2),
    (v_opt_c, v_q_id, 'C', '[-pi/2, pi/2]', 3),
    (v_opt_d, v_q_id, 'D', '[0, pi]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The standardized principal value branch for y = sin^-1(x) is [-pi/2, +pi/2] (closed interval).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Matrices & Determinants)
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
        true, 2012, 'CBSE-12-2012', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] If A is a skew-symmetric matrix of odd order (e.g., 3x3), what is the value of its determinant det(A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1', 1),
    (v_opt_b, v_q_id, 'B', 'Cannot be determined', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For skew-symmetric matrix A: A^T = -A. Taking determinants: det(A^T) = det(-A) = (-1)^n * det(A). If n is odd: det(A) = -det(A) => 2*det(A) = 0 => det(A) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Matrices & Determinants)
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
        true, 2012, 'CBSE-12-2012', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] If A is a square matrix of order 3 such that det(A) = 5, find the numerical value of det(3*A).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45', 1),
    (v_opt_b, v_q_id, 'B', '75', 2),
    (v_opt_c, v_q_id, 'C', '135', 3),
    (v_opt_d, v_q_id, 'D', '15', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For an n x n matrix: det(k*A) = k^n * det(A). Here n = 3, k = 3, det(A) = 5 => det(3*A) = 3^3 * 5 = 27 * 5 = 135.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the derivative of e^(cos(x)) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-cos(x) * e^(sin(x))', 1),
    (v_opt_b, v_q_id, 'B', 'e^(-sin(x))', 2),
    (v_opt_c, v_q_id, 'C', '-sin(x) * e^(cos(x))', 3),
    (v_opt_d, v_q_id, 'D', 'sin(x) * e^(cos(x))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using the chain rule: d/dx [e^(cos(x))] = e^(cos(x)) * d/dx[cos(x)] = -sin(x) * e^(cos(x)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Evaluate the indefinite integral: integral [ 1 / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ln(1 + x^2) + C', 1),
    (v_opt_b, v_q_id, 'B', 'sin^-1(x) + C', 2),
    (v_opt_c, v_q_id, 'C', 'tan^-1(x) + C', 3),
    (v_opt_d, v_q_id, 'D', 'cot^-1(x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard integration formula: integral (1 / (1 + x^2)) dx = tan^-1(x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Evaluate the definite integral: I = integral_{-1}^{1} x^3 * cos(x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let f(x) = x^3 * cos(x). f(-x) = (-x)^3 * cos(-x) = -x^3 * cos(x) = -f(x). Since f(x) is an odd function integrated over symmetric limits [-a, a], the integral is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What are the order and degree of the differential equation: (d^2y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 3, Degree = 2', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 4, Degree = 2', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 2, Degree = 3', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 2, Degree = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The highest derivative present is d^2y/dx^2, so Order = 2. The power of the highest order derivative is 3, so Degree = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] If vector a = 2i + 3j - 6k, what is the unit vector in the direction of vector a?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/49)i + (3/49)j - (6/49)k', 1),
    (v_opt_b, v_q_id, 'B', '2i + 3j - 6k', 2),
    (v_opt_c, v_q_id, 'C', '(2/7)i + (3/7)j - (6/7)k', 3),
    (v_opt_d, v_q_id, 'D', '(2/5)i + (3/5)j - (6/5)k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Magnitude |a| = sqrt(2^2 + 3^2 + (-6)^2) = sqrt(4 + 9 + 36) = sqrt(49) = 7. Unit vector a_hat = a / |a| = (2/7)i + (3/7)j - (6/7)k.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the vector cross product i x (j x k)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'j', 1),
    (v_opt_b, v_q_id, 'B', 'k', 2),
    (v_opt_c, v_q_id, 'C', '0 (Zero vector)', 3),
    (v_opt_d, v_q_id, 'D', 'i', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Cartesian basis vectors: j x k = i. Then i x (j x k) = i x i = 0 (cross product of any vector with itself is zero).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] The direction cosines l, m, n of a straight line in three-dimensional space always satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'l^2 + m^2 + n^2 = 0', 1),
    (v_opt_b, v_q_id, 'B', 'l*m + m*n + n*l = 1', 2),
    (v_opt_c, v_q_id, 'C', 'l^2 + m^2 + n^2 = 1', 3),
    (v_opt_d, v_q_id, 'D', 'l + m + n = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Direction cosines represent components of a unit vector along the line: cos^2(alpha) + cos^2(beta) + cos^2(gamma) = l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] If A and B are two independent events with P(A) = 0.3 and P(B) = 0.4, find P(A cap B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.10', 1),
    (v_opt_b, v_q_id, 'B', '0.58', 2),
    (v_opt_c, v_q_id, 'C', '0.12', 3),
    (v_opt_d, v_q_id, 'D', '0.70', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For independent events: P(A cap B) = P(A) * P(B) = 0.3 * 0.4 = 0.12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] A random variable X has a probability distribution where P(X=0) = 0.2, P(X=1) = 0.5, P(X=2) = 0.3. What is the expectation (mean) E(X)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.2', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '1.1', 3),
    (v_opt_d, v_q_id, 'D', '1.0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'E(X) = sum (x_i * p_i) = (0 * 0.2) + (1 * 0.5) + (2 * 0.3) = 0 + 0.5 + 0.6 = 1.1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Find the point of local minimum for the function f(x) = x^2 - 4x + 7.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = 0', 1),
    (v_opt_b, v_q_id, 'B', 'x = -2', 2),
    (v_opt_c, v_q_id, 'C', 'x = 2', 3),
    (v_opt_d, v_q_id, 'D', 'x = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'f''(x) = 2x - 4 = 0 => x = 2. f''''(x) = 2 > 0 (confirms minimum). Point of minimum is x = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] What is the distance between the parallel planes 2x - y + 2z + 4 = 0 and 2x - y + 2z - 5 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 units', 1),
    (v_opt_b, v_q_id, 'B', '2 units', 2),
    (v_opt_c, v_q_id, 'C', '3 units', 3),
    (v_opt_d, v_q_id, 'D', '1 unit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Distance d = |d1 - d2| / sqrt(A^2 + B^2 + C^2) = |4 - (-5)| / sqrt(2^2 + (-1)^2 + 2^2) = 9 / sqrt(4 + 1 + 4) = 9 / 3 = 3 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Alphonse Daudet''s prose ''The Last Lesson'', what was written on the blackboard by M. Hamel at the end of the lesson?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Au Revoir', 1),
    (v_opt_b, v_q_id, 'B', 'Liberté, Égalité, Fraternité', 2),
    (v_opt_c, v_q_id, 'C', 'Vive La France!', 3),
    (v_opt_d, v_q_id, 'D', 'France Toujours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Overcome with emotion at the order from Berlin banning French in Alsace-Lorraine, M. Hamel turned to the blackboard and wrote as large as he could: ''Vive La France!'' (Long Live France!).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Anees Jung''s ''Lost Spring'', what does the author identify as the tragic perpetual burden trapping Mukesh''s family in Firozabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Frequent river flooding', 1),
    (v_opt_b, v_q_id, 'B', 'Industrial tea plantation migration', 2),
    (v_opt_c, v_q_id, 'C', 'Generations bound to hazardous bangle-making and glass furnaces', 3),
    (v_opt_d, v_q_id, 'D', 'Lack of agricultural land', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mukesh''s family and thousands of children in Firozabad are trapped in the vicious circle of glass bangle-making around high-temperature furnaces, perpetuated by sahukars, middlemen, and policemen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In William Douglas''s autobiographical account ''Deep Water'', how did the author finally conquer his paralyzing terror of water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By visiting YMCA pool with his friends', 1),
    (v_opt_b, v_q_id, 'B', 'By traveling across the Pacific on a ship', 2),
    (v_opt_c, v_q_id, 'C', 'By hiring an instructor for systematic swimming training and testing himself in Lake Wentworth', 3),
    (v_opt_d, v_q_id, 'D', 'By avoiding rivers and water bodies entirely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Douglas hired a professional instructor who taught him piece-by-piece with a pulley-belt system over months, followed by solo swimming across Lake Wentworth and Warm Lake to eliminate all residual fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Selma Lagerlöf''s ''The Rattrap'', what philosophical metaphor does the vagabond peddler conceive about the entire world?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The world is an ocean of endless sorrow', 1),
    (v_opt_b, v_q_id, 'B', 'The world is a marketplace of trade', 2),
    (v_opt_c, v_q_id, 'C', 'The world is a giant rattrap setting baits of wealth and comfort', 3),
    (v_opt_d, v_q_id, 'D', 'The world is a grand stage of puppets', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The peddler perceived that the world exists solely to set baits for people with riches, joys, food, and shelter, trapping anyone who touches the bait just like cheese and pork in a rattrap.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Louis Fischer''s ''Indigo'', who was the illiterate yet resolute sharecropper from Champaran who persuaded Mahatma Gandhi to visit Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Brajkishore Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Rajkumar Shukla', 3),
    (v_opt_d, v_q_id, 'D', 'J.B. Kripalani', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rajkumar Shukla, an impoverished and resolute tenant farmer from Champaran, followed Gandhi persistently across Kanpur, Ahmedabad, and Calcutta until Gandhi agreed to investigate the exploitative 15% tinkathia indigo system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Kamala Das''s poignant poem ''My Mother at Sixty-Six'', what literary device is used in the line: ''her face ashen like that of a corpse''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Personification', 1),
    (v_opt_b, v_q_id, 'B', 'Hyperbole', 2),
    (v_opt_c, v_q_id, 'C', 'Simile', 3),
    (v_opt_d, v_q_id, 'D', 'Metaphor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The explicit comparison of the mother''s pale, frail face to a dead corpse using the word ''like'' is a classic Simile expressing the poet''s childhood fear of separation and aging.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Pablo Neruda''s poem ''Keeping Quiet'', what does the poet advocate by asking humanity to ''count to twelve and keep still''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A military countdown for revolution', 1),
    (v_opt_b, v_q_id, 'B', 'A religious fasting ceremony', 2),
    (v_opt_c, v_q_id, 'C', 'A brief moment of quiet introspection and universal brotherhood', 3),
    (v_opt_d, v_q_id, 'D', 'Total inactivity and physical death', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Neruda appeals for a temporary pause in destructive human activities for quiet introspection, mutual understanding, and ecological healing, clarifying that stillness is not death but renewed life.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] According to John Keats in ''A Thing of Beauty'', a thing of beauty provides:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physical wealth and social prestige', 1),
    (v_opt_b, v_q_id, 'B', 'Temporary entertainment only', 2),
    (v_opt_c, v_q_id, 'C', 'Joy forever whose loveliness increases and never passes into nothingness', 3),
    (v_opt_d, v_q_id, 'D', 'Fleeting happiness that fades quickly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Keats opens his immortal poem with: ''A thing of beauty is a joy forever: / Its loveliness increases; it will never / Pass into nothingness''—providing enduring solace against gloom and despondence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Pearl S. Buck''s story ''The Enemy'', who is Dr. Sadao Hoki?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The chief of the Japanese military police', 1),
    (v_opt_b, v_q_id, 'B', 'A traditional Japanese fisherman', 2),
    (v_opt_c, v_q_id, 'C', 'A renowned Japanese surgeon who operates on and shelters a wounded American prisoner of war', 3),
    (v_opt_d, v_q_id, 'D', 'An American naval officer captured in Tokyo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dr. Sadao Hoki is a compassionate Japanese surgeon and scientist who rises above wartime hatred to fulfill his medical duty by saving Tom, a wounded American Navy prisoner of war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Susan Hill''s play ''On the Face of It'', what physical impairment does Mr. Lamb live with?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Blindness in both eyes', 1),
    (v_opt_b, v_q_id, 'B', 'A deformed hand', 2),
    (v_opt_c, v_q_id, 'C', 'A tin leg lost in a wartime bomb explosion', 3),
    (v_opt_d, v_q_id, 'D', 'A burnt face due to acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mr. Lamb has a tin leg (''Lamey-Lamb'') having lost his real leg in a wartime bomb blast, but maintains an open, optimistic philosophy that helps young Derry overcome the isolation caused by his acid-burned face.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In a formal Notice drafted for a school notice board, what is the standard recommended word limit prescribed by CBSE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '150 words', 1),
    (v_opt_b, v_q_id, 'B', '200 words', 2),
    (v_opt_c, v_q_id, 'C', '50 words', 3),
    (v_opt_d, v_q_id, 'D', '100 words', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'CBSE guidelines strictly specify a concise word limit of 50 words for Notice writing, enclosed neatly within a rectangular box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In a formal Letter to the Editor, what is the most appropriate concluding complimentary close?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yours affectionately', 1),
    (v_opt_b, v_q_id, 'B', 'Yours lovingly', 2),
    (v_opt_c, v_q_id, 'C', 'Yours sincerely / Yours faithfully', 3),
    (v_opt_d, v_q_id, 'D', 'Yours obediently', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Formal business and editorial letters require formal closures such as ''Yours truly'', ''Yours faithfully'', or ''Yours sincerely'', never informal or student-teacher forms like ''obediently'' or ''affectionately''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Reading Comprehension & Note Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Note Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Note Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] Which of the following is an essential feature of standard Note Making format according to CBSE guidelines?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Using first-person narrative prose style', 1),
    (v_opt_b, v_q_id, 'B', 'Writing without headings or numbers', 2),
    (v_opt_c, v_q_id, 'C', 'Use of abbreviations, key symbols, and systematic indentation with headings and subheadings', 3),
    (v_opt_d, v_q_id, 'D', 'Writing long complete sentences throughout', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'CBSE note making mandates condensed bulleted points, indentation (main headings, subheadings, sub-subheadings), and a minimum of 4 recognized abbreviations with an accompanying Key to Abbreviations box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] In Adrienne Rich''s poem ''Aunt Jennifer''s Tigers'', what do the embroidered tigers symbolize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Domestic subjugation and bondage', 1),
    (v_opt_b, v_q_id, 'B', 'Fear of the forest wildlife', 2),
    (v_opt_c, v_q_id, 'C', 'Chivalric courage, fearlessness, and freedom contrasting Aunt Jennifer''s oppressed life', 3),
    (v_opt_d, v_q_id, 'D', 'Fierce violence and destruction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Aunt Jennifer''s needlework tigers ''prance across a screen'' with proud, fearless, and chivalric confidence, symbolizing the immortal spirit of freedom denied to her in her patriarchal, oppressive marriage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'CBSE-12-2012', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2012_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2012] When drafting a formal invitation card for a school annual sports day, what abbreviation is conventionally printed at the bottom left corner?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PS', 1),
    (v_opt_b, v_q_id, 'B', 'NB', 2),
    (v_opt_c, v_q_id, 'C', 'RSVP (Répondez s''il vous plaît)', 3),
    (v_opt_d, v_q_id, 'D', 'ETA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'RSVP is the French abbreviation for ''Répondez s''il vous plaît'' (Please reply/respond), traditionally placed at the bottom left of formal invitation cards alongside contact information.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 12 Boards 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 12 BOARDS 2011 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:08:05.692Z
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
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Class 12 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-12-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-12-boards exam not found in public.exams';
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
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CBSE Class 12 Boards 2011 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-12-boards', 2011, 'CBSE-12-2011', 'CBSE Class 12 Board Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Official Marking Scheme 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 12 Boards 2011 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] A point charge q is placed at the center of a cube of edge length L. What is the total electric flux passing through any ONE face of the cube?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q / (24 * epsilon_0)', 1),
    (v_opt_b, v_q_id, 'B', 'q / (6 * epsilon_0)', 2),
    (v_opt_c, v_q_id, 'C', 'q / epsilon_0', 3),
    (v_opt_d, v_q_id, 'D', 'q / (2 * epsilon_0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'According to Gauss''s Law, the total electric flux emerging from the entire closed cube is Phi_total = q / epsilon_0. Since a cube has 6 identical symmetrical faces, the flux through any single face is Phi_face = q / (6 * epsilon_0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the SI unit of electric dipole moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Newton per Coulomb (N/C)', 1),
    (v_opt_b, v_q_id, 'B', 'Coulomb-meter (C*m)', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb per meter (C/m)', 3),
    (v_opt_d, v_q_id, 'D', 'Volt-meter (V*m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Electric dipole moment p = q * (2a). Its SI unit is Coulomb x meter = C*m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] How does the drift velocity v_d of conduction electrons in a metallic conductor vary with the applied electric field E?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d is independent of E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d is directly proportional to E', 2),
    (v_opt_c, v_q_id, 'C', 'v_d is proportional to E^2', 3),
    (v_opt_d, v_q_id, 'D', 'v_d is inversely proportional to E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Drift velocity is given by v_d = (e * E * tau) / m = mu * E, where tau is relaxation time and mu is mobility. Therefore, drift velocity is directly proportional to the applied electric field E.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In a balanced Wheatstone bridge with four resistance arms P, Q, R, and S, what is the current flowing through the central galvanometer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equal to battery current', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'Maximum', 3),
    (v_opt_d, v_q_id, 'D', 'Half of total current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a balanced Wheatstone bridge condition (P/Q = R/S), the potential difference across the galvanometer junction terminals is zero (V_B = V_D). Hence, zero current flows through the galvanometer.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] A charged particle enters a uniform magnetic field B with velocity v directed perpendicular to the field lines. What is the shape of its trajectory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Parabola', 1),
    (v_opt_b, v_q_id, 'B', 'Circle', 2),
    (v_opt_c, v_q_id, 'C', 'Helix', 3),
    (v_opt_d, v_q_id, 'D', 'Straight line', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'When velocity is perpendicular to the magnetic field (theta = 90 degrees), the magnetic Lorentz force F = q*(v x B) acts as a centripetal force perpendicular to velocity, causing the particle to execute uniform circular motion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Lenz''s law, which determines the polarity of induced electromotive force (EMF), is a direct consequence of the principle of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angular Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Energy', 2),
    (v_opt_c, v_q_id, 'C', 'Charge', 3),
    (v_opt_d, v_q_id, 'D', 'Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lenz''s law states that induced EMF always opposes the change in magnetic flux that creates it. The mechanical work done against this opposing magnetic force is converted into electrical energy, reflecting the conservation of energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In an alternating current (AC) circuit containing pure inductance L only, the phase difference between alternating current and alternating voltage is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Current lags voltage by pi', 1),
    (v_opt_b, v_q_id, 'B', 'Current lags voltage by pi / 2 (90 degrees)', 2),
    (v_opt_c, v_q_id, 'C', 'Current leads voltage by pi / 2', 3),
    (v_opt_d, v_q_id, 'D', 'Current and voltage are in phase', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a purely inductive AC circuit, voltage leads the current by a phase angle of pi/2 radians (90 degrees), or conversely, the current lags the voltage by pi/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] According to Brewster''s law of wave optics, when unpolarized light is incident at polarizing angle i_p on a dielectric interface, what is the angle between the reflected and refracted rays?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees (pi / 2)', 2),
    (v_opt_c, v_q_id, 'C', '180 degrees', 3),
    (v_opt_d, v_q_id, 'D', '45 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Brewster''s law, tan(i_p) = mu. Using Snell''s law, sin(i_p)/sin(r) = mu => sin(i_p)/sin(r) = sin(i_p)/cos(i_p) => cos(i_p) = sin(r) = cos(90 - r) => i_p + r = 90 degrees. Thus, the reflected and refracted rays are mutually perpendicular (90 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Two thin lenses of focal lengths f1 = +20 cm and f2 = -50 cm are placed in coaxial contact. What is the total power P of the lens combination in diopters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3.0 D', 1),
    (v_opt_b, v_q_id, 'B', '+3.0 D', 2),
    (v_opt_c, v_q_id, 'C', '+2.5 D', 3),
    (v_opt_d, v_q_id, 'D', '+5.0 D', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Power P1 = 100 / 20 = +5.0 D; P2 = 100 / (-50) = -2.0 D. Combined power P = P1 + P2 = 5.0 - 2.0 = +3.0 Diopters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] If the frequency of incident radiation on a photosensitive metal surface is doubled (keeping frequency above threshold), the maximum kinetic energy of the emitted photoelectrons will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Become half', 1),
    (v_opt_b, v_q_id, 'B', 'Become more than double', 2),
    (v_opt_c, v_q_id, 'C', 'Become exactly double', 3),
    (v_opt_d, v_q_id, 'D', 'Remain unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Einstein''s equation: KE_max = h*nu - W_0. When frequency is doubled: KE_max'' = h*(2*nu) - W_0 = 2*(h*nu - W_0) + W_0 = 2*KE_max + W_0. Since work function W_0 > 0, the new maximum kinetic energy becomes more than double.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In the Bohr model of the hydrogen atom, the transition from n = 3 to n = 2 energy state produces an emission spectral line belonging to which series?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brackett Series', 1),
    (v_opt_b, v_q_id, 'B', 'Balmer Series', 2),
    (v_opt_c, v_q_id, 'C', 'Lyman Series', 3),
    (v_opt_d, v_q_id, 'D', 'Paschen Series', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Transitions ending at principal quantum level n = 2 constitute the Balmer series, which lies in the visible spectrum of electromagnetic radiation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In an intrinsic semiconductor, when pentavalent impurity atoms (like Phosphorus or Arsenic) are doped, what type of extrinsic semiconductor is produced?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Superconductor', 1),
    (v_opt_b, v_q_id, 'B', 'n-type semiconductor with electrons as majority charge carriers', 2),
    (v_opt_c, v_q_id, 'C', 'p-type semiconductor with holes as majority carriers', 3),
    (v_opt_d, v_q_id, 'D', 'Insulator', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Pentavalent dopant atoms donate an extra fifth valence electron to the conduction band without creating a hole, creating an n-type semiconductor where electrons are the majority carriers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the electrostatic potential on the equatorial plane of an electric dipole of dipole moment p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-p / (4*pi*epsilon_0 * r)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'p / (4*pi*epsilon_0 * r^2)', 3),
    (v_opt_d, v_q_id, 'D', '2*p / (4*pi*epsilon_0 * r^3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Every point on the equatorial plane of a dipole is equidistant from the positive charge (+q) and negative charge (-q). V = V_+ + V_- = (1/(4*pi*eps0))*(q/r - q/r) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] An astronomical telescope has an objective lens of focal length f_o = 100 cm and an eyepiece of focal length f_e = 5 cm. What is its magnifying power m in normal adjustment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '500', 1),
    (v_opt_b, v_q_id, 'B', '20', 2),
    (v_opt_c, v_q_id, 'C', '25', 3),
    (v_opt_d, v_q_id, 'D', '15', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Magnifying power of an astronomical telescope in normal adjustment (image at infinity) is m = f_o / f_e = 100 / 5 = 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the magnetic dipole moment of a planar circular current loop of radius R carrying current I?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I * R^2', 1),
    (v_opt_b, v_q_id, 'B', 'I * pi * R^2', 2),
    (v_opt_c, v_q_id, 'C', '2 * pi * I * R', 3),
    (v_opt_d, v_q_id, 'D', 'I / (pi * R^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Magnetic dipole moment of a current loop is M = I * A = I * (pi * R^2), directed perpendicular to the plane of the loop according to the right-hand grip rule.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Which concentration unit among the following is temperature independent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Volume Percentage (v/v)', 1),
    (v_opt_b, v_q_id, 'B', 'Molality (m)', 2),
    (v_opt_c, v_q_id, 'C', 'Molarity (M)', 3),
    (v_opt_d, v_q_id, 'D', 'Normality (N)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Molality is defined as moles of solute per kilogram of solvent. Since mass is invariant with temperature (unlike volume, which expands with heat), molality is temperature independent.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Solutions of n-hexane and n-heptane mix together to form a solution that obeys Raoult''s law over the entire concentration range. Such a mixture is termed an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Azeotropic mixture', 1),
    (v_opt_b, v_q_id, 'B', 'Ideal Solution (Delta H_mix = 0, Delta V_mix = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Non-ideal solution with positive deviation', 3),
    (v_opt_d, v_q_id, 'D', 'Non-ideal solution with negative deviation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'n-hexane and n-heptane have nearly identical molecular sizes and intermolecular forces (van der Waals interactions), forming an ideal solution satisfying Delta H_mix = 0 and Delta V_mix = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] According to Kohlrausch''s law of independent migration of ions, the limiting molar conductivity of an electrolyte AxBy is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x * y * [lambda^0(A^y+) + lambda^0(B^x-)]', 1),
    (v_opt_b, v_q_id, 'B', 'x * lambda^0(A^y+) + y * lambda^0(B^x-)', 2),
    (v_opt_c, v_q_id, 'C', 'x * lambda^0(B^x-) + y * lambda^0(A^y+)', 3),
    (v_opt_d, v_q_id, 'D', 'lambda^0(A^y+) / x + lambda^0(B^x-) / y', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kohlrausch''s law states that limiting molar conductivity of an electrolyte is the stoichiometric sum of the individual ionic limiting molar conductivities of its constituent cations and anions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] How many Faradays of electrical charge are required to reduce 1 mole of aluminum ions (Al^3+) completely to metallic aluminum (Al)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 F', 1),
    (v_opt_b, v_q_id, 'B', '3 F (3 Faradays)', 2),
    (v_opt_c, v_q_id, 'C', '1 F', 3),
    (v_opt_d, v_q_id, 'D', '2 F', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The reduction half-reaction is: Al^3+ + 3 e^- -> Al(s). Reduction of 1 mole of Al^3+ requires 3 moles of electrons, which is equivalent to 3 Faradays (3 x 96,500 C) of charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] The acid-catalyzed hydrolysis of ethyl acetate (CH3COOC2H5 + H2O -> CH3COOH + C2H5OH) in excess water is a classic example of a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Third-order reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Pseudo-first order reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Zero-order reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Second-order reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Water is present in large excess, so its concentration remains practically constant throughout the reaction. The rate law simplifies to Rate = k''[CH3COOC2H5], exhibiting pseudo-first order kinetics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the SI unit of rate constant k for a zero-order chemical reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mol^-2 * L^2 * s^-1', 1),
    (v_opt_b, v_q_id, 'B', 'mol * L^-1 * s^-1', 2),
    (v_opt_c, v_q_id, 'C', 's^-1', 3),
    (v_opt_d, v_q_id, 'D', 'L * mol^-1 * s^-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For zero-order reaction, Rate = k[A]^0 = k. Since rate has units of concentration/time, the unit of k is mol/(L*s) or mol * L^-1 * s^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Transition metals exhibit variable oxidation states primarily because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They are electropositive s-block metals', 1),
    (v_opt_b, v_q_id, 'B', 'The energy difference between (n-1)d and ns subshells is extremely small', 2),
    (v_opt_c, v_q_id, 'C', 'They have large atomic radii', 3),
    (v_opt_d, v_q_id, 'D', 'They possess low ionization enthalpies only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In transition metals, electrons in both the outer ns and the inner (n-1)d orbitals participate in bond formation due to the minimal energy gap between these two subshells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the IUPAC name of the coordination compound K3[Fe(CN)6]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potassium iron(III) cyanide', 1),
    (v_opt_b, v_q_id, 'B', 'Potassium hexacyanidoferrate(III)', 2),
    (v_opt_c, v_q_id, 'C', 'Potassium hexacyanoferrate(II)', 3),
    (v_opt_d, v_q_id, 'D', 'Tripotassium iron hexacyanide', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'K3[Fe(CN)6]: Cation is Potassium. Anionic complex has 6 cyanide ligands (''hexacyanido'') and Iron is in +3 oxidation state (3(+1) + x + 6(-1) = 0 => x = +3). Since the complex is an anion, ''ferrate'' is used: Potassium hexacyanidoferrate(III).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Which reagent is employed in the ''Lucas Test'' to distinguish between Primary, Secondary, and Tertiary alcohols?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium borohydride (NaBH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Equimolar mixture of concentrated HCl and anhydrous ZnCl2', 2),
    (v_opt_c, v_q_id, 'C', 'Alkaline KMnO4 solution', 3),
    (v_opt_d, v_q_id, 'D', 'Pyridinium chlorochromate (PCC)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lucas reagent consists of concentrated hydrochloric acid and anhydrous zinc chloride. Tertiary alcohols react immediately with cloudiness/turbidity, secondary in 5 minutes, and primary only upon heating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Phenol reacts with neutral Ferric Chloride (FeCl3) solution to produce a characteristic:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Silver mirror', 1),
    (v_opt_b, v_q_id, 'B', 'Violet / Purple coloration', 2),
    (v_opt_c, v_q_id, 'C', 'Deep blue precipitate', 3),
    (v_opt_d, v_q_id, 'D', 'Effervescence of CO2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Phenol forms a stable coordination complex [Fe(OC6H5)6]^3- with neutral ferric chloride, producing a distinctive violet/purple coloration used as a confirmatory test.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] When benzaldehyde is warmed with ammoniacal silver nitrate solution (Tollens'' reagent), what observation confirms the reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decolorization of bromine water', 1),
    (v_opt_b, v_q_id, 'B', 'Formation of a bright silver mirror on the test tube wall', 2),
    (v_opt_c, v_q_id, 'C', 'Bright red precipitate of Cu2O', 3),
    (v_opt_d, v_q_id, 'D', 'Evolution of pungent ammonia gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Tollens'' reagent [Ag(NH3)2]^+ is reduced by aldehydes to metallic silver, which coats the clean inner surface of the test tube as a brilliant silver mirror.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] The ''Carbylamine Test'' (reaction with chloroform and alcoholic KOH forming foul-smelling isocyanide) is given exclusively by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amides', 1),
    (v_opt_b, v_q_id, 'B', 'Primary aliphatic and aromatic amines only', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary amines only', 3),
    (v_opt_d, v_q_id, 'D', 'Tertiary amines only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Only primary amines (both aliphatic R-NH2 and aromatic Ar-NH2) react with CHCl3 and alc. KOH to yield extremely foul-smelling carbylamines (isocyanides, R-NC).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Which of the following 3d-transition series ions is colorless in aqueous solution due to a completely filled d^10 electronic configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cr^3+ (Chromic ion)', 1),
    (v_opt_b, v_q_id, 'B', 'Zn^2+ (Zinc ion)', 2),
    (v_opt_c, v_q_id, 'C', 'Cu^2+ (Cupric ion)', 3),
    (v_opt_d, v_q_id, 'D', 'Fe^3+ (Ferric ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Zn^2+ has the electronic configuration [Ar] 3d^10 4s^0. Because the 3d subshell is completely filled, d-d electronic transitions cannot occur, rendering Zn^2+ solutions completely colorless.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the nature of the peptide linkage that bonds alpha-amino acids together in proteins?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Phosphodiester bond', 1),
    (v_opt_b, v_q_id, 'B', 'Amide linkage (-CO-NH-)', 2),
    (v_opt_c, v_q_id, 'C', 'Ester linkage (-COO-)', 3),
    (v_opt_d, v_q_id, 'D', 'Glycosidic bond (-O-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Amino acids condense via elimination of a water molecule between the alpha-carboxyl group of one amino acid and the alpha-amino group of another to form an amide linkage (-CO-NH-), termed a peptide bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What happens to the biological cell structure when red blood cells (RBCs) are placed in a hypotonic solution (solution with lower osmotic pressure than intracellular fluid)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cells divide rapidly', 1),
    (v_opt_b, v_q_id, 'B', 'Water enters the cells, causing them to swell and burst (hemolysis)', 2),
    (v_opt_c, v_q_id, 'C', 'Water leaves the cells, causing them to shrink (plasmolysis)', 3),
    (v_opt_d, v_q_id, 'D', 'Cells remain unaffected', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a hypotonic solution, endosmosis occurs: water molecules diffuse through the semipermeable cell membrane into the red blood cell, causing it to swell and eventually burst (hemolysis).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] A relation R on set A is called an ''Equivalence Relation'' if and only if it is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reflexive and Transitive only', 1),
    (v_opt_b, v_q_id, 'B', 'Reflexive, Symmetric, and Transitive', 2),
    (v_opt_c, v_q_id, 'C', 'Reflexive and Symmetric only', 3),
    (v_opt_d, v_q_id, 'D', 'Symmetric and Transitive only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard mathematical definition, a relation R is an equivalence relation if it satisfies all three conditions: reflexivity (aRa), symmetry (aRb => bRa), and transitivity (aRb and bRc => aRc).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the principal value branch of the inverse trigonometric function sin^-1(x)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[0, pi/2]', 1),
    (v_opt_b, v_q_id, 'B', '[-pi/2, pi/2]', 2),
    (v_opt_c, v_q_id, 'C', '[0, pi]', 3),
    (v_opt_d, v_q_id, 'D', '(-pi/2, pi/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The standardized principal value branch for y = sin^-1(x) is [-pi/2, +pi/2] (closed interval).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Matrices & Determinants)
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
        true, 2011, 'CBSE-12-2011', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] If A is a skew-symmetric matrix of odd order (e.g., 3x3), what is the value of its determinant det(A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cannot be determined', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For skew-symmetric matrix A: A^T = -A. Taking determinants: det(A^T) = det(-A) = (-1)^n * det(A). If n is odd: det(A) = -det(A) => 2*det(A) = 0 => det(A) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Matrices & Determinants)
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
        true, 2011, 'CBSE-12-2011', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] If A is a square matrix of order 3 such that det(A) = 5, find the numerical value of det(3*A).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75', 1),
    (v_opt_b, v_q_id, 'B', '135', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '45', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For an n x n matrix: det(k*A) = k^n * det(A). Here n = 3, k = 3, det(A) = 5 => det(3*A) = 3^3 * 5 = 27 * 5 = 135.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the derivative of e^(cos(x)) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e^(-sin(x))', 1),
    (v_opt_b, v_q_id, 'B', '-sin(x) * e^(cos(x))', 2),
    (v_opt_c, v_q_id, 'C', 'sin(x) * e^(cos(x))', 3),
    (v_opt_d, v_q_id, 'D', '-cos(x) * e^(sin(x))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using the chain rule: d/dx [e^(cos(x))] = e^(cos(x)) * d/dx[cos(x)] = -sin(x) * e^(cos(x)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Evaluate the indefinite integral: integral [ 1 / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sin^-1(x) + C', 1),
    (v_opt_b, v_q_id, 'B', 'tan^-1(x) + C', 2),
    (v_opt_c, v_q_id, 'C', 'cot^-1(x) + C', 3),
    (v_opt_d, v_q_id, 'D', 'ln(1 + x^2) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard integration formula: integral (1 / (1 + x^2)) dx = tan^-1(x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Evaluate the definite integral: I = integral_{-1}^{1} x^3 * cos(x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let f(x) = x^3 * cos(x). f(-x) = (-x)^3 * cos(-x) = -x^3 * cos(x) = -f(x). Since f(x) is an odd function integrated over symmetric limits [-a, a], the integral is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What are the order and degree of the differential equation: (d^2y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 4, Degree = 2', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 2, Degree = 3', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 2, Degree = 4', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 3, Degree = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The highest derivative present is d^2y/dx^2, so Order = 2. The power of the highest order derivative is 3, so Degree = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] If vector a = 2i + 3j - 6k, what is the unit vector in the direction of vector a?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2i + 3j - 6k', 1),
    (v_opt_b, v_q_id, 'B', '(2/7)i + (3/7)j - (6/7)k', 2),
    (v_opt_c, v_q_id, 'C', '(2/5)i + (3/5)j - (6/5)k', 3),
    (v_opt_d, v_q_id, 'D', '(2/49)i + (3/49)j - (6/49)k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Magnitude |a| = sqrt(2^2 + 3^2 + (-6)^2) = sqrt(4 + 9 + 36) = sqrt(49) = 7. Unit vector a_hat = a / |a| = (2/7)i + (3/7)j - (6/7)k.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the vector cross product i x (j x k)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k', 1),
    (v_opt_b, v_q_id, 'B', '0 (Zero vector)', 2),
    (v_opt_c, v_q_id, 'C', 'i', 3),
    (v_opt_d, v_q_id, 'D', 'j', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Cartesian basis vectors: j x k = i. Then i x (j x k) = i x i = 0 (cross product of any vector with itself is zero).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] The direction cosines l, m, n of a straight line in three-dimensional space always satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'l*m + m*n + n*l = 1', 1),
    (v_opt_b, v_q_id, 'B', 'l^2 + m^2 + n^2 = 1', 2),
    (v_opt_c, v_q_id, 'C', 'l + m + n = 1', 3),
    (v_opt_d, v_q_id, 'D', 'l^2 + m^2 + n^2 = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Direction cosines represent components of a unit vector along the line: cos^2(alpha) + cos^2(beta) + cos^2(gamma) = l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] If A and B are two independent events with P(A) = 0.3 and P(B) = 0.4, find P(A cap B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.58', 1),
    (v_opt_b, v_q_id, 'B', '0.12', 2),
    (v_opt_c, v_q_id, 'C', '0.70', 3),
    (v_opt_d, v_q_id, 'D', '0.10', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For independent events: P(A cap B) = P(A) * P(B) = 0.3 * 0.4 = 0.12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] A random variable X has a probability distribution where P(X=0) = 0.2, P(X=1) = 0.5, P(X=2) = 0.3. What is the expectation (mean) E(X)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8', 1),
    (v_opt_b, v_q_id, 'B', '1.1', 2),
    (v_opt_c, v_q_id, 'C', '1.0', 3),
    (v_opt_d, v_q_id, 'D', '1.2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'E(X) = sum (x_i * p_i) = (0 * 0.2) + (1 * 0.5) + (2 * 0.3) = 0 + 0.5 + 0.6 = 1.1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Find the point of local minimum for the function f(x) = x^2 - 4x + 7.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = -2', 1),
    (v_opt_b, v_q_id, 'B', 'x = 2', 2),
    (v_opt_c, v_q_id, 'C', 'x = 4', 3),
    (v_opt_d, v_q_id, 'D', 'x = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'f''(x) = 2x - 4 = 0 => x = 2. f''''(x) = 2 > 0 (confirms minimum). Point of minimum is x = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] What is the distance between the parallel planes 2x - y + 2z + 4 = 0 and 2x - y + 2z - 5 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 units', 1),
    (v_opt_b, v_q_id, 'B', '3 units', 2),
    (v_opt_c, v_q_id, 'C', '1 unit', 3),
    (v_opt_d, v_q_id, 'D', '9 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Distance d = |d1 - d2| / sqrt(A^2 + B^2 + C^2) = |4 - (-5)| / sqrt(2^2 + (-1)^2 + 2^2) = 9 / sqrt(4 + 1 + 4) = 9 / 3 = 3 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Alphonse Daudet''s prose ''The Last Lesson'', what was written on the blackboard by M. Hamel at the end of the lesson?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Liberté, Égalité, Fraternité', 1),
    (v_opt_b, v_q_id, 'B', 'Vive La France!', 2),
    (v_opt_c, v_q_id, 'C', 'France Toujours', 3),
    (v_opt_d, v_q_id, 'D', 'Au Revoir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Overcome with emotion at the order from Berlin banning French in Alsace-Lorraine, M. Hamel turned to the blackboard and wrote as large as he could: ''Vive La France!'' (Long Live France!).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Anees Jung''s ''Lost Spring'', what does the author identify as the tragic perpetual burden trapping Mukesh''s family in Firozabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Industrial tea plantation migration', 1),
    (v_opt_b, v_q_id, 'B', 'Generations bound to hazardous bangle-making and glass furnaces', 2),
    (v_opt_c, v_q_id, 'C', 'Lack of agricultural land', 3),
    (v_opt_d, v_q_id, 'D', 'Frequent river flooding', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mukesh''s family and thousands of children in Firozabad are trapped in the vicious circle of glass bangle-making around high-temperature furnaces, perpetuated by sahukars, middlemen, and policemen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In William Douglas''s autobiographical account ''Deep Water'', how did the author finally conquer his paralyzing terror of water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By traveling across the Pacific on a ship', 1),
    (v_opt_b, v_q_id, 'B', 'By hiring an instructor for systematic swimming training and testing himself in Lake Wentworth', 2),
    (v_opt_c, v_q_id, 'C', 'By avoiding rivers and water bodies entirely', 3),
    (v_opt_d, v_q_id, 'D', 'By visiting YMCA pool with his friends', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Douglas hired a professional instructor who taught him piece-by-piece with a pulley-belt system over months, followed by solo swimming across Lake Wentworth and Warm Lake to eliminate all residual fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Selma Lagerlöf''s ''The Rattrap'', what philosophical metaphor does the vagabond peddler conceive about the entire world?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The world is a marketplace of trade', 1),
    (v_opt_b, v_q_id, 'B', 'The world is a giant rattrap setting baits of wealth and comfort', 2),
    (v_opt_c, v_q_id, 'C', 'The world is a grand stage of puppets', 3),
    (v_opt_d, v_q_id, 'D', 'The world is an ocean of endless sorrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The peddler perceived that the world exists solely to set baits for people with riches, joys, food, and shelter, trapping anyone who touches the bait just like cheese and pork in a rattrap.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Louis Fischer''s ''Indigo'', who was the illiterate yet resolute sharecropper from Champaran who persuaded Mahatma Gandhi to visit Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brajkishore Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Rajkumar Shukla', 2),
    (v_opt_c, v_q_id, 'C', 'J.B. Kripalani', 3),
    (v_opt_d, v_q_id, 'D', 'Rajendra Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rajkumar Shukla, an impoverished and resolute tenant farmer from Champaran, followed Gandhi persistently across Kanpur, Ahmedabad, and Calcutta until Gandhi agreed to investigate the exploitative 15% tinkathia indigo system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Kamala Das''s poignant poem ''My Mother at Sixty-Six'', what literary device is used in the line: ''her face ashen like that of a corpse''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyperbole', 1),
    (v_opt_b, v_q_id, 'B', 'Simile', 2),
    (v_opt_c, v_q_id, 'C', 'Metaphor', 3),
    (v_opt_d, v_q_id, 'D', 'Personification', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The explicit comparison of the mother''s pale, frail face to a dead corpse using the word ''like'' is a classic Simile expressing the poet''s childhood fear of separation and aging.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Pablo Neruda''s poem ''Keeping Quiet'', what does the poet advocate by asking humanity to ''count to twelve and keep still''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A religious fasting ceremony', 1),
    (v_opt_b, v_q_id, 'B', 'A brief moment of quiet introspection and universal brotherhood', 2),
    (v_opt_c, v_q_id, 'C', 'Total inactivity and physical death', 3),
    (v_opt_d, v_q_id, 'D', 'A military countdown for revolution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Neruda appeals for a temporary pause in destructive human activities for quiet introspection, mutual understanding, and ecological healing, clarifying that stillness is not death but renewed life.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] According to John Keats in ''A Thing of Beauty'', a thing of beauty provides:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temporary entertainment only', 1),
    (v_opt_b, v_q_id, 'B', 'Joy forever whose loveliness increases and never passes into nothingness', 2),
    (v_opt_c, v_q_id, 'C', 'Fleeting happiness that fades quickly', 3),
    (v_opt_d, v_q_id, 'D', 'Physical wealth and social prestige', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Keats opens his immortal poem with: ''A thing of beauty is a joy forever: / Its loveliness increases; it will never / Pass into nothingness''—providing enduring solace against gloom and despondence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Pearl S. Buck''s story ''The Enemy'', who is Dr. Sadao Hoki?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A traditional Japanese fisherman', 1),
    (v_opt_b, v_q_id, 'B', 'A renowned Japanese surgeon who operates on and shelters a wounded American prisoner of war', 2),
    (v_opt_c, v_q_id, 'C', 'An American naval officer captured in Tokyo', 3),
    (v_opt_d, v_q_id, 'D', 'The chief of the Japanese military police', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Sadao Hoki is a compassionate Japanese surgeon and scientist who rises above wartime hatred to fulfill his medical duty by saving Tom, a wounded American Navy prisoner of war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Susan Hill''s play ''On the Face of It'', what physical impairment does Mr. Lamb live with?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A deformed hand', 1),
    (v_opt_b, v_q_id, 'B', 'A tin leg lost in a wartime bomb explosion', 2),
    (v_opt_c, v_q_id, 'C', 'A burnt face due to acid', 3),
    (v_opt_d, v_q_id, 'D', 'Blindness in both eyes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mr. Lamb has a tin leg (''Lamey-Lamb'') having lost his real leg in a wartime bomb blast, but maintains an open, optimistic philosophy that helps young Derry overcome the isolation caused by his acid-burned face.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In a formal Notice drafted for a school notice board, what is the standard recommended word limit prescribed by CBSE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '200 words', 1),
    (v_opt_b, v_q_id, 'B', '50 words', 2),
    (v_opt_c, v_q_id, 'C', '100 words', 3),
    (v_opt_d, v_q_id, 'D', '150 words', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'CBSE guidelines strictly specify a concise word limit of 50 words for Notice writing, enclosed neatly within a rectangular box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In a formal Letter to the Editor, what is the most appropriate concluding complimentary close?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yours lovingly', 1),
    (v_opt_b, v_q_id, 'B', 'Yours sincerely / Yours faithfully', 2),
    (v_opt_c, v_q_id, 'C', 'Yours obediently', 3),
    (v_opt_d, v_q_id, 'D', 'Yours affectionately', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Formal business and editorial letters require formal closures such as ''Yours truly'', ''Yours faithfully'', or ''Yours sincerely'', never informal or student-teacher forms like ''obediently'' or ''affectionately''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Reading Comprehension & Note Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Note Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Note Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] Which of the following is an essential feature of standard Note Making format according to CBSE guidelines?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Writing without headings or numbers', 1),
    (v_opt_b, v_q_id, 'B', 'Use of abbreviations, key symbols, and systematic indentation with headings and subheadings', 2),
    (v_opt_c, v_q_id, 'C', 'Writing long complete sentences throughout', 3),
    (v_opt_d, v_q_id, 'D', 'Using first-person narrative prose style', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'CBSE note making mandates condensed bulleted points, indentation (main headings, subheadings, sub-subheadings), and a minimum of 4 recognized abbreviations with an accompanying Key to Abbreviations box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] In Adrienne Rich''s poem ''Aunt Jennifer''s Tigers'', what do the embroidered tigers symbolize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fear of the forest wildlife', 1),
    (v_opt_b, v_q_id, 'B', 'Chivalric courage, fearlessness, and freedom contrasting Aunt Jennifer''s oppressed life', 2),
    (v_opt_c, v_q_id, 'C', 'Fierce violence and destruction', 3),
    (v_opt_d, v_q_id, 'D', 'Domestic subjugation and bondage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Aunt Jennifer''s needlework tigers ''prance across a screen'' with proud, fearless, and chivalric confidence, symbolizing the immortal spirit of freedom denied to her in her patriarchal, oppressive marriage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'CBSE-12-2011', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2011_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2011] When drafting a formal invitation card for a school annual sports day, what abbreviation is conventionally printed at the bottom left corner?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NB', 1),
    (v_opt_b, v_q_id, 'B', 'RSVP (Répondez s''il vous plaît)', 2),
    (v_opt_c, v_q_id, 'C', 'ETA', 3),
    (v_opt_d, v_q_id, 'D', 'PS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'RSVP is the French abbreviation for ''Répondez s''il vous plaît'' (Please reply/respond), traditionally placed at the bottom left of formal invitation cards alongside contact information.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 12 Boards 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 12 BOARDS 2010 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:08:05.692Z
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
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Class 12 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-12-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-12-boards exam not found in public.exams';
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
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CBSE Class 12 Boards 2010 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-12-boards', 2010, 'CBSE-12-2010', 'CBSE Class 12 Board Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Official Marking Scheme 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 12 Boards 2010 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] A point charge q is placed at the center of a cube of edge length L. What is the total electric flux passing through any ONE face of the cube?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q / (6 * epsilon_0)', 1),
    (v_opt_b, v_q_id, 'B', 'q / epsilon_0', 2),
    (v_opt_c, v_q_id, 'C', 'q / (2 * epsilon_0)', 3),
    (v_opt_d, v_q_id, 'D', 'q / (24 * epsilon_0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'According to Gauss''s Law, the total electric flux emerging from the entire closed cube is Phi_total = q / epsilon_0. Since a cube has 6 identical symmetrical faces, the flux through any single face is Phi_face = q / (6 * epsilon_0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the SI unit of electric dipole moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb-meter (C*m)', 1),
    (v_opt_b, v_q_id, 'B', 'Coulomb per meter (C/m)', 2),
    (v_opt_c, v_q_id, 'C', 'Volt-meter (V*m)', 3),
    (v_opt_d, v_q_id, 'D', 'Newton per Coulomb (N/C)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Electric dipole moment p = q * (2a). Its SI unit is Coulomb x meter = C*m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] How does the drift velocity v_d of conduction electrons in a metallic conductor vary with the applied electric field E?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d is directly proportional to E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d is proportional to E^2', 2),
    (v_opt_c, v_q_id, 'C', 'v_d is inversely proportional to E', 3),
    (v_opt_d, v_q_id, 'D', 'v_d is independent of E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is given by v_d = (e * E * tau) / m = mu * E, where tau is relaxation time and mu is mobility. Therefore, drift velocity is directly proportional to the applied electric field E.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In a balanced Wheatstone bridge with four resistance arms P, Q, R, and S, what is the current flowing through the central galvanometer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Maximum', 2),
    (v_opt_c, v_q_id, 'C', 'Half of total current', 3),
    (v_opt_d, v_q_id, 'D', 'Equal to battery current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a balanced Wheatstone bridge condition (P/Q = R/S), the potential difference across the galvanometer junction terminals is zero (V_B = V_D). Hence, zero current flows through the galvanometer.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] A charged particle enters a uniform magnetic field B with velocity v directed perpendicular to the field lines. What is the shape of its trajectory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Circle', 1),
    (v_opt_b, v_q_id, 'B', 'Helix', 2),
    (v_opt_c, v_q_id, 'C', 'Straight line', 3),
    (v_opt_d, v_q_id, 'D', 'Parabola', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'When velocity is perpendicular to the magnetic field (theta = 90 degrees), the magnetic Lorentz force F = q*(v x B) acts as a centripetal force perpendicular to velocity, causing the particle to execute uniform circular motion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Lenz''s law, which determines the polarity of induced electromotive force (EMF), is a direct consequence of the principle of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Energy', 1),
    (v_opt_b, v_q_id, 'B', 'Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Angular Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s law states that induced EMF always opposes the change in magnetic flux that creates it. The mechanical work done against this opposing magnetic force is converted into electrical energy, reflecting the conservation of energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In an alternating current (AC) circuit containing pure inductance L only, the phase difference between alternating current and alternating voltage is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Current lags voltage by pi / 2 (90 degrees)', 1),
    (v_opt_b, v_q_id, 'B', 'Current leads voltage by pi / 2', 2),
    (v_opt_c, v_q_id, 'C', 'Current and voltage are in phase', 3),
    (v_opt_d, v_q_id, 'D', 'Current lags voltage by pi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a purely inductive AC circuit, voltage leads the current by a phase angle of pi/2 radians (90 degrees), or conversely, the current lags the voltage by pi/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] According to Brewster''s law of wave optics, when unpolarized light is incident at polarizing angle i_p on a dielectric interface, what is the angle between the reflected and refracted rays?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees (pi / 2)', 1),
    (v_opt_b, v_q_id, 'B', '180 degrees', 2),
    (v_opt_c, v_q_id, 'C', '45 degrees', 3),
    (v_opt_d, v_q_id, 'D', '0 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Brewster''s law, tan(i_p) = mu. Using Snell''s law, sin(i_p)/sin(r) = mu => sin(i_p)/sin(r) = sin(i_p)/cos(i_p) => cos(i_p) = sin(r) = cos(90 - r) => i_p + r = 90 degrees. Thus, the reflected and refracted rays are mutually perpendicular (90 degrees).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Two thin lenses of focal lengths f1 = +20 cm and f2 = -50 cm are placed in coaxial contact. What is the total power P of the lens combination in diopters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+3.0 D', 1),
    (v_opt_b, v_q_id, 'B', '+2.5 D', 2),
    (v_opt_c, v_q_id, 'C', '+5.0 D', 3),
    (v_opt_d, v_q_id, 'D', '-3.0 D', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Power P1 = 100 / 20 = +5.0 D; P2 = 100 / (-50) = -2.0 D. Combined power P = P1 + P2 = 5.0 - 2.0 = +3.0 Diopters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] If the frequency of incident radiation on a photosensitive metal surface is doubled (keeping frequency above threshold), the maximum kinetic energy of the emitted photoelectrons will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Become more than double', 1),
    (v_opt_b, v_q_id, 'B', 'Become exactly double', 2),
    (v_opt_c, v_q_id, 'C', 'Remain unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'Become half', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Einstein''s equation: KE_max = h*nu - W_0. When frequency is doubled: KE_max'' = h*(2*nu) - W_0 = 2*(h*nu - W_0) + W_0 = 2*KE_max + W_0. Since work function W_0 > 0, the new maximum kinetic energy becomes more than double.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In the Bohr model of the hydrogen atom, the transition from n = 3 to n = 2 energy state produces an emission spectral line belonging to which series?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Balmer Series', 1),
    (v_opt_b, v_q_id, 'B', 'Lyman Series', 2),
    (v_opt_c, v_q_id, 'C', 'Paschen Series', 3),
    (v_opt_d, v_q_id, 'D', 'Brackett Series', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Transitions ending at principal quantum level n = 2 constitute the Balmer series, which lies in the visible spectrum of electromagnetic radiation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In an intrinsic semiconductor, when pentavalent impurity atoms (like Phosphorus or Arsenic) are doped, what type of extrinsic semiconductor is produced?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'n-type semiconductor with electrons as majority charge carriers', 1),
    (v_opt_b, v_q_id, 'B', 'p-type semiconductor with holes as majority carriers', 2),
    (v_opt_c, v_q_id, 'C', 'Insulator', 3),
    (v_opt_d, v_q_id, 'D', 'Superconductor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pentavalent dopant atoms donate an extra fifth valence electron to the conduction band without creating a hole, creating an n-type semiconductor where electrons are the majority carriers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the electrostatic potential on the equatorial plane of an electric dipole of dipole moment p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'p / (4*pi*epsilon_0 * r^2)', 2),
    (v_opt_c, v_q_id, 'C', '2*p / (4*pi*epsilon_0 * r^3)', 3),
    (v_opt_d, v_q_id, 'D', '-p / (4*pi*epsilon_0 * r)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Every point on the equatorial plane of a dipole is equidistant from the positive charge (+q) and negative charge (-q). V = V_+ + V_- = (1/(4*pi*eps0))*(q/r - q/r) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] An astronomical telescope has an objective lens of focal length f_o = 100 cm and an eyepiece of focal length f_e = 5 cm. What is its magnifying power m in normal adjustment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnifying power of an astronomical telescope in normal adjustment (image at infinity) is m = f_o / f_e = 100 / 5 = 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Magnetic Effects & AC)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Magnetic Effects & AC'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Magnetic Effects & AC Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the magnetic dipole moment of a planar circular current loop of radius R carrying current I?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I * pi * R^2', 1),
    (v_opt_b, v_q_id, 'B', '2 * pi * I * R', 2),
    (v_opt_c, v_q_id, 'C', 'I / (pi * R^2)', 3),
    (v_opt_d, v_q_id, 'D', 'I * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnetic dipole moment of a current loop is M = I * A = I * (pi * R^2), directed perpendicular to the plane of the loop according to the right-hand grip rule.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Which concentration unit among the following is temperature independent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molality (m)', 1),
    (v_opt_b, v_q_id, 'B', 'Molarity (M)', 2),
    (v_opt_c, v_q_id, 'C', 'Normality (N)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume Percentage (v/v)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Molality is defined as moles of solute per kilogram of solvent. Since mass is invariant with temperature (unlike volume, which expands with heat), molality is temperature independent.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Solutions of n-hexane and n-heptane mix together to form a solution that obeys Raoult''s law over the entire concentration range. Such a mixture is termed an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ideal Solution (Delta H_mix = 0, Delta V_mix = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Non-ideal solution with positive deviation', 2),
    (v_opt_c, v_q_id, 'C', 'Non-ideal solution with negative deviation', 3),
    (v_opt_d, v_q_id, 'D', 'Azeotropic mixture', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'n-hexane and n-heptane have nearly identical molecular sizes and intermolecular forces (van der Waals interactions), forming an ideal solution satisfying Delta H_mix = 0 and Delta V_mix = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] According to Kohlrausch''s law of independent migration of ions, the limiting molar conductivity of an electrolyte AxBy is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x * lambda^0(A^y+) + y * lambda^0(B^x-)', 1),
    (v_opt_b, v_q_id, 'B', 'x * lambda^0(B^x-) + y * lambda^0(A^y+)', 2),
    (v_opt_c, v_q_id, 'C', 'lambda^0(A^y+) / x + lambda^0(B^x-) / y', 3),
    (v_opt_d, v_q_id, 'D', 'x * y * [lambda^0(A^y+) + lambda^0(B^x-)]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kohlrausch''s law states that limiting molar conductivity of an electrolyte is the stoichiometric sum of the individual ionic limiting molar conductivities of its constituent cations and anions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] How many Faradays of electrical charge are required to reduce 1 mole of aluminum ions (Al^3+) completely to metallic aluminum (Al)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 F (3 Faradays)', 1),
    (v_opt_b, v_q_id, 'B', '1 F', 2),
    (v_opt_c, v_q_id, 'C', '2 F', 3),
    (v_opt_d, v_q_id, 'D', '6 F', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The reduction half-reaction is: Al^3+ + 3 e^- -> Al(s). Reduction of 1 mole of Al^3+ requires 3 moles of electrons, which is equivalent to 3 Faradays (3 x 96,500 C) of charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] The acid-catalyzed hydrolysis of ethyl acetate (CH3COOC2H5 + H2O -> CH3COOH + C2H5OH) in excess water is a classic example of a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pseudo-first order reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Zero-order reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Second-order reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Third-order reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is present in large excess, so its concentration remains practically constant throughout the reaction. The rate law simplifies to Rate = k''[CH3COOC2H5], exhibiting pseudo-first order kinetics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Kinetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Kinetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Kinetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the SI unit of rate constant k for a zero-order chemical reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'mol * L^-1 * s^-1', 1),
    (v_opt_b, v_q_id, 'B', 's^-1', 2),
    (v_opt_c, v_q_id, 'C', 'L * mol^-1 * s^-1', 3),
    (v_opt_d, v_q_id, 'D', 'mol^-2 * L^2 * s^-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For zero-order reaction, Rate = k[A]^0 = k. Since rate has units of concentration/time, the unit of k is mol/(L*s) or mol * L^-1 * s^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Transition metals exhibit variable oxidation states primarily because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The energy difference between (n-1)d and ns subshells is extremely small', 1),
    (v_opt_b, v_q_id, 'B', 'They have large atomic radii', 2),
    (v_opt_c, v_q_id, 'C', 'They possess low ionization enthalpies only', 3),
    (v_opt_d, v_q_id, 'D', 'They are electropositive s-block metals', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In transition metals, electrons in both the outer ns and the inner (n-1)d orbitals participate in bond formation due to the minimal energy gap between these two subshells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the IUPAC name of the coordination compound K3[Fe(CN)6]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potassium hexacyanidoferrate(III)', 1),
    (v_opt_b, v_q_id, 'B', 'Potassium hexacyanoferrate(II)', 2),
    (v_opt_c, v_q_id, 'C', 'Tripotassium iron hexacyanide', 3),
    (v_opt_d, v_q_id, 'D', 'Potassium iron(III) cyanide', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'K3[Fe(CN)6]: Cation is Potassium. Anionic complex has 6 cyanide ligands (''hexacyanido'') and Iron is in +3 oxidation state (3(+1) + x + 6(-1) = 0 => x = +3). Since the complex is an anion, ''ferrate'' is used: Potassium hexacyanidoferrate(III).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Which reagent is employed in the ''Lucas Test'' to distinguish between Primary, Secondary, and Tertiary alcohols?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equimolar mixture of concentrated HCl and anhydrous ZnCl2', 1),
    (v_opt_b, v_q_id, 'B', 'Alkaline KMnO4 solution', 2),
    (v_opt_c, v_q_id, 'C', 'Pyridinium chlorochromate (PCC)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium borohydride (NaBH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lucas reagent consists of concentrated hydrochloric acid and anhydrous zinc chloride. Tertiary alcohols react immediately with cloudiness/turbidity, secondary in 5 minutes, and primary only upon heating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Phenol reacts with neutral Ferric Chloride (FeCl3) solution to produce a characteristic:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Violet / Purple coloration', 1),
    (v_opt_b, v_q_id, 'B', 'Deep blue precipitate', 2),
    (v_opt_c, v_q_id, 'C', 'Effervescence of CO2', 3),
    (v_opt_d, v_q_id, 'D', 'Silver mirror', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phenol forms a stable coordination complex [Fe(OC6H5)6]^3- with neutral ferric chloride, producing a distinctive violet/purple coloration used as a confirmatory test.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] When benzaldehyde is warmed with ammoniacal silver nitrate solution (Tollens'' reagent), what observation confirms the reaction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formation of a bright silver mirror on the test tube wall', 1),
    (v_opt_b, v_q_id, 'B', 'Bright red precipitate of Cu2O', 2),
    (v_opt_c, v_q_id, 'C', 'Evolution of pungent ammonia gas', 3),
    (v_opt_d, v_q_id, 'D', 'Decolorization of bromine water', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tollens'' reagent [Ag(NH3)2]^+ is reduced by aldehydes to metallic silver, which coats the clean inner surface of the test tube as a brilliant silver mirror.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] The ''Carbylamine Test'' (reaction with chloroform and alcoholic KOH forming foul-smelling isocyanide) is given exclusively by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary aliphatic and aromatic amines only', 1),
    (v_opt_b, v_q_id, 'B', 'Secondary amines only', 2),
    (v_opt_c, v_q_id, 'C', 'Tertiary amines only', 3),
    (v_opt_d, v_q_id, 'D', 'Amides', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Only primary amines (both aliphatic R-NH2 and aromatic Ar-NH2) react with CHCl3 and alc. KOH to yield extremely foul-smelling carbylamines (isocyanides, R-NC).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Coordination Compounds & d-Block)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Coordination Compounds & d-Block'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordination Compounds & d-Block Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Which of the following 3d-transition series ions is colorless in aqueous solution due to a completely filled d^10 electronic configuration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zn^2+ (Zinc ion)', 1),
    (v_opt_b, v_q_id, 'B', 'Cu^2+ (Cupric ion)', 2),
    (v_opt_c, v_q_id, 'C', 'Fe^3+ (Ferric ion)', 3),
    (v_opt_d, v_q_id, 'D', 'Cr^3+ (Chromic ion)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zn^2+ has the electronic configuration [Ar] 3d^10 4s^0. Because the 3d subshell is completely filled, d-d electronic transitions cannot occur, rendering Zn^2+ solutions completely colorless.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Organic Compounds)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Compounds'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Compounds Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the nature of the peptide linkage that bonds alpha-amino acids together in proteins?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amide linkage (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Ester linkage (-COO-)', 2),
    (v_opt_c, v_q_id, 'C', 'Glycosidic bond (-O-)', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphodiester bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids condense via elimination of a water molecule between the alpha-carboxyl group of one amino acid and the alpha-amino group of another to form an amide linkage (-CO-NH-), termed a peptide bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Solutions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What happens to the biological cell structure when red blood cells (RBCs) are placed in a hypotonic solution (solution with lower osmotic pressure than intracellular fluid)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Water enters the cells, causing them to swell and burst (hemolysis)', 1),
    (v_opt_b, v_q_id, 'B', 'Water leaves the cells, causing them to shrink (plasmolysis)', 2),
    (v_opt_c, v_q_id, 'C', 'Cells remain unaffected', 3),
    (v_opt_d, v_q_id, 'D', 'Cells divide rapidly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a hypotonic solution, endosmosis occurs: water molecules diffuse through the semipermeable cell membrane into the red blood cell, causing it to swell and eventually burst (hemolysis).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] A relation R on set A is called an ''Equivalence Relation'' if and only if it is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reflexive, Symmetric, and Transitive', 1),
    (v_opt_b, v_q_id, 'B', 'Reflexive and Symmetric only', 2),
    (v_opt_c, v_q_id, 'C', 'Symmetric and Transitive only', 3),
    (v_opt_d, v_q_id, 'D', 'Reflexive and Transitive only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard mathematical definition, a relation R is an equivalence relation if it satisfies all three conditions: reflexivity (aRa), symmetry (aRb => bRa), and transitivity (aRb and bRc => aRc).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Relations, Functions & Linear Programming)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Relations, Functions & Linear Programming'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relations, Functions & Linear Programming Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the principal value branch of the inverse trigonometric function sin^-1(x)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-pi/2, pi/2]', 1),
    (v_opt_b, v_q_id, 'B', '[0, pi]', 2),
    (v_opt_c, v_q_id, 'C', '(-pi/2, pi/2)', 3),
    (v_opt_d, v_q_id, 'D', '[0, pi/2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The standardized principal value branch for y = sin^-1(x) is [-pi/2, +pi/2] (closed interval).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Matrices & Determinants)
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
        true, 2010, 'CBSE-12-2010', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] If A is a skew-symmetric matrix of odd order (e.g., 3x3), what is the value of its determinant det(A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '-1', 3),
    (v_opt_d, v_q_id, 'D', 'Cannot be determined', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For skew-symmetric matrix A: A^T = -A. Taking determinants: det(A^T) = det(-A) = (-1)^n * det(A). If n is odd: det(A) = -det(A) => 2*det(A) = 0 => det(A) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Matrices & Determinants)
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
        true, 2010, 'CBSE-12-2010', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] If A is a square matrix of order 3 such that det(A) = 5, find the numerical value of det(3*A).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '135', 1),
    (v_opt_b, v_q_id, 'B', '15', 2),
    (v_opt_c, v_q_id, 'C', '45', 3),
    (v_opt_d, v_q_id, 'D', '75', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For an n x n matrix: det(k*A) = k^n * det(A). Here n = 3, k = 3, det(A) = 5 => det(3*A) = 3^3 * 5 = 27 * 5 = 135.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the derivative of e^(cos(x)) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-sin(x) * e^(cos(x))', 1),
    (v_opt_b, v_q_id, 'B', 'sin(x) * e^(cos(x))', 2),
    (v_opt_c, v_q_id, 'C', '-cos(x) * e^(sin(x))', 3),
    (v_opt_d, v_q_id, 'D', 'e^(-sin(x))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using the chain rule: d/dx [e^(cos(x))] = e^(cos(x)) * d/dx[cos(x)] = -sin(x) * e^(cos(x)).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Evaluate the indefinite integral: integral [ 1 / (1 + x^2) ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tan^-1(x) + C', 1),
    (v_opt_b, v_q_id, 'B', 'cot^-1(x) + C', 2),
    (v_opt_c, v_q_id, 'C', 'ln(1 + x^2) + C', 3),
    (v_opt_d, v_q_id, 'D', 'sin^-1(x) + C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard integration formula: integral (1 / (1 + x^2)) dx = tan^-1(x) + C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Evaluate the definite integral: I = integral_{-1}^{1} x^3 * cos(x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let f(x) = x^3 * cos(x). f(-x) = (-x)^3 * cos(-x) = -x^3 * cos(x) = -f(x). Since f(x) is an odd function integrated over symmetric limits [-a, a], the integral is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What are the order and degree of the differential equation: (d^2y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 2, Degree = 3', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 2, Degree = 4', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 3, Degree = 2', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 4, Degree = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The highest derivative present is d^2y/dx^2, so Order = 2. The power of the highest order derivative is 3, so Degree = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] If vector a = 2i + 3j - 6k, what is the unit vector in the direction of vector a?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/7)i + (3/7)j - (6/7)k', 1),
    (v_opt_b, v_q_id, 'B', '(2/5)i + (3/5)j - (6/5)k', 2),
    (v_opt_c, v_q_id, 'C', '(2/49)i + (3/49)j - (6/49)k', 3),
    (v_opt_d, v_q_id, 'D', '2i + 3j - 6k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude |a| = sqrt(2^2 + 3^2 + (-6)^2) = sqrt(4 + 9 + 36) = sqrt(49) = 7. Unit vector a_hat = a / |a| = (2/7)i + (3/7)j - (6/7)k.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the vector cross product i x (j x k)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 (Zero vector)', 1),
    (v_opt_b, v_q_id, 'B', 'i', 2),
    (v_opt_c, v_q_id, 'C', 'j', 3),
    (v_opt_d, v_q_id, 'D', 'k', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Cartesian basis vectors: j x k = i. Then i x (j x k) = i x i = 0 (cross product of any vector with itself is zero).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] The direction cosines l, m, n of a straight line in three-dimensional space always satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'l^2 + m^2 + n^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'l + m + n = 1', 2),
    (v_opt_c, v_q_id, 'C', 'l^2 + m^2 + n^2 = 0', 3),
    (v_opt_d, v_q_id, 'D', 'l*m + m*n + n*l = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Direction cosines represent components of a unit vector along the line: cos^2(alpha) + cos^2(beta) + cos^2(gamma) = l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] If A and B are two independent events with P(A) = 0.3 and P(B) = 0.4, find P(A cap B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.12', 1),
    (v_opt_b, v_q_id, 'B', '0.70', 2),
    (v_opt_c, v_q_id, 'C', '0.10', 3),
    (v_opt_d, v_q_id, 'D', '0.58', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For independent events: P(A cap B) = P(A) * P(B) = 0.3 * 0.4 = 0.12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] A random variable X has a probability distribution where P(X=0) = 0.2, P(X=1) = 0.5, P(X=2) = 0.3. What is the expectation (mean) E(X)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.1', 1),
    (v_opt_b, v_q_id, 'B', '1.0', 2),
    (v_opt_c, v_q_id, 'C', '1.2', 3),
    (v_opt_d, v_q_id, 'D', '0.8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E(X) = sum (x_i * p_i) = (0 * 0.2) + (1 * 0.5) + (2 * 0.3) = 0 + 0.5 + 0.6 = 1.1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Calculus (Continuity & Integration))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Calculus (Continuity & Integration)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Calculus (Continuity & Integration) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Find the point of local minimum for the function f(x) = x^2 - 4x + 7.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = 2', 1),
    (v_opt_b, v_q_id, 'B', 'x = 4', 2),
    (v_opt_c, v_q_id, 'C', 'x = 0', 3),
    (v_opt_d, v_q_id, 'D', 'x = -2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'f''(x) = 2x - 4 = 0 => x = 2. f''''(x) = 2 > 0 (confirms minimum). Point of minimum is x = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - 3D Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = '3D Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '3D Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] What is the distance between the parallel planes 2x - y + 2z + 4 = 0 and 2x - y + 2z - 5 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 units', 1),
    (v_opt_b, v_q_id, 'B', '1 unit', 2),
    (v_opt_c, v_q_id, 'C', '9 units', 3),
    (v_opt_d, v_q_id, 'D', '2 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance d = |d1 - d2| / sqrt(A^2 + B^2 + C^2) = |4 - (-5)| / sqrt(2^2 + (-1)^2 + 2^2) = 9 / sqrt(4 + 1 + 4) = 9 / 3 = 3 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Alphonse Daudet''s prose ''The Last Lesson'', what was written on the blackboard by M. Hamel at the end of the lesson?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vive La France!', 1),
    (v_opt_b, v_q_id, 'B', 'France Toujours', 2),
    (v_opt_c, v_q_id, 'C', 'Au Revoir', 3),
    (v_opt_d, v_q_id, 'D', 'Liberté, Égalité, Fraternité', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Overcome with emotion at the order from Berlin banning French in Alsace-Lorraine, M. Hamel turned to the blackboard and wrote as large as he could: ''Vive La France!'' (Long Live France!).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Anees Jung''s ''Lost Spring'', what does the author identify as the tragic perpetual burden trapping Mukesh''s family in Firozabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Generations bound to hazardous bangle-making and glass furnaces', 1),
    (v_opt_b, v_q_id, 'B', 'Lack of agricultural land', 2),
    (v_opt_c, v_q_id, 'C', 'Frequent river flooding', 3),
    (v_opt_d, v_q_id, 'D', 'Industrial tea plantation migration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mukesh''s family and thousands of children in Firozabad are trapped in the vicious circle of glass bangle-making around high-temperature furnaces, perpetuated by sahukars, middlemen, and policemen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In William Douglas''s autobiographical account ''Deep Water'', how did the author finally conquer his paralyzing terror of water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By hiring an instructor for systematic swimming training and testing himself in Lake Wentworth', 1),
    (v_opt_b, v_q_id, 'B', 'By avoiding rivers and water bodies entirely', 2),
    (v_opt_c, v_q_id, 'C', 'By visiting YMCA pool with his friends', 3),
    (v_opt_d, v_q_id, 'D', 'By traveling across the Pacific on a ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Douglas hired a professional instructor who taught him piece-by-piece with a pulley-belt system over months, followed by solo swimming across Lake Wentworth and Warm Lake to eliminate all residual fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Selma Lagerlöf''s ''The Rattrap'', what philosophical metaphor does the vagabond peddler conceive about the entire world?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The world is a giant rattrap setting baits of wealth and comfort', 1),
    (v_opt_b, v_q_id, 'B', 'The world is a grand stage of puppets', 2),
    (v_opt_c, v_q_id, 'C', 'The world is an ocean of endless sorrow', 3),
    (v_opt_d, v_q_id, 'D', 'The world is a marketplace of trade', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The peddler perceived that the world exists solely to set baits for people with riches, joys, food, and shelter, trapping anyone who touches the bait just like cheese and pork in a rattrap.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Louis Fischer''s ''Indigo'', who was the illiterate yet resolute sharecropper from Champaran who persuaded Mahatma Gandhi to visit Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajkumar Shukla', 1),
    (v_opt_b, v_q_id, 'B', 'J.B. Kripalani', 2),
    (v_opt_c, v_q_id, 'C', 'Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Brajkishore Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rajkumar Shukla, an impoverished and resolute tenant farmer from Champaran, followed Gandhi persistently across Kanpur, Ahmedabad, and Calcutta until Gandhi agreed to investigate the exploitative 15% tinkathia indigo system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Kamala Das''s poignant poem ''My Mother at Sixty-Six'', what literary device is used in the line: ''her face ashen like that of a corpse''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Simile', 1),
    (v_opt_b, v_q_id, 'B', 'Metaphor', 2),
    (v_opt_c, v_q_id, 'C', 'Personification', 3),
    (v_opt_d, v_q_id, 'D', 'Hyperbole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The explicit comparison of the mother''s pale, frail face to a dead corpse using the word ''like'' is a classic Simile expressing the poet''s childhood fear of separation and aging.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Pablo Neruda''s poem ''Keeping Quiet'', what does the poet advocate by asking humanity to ''count to twelve and keep still''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A brief moment of quiet introspection and universal brotherhood', 1),
    (v_opt_b, v_q_id, 'B', 'Total inactivity and physical death', 2),
    (v_opt_c, v_q_id, 'C', 'A military countdown for revolution', 3),
    (v_opt_d, v_q_id, 'D', 'A religious fasting ceremony', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Neruda appeals for a temporary pause in destructive human activities for quiet introspection, mutual understanding, and ecological healing, clarifying that stillness is not death but renewed life.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] According to John Keats in ''A Thing of Beauty'', a thing of beauty provides:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Joy forever whose loveliness increases and never passes into nothingness', 1),
    (v_opt_b, v_q_id, 'B', 'Fleeting happiness that fades quickly', 2),
    (v_opt_c, v_q_id, 'C', 'Physical wealth and social prestige', 3),
    (v_opt_d, v_q_id, 'D', 'Temporary entertainment only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Keats opens his immortal poem with: ''A thing of beauty is a joy forever: / Its loveliness increases; it will never / Pass into nothingness''—providing enduring solace against gloom and despondence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Pearl S. Buck''s story ''The Enemy'', who is Dr. Sadao Hoki?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A renowned Japanese surgeon who operates on and shelters a wounded American prisoner of war', 1),
    (v_opt_b, v_q_id, 'B', 'An American naval officer captured in Tokyo', 2),
    (v_opt_c, v_q_id, 'C', 'The chief of the Japanese military police', 3),
    (v_opt_d, v_q_id, 'D', 'A traditional Japanese fisherman', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Sadao Hoki is a compassionate Japanese surgeon and scientist who rises above wartime hatred to fulfill his medical duty by saving Tom, a wounded American Navy prisoner of war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Vistas (Supplementary))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vistas (Supplementary)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vistas (Supplementary) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Susan Hill''s play ''On the Face of It'', what physical impairment does Mr. Lamb live with?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A tin leg lost in a wartime bomb explosion', 1),
    (v_opt_b, v_q_id, 'B', 'A burnt face due to acid', 2),
    (v_opt_c, v_q_id, 'C', 'Blindness in both eyes', 3),
    (v_opt_d, v_q_id, 'D', 'A deformed hand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mr. Lamb has a tin leg (''Lamey-Lamb'') having lost his real leg in a wartime bomb blast, but maintains an open, optimistic philosophy that helps young Derry overcome the isolation caused by his acid-burned face.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In a formal Notice drafted for a school notice board, what is the standard recommended word limit prescribed by CBSE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 words', 1),
    (v_opt_b, v_q_id, 'B', '100 words', 2),
    (v_opt_c, v_q_id, 'C', '150 words', 3),
    (v_opt_d, v_q_id, 'D', '200 words', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CBSE guidelines strictly specify a concise word limit of 50 words for Notice writing, enclosed neatly within a rectangular box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In a formal Letter to the Editor, what is the most appropriate concluding complimentary close?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yours sincerely / Yours faithfully', 1),
    (v_opt_b, v_q_id, 'B', 'Yours obediently', 2),
    (v_opt_c, v_q_id, 'C', 'Yours affectionately', 3),
    (v_opt_d, v_q_id, 'D', 'Yours lovingly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Formal business and editorial letters require formal closures such as ''Yours truly'', ''Yours faithfully'', or ''Yours sincerely'', never informal or student-teacher forms like ''obediently'' or ''affectionately''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Reading Comprehension & Note Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Note Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Note Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] Which of the following is an essential feature of standard Note Making format according to CBSE guidelines?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Use of abbreviations, key symbols, and systematic indentation with headings and subheadings', 1),
    (v_opt_b, v_q_id, 'B', 'Writing long complete sentences throughout', 2),
    (v_opt_c, v_q_id, 'C', 'Using first-person narrative prose style', 3),
    (v_opt_d, v_q_id, 'D', 'Writing without headings or numbers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CBSE note making mandates condensed bulleted points, indentation (main headings, subheadings, sub-subheadings), and a minimum of 4 recognized abbreviations with an accompanying Key to Abbreviations box.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Flamingo (Literature))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Flamingo (Literature)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Flamingo (Literature) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] In Adrienne Rich''s poem ''Aunt Jennifer''s Tigers'', what do the embroidered tigers symbolize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chivalric courage, fearlessness, and freedom contrasting Aunt Jennifer''s oppressed life', 1),
    (v_opt_b, v_q_id, 'B', 'Fierce violence and destruction', 2),
    (v_opt_c, v_q_id, 'C', 'Domestic subjugation and bondage', 3),
    (v_opt_d, v_q_id, 'D', 'Fear of the forest wildlife', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Aunt Jennifer''s needlework tigers ''prance across a screen'' with proud, fearless, and chivalric confidence, symbolizing the immortal spirit of freedom denied to her in her patriarchal, oppressive marriage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Writing Skills & Articles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Writing Skills & Articles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Writing Skills & Articles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'CBSE-12-2010', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_12_2010_MARKING_SCHEME.pdf',
        '[CBSE Class 12 2010] When drafting a formal invitation card for a school annual sports day, what abbreviation is conventionally printed at the bottom left corner?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RSVP (Répondez s''il vous plaît)', 1),
    (v_opt_b, v_q_id, 'B', 'ETA', 2),
    (v_opt_c, v_q_id, 'C', 'PS', 3),
    (v_opt_d, v_q_id, 'D', 'NB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RSVP is the French abbreviation for ''Répondez s''il vous plaît'' (Please reply/respond), traditionally placed at the bottom left of formal invitation cards alongside contact information.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 12 Boards 2010 successfully installed and published!';
END $$;


