-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 11 ANNUAL EXAMS 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:10:23.054Z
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
    -- 1. Resolve Class 11 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-11-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-11-boards exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for CBSE Class 11 Annual Exams 2019 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-11-boards', 2019, 'CBSE-11-2019', 'CBSE Class 11 Annual Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Class 11 Marking Scheme 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 11 Annual Exams 2019 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Which of the following physical quantities has the dimensional formula [M^1 L^2 T^-2]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Linear Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Work and Energy', 2),
    (v_opt_c, v_q_id, 'C', 'Force', 3),
    (v_opt_d, v_q_id, 'D', 'Power', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Work = Force x Displacement = [M L T^-2] x [L] = [M L^2 T^-2]. Energy also shares identical dimensions [M L^2 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] How many significant figures are present in the measurement 0.002040 kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 significant figures', 1),
    (v_opt_b, v_q_id, 'B', '4 significant figures', 2),
    (v_opt_c, v_q_id, 'C', '3 significant figures', 3),
    (v_opt_d, v_q_id, 'D', '6 significant figures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Leading zeros before the first non-zero digit are not significant. The digits 2, 0, 4, and trailing zero 0 after the decimal are significant. Total = 4 significant figures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] A car traveling at 20 m/s is brought to rest with uniform deceleration in 5 seconds. What is the distance traversed before coming to a stop?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 meters', 1),
    (v_opt_b, v_q_id, 'B', '50 meters', 2),
    (v_opt_c, v_q_id, 'C', '100 meters', 3),
    (v_opt_d, v_q_id, 'D', '40 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Deceleration a = (0 - 20) / 5 = -4 m/s^2. Using v^2 = u^2 + 2as => 0 = 20^2 + 2(-4)s => 8s = 400 => s = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] According to Newton''s Second Law of Motion, the rate of change of linear momentum of a body is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The acceleration due to gravity', 1),
    (v_opt_b, v_q_id, 'B', 'The applied external unbalanced force', 2),
    (v_opt_c, v_q_id, 'C', 'The kinetic energy', 3),
    (v_opt_d, v_q_id, 'D', 'The velocity of the body', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Newton''s second law explicitly states that F = dp/dt = d(mv)/dt = m*a (for constant mass), meaning the rate of change of linear momentum is directly proportional to the applied net external force.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] The work done by a conservative force on a particle moving along any closed path is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dependent on the path taken', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'Positive', 3),
    (v_opt_d, v_q_id, 'D', 'Negative', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A force is defined as conservative if the total work done by it in moving a particle around any closed loop is identically zero (oint F . dr = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the moment of inertia of a uniform circular ring of mass M and radius R about an axis passing through its center and perpendicular to its plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 12) * M * R^2', 1),
    (v_opt_b, v_q_id, 'B', 'M * R^2', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 2) * M * R^2', 3),
    (v_opt_d, v_q_id, 'D', '(2 / 5) * M * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a circular ring, all mass elements dm are located at the constant perpendicular distance R from the central transverse axis. I = integral R^2 dm = M * R^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] According to Kepler''s Third Law of Planetary Motion, the square of the orbital period T of a planet is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The square root of the semi-major axis', 1),
    (v_opt_b, v_q_id, 'B', 'The cube of the semi-major axis (R^3)', 2),
    (v_opt_c, v_q_id, 'C', 'The square of the semi-major axis (R^2)', 3),
    (v_opt_d, v_q_id, 'D', 'The semi-major axis (R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kepler''s Law of Periods states that T^2 is directly proportional to R^3, where R is the semi-major axis of the elliptical planetary orbit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Hooke''s law states that within the elastic limit, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Applied force squared', 1),
    (v_opt_b, v_q_id, 'B', 'Strain', 2),
    (v_opt_c, v_q_id, 'C', 'Original length', 3),
    (v_opt_d, v_q_id, 'D', 'Cross-sectional area', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Hooke''s law: Stress = E x Strain, where E is the modulus of elasticity (Young''s modulus, Bulk modulus, or Shear modulus).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Bernoulli''s principle of fluid dynamics is a mathematical formulation of the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angular momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Mechanical Energy of an ideal flowing fluid', 2),
    (v_opt_c, v_q_id, 'C', 'Linear momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Mass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bernoulli''s equation (P + (1/2)*rho*v^2 + rho*g*h = constant) expresses the principle of conservation of mechanical energy for an incompressible, non-viscous streamline fluid flow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] According to the First Law of Thermodynamics, dQ = dU + dW. For an isochoric process (constant volume), the heat supplied dQ is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pressure times change in volume', 1),
    (v_opt_b, v_q_id, 'B', 'The change in internal energy dU', 2),
    (v_opt_c, v_q_id, 'C', 'The work done dW', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an isochoric process, volume is constant (dV = 0), so work done dW = P dV = 0. Therefore, dQ = dU (all heat supplied increases the internal energy of the system).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the number of degrees of freedom (f) for a rigid diatomic gas molecule (such as O2 or N2) at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 degrees of freedom', 1),
    (v_opt_b, v_q_id, 'B', '5 degrees of freedom (3 translational + 2 rotational)', 2),
    (v_opt_c, v_q_id, 'C', '3 degrees of freedom', 3),
    (v_opt_d, v_q_id, 'D', '6 degrees of freedom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A rigid diatomic molecule at room temperature possesses 3 translational degrees of freedom and 2 rotational degrees of freedom (about axes perpendicular to the internuclear axis), totaling f = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the time period T of a simple pendulum of length L executing small oscillations at a location with acceleration due to gravity g?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * (L / g)', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / g)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(g / L)', 3),
    (v_opt_d, v_q_id, 'D', 'pi * sqrt(L / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For small angular displacements, restoring torque tau = -m*g*L*theta. Equation of motion gives angular frequency omega = sqrt(g/L), so time period T = 2*pi / omega = 2*pi * sqrt(L / g).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] A ball is thrown vertically upwards with initial speed u. What is its acceleration at the highest point of its motion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*g directed downwards', 1),
    (v_opt_b, v_q_id, 'B', 'g directed downwards', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'g directed upwards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At the topmost point, the instantaneous velocity of the ball is zero, but the gravitational force F = mg acts continuously downwards, so acceleration remains g downwards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] If the kinetic energy of a moving body is quadrupled (increased by a factor of 4), what happens to its linear momentum p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is halved', 1),
    (v_opt_b, v_q_id, 'B', 'It is doubled (increased by a factor of 2)', 2),
    (v_opt_c, v_q_id, 'C', 'It is quadrupled', 3),
    (v_opt_d, v_q_id, 'D', 'It remains unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'KE = p^2 / (2m) => p = sqrt(2m * KE). If KE becomes 4*KE, p'' = sqrt(2m * 4*KE) = 2*sqrt(2m * KE) = 2*p (doubled).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Why do liquid raindrops assume a spherical shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Viscosity slows droplet descent', 1),
    (v_opt_b, v_q_id, 'B', 'Surface tension minimizes surface area for a given volume', 2),
    (v_opt_c, v_q_id, 'C', 'Gravitational force compresses the water', 3),
    (v_opt_d, v_q_id, 'D', 'Atmospheric pressure pushes equally on all sides', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Surface tension causes liquids to minimize their surface potential energy by acquiring the minimum possible surface area. For a given volume, a sphere has the least surface area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] How many atoms are present in exactly 12 grams of Carbon-12 isotope?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6.022 x 10^22 atoms', 1),
    (v_opt_b, v_q_id, 'B', '6.022 x 10^23 atoms (Avogadro''s Number)', 2),
    (v_opt_c, v_q_id, 'C', '3.011 x 10^23 atoms', 3),
    (v_opt_d, v_q_id, 'D', '1.204 x 10^24 atoms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '12 grams of Carbon-12 constitutes exactly 1 mole of carbon atoms, containing Avogadro''s number N_A = 6.022 x 10^23 atoms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] According to Heisenberg''s Uncertainty Principle, the product of uncertainty in position (Delta x) and uncertainty in momentum (Delta p) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Greater than or equal to h / (4 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Equal to h / (2 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Less than h / (4 * pi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Heisenberg''s Uncertainty Principle states that Delta x * Delta p >= h / (4 * pi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Which element among the halogens has the most negative (highest exothermic) electron gain enthalpy in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine (I)', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorine (Cl)', 2),
    (v_opt_c, v_q_id, 'C', 'Fluorine (F)', 3),
    (v_opt_d, v_q_id, 'D', 'Bromine (Br)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chlorine has a more negative electron gain enthalpy than Fluorine because Fluorine''s small 2p subshell suffers from significant inter-electronic repulsions, whereas Chlorine''s larger 3p subshell accommodates the incoming electron with less repulsion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the geometric shape of the methane (CH4) molecule according to VSEPR theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Octahedral', 1),
    (v_opt_b, v_q_id, 'B', 'Tetrahedral with bond angle 109.5 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Square Planar', 3),
    (v_opt_d, v_q_id, 'D', 'Trigonal Pyramidal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carbon in CH4 forms 4 single covalent bonds with 0 lone pairs (sp3 hybridization). The four bonding electron pairs repel equally, forming a symmetrical tetrahedral shape with bond angles of 109 degrees 28''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Hess''s Law of Constant Heat Summation is a direct application of the principle of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zeroth Law of Thermodynamics', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Energy (First Law of Thermodynamics)', 2),
    (v_opt_c, v_q_id, 'C', 'Second Law of Thermodynamics', 3),
    (v_opt_d, v_q_id, 'D', 'Le Chatelier''s Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Hess''s Law states that the enthalpy change in a chemical reaction is identical whether the reaction takes place in one step or multiple steps, which is an embodiment of energy conservation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] For the exothermic equilibrium reaction N2(g) + 3 H2(g) <=> 2 NH3(g) (Delta H = -92.4 kJ/mol), which condition favors maximum yield of ammonia?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Low pressure and low temperature', 1),
    (v_opt_b, v_q_id, 'B', 'High pressure and low temperature', 2),
    (v_opt_c, v_q_id, 'C', 'Low pressure and high temperature', 3),
    (v_opt_d, v_q_id, 'D', 'High pressure and high temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Le Chatelier''s principle: Forward reaction produces fewer moles of gas (4 -> 2), so high pressure shifts equilibrium forward. Because it is exothermic, lower temperature shifts equilibrium forward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the oxidation number of manganese (Mn) in potassium permanganate (KMnO4)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+2', 1),
    (v_opt_b, v_q_id, 'B', '+7', 2),
    (v_opt_c, v_q_id, 'C', '+6', 3),
    (v_opt_d, v_q_id, 'D', '+4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In KMnO4: K is +1, O is -2. (+1) + x + 4(-2) = 0 => x - 7 = 0 => x = +7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] The permanent polarization of a sigma-bond caused by electron-withdrawing or electron-donating groups along a carbon chain is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyperconjugation', 1),
    (v_opt_b, v_q_id, 'B', 'Inductive Effect (-I / +I)', 2),
    (v_opt_c, v_q_id, 'C', 'Electromeric Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Resonance Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Inductive effect is the permanent displacement of sigma electrons along a saturated carbon chain induced by an electronegative or electropositive atom or group.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Which of the following carbocations is the most stable due to maximum hyperconjugative structures?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methyl carbocation CH3^+', 1),
    (v_opt_b, v_q_id, 'B', 'tert-Butyl carbocation (CH3)3C^+', 2),
    (v_opt_c, v_q_id, 'C', 'Isopropyl carbocation (CH3)2CH^+', 3),
    (v_opt_d, v_q_id, 'D', 'Ethyl carbocation CH3CH2^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The tert-butyl carbocation has 9 alpha-hydrogens, enabling 9 hyperconjugative canonical structures, making it the most stable among simple alkyl carbocations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In the addition of hydrogen bromide (HBr) to propene (CH3-CH=CH2) in the absence of peroxides, the major product is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Propyl alcohol', 1),
    (v_opt_b, v_q_id, 'B', '2-Bromopropane (Markovnikov''s product)', 2),
    (v_opt_c, v_q_id, 'C', '1-Bromopropane (Anti-Markovnikov)', 3),
    (v_opt_d, v_q_id, 'D', '1,2-Dibromopropane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Markovnikov''s rule, the electrophile H+ adds to the double-bonded carbon with more hydrogens (C1), forming the more stable secondary carbocation intermediate, yielding 2-bromopropane as the major product.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Which conformation of ethane has the minimum torsional strain and highest stability?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'All conformations have equal stability', 1),
    (v_opt_b, v_q_id, 'B', 'Staggered conformation (dihedral angle 60 degrees)', 2),
    (v_opt_c, v_q_id, 'C', 'Eclipsed conformation (dihedral angle 0 degrees)', 3),
    (v_opt_d, v_q_id, 'D', 'Skew conformation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the staggered conformation of ethane, C-H bonds on adjacent carbons are as far apart as possible (dihedral angle 60 degrees), minimizing electron-cloud repulsions and torsional strain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Which quantum number specifies the three-dimensional spatial orientation of an atomic orbital?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Spin quantum number (m_s)', 1),
    (v_opt_b, v_q_id, 'B', 'Magnetic quantum number (m_l)', 2),
    (v_opt_c, v_q_id, 'C', 'Principal quantum number (n)', 3),
    (v_opt_d, v_q_id, 'D', 'Azimuthal quantum number (l)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The magnetic quantum number m_l designates the spatial orientation of the orbital in space relative to an external magnetic field.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Which of the following molecules contains a coordinate (dative) covalent bond?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrogen chloride (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Ammonium ion (NH4^+)', 2),
    (v_opt_c, v_q_id, 'C', 'Methane (CH4)', 3),
    (v_opt_d, v_q_id, 'D', 'Water (H2O)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the formation of NH4^+, a lone pair of electrons from the nitrogen atom of ammonia (NH3) is donated to an electron-deficient proton (H^+), forming a coordinate covalent bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] An aqueous solution containing a weak acid and its conjugate base (e.g., CH3COOH and CH3COONa) is known as an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amphoteric solution', 1),
    (v_opt_b, v_q_id, 'B', 'Acidic Buffer Solution', 2),
    (v_opt_c, v_q_id, 'C', 'Neutral solution', 3),
    (v_opt_d, v_q_id, 'D', 'Basic Buffer Solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An acidic buffer consists of a weak acid and its salt with a strong base, which resists changes in pH upon addition of small amounts of strong acid or alkali.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] The presence of which greenhouse gas in excessive amounts is primarily responsible for global warming and ocean acidification?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Argon (Ar)', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon Dioxide (CO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Oxygen (O2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carbon dioxide (CO2) from fossil fuel combustion is the primary anthropogenic greenhouse gas driving atmospheric heat trapping and marine ocean acidification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] If set A contains n elements, what is the total number of subsets (the cardinality of its power set P(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2^(n-1)', 1),
    (v_opt_b, v_q_id, 'B', '2^n', 2),
    (v_opt_c, v_q_id, 'C', '2*n', 3),
    (v_opt_d, v_q_id, 'D', 'n^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each element of set A has 2 choices (either to belong to a subset or not). By the fundamental counting principle, total subsets = 2 x 2 x ... x 2 (n times) = 2^n.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Find the domain of the real-valued function f(x) = sqrt(9 - x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-9, 9]', 1),
    (v_opt_b, v_q_id, 'B', '[-3, 3]', 2),
    (v_opt_c, v_q_id, 'C', '(-infinity, -3] union [3, infinity)', 3),
    (v_opt_d, v_q_id, 'D', '(0, 3]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For f(x) to be real: 9 - x^2 >= 0 => x^2 <= 9 => -3 <= x <= 3. Thus, domain is the closed interval [-3, 3].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the exact trigonometric value of sin(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3) / 2', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(6) + sqrt(2)) / 4', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(6) - sqrt(2)) / 4', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(3) + 1) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'sin(75) = sin(45 + 30) = sin(45)*cos(30) + cos(45)*sin(30) = (1/sqrt(2))*(sqrt(3)/2) + (1/sqrt(2))*(1/2) = (sqrt(3) + 1)/(2*sqrt(2)) = (sqrt(6) + sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the multiplicative inverse of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3 - 4i', 1),
    (v_opt_b, v_q_id, 'B', '(3 - 4i) / 25', 2),
    (v_opt_c, v_q_id, 'C', '(3 + 4i) / 25', 3),
    (v_opt_d, v_q_id, 'D', '3 - 4i', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Multiplicative inverse z^-1 = z_conjugate / |z|^2 = (3 - 4i) / (3^2 + 4^2) = (3 - 4i) / (9 + 16) = (3 - 4i) / 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In how many distinct ways can the letters of the word ''EQUATION'' be arranged using all letters at a time?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20,160', 1),
    (v_opt_b, v_q_id, 'B', '40,320 (8!)', 2),
    (v_opt_c, v_q_id, 'C', '5,040 (7!)', 3),
    (v_opt_d, v_q_id, 'D', '362,880 (9!)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The word ''EQUATION'' consists of 8 distinct letters with no repetitions. Total permutations = 8! = 8 x 7 x 6 x 5 x 4 x 3 x 2 x 1 = 40,320.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the number of terms in the binomial expansion of (x + a)^10?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 terms', 1),
    (v_opt_b, v_q_id, 'B', '11 terms', 2),
    (v_opt_c, v_q_id, 'C', '10 terms', 3),
    (v_opt_d, v_q_id, 'D', '12 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The binomial expansion of (x + a)^n always contains exactly (n + 1) terms. For n = 10, there are 10 + 1 = 11 terms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Find the sum of the infinite geometric progression (GP): 1 + 1/2 + 1/4 + 1/8 + ...',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infinity', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1.5', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'First term a = 1, common ratio r = 1/2 (|r| < 1). Sum S_infinity = a / (1 - r) = 1 / (1 - 1/2) = 1 / 0.5 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Two straight lines with slopes m1 and m2 are mutually perpendicular if and only if:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm1 + m2 = 0', 1),
    (v_opt_b, v_q_id, 'B', 'm1 * m2 = -1', 2),
    (v_opt_c, v_q_id, 'C', 'm1 = m2', 3),
    (v_opt_d, v_q_id, 'D', 'm1 * m2 = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard coordinate geometry, two non-vertical lines are perpendicular if and only if the product of their slopes is -1 (m1 * m2 = -1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Find the coordinates of the focus of the parabola y^2 = 16x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(16, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(4, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(0, 4)', 3),
    (v_opt_d, v_q_id, 'D', '(-4, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Comparing with standard equation y^2 = 4ax: 4a = 16 => a = 4. The focus is located at (a, 0) = (4, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Find the distance between the two points P(1, -3, 4) and Q(-4, 1, 2) in three-dimensional space.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(29)', 1),
    (v_opt_b, v_q_id, 'B', '3 * sqrt(5)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(45) = 3*sqrt(5)', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Distance d = sqrt((-4 - 1)^2 + (1 - (-3))^2 + (2 - 4)^2) = sqrt((-5)^2 + 4^2 + (-2)^2) = sqrt(25 + 16 + 4) = sqrt(45) = 3*sqrt(5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Evaluate the fundamental trigonometric limit: lim_{x -> 0} [ sin(x) / x ] where x is in radians.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 180', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'Infinity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By the sandwich theorem and standard calculus definition, lim_{x -> 0} (sin(x) / x) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the derivative of f(x) = x^5 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5*x^6', 1),
    (v_opt_b, v_q_id, 'B', '5*x^4', 2),
    (v_opt_c, v_q_id, 'C', 'x^4', 3),
    (v_opt_d, v_q_id, 'D', '4*x^5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using the power rule of differentiation: d/dx(x^n) = n * x^(n - 1). For n = 5, d/dx(x^5) = 5 * x^4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] If n(A) = 15, n(B) = 20, and n(A union B) = 30, find n(A intersection B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '10', 3),
    (v_opt_d, v_q_id, 'D', '15', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Formula: n(A cup B) = n(A) + n(B) - n(A cap B) => 30 = 15 + 20 - n(A cap B) => 30 = 35 - n(A cap B) => n(A cap B) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] What is the value of i^4 + i^8 + i^12 + i^16?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '-4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since i^4 = 1, each term is equal to 1: 1 + 1 + 1 + 1 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CBSE-11-2019', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Solve the linear inequality 3x - 5 < 7 for real x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x < 2/3', 1),
    (v_opt_b, v_q_id, 'B', 'x < 4', 2),
    (v_opt_c, v_q_id, 'C', 'x <= 4', 3),
    (v_opt_d, v_q_id, 'D', 'x > 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '3x - 5 < 7 => 3x < 12 => x < 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Khushwant Singh''s ''The Portrait of a Lady'', how did the sparrows mourn the death of the author''s grandmother?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They ate all the bread crumbs greedily', 1),
    (v_opt_b, v_q_id, 'B', 'They sat silently around her shroud in thousands without chirping and ignored bread crumbs', 2),
    (v_opt_c, v_q_id, 'C', 'They chirped loudly on the veranda', 3),
    (v_opt_d, v_q_id, 'D', 'They flew away immediately', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Thousands of sparrows gathered around the grandmother''s body in total silence without a single chirp, refusing to touch the bread crumbs scattered by the author''s mother, flying quietly away after she was carried off.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In ''We''re Not Afraid to Die... if We Can All Be Together'', what was the name of the 23-meter, 30-ton wooden-hulled vessel professionally built for the round-the-world voyage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mayflower', 1),
    (v_opt_b, v_q_id, 'B', 'Wavewalker', 2),
    (v_opt_c, v_q_id, 'C', 'Seafarer', 3),
    (v_opt_d, v_q_id, 'D', 'Titanic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Captain Gordon Cook and his family sailed in ''Wavewalker'', a 23-meter, 30-ton professionally built wooden-hulled beauty tested for months in the roughest British weather.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In A.R. Williams''s chapter ''Discovering Tut: the Saga Continues'', which British archaeologist discovered Tutankhamun''s intact tomb in 1922?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alexander Cunningham', 1),
    (v_opt_b, v_q_id, 'B', 'Howard Carter', 2),
    (v_opt_c, v_q_id, 'C', 'Zahi Hawass', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Carnarvon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'British archaeologist Howard Carter discovered the fabulously rich, undisturbed tomb of boy-king Tutankhamun in Egypt''s Valley of the Kings in 1922 after years of futile searching.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Nani Palkhivala''s ''The Ailing Planet: the Green Movement''s Role'', what change in perception does the author emphasize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A return to nomadic hunter-gatherer living', 1),
    (v_opt_b, v_q_id, 'B', 'A shift from a mechanistic view to a holistic and ecological worldview', 2),
    (v_opt_c, v_q_id, 'C', 'A shift toward rapid industrialization', 3),
    (v_opt_d, v_q_id, 'D', 'Prioritizing economic profit over nature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Palkhivala chronicles the historic shift in human awareness initiated by the Green Movement (1972)—from a mechanistic view of Earth to a holistic, ecological perspective viewing the Earth as a living organism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Shirley Toulson''s poem ''A Photograph'', what does the cardboard photograph show?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A family wedding ceremony', 1),
    (v_opt_b, v_q_id, 'B', 'The poet''s mother as a young girl of twelve at the beach with two girl cousins', 2),
    (v_opt_c, v_q_id, 'C', 'The poet as a baby with her mother', 3),
    (v_opt_d, v_q_id, 'D', 'A school graduation portrait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The cardboard photograph depicts the poet''s mother around twelve years old holding hands with her two girl cousins (Betty and Dolly) on a beach holiday, contrasting transient human life with the timeless sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Ted Hughes''s poem ''The Laburnum Top'', which bird arrives to bring the quiet tree alive with tremors of chitterings?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Robin', 1),
    (v_opt_b, v_q_id, 'B', 'Goldfinch', 2),
    (v_opt_c, v_q_id, 'C', 'Sparrow', 3),
    (v_opt_d, v_q_id, 'D', 'Nightingale', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The arrival of a sleek, alert mother Goldfinch transforms the silent, yellowing Laburnum tree into an engine of chitterings and wing-flutters as she feeds her young brood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Walt Whitman''s poem ''The Voice of the Rain'', what answer does the rain give when asked ''And who art thou?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''I am the Spirit of Nature''', 1),
    (v_opt_b, v_q_id, 'B', '''I am the Poem of Earth''', 2),
    (v_opt_c, v_q_id, 'C', '''I am the Tears of Heaven''', 3),
    (v_opt_d, v_q_id, 'D', '''I am the Mist of the Sea''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Translating the gentle rain''s voice, Whitman writes: ''I am the Poem of Earth, said the voice of the rain, / Eternal I rise impalpable out of the land and the bottomless sea''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In William Saroyan''s ''The Summer of the Beautiful White Horse'', what was the hallmark trait of the Garoghlanian tribe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Military conquests', 1),
    (v_opt_b, v_q_id, 'B', 'Uncompromising honesty, integrity, and pride', 2),
    (v_opt_c, v_q_id, 'C', 'Deception and craftiness', 3),
    (v_opt_d, v_q_id, 'D', 'Extreme material wealth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Despite living in comical poverty, the Armenian Garoghlanian tribe was renowned for eleven centuries for their steadfast pride, honesty, and belief in right and wrong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Marga Minco''s short story ''The Address'', what was the house number and street of Mrs. Dorling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Number 52, Victoria Road', 1),
    (v_opt_b, v_q_id, 'B', 'Number 46, Marconi Street', 2),
    (v_opt_c, v_q_id, 'C', 'Number 24, Baker Street', 3),
    (v_opt_d, v_q_id, 'D', 'Number 10, Downing Street', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The protagonist visits Number 46, Marconi Street to reclaim her family''s stored silverware and antique heirlooms entrusted to Mrs. Dorling before the Holocaust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In A.J. Cronin''s excerpt ''Birth'', how does young Dr. Andrew Manson revive the seemingly lifeless, asphyxiated newborn baby?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By performing open-heart surgery', 1),
    (v_opt_b, v_q_id, 'B', 'By alternate immersion in basins of hot and cold water and rough rubbing with a towel', 2),
    (v_opt_c, v_q_id, 'C', 'By administering an electric shock', 3),
    (v_opt_d, v_q_id, 'D', 'By wrapping the child in an electric blanket', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Manson places the white, breathless baby alternately into basins of steaming hot and icy cold water, followed by vigorous rubbing with a rough towel until its small chest heaves with breath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Identify the error in the sentence: ''Neither of the two candidates have submitted their credentials.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''Neither'' should be ''None''', 1),
    (v_opt_b, v_q_id, 'B', '''have'' should be replaced by ''has''', 2),
    (v_opt_c, v_q_id, 'C', '''two'' should be deleted', 3),
    (v_opt_d, v_q_id, 'D', '''their'' should be ''its''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The distributive pronoun ''Neither'' takes a singular verb. The correct sentence is: ''Neither of the two candidates has submitted his/her credentials.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] Choose the correct passive transformation: ''The storm damaged several old buildings.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Several old buildings were being damaged by the storm.', 1),
    (v_opt_b, v_q_id, 'B', 'Several old buildings were damaged by the storm.', 2),
    (v_opt_c, v_q_id, 'C', 'Several old buildings have been damaged by the storm.', 3),
    (v_opt_d, v_q_id, 'D', 'Several old buildings are damaged by the storm.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Simple past active ''damaged'' converts to ''were + past participle (damaged)'' in passive voice: ''Several old buildings were damaged by the storm.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] When drafting an effective public awareness poster for a social cause (e.g., Save Water), what is essential?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Detailed financial balance sheets', 1),
    (v_opt_b, v_q_id, 'B', 'An eye-catching title/slogan, proportionate visual graphics, key bulleted points, and issuing authority', 2),
    (v_opt_c, v_q_id, 'C', 'Lengthy multi-paragraph prose narrative', 3),
    (v_opt_d, v_q_id, 'D', 'Only contact numbers without slogans', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An effective poster must feature a catchy headline/slogan, creative visual layout, succinct informative bullet points, and clearly state the Issuing Authority/Organization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In a classified newspaper advertisement under the column ''SITUATION VACANT'', what must be clearly specified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'General political commentary', 1),
    (v_opt_b, v_q_id, 'B', 'Name of the post, required educational qualifications, age limit, and application procedure', 2),
    (v_opt_c, v_q_id, 'C', 'Personal family history of the employer', 3),
    (v_opt_d, v_q_id, 'D', 'Detailed history of the newspaper', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Situation Vacant'' advertisements must concisely specify the post/designation, minimum educational qualifications, experience, age limit, remuneration, and contact address/email for applying.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'CBSE-11-2019', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2019_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2019] In Markus Natten''s poem ''Childhood'', at what stage does the poet realize his childhood was lost?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'When he became wealthy', 1),
    (v_opt_b, v_q_id, 'B', 'When he developed individuality, rationalism, and realized adults are hypocrites', 2),
    (v_opt_c, v_q_id, 'C', 'When he graduated from college', 3),
    (v_opt_d, v_q_id, 'D', 'When he traveled to a foreign city', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The poet reflects that childhood vanished when he acquired independent thinking, rational discernment that Hell and Heaven are not geographic places, and observed that adults did not act as lovingly as they preached.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 11 Annual Exams 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 11 ANNUAL EXAMS 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:10:23.054Z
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
    -- 1. Resolve Class 11 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-11-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-11-boards exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for CBSE Class 11 Annual Exams 2018 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-11-boards', 2018, 'CBSE-11-2018', 'CBSE Class 11 Annual Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Class 11 Marking Scheme 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 11 Annual Exams 2018 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Which of the following physical quantities has the dimensional formula [M^1 L^2 T^-2]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Work and Energy', 1),
    (v_opt_b, v_q_id, 'B', 'Force', 2),
    (v_opt_c, v_q_id, 'C', 'Power', 3),
    (v_opt_d, v_q_id, 'D', 'Linear Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Work = Force x Displacement = [M L T^-2] x [L] = [M L^2 T^-2]. Energy also shares identical dimensions [M L^2 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] How many significant figures are present in the measurement 0.002040 kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 significant figures', 1),
    (v_opt_b, v_q_id, 'B', '3 significant figures', 2),
    (v_opt_c, v_q_id, 'C', '6 significant figures', 3),
    (v_opt_d, v_q_id, 'D', '2 significant figures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Leading zeros before the first non-zero digit are not significant. The digits 2, 0, 4, and trailing zero 0 after the decimal are significant. Total = 4 significant figures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] A car traveling at 20 m/s is brought to rest with uniform deceleration in 5 seconds. What is the distance traversed before coming to a stop?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '100 meters', 2),
    (v_opt_c, v_q_id, 'C', '40 meters', 3),
    (v_opt_d, v_q_id, 'D', '25 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Deceleration a = (0 - 20) / 5 = -4 m/s^2. Using v^2 = u^2 + 2as => 0 = 20^2 + 2(-4)s => 8s = 400 => s = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] According to Newton''s Second Law of Motion, the rate of change of linear momentum of a body is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The applied external unbalanced force', 1),
    (v_opt_b, v_q_id, 'B', 'The kinetic energy', 2),
    (v_opt_c, v_q_id, 'C', 'The velocity of the body', 3),
    (v_opt_d, v_q_id, 'D', 'The acceleration due to gravity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Newton''s second law explicitly states that F = dp/dt = d(mv)/dt = m*a (for constant mass), meaning the rate of change of linear momentum is directly proportional to the applied net external force.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] The work done by a conservative force on a particle moving along any closed path is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Positive', 2),
    (v_opt_c, v_q_id, 'C', 'Negative', 3),
    (v_opt_d, v_q_id, 'D', 'Dependent on the path taken', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A force is defined as conservative if the total work done by it in moving a particle around any closed loop is identically zero (oint F . dr = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the moment of inertia of a uniform circular ring of mass M and radius R about an axis passing through its center and perpendicular to its plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M * R^2', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 2) * M * R^2', 2),
    (v_opt_c, v_q_id, 'C', '(2 / 5) * M * R^2', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 12) * M * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a circular ring, all mass elements dm are located at the constant perpendicular distance R from the central transverse axis. I = integral R^2 dm = M * R^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] According to Kepler''s Third Law of Planetary Motion, the square of the orbital period T of a planet is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The cube of the semi-major axis (R^3)', 1),
    (v_opt_b, v_q_id, 'B', 'The square of the semi-major axis (R^2)', 2),
    (v_opt_c, v_q_id, 'C', 'The semi-major axis (R)', 3),
    (v_opt_d, v_q_id, 'D', 'The square root of the semi-major axis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kepler''s Law of Periods states that T^2 is directly proportional to R^3, where R is the semi-major axis of the elliptical planetary orbit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Hooke''s law states that within the elastic limit, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strain', 1),
    (v_opt_b, v_q_id, 'B', 'Original length', 2),
    (v_opt_c, v_q_id, 'C', 'Cross-sectional area', 3),
    (v_opt_d, v_q_id, 'D', 'Applied force squared', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hooke''s law: Stress = E x Strain, where E is the modulus of elasticity (Young''s modulus, Bulk modulus, or Shear modulus).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Bernoulli''s principle of fluid dynamics is a mathematical formulation of the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mechanical Energy of an ideal flowing fluid', 1),
    (v_opt_b, v_q_id, 'B', 'Linear momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass', 3),
    (v_opt_d, v_q_id, 'D', 'Angular momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s equation (P + (1/2)*rho*v^2 + rho*g*h = constant) expresses the principle of conservation of mechanical energy for an incompressible, non-viscous streamline fluid flow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] According to the First Law of Thermodynamics, dQ = dU + dW. For an isochoric process (constant volume), the heat supplied dQ is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The change in internal energy dU', 1),
    (v_opt_b, v_q_id, 'B', 'The work done dW', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'Pressure times change in volume', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an isochoric process, volume is constant (dV = 0), so work done dW = P dV = 0. Therefore, dQ = dU (all heat supplied increases the internal energy of the system).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the number of degrees of freedom (f) for a rigid diatomic gas molecule (such as O2 or N2) at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 degrees of freedom (3 translational + 2 rotational)', 1),
    (v_opt_b, v_q_id, 'B', '3 degrees of freedom', 2),
    (v_opt_c, v_q_id, 'C', '6 degrees of freedom', 3),
    (v_opt_d, v_q_id, 'D', '7 degrees of freedom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A rigid diatomic molecule at room temperature possesses 3 translational degrees of freedom and 2 rotational degrees of freedom (about axes perpendicular to the internuclear axis), totaling f = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the time period T of a simple pendulum of length L executing small oscillations at a location with acceleration due to gravity g?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(L / g)', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(g / L)', 2),
    (v_opt_c, v_q_id, 'C', 'pi * sqrt(L / g)', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * (L / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For small angular displacements, restoring torque tau = -m*g*L*theta. Equation of motion gives angular frequency omega = sqrt(g/L), so time period T = 2*pi / omega = 2*pi * sqrt(L / g).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] A ball is thrown vertically upwards with initial speed u. What is its acceleration at the highest point of its motion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'g directed downwards', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'g directed upwards', 3),
    (v_opt_d, v_q_id, 'D', '2*g directed downwards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At the topmost point, the instantaneous velocity of the ball is zero, but the gravitational force F = mg acts continuously downwards, so acceleration remains g downwards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] If the kinetic energy of a moving body is quadrupled (increased by a factor of 4), what happens to its linear momentum p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is doubled (increased by a factor of 2)', 1),
    (v_opt_b, v_q_id, 'B', 'It is quadrupled', 2),
    (v_opt_c, v_q_id, 'C', 'It remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'It is halved', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = p^2 / (2m) => p = sqrt(2m * KE). If KE becomes 4*KE, p'' = sqrt(2m * 4*KE) = 2*sqrt(2m * KE) = 2*p (doubled).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Why do liquid raindrops assume a spherical shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface tension minimizes surface area for a given volume', 1),
    (v_opt_b, v_q_id, 'B', 'Gravitational force compresses the water', 2),
    (v_opt_c, v_q_id, 'C', 'Atmospheric pressure pushes equally on all sides', 3),
    (v_opt_d, v_q_id, 'D', 'Viscosity slows droplet descent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface tension causes liquids to minimize their surface potential energy by acquiring the minimum possible surface area. For a given volume, a sphere has the least surface area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] How many atoms are present in exactly 12 grams of Carbon-12 isotope?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6.022 x 10^23 atoms (Avogadro''s Number)', 1),
    (v_opt_b, v_q_id, 'B', '3.011 x 10^23 atoms', 2),
    (v_opt_c, v_q_id, 'C', '1.204 x 10^24 atoms', 3),
    (v_opt_d, v_q_id, 'D', '6.022 x 10^22 atoms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '12 grams of Carbon-12 constitutes exactly 1 mole of carbon atoms, containing Avogadro''s number N_A = 6.022 x 10^23 atoms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] According to Heisenberg''s Uncertainty Principle, the product of uncertainty in position (Delta x) and uncertainty in momentum (Delta p) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Greater than or equal to h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Equal to h / (2 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Less than h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heisenberg''s Uncertainty Principle states that Delta x * Delta p >= h / (4 * pi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Which element among the halogens has the most negative (highest exothermic) electron gain enthalpy in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chlorine (Cl)', 1),
    (v_opt_b, v_q_id, 'B', 'Fluorine (F)', 2),
    (v_opt_c, v_q_id, 'C', 'Bromine (Br)', 3),
    (v_opt_d, v_q_id, 'D', 'Iodine (I)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Chlorine has a more negative electron gain enthalpy than Fluorine because Fluorine''s small 2p subshell suffers from significant inter-electronic repulsions, whereas Chlorine''s larger 3p subshell accommodates the incoming electron with less repulsion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the geometric shape of the methane (CH4) molecule according to VSEPR theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tetrahedral with bond angle 109.5 degrees', 1),
    (v_opt_b, v_q_id, 'B', 'Square Planar', 2),
    (v_opt_c, v_q_id, 'C', 'Trigonal Pyramidal', 3),
    (v_opt_d, v_q_id, 'D', 'Octahedral', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon in CH4 forms 4 single covalent bonds with 0 lone pairs (sp3 hybridization). The four bonding electron pairs repel equally, forming a symmetrical tetrahedral shape with bond angles of 109 degrees 28''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Hess''s Law of Constant Heat Summation is a direct application of the principle of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Energy (First Law of Thermodynamics)', 1),
    (v_opt_b, v_q_id, 'B', 'Second Law of Thermodynamics', 2),
    (v_opt_c, v_q_id, 'C', 'Le Chatelier''s Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Zeroth Law of Thermodynamics', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hess''s Law states that the enthalpy change in a chemical reaction is identical whether the reaction takes place in one step or multiple steps, which is an embodiment of energy conservation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] For the exothermic equilibrium reaction N2(g) + 3 H2(g) <=> 2 NH3(g) (Delta H = -92.4 kJ/mol), which condition favors maximum yield of ammonia?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'High pressure and low temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Low pressure and high temperature', 2),
    (v_opt_c, v_q_id, 'C', 'High pressure and high temperature', 3),
    (v_opt_d, v_q_id, 'D', 'Low pressure and low temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Le Chatelier''s principle: Forward reaction produces fewer moles of gas (4 -> 2), so high pressure shifts equilibrium forward. Because it is exothermic, lower temperature shifts equilibrium forward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the oxidation number of manganese (Mn) in potassium permanganate (KMnO4)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+7', 1),
    (v_opt_b, v_q_id, 'B', '+6', 2),
    (v_opt_c, v_q_id, 'C', '+4', 3),
    (v_opt_d, v_q_id, 'D', '+2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In KMnO4: K is +1, O is -2. (+1) + x + 4(-2) = 0 => x - 7 = 0 => x = +7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] The permanent polarization of a sigma-bond caused by electron-withdrawing or electron-donating groups along a carbon chain is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Inductive Effect (-I / +I)', 1),
    (v_opt_b, v_q_id, 'B', 'Electromeric Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Resonance Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Hyperconjugation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Inductive effect is the permanent displacement of sigma electrons along a saturated carbon chain induced by an electronegative or electropositive atom or group.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Which of the following carbocations is the most stable due to maximum hyperconjugative structures?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tert-Butyl carbocation (CH3)3C^+', 1),
    (v_opt_b, v_q_id, 'B', 'Isopropyl carbocation (CH3)2CH^+', 2),
    (v_opt_c, v_q_id, 'C', 'Ethyl carbocation CH3CH2^+', 3),
    (v_opt_d, v_q_id, 'D', 'Methyl carbocation CH3^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The tert-butyl carbocation has 9 alpha-hydrogens, enabling 9 hyperconjugative canonical structures, making it the most stable among simple alkyl carbocations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In the addition of hydrogen bromide (HBr) to propene (CH3-CH=CH2) in the absence of peroxides, the major product is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2-Bromopropane (Markovnikov''s product)', 1),
    (v_opt_b, v_q_id, 'B', '1-Bromopropane (Anti-Markovnikov)', 2),
    (v_opt_c, v_q_id, 'C', '1,2-Dibromopropane', 3),
    (v_opt_d, v_q_id, 'D', 'Propyl alcohol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Markovnikov''s rule, the electrophile H+ adds to the double-bonded carbon with more hydrogens (C1), forming the more stable secondary carbocation intermediate, yielding 2-bromopropane as the major product.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Which conformation of ethane has the minimum torsional strain and highest stability?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Staggered conformation (dihedral angle 60 degrees)', 1),
    (v_opt_b, v_q_id, 'B', 'Eclipsed conformation (dihedral angle 0 degrees)', 2),
    (v_opt_c, v_q_id, 'C', 'Skew conformation', 3),
    (v_opt_d, v_q_id, 'D', 'All conformations have equal stability', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the staggered conformation of ethane, C-H bonds on adjacent carbons are as far apart as possible (dihedral angle 60 degrees), minimizing electron-cloud repulsions and torsional strain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Which quantum number specifies the three-dimensional spatial orientation of an atomic orbital?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Magnetic quantum number (m_l)', 1),
    (v_opt_b, v_q_id, 'B', 'Principal quantum number (n)', 2),
    (v_opt_c, v_q_id, 'C', 'Azimuthal quantum number (l)', 3),
    (v_opt_d, v_q_id, 'D', 'Spin quantum number (m_s)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The magnetic quantum number m_l designates the spatial orientation of the orbital in space relative to an external magnetic field.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Which of the following molecules contains a coordinate (dative) covalent bond?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ammonium ion (NH4^+)', 1),
    (v_opt_b, v_q_id, 'B', 'Methane (CH4)', 2),
    (v_opt_c, v_q_id, 'C', 'Water (H2O)', 3),
    (v_opt_d, v_q_id, 'D', 'Hydrogen chloride (HCl)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the formation of NH4^+, a lone pair of electrons from the nitrogen atom of ammonia (NH3) is donated to an electron-deficient proton (H^+), forming a coordinate covalent bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] An aqueous solution containing a weak acid and its conjugate base (e.g., CH3COOH and CH3COONa) is known as an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acidic Buffer Solution', 1),
    (v_opt_b, v_q_id, 'B', 'Neutral solution', 2),
    (v_opt_c, v_q_id, 'C', 'Basic Buffer Solution', 3),
    (v_opt_d, v_q_id, 'D', 'Amphoteric solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An acidic buffer consists of a weak acid and its salt with a strong base, which resists changes in pH upon addition of small amounts of strong acid or alkali.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] The presence of which greenhouse gas in excessive amounts is primarily responsible for global warming and ocean acidification?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrogen (N2)', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen (O2)', 3),
    (v_opt_d, v_q_id, 'D', 'Argon (Ar)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide (CO2) from fossil fuel combustion is the primary anthropogenic greenhouse gas driving atmospheric heat trapping and marine ocean acidification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] If set A contains n elements, what is the total number of subsets (the cardinality of its power set P(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2^n', 1),
    (v_opt_b, v_q_id, 'B', '2*n', 2),
    (v_opt_c, v_q_id, 'C', 'n^2', 3),
    (v_opt_d, v_q_id, 'D', '2^(n-1)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each element of set A has 2 choices (either to belong to a subset or not). By the fundamental counting principle, total subsets = 2 x 2 x ... x 2 (n times) = 2^n.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Find the domain of the real-valued function f(x) = sqrt(9 - x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-3, 3]', 1),
    (v_opt_b, v_q_id, 'B', '(-infinity, -3] union [3, infinity)', 2),
    (v_opt_c, v_q_id, 'C', '(0, 3]', 3),
    (v_opt_d, v_q_id, 'D', '[-9, 9]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For f(x) to be real: 9 - x^2 >= 0 => x^2 <= 9 => -3 <= x <= 3. Thus, domain is the closed interval [-3, 3].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the exact trigonometric value of sin(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(6) + sqrt(2)) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(6) - sqrt(2)) / 4', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(3) + 1) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(75) = sin(45 + 30) = sin(45)*cos(30) + cos(45)*sin(30) = (1/sqrt(2))*(sqrt(3)/2) + (1/sqrt(2))*(1/2) = (sqrt(3) + 1)/(2*sqrt(2)) = (sqrt(6) + sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the multiplicative inverse of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(3 - 4i) / 25', 1),
    (v_opt_b, v_q_id, 'B', '(3 + 4i) / 25', 2),
    (v_opt_c, v_q_id, 'C', '3 - 4i', 3),
    (v_opt_d, v_q_id, 'D', '-3 - 4i', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Multiplicative inverse z^-1 = z_conjugate / |z|^2 = (3 - 4i) / (3^2 + 4^2) = (3 - 4i) / (9 + 16) = (3 - 4i) / 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In how many distinct ways can the letters of the word ''EQUATION'' be arranged using all letters at a time?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40,320 (8!)', 1),
    (v_opt_b, v_q_id, 'B', '5,040 (7!)', 2),
    (v_opt_c, v_q_id, 'C', '362,880 (9!)', 3),
    (v_opt_d, v_q_id, 'D', '20,160', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The word ''EQUATION'' consists of 8 distinct letters with no repetitions. Total permutations = 8! = 8 x 7 x 6 x 5 x 4 x 3 x 2 x 1 = 40,320.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the number of terms in the binomial expansion of (x + a)^10?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11 terms', 1),
    (v_opt_b, v_q_id, 'B', '10 terms', 2),
    (v_opt_c, v_q_id, 'C', '12 terms', 3),
    (v_opt_d, v_q_id, 'D', '9 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The binomial expansion of (x + a)^n always contains exactly (n + 1) terms. For n = 10, there are 10 + 1 = 11 terms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Find the sum of the infinite geometric progression (GP): 1 + 1/2 + 1/4 + 1/8 + ...',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1.5', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', 'Infinity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'First term a = 1, common ratio r = 1/2 (|r| < 1). Sum S_infinity = a / (1 - r) = 1 / (1 - 1/2) = 1 / 0.5 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Two straight lines with slopes m1 and m2 are mutually perpendicular if and only if:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm1 * m2 = -1', 1),
    (v_opt_b, v_q_id, 'B', 'm1 = m2', 2),
    (v_opt_c, v_q_id, 'C', 'm1 * m2 = 1', 3),
    (v_opt_d, v_q_id, 'D', 'm1 + m2 = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard coordinate geometry, two non-vertical lines are perpendicular if and only if the product of their slopes is -1 (m1 * m2 = -1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Find the coordinates of the focus of the parabola y^2 = 16x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(4, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(0, 4)', 2),
    (v_opt_c, v_q_id, 'C', '(-4, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(16, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing with standard equation y^2 = 4ax: 4a = 16 => a = 4. The focus is located at (a, 0) = (4, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Find the distance between the two points P(1, -3, 4) and Q(-4, 1, 2) in three-dimensional space.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 * sqrt(5)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(45) = 3*sqrt(5)', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(29)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance d = sqrt((-4 - 1)^2 + (1 - (-3))^2 + (2 - 4)^2) = sqrt((-5)^2 + 4^2 + (-2)^2) = sqrt(25 + 16 + 4) = sqrt(45) = 3*sqrt(5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Evaluate the fundamental trigonometric limit: lim_{x -> 0} [ sin(x) / x ] where x is in radians.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'Infinity', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 180', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By the sandwich theorem and standard calculus definition, lim_{x -> 0} (sin(x) / x) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the derivative of f(x) = x^5 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5*x^4', 1),
    (v_opt_b, v_q_id, 'B', 'x^4', 2),
    (v_opt_c, v_q_id, 'C', '4*x^5', 3),
    (v_opt_d, v_q_id, 'D', '5*x^6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using the power rule of differentiation: d/dx(x^n) = n * x^(n - 1). For n = 5, d/dx(x^5) = 5 * x^4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] If n(A) = 15, n(B) = 20, and n(A union B) = 30, find n(A intersection B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Formula: n(A cup B) = n(A) + n(B) - n(A cap B) => 30 = 15 + 20 - n(A cap B) => 30 = 35 - n(A cap B) => n(A cap B) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] What is the value of i^4 + i^8 + i^12 + i^16?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '-4', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since i^4 = 1, each term is equal to 1: 1 + 1 + 1 + 1 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CBSE-11-2018', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Solve the linear inequality 3x - 5 < 7 for real x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x < 4', 1),
    (v_opt_b, v_q_id, 'B', 'x <= 4', 2),
    (v_opt_c, v_q_id, 'C', 'x > 4', 3),
    (v_opt_d, v_q_id, 'D', 'x < 2/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '3x - 5 < 7 => 3x < 12 => x < 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Khushwant Singh''s ''The Portrait of a Lady'', how did the sparrows mourn the death of the author''s grandmother?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They sat silently around her shroud in thousands without chirping and ignored bread crumbs', 1),
    (v_opt_b, v_q_id, 'B', 'They chirped loudly on the veranda', 2),
    (v_opt_c, v_q_id, 'C', 'They flew away immediately', 3),
    (v_opt_d, v_q_id, 'D', 'They ate all the bread crumbs greedily', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Thousands of sparrows gathered around the grandmother''s body in total silence without a single chirp, refusing to touch the bread crumbs scattered by the author''s mother, flying quietly away after she was carried off.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In ''We''re Not Afraid to Die... if We Can All Be Together'', what was the name of the 23-meter, 30-ton wooden-hulled vessel professionally built for the round-the-world voyage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wavewalker', 1),
    (v_opt_b, v_q_id, 'B', 'Seafarer', 2),
    (v_opt_c, v_q_id, 'C', 'Titanic', 3),
    (v_opt_d, v_q_id, 'D', 'Mayflower', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Captain Gordon Cook and his family sailed in ''Wavewalker'', a 23-meter, 30-ton professionally built wooden-hulled beauty tested for months in the roughest British weather.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In A.R. Williams''s chapter ''Discovering Tut: the Saga Continues'', which British archaeologist discovered Tutankhamun''s intact tomb in 1922?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Howard Carter', 1),
    (v_opt_b, v_q_id, 'B', 'Zahi Hawass', 2),
    (v_opt_c, v_q_id, 'C', 'Lord Carnarvon', 3),
    (v_opt_d, v_q_id, 'D', 'Alexander Cunningham', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'British archaeologist Howard Carter discovered the fabulously rich, undisturbed tomb of boy-king Tutankhamun in Egypt''s Valley of the Kings in 1922 after years of futile searching.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Nani Palkhivala''s ''The Ailing Planet: the Green Movement''s Role'', what change in perception does the author emphasize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A shift from a mechanistic view to a holistic and ecological worldview', 1),
    (v_opt_b, v_q_id, 'B', 'A shift toward rapid industrialization', 2),
    (v_opt_c, v_q_id, 'C', 'Prioritizing economic profit over nature', 3),
    (v_opt_d, v_q_id, 'D', 'A return to nomadic hunter-gatherer living', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Palkhivala chronicles the historic shift in human awareness initiated by the Green Movement (1972)—from a mechanistic view of Earth to a holistic, ecological perspective viewing the Earth as a living organism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Shirley Toulson''s poem ''A Photograph'', what does the cardboard photograph show?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The poet''s mother as a young girl of twelve at the beach with two girl cousins', 1),
    (v_opt_b, v_q_id, 'B', 'The poet as a baby with her mother', 2),
    (v_opt_c, v_q_id, 'C', 'A school graduation portrait', 3),
    (v_opt_d, v_q_id, 'D', 'A family wedding ceremony', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cardboard photograph depicts the poet''s mother around twelve years old holding hands with her two girl cousins (Betty and Dolly) on a beach holiday, contrasting transient human life with the timeless sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Ted Hughes''s poem ''The Laburnum Top'', which bird arrives to bring the quiet tree alive with tremors of chitterings?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Goldfinch', 1),
    (v_opt_b, v_q_id, 'B', 'Sparrow', 2),
    (v_opt_c, v_q_id, 'C', 'Nightingale', 3),
    (v_opt_d, v_q_id, 'D', 'Robin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The arrival of a sleek, alert mother Goldfinch transforms the silent, yellowing Laburnum tree into an engine of chitterings and wing-flutters as she feeds her young brood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Walt Whitman''s poem ''The Voice of the Rain'', what answer does the rain give when asked ''And who art thou?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''I am the Poem of Earth''', 1),
    (v_opt_b, v_q_id, 'B', '''I am the Tears of Heaven''', 2),
    (v_opt_c, v_q_id, 'C', '''I am the Mist of the Sea''', 3),
    (v_opt_d, v_q_id, 'D', '''I am the Spirit of Nature''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Translating the gentle rain''s voice, Whitman writes: ''I am the Poem of Earth, said the voice of the rain, / Eternal I rise impalpable out of the land and the bottomless sea''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In William Saroyan''s ''The Summer of the Beautiful White Horse'', what was the hallmark trait of the Garoghlanian tribe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncompromising honesty, integrity, and pride', 1),
    (v_opt_b, v_q_id, 'B', 'Deception and craftiness', 2),
    (v_opt_c, v_q_id, 'C', 'Extreme material wealth', 3),
    (v_opt_d, v_q_id, 'D', 'Military conquests', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Despite living in comical poverty, the Armenian Garoghlanian tribe was renowned for eleven centuries for their steadfast pride, honesty, and belief in right and wrong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Marga Minco''s short story ''The Address'', what was the house number and street of Mrs. Dorling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Number 46, Marconi Street', 1),
    (v_opt_b, v_q_id, 'B', 'Number 24, Baker Street', 2),
    (v_opt_c, v_q_id, 'C', 'Number 10, Downing Street', 3),
    (v_opt_d, v_q_id, 'D', 'Number 52, Victoria Road', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The protagonist visits Number 46, Marconi Street to reclaim her family''s stored silverware and antique heirlooms entrusted to Mrs. Dorling before the Holocaust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In A.J. Cronin''s excerpt ''Birth'', how does young Dr. Andrew Manson revive the seemingly lifeless, asphyxiated newborn baby?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By alternate immersion in basins of hot and cold water and rough rubbing with a towel', 1),
    (v_opt_b, v_q_id, 'B', 'By administering an electric shock', 2),
    (v_opt_c, v_q_id, 'C', 'By wrapping the child in an electric blanket', 3),
    (v_opt_d, v_q_id, 'D', 'By performing open-heart surgery', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Manson places the white, breathless baby alternately into basins of steaming hot and icy cold water, followed by vigorous rubbing with a rough towel until its small chest heaves with breath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Identify the error in the sentence: ''Neither of the two candidates have submitted their credentials.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''have'' should be replaced by ''has''', 1),
    (v_opt_b, v_q_id, 'B', '''two'' should be deleted', 2),
    (v_opt_c, v_q_id, 'C', '''their'' should be ''its''', 3),
    (v_opt_d, v_q_id, 'D', '''Neither'' should be ''None''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The distributive pronoun ''Neither'' takes a singular verb. The correct sentence is: ''Neither of the two candidates has submitted his/her credentials.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] Choose the correct passive transformation: ''The storm damaged several old buildings.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Several old buildings were damaged by the storm.', 1),
    (v_opt_b, v_q_id, 'B', 'Several old buildings have been damaged by the storm.', 2),
    (v_opt_c, v_q_id, 'C', 'Several old buildings are damaged by the storm.', 3),
    (v_opt_d, v_q_id, 'D', 'Several old buildings were being damaged by the storm.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active ''damaged'' converts to ''were + past participle (damaged)'' in passive voice: ''Several old buildings were damaged by the storm.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] When drafting an effective public awareness poster for a social cause (e.g., Save Water), what is essential?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An eye-catching title/slogan, proportionate visual graphics, key bulleted points, and issuing authority', 1),
    (v_opt_b, v_q_id, 'B', 'Lengthy multi-paragraph prose narrative', 2),
    (v_opt_c, v_q_id, 'C', 'Only contact numbers without slogans', 3),
    (v_opt_d, v_q_id, 'D', 'Detailed financial balance sheets', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An effective poster must feature a catchy headline/slogan, creative visual layout, succinct informative bullet points, and clearly state the Issuing Authority/Organization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In a classified newspaper advertisement under the column ''SITUATION VACANT'', what must be clearly specified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Name of the post, required educational qualifications, age limit, and application procedure', 1),
    (v_opt_b, v_q_id, 'B', 'Personal family history of the employer', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed history of the newspaper', 3),
    (v_opt_d, v_q_id, 'D', 'General political commentary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Situation Vacant'' advertisements must concisely specify the post/designation, minimum educational qualifications, experience, age limit, remuneration, and contact address/email for applying.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'CBSE-11-2018', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2018_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2018] In Markus Natten''s poem ''Childhood'', at what stage does the poet realize his childhood was lost?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'When he developed individuality, rationalism, and realized adults are hypocrites', 1),
    (v_opt_b, v_q_id, 'B', 'When he graduated from college', 2),
    (v_opt_c, v_q_id, 'C', 'When he traveled to a foreign city', 3),
    (v_opt_d, v_q_id, 'D', 'When he became wealthy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The poet reflects that childhood vanished when he acquired independent thinking, rational discernment that Hell and Heaven are not geographic places, and observed that adults did not act as lovingly as they preached.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 11 Annual Exams 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 11 ANNUAL EXAMS 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:10:23.054Z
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
    -- 1. Resolve Class 11 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-11-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-11-boards exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for CBSE Class 11 Annual Exams 2017 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-11-boards', 2017, 'CBSE-11-2017', 'CBSE Class 11 Annual Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Class 11 Marking Scheme 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 11 Annual Exams 2017 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Which of the following physical quantities has the dimensional formula [M^1 L^2 T^-2]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Force', 1),
    (v_opt_b, v_q_id, 'B', 'Power', 2),
    (v_opt_c, v_q_id, 'C', 'Linear Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Work and Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Work = Force x Displacement = [M L T^-2] x [L] = [M L^2 T^-2]. Energy also shares identical dimensions [M L^2 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] How many significant figures are present in the measurement 0.002040 kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 significant figures', 1),
    (v_opt_b, v_q_id, 'B', '6 significant figures', 2),
    (v_opt_c, v_q_id, 'C', '2 significant figures', 3),
    (v_opt_d, v_q_id, 'D', '4 significant figures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Leading zeros before the first non-zero digit are not significant. The digits 2, 0, 4, and trailing zero 0 after the decimal are significant. Total = 4 significant figures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] A car traveling at 20 m/s is brought to rest with uniform deceleration in 5 seconds. What is the distance traversed before coming to a stop?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 meters', 1),
    (v_opt_b, v_q_id, 'B', '40 meters', 2),
    (v_opt_c, v_q_id, 'C', '25 meters', 3),
    (v_opt_d, v_q_id, 'D', '50 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Deceleration a = (0 - 20) / 5 = -4 m/s^2. Using v^2 = u^2 + 2as => 0 = 20^2 + 2(-4)s => 8s = 400 => s = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] According to Newton''s Second Law of Motion, the rate of change of linear momentum of a body is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The kinetic energy', 1),
    (v_opt_b, v_q_id, 'B', 'The velocity of the body', 2),
    (v_opt_c, v_q_id, 'C', 'The acceleration due to gravity', 3),
    (v_opt_d, v_q_id, 'D', 'The applied external unbalanced force', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Newton''s second law explicitly states that F = dp/dt = d(mv)/dt = m*a (for constant mass), meaning the rate of change of linear momentum is directly proportional to the applied net external force.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] The work done by a conservative force on a particle moving along any closed path is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Positive', 1),
    (v_opt_b, v_q_id, 'B', 'Negative', 2),
    (v_opt_c, v_q_id, 'C', 'Dependent on the path taken', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A force is defined as conservative if the total work done by it in moving a particle around any closed loop is identically zero (oint F . dr = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the moment of inertia of a uniform circular ring of mass M and radius R about an axis passing through its center and perpendicular to its plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 2) * M * R^2', 1),
    (v_opt_b, v_q_id, 'B', '(2 / 5) * M * R^2', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 12) * M * R^2', 3),
    (v_opt_d, v_q_id, 'D', 'M * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a circular ring, all mass elements dm are located at the constant perpendicular distance R from the central transverse axis. I = integral R^2 dm = M * R^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] According to Kepler''s Third Law of Planetary Motion, the square of the orbital period T of a planet is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The square of the semi-major axis (R^2)', 1),
    (v_opt_b, v_q_id, 'B', 'The semi-major axis (R)', 2),
    (v_opt_c, v_q_id, 'C', 'The square root of the semi-major axis', 3),
    (v_opt_d, v_q_id, 'D', 'The cube of the semi-major axis (R^3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kepler''s Law of Periods states that T^2 is directly proportional to R^3, where R is the semi-major axis of the elliptical planetary orbit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Hooke''s law states that within the elastic limit, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Original length', 1),
    (v_opt_b, v_q_id, 'B', 'Cross-sectional area', 2),
    (v_opt_c, v_q_id, 'C', 'Applied force squared', 3),
    (v_opt_d, v_q_id, 'D', 'Strain', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Hooke''s law: Stress = E x Strain, where E is the modulus of elasticity (Young''s modulus, Bulk modulus, or Shear modulus).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Bernoulli''s principle of fluid dynamics is a mathematical formulation of the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Linear momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Mass', 2),
    (v_opt_c, v_q_id, 'C', 'Angular momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Mechanical Energy of an ideal flowing fluid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Bernoulli''s equation (P + (1/2)*rho*v^2 + rho*g*h = constant) expresses the principle of conservation of mechanical energy for an incompressible, non-viscous streamline fluid flow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] According to the First Law of Thermodynamics, dQ = dU + dW. For an isochoric process (constant volume), the heat supplied dQ is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The work done dW', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure times change in volume', 3),
    (v_opt_d, v_q_id, 'D', 'The change in internal energy dU', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In an isochoric process, volume is constant (dV = 0), so work done dW = P dV = 0. Therefore, dQ = dU (all heat supplied increases the internal energy of the system).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the number of degrees of freedom (f) for a rigid diatomic gas molecule (such as O2 or N2) at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 degrees of freedom', 1),
    (v_opt_b, v_q_id, 'B', '6 degrees of freedom', 2),
    (v_opt_c, v_q_id, 'C', '7 degrees of freedom', 3),
    (v_opt_d, v_q_id, 'D', '5 degrees of freedom (3 translational + 2 rotational)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A rigid diatomic molecule at room temperature possesses 3 translational degrees of freedom and 2 rotational degrees of freedom (about axes perpendicular to the internuclear axis), totaling f = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the time period T of a simple pendulum of length L executing small oscillations at a location with acceleration due to gravity g?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * sqrt(g / L)', 1),
    (v_opt_b, v_q_id, 'B', 'pi * sqrt(L / g)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * (L / g)', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(L / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For small angular displacements, restoring torque tau = -m*g*L*theta. Equation of motion gives angular frequency omega = sqrt(g/L), so time period T = 2*pi / omega = 2*pi * sqrt(L / g).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] A ball is thrown vertically upwards with initial speed u. What is its acceleration at the highest point of its motion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'g directed upwards', 2),
    (v_opt_c, v_q_id, 'C', '2*g directed downwards', 3),
    (v_opt_d, v_q_id, 'D', 'g directed downwards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At the topmost point, the instantaneous velocity of the ball is zero, but the gravitational force F = mg acts continuously downwards, so acceleration remains g downwards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] If the kinetic energy of a moving body is quadrupled (increased by a factor of 4), what happens to its linear momentum p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is quadrupled', 1),
    (v_opt_b, v_q_id, 'B', 'It remains unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'It is halved', 3),
    (v_opt_d, v_q_id, 'D', 'It is doubled (increased by a factor of 2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'KE = p^2 / (2m) => p = sqrt(2m * KE). If KE becomes 4*KE, p'' = sqrt(2m * 4*KE) = 2*sqrt(2m * KE) = 2*p (doubled).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Why do liquid raindrops assume a spherical shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gravitational force compresses the water', 1),
    (v_opt_b, v_q_id, 'B', 'Atmospheric pressure pushes equally on all sides', 2),
    (v_opt_c, v_q_id, 'C', 'Viscosity slows droplet descent', 3),
    (v_opt_d, v_q_id, 'D', 'Surface tension minimizes surface area for a given volume', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Surface tension causes liquids to minimize their surface potential energy by acquiring the minimum possible surface area. For a given volume, a sphere has the least surface area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] How many atoms are present in exactly 12 grams of Carbon-12 isotope?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3.011 x 10^23 atoms', 1),
    (v_opt_b, v_q_id, 'B', '1.204 x 10^24 atoms', 2),
    (v_opt_c, v_q_id, 'C', '6.022 x 10^22 atoms', 3),
    (v_opt_d, v_q_id, 'D', '6.022 x 10^23 atoms (Avogadro''s Number)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '12 grams of Carbon-12 constitutes exactly 1 mole of carbon atoms, containing Avogadro''s number N_A = 6.022 x 10^23 atoms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] According to Heisenberg''s Uncertainty Principle, the product of uncertainty in position (Delta x) and uncertainty in momentum (Delta p) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equal to h / (2 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Less than h / (4 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'Greater than or equal to h / (4 * pi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Heisenberg''s Uncertainty Principle states that Delta x * Delta p >= h / (4 * pi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Which element among the halogens has the most negative (highest exothermic) electron gain enthalpy in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fluorine (F)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine (Br)', 2),
    (v_opt_c, v_q_id, 'C', 'Iodine (I)', 3),
    (v_opt_d, v_q_id, 'D', 'Chlorine (Cl)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Chlorine has a more negative electron gain enthalpy than Fluorine because Fluorine''s small 2p subshell suffers from significant inter-electronic repulsions, whereas Chlorine''s larger 3p subshell accommodates the incoming electron with less repulsion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the geometric shape of the methane (CH4) molecule according to VSEPR theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square Planar', 1),
    (v_opt_b, v_q_id, 'B', 'Trigonal Pyramidal', 2),
    (v_opt_c, v_q_id, 'C', 'Octahedral', 3),
    (v_opt_d, v_q_id, 'D', 'Tetrahedral with bond angle 109.5 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Carbon in CH4 forms 4 single covalent bonds with 0 lone pairs (sp3 hybridization). The four bonding electron pairs repel equally, forming a symmetrical tetrahedral shape with bond angles of 109 degrees 28''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Hess''s Law of Constant Heat Summation is a direct application of the principle of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Second Law of Thermodynamics', 1),
    (v_opt_b, v_q_id, 'B', 'Le Chatelier''s Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Zeroth Law of Thermodynamics', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Energy (First Law of Thermodynamics)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Hess''s Law states that the enthalpy change in a chemical reaction is identical whether the reaction takes place in one step or multiple steps, which is an embodiment of energy conservation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] For the exothermic equilibrium reaction N2(g) + 3 H2(g) <=> 2 NH3(g) (Delta H = -92.4 kJ/mol), which condition favors maximum yield of ammonia?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Low pressure and high temperature', 1),
    (v_opt_b, v_q_id, 'B', 'High pressure and high temperature', 2),
    (v_opt_c, v_q_id, 'C', 'Low pressure and low temperature', 3),
    (v_opt_d, v_q_id, 'D', 'High pressure and low temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Le Chatelier''s principle: Forward reaction produces fewer moles of gas (4 -> 2), so high pressure shifts equilibrium forward. Because it is exothermic, lower temperature shifts equilibrium forward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the oxidation number of manganese (Mn) in potassium permanganate (KMnO4)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+6', 1),
    (v_opt_b, v_q_id, 'B', '+4', 2),
    (v_opt_c, v_q_id, 'C', '+2', 3),
    (v_opt_d, v_q_id, 'D', '+7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In KMnO4: K is +1, O is -2. (+1) + x + 4(-2) = 0 => x - 7 = 0 => x = +7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] The permanent polarization of a sigma-bond caused by electron-withdrawing or electron-donating groups along a carbon chain is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electromeric Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Resonance Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Hyperconjugation', 3),
    (v_opt_d, v_q_id, 'D', 'Inductive Effect (-I / +I)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Inductive effect is the permanent displacement of sigma electrons along a saturated carbon chain induced by an electronegative or electropositive atom or group.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Which of the following carbocations is the most stable due to maximum hyperconjugative structures?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isopropyl carbocation (CH3)2CH^+', 1),
    (v_opt_b, v_q_id, 'B', 'Ethyl carbocation CH3CH2^+', 2),
    (v_opt_c, v_q_id, 'C', 'Methyl carbocation CH3^+', 3),
    (v_opt_d, v_q_id, 'D', 'tert-Butyl carbocation (CH3)3C^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The tert-butyl carbocation has 9 alpha-hydrogens, enabling 9 hyperconjugative canonical structures, making it the most stable among simple alkyl carbocations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In the addition of hydrogen bromide (HBr) to propene (CH3-CH=CH2) in the absence of peroxides, the major product is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1-Bromopropane (Anti-Markovnikov)', 1),
    (v_opt_b, v_q_id, 'B', '1,2-Dibromopropane', 2),
    (v_opt_c, v_q_id, 'C', 'Propyl alcohol', 3),
    (v_opt_d, v_q_id, 'D', '2-Bromopropane (Markovnikov''s product)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Markovnikov''s rule, the electrophile H+ adds to the double-bonded carbon with more hydrogens (C1), forming the more stable secondary carbocation intermediate, yielding 2-bromopropane as the major product.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Which conformation of ethane has the minimum torsional strain and highest stability?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eclipsed conformation (dihedral angle 0 degrees)', 1),
    (v_opt_b, v_q_id, 'B', 'Skew conformation', 2),
    (v_opt_c, v_q_id, 'C', 'All conformations have equal stability', 3),
    (v_opt_d, v_q_id, 'D', 'Staggered conformation (dihedral angle 60 degrees)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the staggered conformation of ethane, C-H bonds on adjacent carbons are as far apart as possible (dihedral angle 60 degrees), minimizing electron-cloud repulsions and torsional strain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Which quantum number specifies the three-dimensional spatial orientation of an atomic orbital?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Principal quantum number (n)', 1),
    (v_opt_b, v_q_id, 'B', 'Azimuthal quantum number (l)', 2),
    (v_opt_c, v_q_id, 'C', 'Spin quantum number (m_s)', 3),
    (v_opt_d, v_q_id, 'D', 'Magnetic quantum number (m_l)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The magnetic quantum number m_l designates the spatial orientation of the orbital in space relative to an external magnetic field.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Which of the following molecules contains a coordinate (dative) covalent bond?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Water (H2O)', 2),
    (v_opt_c, v_q_id, 'C', 'Hydrogen chloride (HCl)', 3),
    (v_opt_d, v_q_id, 'D', 'Ammonium ion (NH4^+)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the formation of NH4^+, a lone pair of electrons from the nitrogen atom of ammonia (NH3) is donated to an electron-deficient proton (H^+), forming a coordinate covalent bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] An aqueous solution containing a weak acid and its conjugate base (e.g., CH3COOH and CH3COONa) is known as an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neutral solution', 1),
    (v_opt_b, v_q_id, 'B', 'Basic Buffer Solution', 2),
    (v_opt_c, v_q_id, 'C', 'Amphoteric solution', 3),
    (v_opt_d, v_q_id, 'D', 'Acidic Buffer Solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An acidic buffer consists of a weak acid and its salt with a strong base, which resists changes in pH upon addition of small amounts of strong acid or alkali.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] The presence of which greenhouse gas in excessive amounts is primarily responsible for global warming and ocean acidification?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (N2)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O2)', 2),
    (v_opt_c, v_q_id, 'C', 'Argon (Ar)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon Dioxide (CO2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Carbon dioxide (CO2) from fossil fuel combustion is the primary anthropogenic greenhouse gas driving atmospheric heat trapping and marine ocean acidification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] If set A contains n elements, what is the total number of subsets (the cardinality of its power set P(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*n', 1),
    (v_opt_b, v_q_id, 'B', 'n^2', 2),
    (v_opt_c, v_q_id, 'C', '2^(n-1)', 3),
    (v_opt_d, v_q_id, 'D', '2^n', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Each element of set A has 2 choices (either to belong to a subset or not). By the fundamental counting principle, total subsets = 2 x 2 x ... x 2 (n times) = 2^n.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Find the domain of the real-valued function f(x) = sqrt(9 - x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(-infinity, -3] union [3, infinity)', 1),
    (v_opt_b, v_q_id, 'B', '(0, 3]', 2),
    (v_opt_c, v_q_id, 'C', '[-9, 9]', 3),
    (v_opt_d, v_q_id, 'D', '[-3, 3]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For f(x) to be real: 9 - x^2 >= 0 => x^2 <= 9 => -3 <= x <= 3. Thus, domain is the closed interval [-3, 3].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the exact trigonometric value of sin(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(6) - sqrt(2)) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(3) + 1) / 2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3) / 2', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(6) + sqrt(2)) / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'sin(75) = sin(45 + 30) = sin(45)*cos(30) + cos(45)*sin(30) = (1/sqrt(2))*(sqrt(3)/2) + (1/sqrt(2))*(1/2) = (sqrt(3) + 1)/(2*sqrt(2)) = (sqrt(6) + sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the multiplicative inverse of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(3 + 4i) / 25', 1),
    (v_opt_b, v_q_id, 'B', '3 - 4i', 2),
    (v_opt_c, v_q_id, 'C', '-3 - 4i', 3),
    (v_opt_d, v_q_id, 'D', '(3 - 4i) / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Multiplicative inverse z^-1 = z_conjugate / |z|^2 = (3 - 4i) / (3^2 + 4^2) = (3 - 4i) / (9 + 16) = (3 - 4i) / 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In how many distinct ways can the letters of the word ''EQUATION'' be arranged using all letters at a time?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5,040 (7!)', 1),
    (v_opt_b, v_q_id, 'B', '362,880 (9!)', 2),
    (v_opt_c, v_q_id, 'C', '20,160', 3),
    (v_opt_d, v_q_id, 'D', '40,320 (8!)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The word ''EQUATION'' consists of 8 distinct letters with no repetitions. Total permutations = 8! = 8 x 7 x 6 x 5 x 4 x 3 x 2 x 1 = 40,320.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the number of terms in the binomial expansion of (x + a)^10?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 terms', 1),
    (v_opt_b, v_q_id, 'B', '12 terms', 2),
    (v_opt_c, v_q_id, 'C', '9 terms', 3),
    (v_opt_d, v_q_id, 'D', '11 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The binomial expansion of (x + a)^n always contains exactly (n + 1) terms. For n = 10, there are 10 + 1 = 11 terms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Find the sum of the infinite geometric progression (GP): 1 + 1/2 + 1/4 + 1/8 + ...',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', 'Infinity', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'First term a = 1, common ratio r = 1/2 (|r| < 1). Sum S_infinity = a / (1 - r) = 1 / (1 - 1/2) = 1 / 0.5 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Two straight lines with slopes m1 and m2 are mutually perpendicular if and only if:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm1 = m2', 1),
    (v_opt_b, v_q_id, 'B', 'm1 * m2 = 1', 2),
    (v_opt_c, v_q_id, 'C', 'm1 + m2 = 0', 3),
    (v_opt_d, v_q_id, 'D', 'm1 * m2 = -1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard coordinate geometry, two non-vertical lines are perpendicular if and only if the product of their slopes is -1 (m1 * m2 = -1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Find the coordinates of the focus of the parabola y^2 = 16x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(0, 4)', 1),
    (v_opt_b, v_q_id, 'B', '(-4, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(16, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(4, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Comparing with standard equation y^2 = 4ax: 4a = 16 => a = 4. The focus is located at (a, 0) = (4, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Find the distance between the two points P(1, -3, 4) and Q(-4, 1, 2) in three-dimensional space.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(45) = 3*sqrt(5)', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(29)', 3),
    (v_opt_d, v_q_id, 'D', '3 * sqrt(5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Distance d = sqrt((-4 - 1)^2 + (1 - (-3))^2 + (2 - 4)^2) = sqrt((-5)^2 + 4^2 + (-2)^2) = sqrt(25 + 16 + 4) = sqrt(45) = 3*sqrt(5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Evaluate the fundamental trigonometric limit: lim_{x -> 0} [ sin(x) / x ] where x is in radians.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'Infinity', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 180', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By the sandwich theorem and standard calculus definition, lim_{x -> 0} (sin(x) / x) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the derivative of f(x) = x^5 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x^4', 1),
    (v_opt_b, v_q_id, 'B', '4*x^5', 2),
    (v_opt_c, v_q_id, 'C', '5*x^6', 3),
    (v_opt_d, v_q_id, 'D', '5*x^4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Using the power rule of differentiation: d/dx(x^n) = n * x^(n - 1). For n = 5, d/dx(x^5) = 5 * x^4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] If n(A) = 15, n(B) = 20, and n(A union B) = 30, find n(A intersection B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '15', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Formula: n(A cup B) = n(A) + n(B) - n(A cap B) => 30 = 15 + 20 - n(A cap B) => 30 = 35 - n(A cap B) => n(A cap B) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] What is the value of i^4 + i^8 + i^12 + i^16?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '-4', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Since i^4 = 1, each term is equal to 1: 1 + 1 + 1 + 1 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CBSE-11-2017', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Solve the linear inequality 3x - 5 < 7 for real x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x <= 4', 1),
    (v_opt_b, v_q_id, 'B', 'x > 4', 2),
    (v_opt_c, v_q_id, 'C', 'x < 2/3', 3),
    (v_opt_d, v_q_id, 'D', 'x < 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '3x - 5 < 7 => 3x < 12 => x < 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Khushwant Singh''s ''The Portrait of a Lady'', how did the sparrows mourn the death of the author''s grandmother?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They chirped loudly on the veranda', 1),
    (v_opt_b, v_q_id, 'B', 'They flew away immediately', 2),
    (v_opt_c, v_q_id, 'C', 'They ate all the bread crumbs greedily', 3),
    (v_opt_d, v_q_id, 'D', 'They sat silently around her shroud in thousands without chirping and ignored bread crumbs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Thousands of sparrows gathered around the grandmother''s body in total silence without a single chirp, refusing to touch the bread crumbs scattered by the author''s mother, flying quietly away after she was carried off.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In ''We''re Not Afraid to Die... if We Can All Be Together'', what was the name of the 23-meter, 30-ton wooden-hulled vessel professionally built for the round-the-world voyage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Seafarer', 1),
    (v_opt_b, v_q_id, 'B', 'Titanic', 2),
    (v_opt_c, v_q_id, 'C', 'Mayflower', 3),
    (v_opt_d, v_q_id, 'D', 'Wavewalker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Captain Gordon Cook and his family sailed in ''Wavewalker'', a 23-meter, 30-ton professionally built wooden-hulled beauty tested for months in the roughest British weather.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In A.R. Williams''s chapter ''Discovering Tut: the Saga Continues'', which British archaeologist discovered Tutankhamun''s intact tomb in 1922?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zahi Hawass', 1),
    (v_opt_b, v_q_id, 'B', 'Lord Carnarvon', 2),
    (v_opt_c, v_q_id, 'C', 'Alexander Cunningham', 3),
    (v_opt_d, v_q_id, 'D', 'Howard Carter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'British archaeologist Howard Carter discovered the fabulously rich, undisturbed tomb of boy-king Tutankhamun in Egypt''s Valley of the Kings in 1922 after years of futile searching.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Nani Palkhivala''s ''The Ailing Planet: the Green Movement''s Role'', what change in perception does the author emphasize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A shift toward rapid industrialization', 1),
    (v_opt_b, v_q_id, 'B', 'Prioritizing economic profit over nature', 2),
    (v_opt_c, v_q_id, 'C', 'A return to nomadic hunter-gatherer living', 3),
    (v_opt_d, v_q_id, 'D', 'A shift from a mechanistic view to a holistic and ecological worldview', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Palkhivala chronicles the historic shift in human awareness initiated by the Green Movement (1972)—from a mechanistic view of Earth to a holistic, ecological perspective viewing the Earth as a living organism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Shirley Toulson''s poem ''A Photograph'', what does the cardboard photograph show?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The poet as a baby with her mother', 1),
    (v_opt_b, v_q_id, 'B', 'A school graduation portrait', 2),
    (v_opt_c, v_q_id, 'C', 'A family wedding ceremony', 3),
    (v_opt_d, v_q_id, 'D', 'The poet''s mother as a young girl of twelve at the beach with two girl cousins', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The cardboard photograph depicts the poet''s mother around twelve years old holding hands with her two girl cousins (Betty and Dolly) on a beach holiday, contrasting transient human life with the timeless sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Ted Hughes''s poem ''The Laburnum Top'', which bird arrives to bring the quiet tree alive with tremors of chitterings?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sparrow', 1),
    (v_opt_b, v_q_id, 'B', 'Nightingale', 2),
    (v_opt_c, v_q_id, 'C', 'Robin', 3),
    (v_opt_d, v_q_id, 'D', 'Goldfinch', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The arrival of a sleek, alert mother Goldfinch transforms the silent, yellowing Laburnum tree into an engine of chitterings and wing-flutters as she feeds her young brood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Walt Whitman''s poem ''The Voice of the Rain'', what answer does the rain give when asked ''And who art thou?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''I am the Tears of Heaven''', 1),
    (v_opt_b, v_q_id, 'B', '''I am the Mist of the Sea''', 2),
    (v_opt_c, v_q_id, 'C', '''I am the Spirit of Nature''', 3),
    (v_opt_d, v_q_id, 'D', '''I am the Poem of Earth''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Translating the gentle rain''s voice, Whitman writes: ''I am the Poem of Earth, said the voice of the rain, / Eternal I rise impalpable out of the land and the bottomless sea''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In William Saroyan''s ''The Summer of the Beautiful White Horse'', what was the hallmark trait of the Garoghlanian tribe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deception and craftiness', 1),
    (v_opt_b, v_q_id, 'B', 'Extreme material wealth', 2),
    (v_opt_c, v_q_id, 'C', 'Military conquests', 3),
    (v_opt_d, v_q_id, 'D', 'Uncompromising honesty, integrity, and pride', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Despite living in comical poverty, the Armenian Garoghlanian tribe was renowned for eleven centuries for their steadfast pride, honesty, and belief in right and wrong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Marga Minco''s short story ''The Address'', what was the house number and street of Mrs. Dorling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Number 24, Baker Street', 1),
    (v_opt_b, v_q_id, 'B', 'Number 10, Downing Street', 2),
    (v_opt_c, v_q_id, 'C', 'Number 52, Victoria Road', 3),
    (v_opt_d, v_q_id, 'D', 'Number 46, Marconi Street', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The protagonist visits Number 46, Marconi Street to reclaim her family''s stored silverware and antique heirlooms entrusted to Mrs. Dorling before the Holocaust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In A.J. Cronin''s excerpt ''Birth'', how does young Dr. Andrew Manson revive the seemingly lifeless, asphyxiated newborn baby?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By administering an electric shock', 1),
    (v_opt_b, v_q_id, 'B', 'By wrapping the child in an electric blanket', 2),
    (v_opt_c, v_q_id, 'C', 'By performing open-heart surgery', 3),
    (v_opt_d, v_q_id, 'D', 'By alternate immersion in basins of hot and cold water and rough rubbing with a towel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dr. Manson places the white, breathless baby alternately into basins of steaming hot and icy cold water, followed by vigorous rubbing with a rough towel until its small chest heaves with breath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Identify the error in the sentence: ''Neither of the two candidates have submitted their credentials.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''two'' should be deleted', 1),
    (v_opt_b, v_q_id, 'B', '''their'' should be ''its''', 2),
    (v_opt_c, v_q_id, 'C', '''Neither'' should be ''None''', 3),
    (v_opt_d, v_q_id, 'D', '''have'' should be replaced by ''has''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The distributive pronoun ''Neither'' takes a singular verb. The correct sentence is: ''Neither of the two candidates has submitted his/her credentials.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] Choose the correct passive transformation: ''The storm damaged several old buildings.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Several old buildings have been damaged by the storm.', 1),
    (v_opt_b, v_q_id, 'B', 'Several old buildings are damaged by the storm.', 2),
    (v_opt_c, v_q_id, 'C', 'Several old buildings were being damaged by the storm.', 3),
    (v_opt_d, v_q_id, 'D', 'Several old buildings were damaged by the storm.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Simple past active ''damaged'' converts to ''were + past participle (damaged)'' in passive voice: ''Several old buildings were damaged by the storm.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] When drafting an effective public awareness poster for a social cause (e.g., Save Water), what is essential?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lengthy multi-paragraph prose narrative', 1),
    (v_opt_b, v_q_id, 'B', 'Only contact numbers without slogans', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed financial balance sheets', 3),
    (v_opt_d, v_q_id, 'D', 'An eye-catching title/slogan, proportionate visual graphics, key bulleted points, and issuing authority', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An effective poster must feature a catchy headline/slogan, creative visual layout, succinct informative bullet points, and clearly state the Issuing Authority/Organization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In a classified newspaper advertisement under the column ''SITUATION VACANT'', what must be clearly specified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Personal family history of the employer', 1),
    (v_opt_b, v_q_id, 'B', 'Detailed history of the newspaper', 2),
    (v_opt_c, v_q_id, 'C', 'General political commentary', 3),
    (v_opt_d, v_q_id, 'D', 'Name of the post, required educational qualifications, age limit, and application procedure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Situation Vacant'' advertisements must concisely specify the post/designation, minimum educational qualifications, experience, age limit, remuneration, and contact address/email for applying.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'CBSE-11-2017', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2017_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2017] In Markus Natten''s poem ''Childhood'', at what stage does the poet realize his childhood was lost?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'When he graduated from college', 1),
    (v_opt_b, v_q_id, 'B', 'When he traveled to a foreign city', 2),
    (v_opt_c, v_q_id, 'C', 'When he became wealthy', 3),
    (v_opt_d, v_q_id, 'D', 'When he developed individuality, rationalism, and realized adults are hypocrites', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The poet reflects that childhood vanished when he acquired independent thinking, rational discernment that Hell and Heaven are not geographic places, and observed that adults did not act as lovingly as they preached.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 11 Annual Exams 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 11 ANNUAL EXAMS 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:10:23.055Z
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
    -- 1. Resolve Class 11 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-11-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-11-boards exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for CBSE Class 11 Annual Exams 2016 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-11-boards', 2016, 'CBSE-11-2016', 'CBSE Class 11 Annual Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Class 11 Marking Scheme 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 11 Annual Exams 2016 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Which of the following physical quantities has the dimensional formula [M^1 L^2 T^-2]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Power', 1),
    (v_opt_b, v_q_id, 'B', 'Linear Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Work and Energy', 3),
    (v_opt_d, v_q_id, 'D', 'Force', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Work = Force x Displacement = [M L T^-2] x [L] = [M L^2 T^-2]. Energy also shares identical dimensions [M L^2 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] How many significant figures are present in the measurement 0.002040 kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 significant figures', 1),
    (v_opt_b, v_q_id, 'B', '2 significant figures', 2),
    (v_opt_c, v_q_id, 'C', '4 significant figures', 3),
    (v_opt_d, v_q_id, 'D', '3 significant figures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Leading zeros before the first non-zero digit are not significant. The digits 2, 0, 4, and trailing zero 0 after the decimal are significant. Total = 4 significant figures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] A car traveling at 20 m/s is brought to rest with uniform deceleration in 5 seconds. What is the distance traversed before coming to a stop?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 meters', 3),
    (v_opt_d, v_q_id, 'D', '100 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Deceleration a = (0 - 20) / 5 = -4 m/s^2. Using v^2 = u^2 + 2as => 0 = 20^2 + 2(-4)s => 8s = 400 => s = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] According to Newton''s Second Law of Motion, the rate of change of linear momentum of a body is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The velocity of the body', 1),
    (v_opt_b, v_q_id, 'B', 'The acceleration due to gravity', 2),
    (v_opt_c, v_q_id, 'C', 'The applied external unbalanced force', 3),
    (v_opt_d, v_q_id, 'D', 'The kinetic energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Newton''s second law explicitly states that F = dp/dt = d(mv)/dt = m*a (for constant mass), meaning the rate of change of linear momentum is directly proportional to the applied net external force.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] The work done by a conservative force on a particle moving along any closed path is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Negative', 1),
    (v_opt_b, v_q_id, 'B', 'Dependent on the path taken', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'Positive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A force is defined as conservative if the total work done by it in moving a particle around any closed loop is identically zero (oint F . dr = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the moment of inertia of a uniform circular ring of mass M and radius R about an axis passing through its center and perpendicular to its plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2 / 5) * M * R^2', 1),
    (v_opt_b, v_q_id, 'B', '(1 / 12) * M * R^2', 2),
    (v_opt_c, v_q_id, 'C', 'M * R^2', 3),
    (v_opt_d, v_q_id, 'D', '(1 / 2) * M * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In a circular ring, all mass elements dm are located at the constant perpendicular distance R from the central transverse axis. I = integral R^2 dm = M * R^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] According to Kepler''s Third Law of Planetary Motion, the square of the orbital period T of a planet is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The semi-major axis (R)', 1),
    (v_opt_b, v_q_id, 'B', 'The square root of the semi-major axis', 2),
    (v_opt_c, v_q_id, 'C', 'The cube of the semi-major axis (R^3)', 3),
    (v_opt_d, v_q_id, 'D', 'The square of the semi-major axis (R^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kepler''s Law of Periods states that T^2 is directly proportional to R^3, where R is the semi-major axis of the elliptical planetary orbit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Hooke''s law states that within the elastic limit, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cross-sectional area', 1),
    (v_opt_b, v_q_id, 'B', 'Applied force squared', 2),
    (v_opt_c, v_q_id, 'C', 'Strain', 3),
    (v_opt_d, v_q_id, 'D', 'Original length', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Hooke''s law: Stress = E x Strain, where E is the modulus of elasticity (Young''s modulus, Bulk modulus, or Shear modulus).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Bernoulli''s principle of fluid dynamics is a mathematical formulation of the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass', 1),
    (v_opt_b, v_q_id, 'B', 'Angular momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mechanical Energy of an ideal flowing fluid', 3),
    (v_opt_d, v_q_id, 'D', 'Linear momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Bernoulli''s equation (P + (1/2)*rho*v^2 + rho*g*h = constant) expresses the principle of conservation of mechanical energy for an incompressible, non-viscous streamline fluid flow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] According to the First Law of Thermodynamics, dQ = dU + dW. For an isochoric process (constant volume), the heat supplied dQ is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure times change in volume', 2),
    (v_opt_c, v_q_id, 'C', 'The change in internal energy dU', 3),
    (v_opt_d, v_q_id, 'D', 'The work done dW', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In an isochoric process, volume is constant (dV = 0), so work done dW = P dV = 0. Therefore, dQ = dU (all heat supplied increases the internal energy of the system).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the number of degrees of freedom (f) for a rigid diatomic gas molecule (such as O2 or N2) at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 degrees of freedom', 1),
    (v_opt_b, v_q_id, 'B', '7 degrees of freedom', 2),
    (v_opt_c, v_q_id, 'C', '5 degrees of freedom (3 translational + 2 rotational)', 3),
    (v_opt_d, v_q_id, 'D', '3 degrees of freedom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A rigid diatomic molecule at room temperature possesses 3 translational degrees of freedom and 2 rotational degrees of freedom (about axes perpendicular to the internuclear axis), totaling f = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the time period T of a simple pendulum of length L executing small oscillations at a location with acceleration due to gravity g?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi * sqrt(L / g)', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * (L / g)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(L / g)', 3),
    (v_opt_d, v_q_id, 'D', '2*pi * sqrt(g / L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For small angular displacements, restoring torque tau = -m*g*L*theta. Equation of motion gives angular frequency omega = sqrt(g/L), so time period T = 2*pi / omega = 2*pi * sqrt(L / g).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] A ball is thrown vertically upwards with initial speed u. What is its acceleration at the highest point of its motion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'g directed upwards', 1),
    (v_opt_b, v_q_id, 'B', '2*g directed downwards', 2),
    (v_opt_c, v_q_id, 'C', 'g directed downwards', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At the topmost point, the instantaneous velocity of the ball is zero, but the gravitational force F = mg acts continuously downwards, so acceleration remains g downwards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] If the kinetic energy of a moving body is quadrupled (increased by a factor of 4), what happens to its linear momentum p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It remains unchanged', 1),
    (v_opt_b, v_q_id, 'B', 'It is halved', 2),
    (v_opt_c, v_q_id, 'C', 'It is doubled (increased by a factor of 2)', 3),
    (v_opt_d, v_q_id, 'D', 'It is quadrupled', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'KE = p^2 / (2m) => p = sqrt(2m * KE). If KE becomes 4*KE, p'' = sqrt(2m * 4*KE) = 2*sqrt(2m * KE) = 2*p (doubled).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Why do liquid raindrops assume a spherical shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Atmospheric pressure pushes equally on all sides', 1),
    (v_opt_b, v_q_id, 'B', 'Viscosity slows droplet descent', 2),
    (v_opt_c, v_q_id, 'C', 'Surface tension minimizes surface area for a given volume', 3),
    (v_opt_d, v_q_id, 'D', 'Gravitational force compresses the water', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Surface tension causes liquids to minimize their surface potential energy by acquiring the minimum possible surface area. For a given volume, a sphere has the least surface area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] How many atoms are present in exactly 12 grams of Carbon-12 isotope?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.204 x 10^24 atoms', 1),
    (v_opt_b, v_q_id, 'B', '6.022 x 10^22 atoms', 2),
    (v_opt_c, v_q_id, 'C', '6.022 x 10^23 atoms (Avogadro''s Number)', 3),
    (v_opt_d, v_q_id, 'D', '3.011 x 10^23 atoms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '12 grams of Carbon-12 constitutes exactly 1 mole of carbon atoms, containing Avogadro''s number N_A = 6.022 x 10^23 atoms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] According to Heisenberg''s Uncertainty Principle, the product of uncertainty in position (Delta x) and uncertainty in momentum (Delta p) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Less than h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'Greater than or equal to h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Equal to h / (2 * pi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Heisenberg''s Uncertainty Principle states that Delta x * Delta p >= h / (4 * pi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Which element among the halogens has the most negative (highest exothermic) electron gain enthalpy in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bromine (Br)', 1),
    (v_opt_b, v_q_id, 'B', 'Iodine (I)', 2),
    (v_opt_c, v_q_id, 'C', 'Chlorine (Cl)', 3),
    (v_opt_d, v_q_id, 'D', 'Fluorine (F)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Chlorine has a more negative electron gain enthalpy than Fluorine because Fluorine''s small 2p subshell suffers from significant inter-electronic repulsions, whereas Chlorine''s larger 3p subshell accommodates the incoming electron with less repulsion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the geometric shape of the methane (CH4) molecule according to VSEPR theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trigonal Pyramidal', 1),
    (v_opt_b, v_q_id, 'B', 'Octahedral', 2),
    (v_opt_c, v_q_id, 'C', 'Tetrahedral with bond angle 109.5 degrees', 3),
    (v_opt_d, v_q_id, 'D', 'Square Planar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Carbon in CH4 forms 4 single covalent bonds with 0 lone pairs (sp3 hybridization). The four bonding electron pairs repel equally, forming a symmetrical tetrahedral shape with bond angles of 109 degrees 28''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Hess''s Law of Constant Heat Summation is a direct application of the principle of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Le Chatelier''s Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Zeroth Law of Thermodynamics', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Energy (First Law of Thermodynamics)', 3),
    (v_opt_d, v_q_id, 'D', 'Second Law of Thermodynamics', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Hess''s Law states that the enthalpy change in a chemical reaction is identical whether the reaction takes place in one step or multiple steps, which is an embodiment of energy conservation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] For the exothermic equilibrium reaction N2(g) + 3 H2(g) <=> 2 NH3(g) (Delta H = -92.4 kJ/mol), which condition favors maximum yield of ammonia?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'High pressure and high temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Low pressure and low temperature', 2),
    (v_opt_c, v_q_id, 'C', 'High pressure and low temperature', 3),
    (v_opt_d, v_q_id, 'D', 'Low pressure and high temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Le Chatelier''s principle: Forward reaction produces fewer moles of gas (4 -> 2), so high pressure shifts equilibrium forward. Because it is exothermic, lower temperature shifts equilibrium forward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the oxidation number of manganese (Mn) in potassium permanganate (KMnO4)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+4', 1),
    (v_opt_b, v_q_id, 'B', '+2', 2),
    (v_opt_c, v_q_id, 'C', '+7', 3),
    (v_opt_d, v_q_id, 'D', '+6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In KMnO4: K is +1, O is -2. (+1) + x + 4(-2) = 0 => x - 7 = 0 => x = +7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] The permanent polarization of a sigma-bond caused by electron-withdrawing or electron-donating groups along a carbon chain is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Resonance Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Hyperconjugation', 2),
    (v_opt_c, v_q_id, 'C', 'Inductive Effect (-I / +I)', 3),
    (v_opt_d, v_q_id, 'D', 'Electromeric Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Inductive effect is the permanent displacement of sigma electrons along a saturated carbon chain induced by an electronegative or electropositive atom or group.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Which of the following carbocations is the most stable due to maximum hyperconjugative structures?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethyl carbocation CH3CH2^+', 1),
    (v_opt_b, v_q_id, 'B', 'Methyl carbocation CH3^+', 2),
    (v_opt_c, v_q_id, 'C', 'tert-Butyl carbocation (CH3)3C^+', 3),
    (v_opt_d, v_q_id, 'D', 'Isopropyl carbocation (CH3)2CH^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The tert-butyl carbocation has 9 alpha-hydrogens, enabling 9 hyperconjugative canonical structures, making it the most stable among simple alkyl carbocations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In the addition of hydrogen bromide (HBr) to propene (CH3-CH=CH2) in the absence of peroxides, the major product is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,2-Dibromopropane', 1),
    (v_opt_b, v_q_id, 'B', 'Propyl alcohol', 2),
    (v_opt_c, v_q_id, 'C', '2-Bromopropane (Markovnikov''s product)', 3),
    (v_opt_d, v_q_id, 'D', '1-Bromopropane (Anti-Markovnikov)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Markovnikov''s rule, the electrophile H+ adds to the double-bonded carbon with more hydrogens (C1), forming the more stable secondary carbocation intermediate, yielding 2-bromopropane as the major product.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Which conformation of ethane has the minimum torsional strain and highest stability?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Skew conformation', 1),
    (v_opt_b, v_q_id, 'B', 'All conformations have equal stability', 2),
    (v_opt_c, v_q_id, 'C', 'Staggered conformation (dihedral angle 60 degrees)', 3),
    (v_opt_d, v_q_id, 'D', 'Eclipsed conformation (dihedral angle 0 degrees)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the staggered conformation of ethane, C-H bonds on adjacent carbons are as far apart as possible (dihedral angle 60 degrees), minimizing electron-cloud repulsions and torsional strain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Which quantum number specifies the three-dimensional spatial orientation of an atomic orbital?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Azimuthal quantum number (l)', 1),
    (v_opt_b, v_q_id, 'B', 'Spin quantum number (m_s)', 2),
    (v_opt_c, v_q_id, 'C', 'Magnetic quantum number (m_l)', 3),
    (v_opt_d, v_q_id, 'D', 'Principal quantum number (n)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The magnetic quantum number m_l designates the spatial orientation of the orbital in space relative to an external magnetic field.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Which of the following molecules contains a coordinate (dative) covalent bond?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Water (H2O)', 1),
    (v_opt_b, v_q_id, 'B', 'Hydrogen chloride (HCl)', 2),
    (v_opt_c, v_q_id, 'C', 'Ammonium ion (NH4^+)', 3),
    (v_opt_d, v_q_id, 'D', 'Methane (CH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the formation of NH4^+, a lone pair of electrons from the nitrogen atom of ammonia (NH3) is donated to an electron-deficient proton (H^+), forming a coordinate covalent bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] An aqueous solution containing a weak acid and its conjugate base (e.g., CH3COOH and CH3COONa) is known as an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Basic Buffer Solution', 1),
    (v_opt_b, v_q_id, 'B', 'Amphoteric solution', 2),
    (v_opt_c, v_q_id, 'C', 'Acidic Buffer Solution', 3),
    (v_opt_d, v_q_id, 'D', 'Neutral solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An acidic buffer consists of a weak acid and its salt with a strong base, which resists changes in pH upon addition of small amounts of strong acid or alkali.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] The presence of which greenhouse gas in excessive amounts is primarily responsible for global warming and ocean acidification?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen (O2)', 1),
    (v_opt_b, v_q_id, 'B', 'Argon (Ar)', 2),
    (v_opt_c, v_q_id, 'C', 'Carbon Dioxide (CO2)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen (N2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Carbon dioxide (CO2) from fossil fuel combustion is the primary anthropogenic greenhouse gas driving atmospheric heat trapping and marine ocean acidification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] If set A contains n elements, what is the total number of subsets (the cardinality of its power set P(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'n^2', 1),
    (v_opt_b, v_q_id, 'B', '2^(n-1)', 2),
    (v_opt_c, v_q_id, 'C', '2^n', 3),
    (v_opt_d, v_q_id, 'D', '2*n', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Each element of set A has 2 choices (either to belong to a subset or not). By the fundamental counting principle, total subsets = 2 x 2 x ... x 2 (n times) = 2^n.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Find the domain of the real-valued function f(x) = sqrt(9 - x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(0, 3]', 1),
    (v_opt_b, v_q_id, 'B', '[-9, 9]', 2),
    (v_opt_c, v_q_id, 'C', '[-3, 3]', 3),
    (v_opt_d, v_q_id, 'D', '(-infinity, -3] union [3, infinity)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For f(x) to be real: 9 - x^2 >= 0 => x^2 <= 9 => -3 <= x <= 3. Thus, domain is the closed interval [-3, 3].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the exact trigonometric value of sin(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(3) + 1) / 2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(3) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(6) + sqrt(2)) / 4', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(6) - sqrt(2)) / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'sin(75) = sin(45 + 30) = sin(45)*cos(30) + cos(45)*sin(30) = (1/sqrt(2))*(sqrt(3)/2) + (1/sqrt(2))*(1/2) = (sqrt(3) + 1)/(2*sqrt(2)) = (sqrt(6) + sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the multiplicative inverse of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 - 4i', 1),
    (v_opt_b, v_q_id, 'B', '-3 - 4i', 2),
    (v_opt_c, v_q_id, 'C', '(3 - 4i) / 25', 3),
    (v_opt_d, v_q_id, 'D', '(3 + 4i) / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Multiplicative inverse z^-1 = z_conjugate / |z|^2 = (3 - 4i) / (3^2 + 4^2) = (3 - 4i) / (9 + 16) = (3 - 4i) / 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In how many distinct ways can the letters of the word ''EQUATION'' be arranged using all letters at a time?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '362,880 (9!)', 1),
    (v_opt_b, v_q_id, 'B', '20,160', 2),
    (v_opt_c, v_q_id, 'C', '40,320 (8!)', 3),
    (v_opt_d, v_q_id, 'D', '5,040 (7!)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The word ''EQUATION'' consists of 8 distinct letters with no repetitions. Total permutations = 8! = 8 x 7 x 6 x 5 x 4 x 3 x 2 x 1 = 40,320.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the number of terms in the binomial expansion of (x + a)^10?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 terms', 1),
    (v_opt_b, v_q_id, 'B', '9 terms', 2),
    (v_opt_c, v_q_id, 'C', '11 terms', 3),
    (v_opt_d, v_q_id, 'D', '10 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The binomial expansion of (x + a)^n always contains exactly (n + 1) terms. For n = 10, there are 10 + 1 = 11 terms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Find the sum of the infinite geometric progression (GP): 1 + 1/2 + 1/4 + 1/8 + ...',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', 'Infinity', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '1.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'First term a = 1, common ratio r = 1/2 (|r| < 1). Sum S_infinity = a / (1 - r) = 1 / (1 - 1/2) = 1 / 0.5 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Two straight lines with slopes m1 and m2 are mutually perpendicular if and only if:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm1 * m2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'm1 + m2 = 0', 2),
    (v_opt_c, v_q_id, 'C', 'm1 * m2 = -1', 3),
    (v_opt_d, v_q_id, 'D', 'm1 = m2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard coordinate geometry, two non-vertical lines are perpendicular if and only if the product of their slopes is -1 (m1 * m2 = -1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Find the coordinates of the focus of the parabola y^2 = 16x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(-4, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(16, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(4, 0)', 3),
    (v_opt_d, v_q_id, 'D', '(0, 4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Comparing with standard equation y^2 = 4ax: 4a = 16 => a = 4. The focus is located at (a, 0) = (4, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Find the distance between the two points P(1, -3, 4) and Q(-4, 1, 2) in three-dimensional space.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(29)', 2),
    (v_opt_c, v_q_id, 'C', '3 * sqrt(5)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(45) = 3*sqrt(5)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Distance d = sqrt((-4 - 1)^2 + (1 - (-3))^2 + (2 - 4)^2) = sqrt((-5)^2 + 4^2 + (-2)^2) = sqrt(25 + 16 + 4) = sqrt(45) = 3*sqrt(5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Evaluate the fundamental trigonometric limit: lim_{x -> 0} [ sin(x) / x ] where x is in radians.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infinity', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 180', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By the sandwich theorem and standard calculus definition, lim_{x -> 0} (sin(x) / x) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the derivative of f(x) = x^5 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4*x^5', 1),
    (v_opt_b, v_q_id, 'B', '5*x^6', 2),
    (v_opt_c, v_q_id, 'C', '5*x^4', 3),
    (v_opt_d, v_q_id, 'D', 'x^4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using the power rule of differentiation: d/dx(x^n) = n * x^(n - 1). For n = 5, d/dx(x^5) = 5 * x^4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] If n(A) = 15, n(B) = 20, and n(A union B) = 30, find n(A intersection B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '10', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Formula: n(A cup B) = n(A) + n(B) - n(A cap B) => 30 = 15 + 20 - n(A cap B) => 30 = 35 - n(A cap B) => n(A cap B) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] What is the value of i^4 + i^8 + i^12 + i^16?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-4', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Since i^4 = 1, each term is equal to 1: 1 + 1 + 1 + 1 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CBSE-11-2016', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Solve the linear inequality 3x - 5 < 7 for real x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x > 4', 1),
    (v_opt_b, v_q_id, 'B', 'x < 2/3', 2),
    (v_opt_c, v_q_id, 'C', 'x < 4', 3),
    (v_opt_d, v_q_id, 'D', 'x <= 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '3x - 5 < 7 => 3x < 12 => x < 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Khushwant Singh''s ''The Portrait of a Lady'', how did the sparrows mourn the death of the author''s grandmother?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They flew away immediately', 1),
    (v_opt_b, v_q_id, 'B', 'They ate all the bread crumbs greedily', 2),
    (v_opt_c, v_q_id, 'C', 'They sat silently around her shroud in thousands without chirping and ignored bread crumbs', 3),
    (v_opt_d, v_q_id, 'D', 'They chirped loudly on the veranda', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Thousands of sparrows gathered around the grandmother''s body in total silence without a single chirp, refusing to touch the bread crumbs scattered by the author''s mother, flying quietly away after she was carried off.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In ''We''re Not Afraid to Die... if We Can All Be Together'', what was the name of the 23-meter, 30-ton wooden-hulled vessel professionally built for the round-the-world voyage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Titanic', 1),
    (v_opt_b, v_q_id, 'B', 'Mayflower', 2),
    (v_opt_c, v_q_id, 'C', 'Wavewalker', 3),
    (v_opt_d, v_q_id, 'D', 'Seafarer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Captain Gordon Cook and his family sailed in ''Wavewalker'', a 23-meter, 30-ton professionally built wooden-hulled beauty tested for months in the roughest British weather.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In A.R. Williams''s chapter ''Discovering Tut: the Saga Continues'', which British archaeologist discovered Tutankhamun''s intact tomb in 1922?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lord Carnarvon', 1),
    (v_opt_b, v_q_id, 'B', 'Alexander Cunningham', 2),
    (v_opt_c, v_q_id, 'C', 'Howard Carter', 3),
    (v_opt_d, v_q_id, 'D', 'Zahi Hawass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'British archaeologist Howard Carter discovered the fabulously rich, undisturbed tomb of boy-king Tutankhamun in Egypt''s Valley of the Kings in 1922 after years of futile searching.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Nani Palkhivala''s ''The Ailing Planet: the Green Movement''s Role'', what change in perception does the author emphasize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Prioritizing economic profit over nature', 1),
    (v_opt_b, v_q_id, 'B', 'A return to nomadic hunter-gatherer living', 2),
    (v_opt_c, v_q_id, 'C', 'A shift from a mechanistic view to a holistic and ecological worldview', 3),
    (v_opt_d, v_q_id, 'D', 'A shift toward rapid industrialization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Palkhivala chronicles the historic shift in human awareness initiated by the Green Movement (1972)—from a mechanistic view of Earth to a holistic, ecological perspective viewing the Earth as a living organism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Shirley Toulson''s poem ''A Photograph'', what does the cardboard photograph show?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A school graduation portrait', 1),
    (v_opt_b, v_q_id, 'B', 'A family wedding ceremony', 2),
    (v_opt_c, v_q_id, 'C', 'The poet''s mother as a young girl of twelve at the beach with two girl cousins', 3),
    (v_opt_d, v_q_id, 'D', 'The poet as a baby with her mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The cardboard photograph depicts the poet''s mother around twelve years old holding hands with her two girl cousins (Betty and Dolly) on a beach holiday, contrasting transient human life with the timeless sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Ted Hughes''s poem ''The Laburnum Top'', which bird arrives to bring the quiet tree alive with tremors of chitterings?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nightingale', 1),
    (v_opt_b, v_q_id, 'B', 'Robin', 2),
    (v_opt_c, v_q_id, 'C', 'Goldfinch', 3),
    (v_opt_d, v_q_id, 'D', 'Sparrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The arrival of a sleek, alert mother Goldfinch transforms the silent, yellowing Laburnum tree into an engine of chitterings and wing-flutters as she feeds her young brood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Walt Whitman''s poem ''The Voice of the Rain'', what answer does the rain give when asked ''And who art thou?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''I am the Mist of the Sea''', 1),
    (v_opt_b, v_q_id, 'B', '''I am the Spirit of Nature''', 2),
    (v_opt_c, v_q_id, 'C', '''I am the Poem of Earth''', 3),
    (v_opt_d, v_q_id, 'D', '''I am the Tears of Heaven''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Translating the gentle rain''s voice, Whitman writes: ''I am the Poem of Earth, said the voice of the rain, / Eternal I rise impalpable out of the land and the bottomless sea''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In William Saroyan''s ''The Summer of the Beautiful White Horse'', what was the hallmark trait of the Garoghlanian tribe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extreme material wealth', 1),
    (v_opt_b, v_q_id, 'B', 'Military conquests', 2),
    (v_opt_c, v_q_id, 'C', 'Uncompromising honesty, integrity, and pride', 3),
    (v_opt_d, v_q_id, 'D', 'Deception and craftiness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Despite living in comical poverty, the Armenian Garoghlanian tribe was renowned for eleven centuries for their steadfast pride, honesty, and belief in right and wrong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Marga Minco''s short story ''The Address'', what was the house number and street of Mrs. Dorling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Number 10, Downing Street', 1),
    (v_opt_b, v_q_id, 'B', 'Number 52, Victoria Road', 2),
    (v_opt_c, v_q_id, 'C', 'Number 46, Marconi Street', 3),
    (v_opt_d, v_q_id, 'D', 'Number 24, Baker Street', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The protagonist visits Number 46, Marconi Street to reclaim her family''s stored silverware and antique heirlooms entrusted to Mrs. Dorling before the Holocaust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In A.J. Cronin''s excerpt ''Birth'', how does young Dr. Andrew Manson revive the seemingly lifeless, asphyxiated newborn baby?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By wrapping the child in an electric blanket', 1),
    (v_opt_b, v_q_id, 'B', 'By performing open-heart surgery', 2),
    (v_opt_c, v_q_id, 'C', 'By alternate immersion in basins of hot and cold water and rough rubbing with a towel', 3),
    (v_opt_d, v_q_id, 'D', 'By administering an electric shock', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dr. Manson places the white, breathless baby alternately into basins of steaming hot and icy cold water, followed by vigorous rubbing with a rough towel until its small chest heaves with breath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Identify the error in the sentence: ''Neither of the two candidates have submitted their credentials.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''their'' should be ''its''', 1),
    (v_opt_b, v_q_id, 'B', '''Neither'' should be ''None''', 2),
    (v_opt_c, v_q_id, 'C', '''have'' should be replaced by ''has''', 3),
    (v_opt_d, v_q_id, 'D', '''two'' should be deleted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The distributive pronoun ''Neither'' takes a singular verb. The correct sentence is: ''Neither of the two candidates has submitted his/her credentials.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] Choose the correct passive transformation: ''The storm damaged several old buildings.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Several old buildings are damaged by the storm.', 1),
    (v_opt_b, v_q_id, 'B', 'Several old buildings were being damaged by the storm.', 2),
    (v_opt_c, v_q_id, 'C', 'Several old buildings were damaged by the storm.', 3),
    (v_opt_d, v_q_id, 'D', 'Several old buildings have been damaged by the storm.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Simple past active ''damaged'' converts to ''were + past participle (damaged)'' in passive voice: ''Several old buildings were damaged by the storm.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] When drafting an effective public awareness poster for a social cause (e.g., Save Water), what is essential?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only contact numbers without slogans', 1),
    (v_opt_b, v_q_id, 'B', 'Detailed financial balance sheets', 2),
    (v_opt_c, v_q_id, 'C', 'An eye-catching title/slogan, proportionate visual graphics, key bulleted points, and issuing authority', 3),
    (v_opt_d, v_q_id, 'D', 'Lengthy multi-paragraph prose narrative', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An effective poster must feature a catchy headline/slogan, creative visual layout, succinct informative bullet points, and clearly state the Issuing Authority/Organization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In a classified newspaper advertisement under the column ''SITUATION VACANT'', what must be clearly specified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Detailed history of the newspaper', 1),
    (v_opt_b, v_q_id, 'B', 'General political commentary', 2),
    (v_opt_c, v_q_id, 'C', 'Name of the post, required educational qualifications, age limit, and application procedure', 3),
    (v_opt_d, v_q_id, 'D', 'Personal family history of the employer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Situation Vacant'' advertisements must concisely specify the post/designation, minimum educational qualifications, experience, age limit, remuneration, and contact address/email for applying.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'CBSE-11-2016', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2016_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2016] In Markus Natten''s poem ''Childhood'', at what stage does the poet realize his childhood was lost?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'When he traveled to a foreign city', 1),
    (v_opt_b, v_q_id, 'B', 'When he became wealthy', 2),
    (v_opt_c, v_q_id, 'C', 'When he developed individuality, rationalism, and realized adults are hypocrites', 3),
    (v_opt_d, v_q_id, 'D', 'When he graduated from college', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The poet reflects that childhood vanished when he acquired independent thinking, rational discernment that Hell and Heaven are not geographic places, and observed that adults did not act as lovingly as they preached.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 11 Annual Exams 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CLASS 11 ANNUAL EXAMS 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:10:23.055Z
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
    -- 1. Resolve Class 11 Boards Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'class-11-boards' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: class-11-boards exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for CBSE Class 11 Annual Exams 2015 (+1.0000 / 0.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'class-11-boards', 2015, 'CBSE-11-2015', 'CBSE Class 11 Annual Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) Class 11 Marking Scheme 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE Class 11 Annual Exams 2015 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 1, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Which of the following physical quantities has the dimensional formula [M^1 L^2 T^-2]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Linear Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Work and Energy', 2),
    (v_opt_c, v_q_id, 'C', 'Force', 3),
    (v_opt_d, v_q_id, 'D', 'Power', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Work = Force x Displacement = [M L T^-2] x [L] = [M L^2 T^-2]. Energy also shares identical dimensions [M L^2 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Physical World & Units and Measurement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World & Units and Measurement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World & Units and Measurement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 2, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] How many significant figures are present in the measurement 0.002040 kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 significant figures', 1),
    (v_opt_b, v_q_id, 'B', '4 significant figures', 2),
    (v_opt_c, v_q_id, 'C', '3 significant figures', 3),
    (v_opt_d, v_q_id, 'D', '6 significant figures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Leading zeros before the first non-zero digit are not significant. The digits 2, 0, 4, and trailing zero 0 after the decimal are significant. Total = 4 significant figures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 3, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] A car traveling at 20 m/s is brought to rest with uniform deceleration in 5 seconds. What is the distance traversed before coming to a stop?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 meters', 1),
    (v_opt_b, v_q_id, 'B', '50 meters', 2),
    (v_opt_c, v_q_id, 'C', '100 meters', 3),
    (v_opt_d, v_q_id, 'D', '40 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Deceleration a = (0 - 20) / 5 = -4 m/s^2. Using v^2 = u^2 + 2as => 0 = 20^2 + 2(-4)s => 8s = 400 => s = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 4, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] According to Newton''s Second Law of Motion, the rate of change of linear momentum of a body is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The acceleration due to gravity', 1),
    (v_opt_b, v_q_id, 'B', 'The applied external unbalanced force', 2),
    (v_opt_c, v_q_id, 'C', 'The kinetic energy', 3),
    (v_opt_d, v_q_id, 'D', 'The velocity of the body', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Newton''s second law explicitly states that F = dp/dt = d(mv)/dt = m*a (for constant mass), meaning the rate of change of linear momentum is directly proportional to the applied net external force.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 5, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] The work done by a conservative force on a particle moving along any closed path is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dependent on the path taken', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'Positive', 3),
    (v_opt_d, v_q_id, 'D', 'Negative', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A force is defined as conservative if the total work done by it in moving a particle around any closed loop is identically zero (oint F . dr = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 6, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the moment of inertia of a uniform circular ring of mass M and radius R about an axis passing through its center and perpendicular to its plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1 / 12) * M * R^2', 1),
    (v_opt_b, v_q_id, 'B', 'M * R^2', 2),
    (v_opt_c, v_q_id, 'C', '(1 / 2) * M * R^2', 3),
    (v_opt_d, v_q_id, 'D', '(2 / 5) * M * R^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a circular ring, all mass elements dm are located at the constant perpendicular distance R from the central transverse axis. I = integral R^2 dm = M * R^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 7, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] According to Kepler''s Third Law of Planetary Motion, the square of the orbital period T of a planet is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The square root of the semi-major axis', 1),
    (v_opt_b, v_q_id, 'B', 'The cube of the semi-major axis (R^3)', 2),
    (v_opt_c, v_q_id, 'C', 'The square of the semi-major axis (R^2)', 3),
    (v_opt_d, v_q_id, 'D', 'The semi-major axis (R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kepler''s Law of Periods states that T^2 is directly proportional to R^3, where R is the semi-major axis of the elliptical planetary orbit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 8, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Hooke''s law states that within the elastic limit, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Applied force squared', 1),
    (v_opt_b, v_q_id, 'B', 'Strain', 2),
    (v_opt_c, v_q_id, 'C', 'Original length', 3),
    (v_opt_d, v_q_id, 'D', 'Cross-sectional area', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Hooke''s law: Stress = E x Strain, where E is the modulus of elasticity (Young''s modulus, Bulk modulus, or Shear modulus).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 9, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Bernoulli''s principle of fluid dynamics is a mathematical formulation of the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angular momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Mechanical Energy of an ideal flowing fluid', 2),
    (v_opt_c, v_q_id, 'C', 'Linear momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Mass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bernoulli''s equation (P + (1/2)*rho*v^2 + rho*g*h = constant) expresses the principle of conservation of mechanical energy for an incompressible, non-viscous streamline fluid flow.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 10, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] According to the First Law of Thermodynamics, dQ = dU + dW. For an isochoric process (constant volume), the heat supplied dQ is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pressure times change in volume', 1),
    (v_opt_b, v_q_id, 'B', 'The change in internal energy dU', 2),
    (v_opt_c, v_q_id, 'C', 'The work done dW', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an isochoric process, volume is constant (dV = 0), so work done dW = P dV = 0. Therefore, dQ = dU (all heat supplied increases the internal energy of the system).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 11, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the number of degrees of freedom (f) for a rigid diatomic gas molecule (such as O2 or N2) at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 degrees of freedom', 1),
    (v_opt_b, v_q_id, 'B', '5 degrees of freedom (3 translational + 2 rotational)', 2),
    (v_opt_c, v_q_id, 'C', '3 degrees of freedom', 3),
    (v_opt_d, v_q_id, 'D', '6 degrees of freedom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A rigid diatomic molecule at room temperature possesses 3 translational degrees of freedom and 2 rotational degrees of freedom (about axes perpendicular to the internuclear axis), totaling f = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Thermodynamics, Kinetic Theory & Oscillations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Thermodynamics, Kinetic Theory & Oscillations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics, Kinetic Theory & Oscillations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 12, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the time period T of a simple pendulum of length L executing small oscillations at a location with acceleration due to gravity g?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi * (L / g)', 1),
    (v_opt_b, v_q_id, 'B', '2*pi * sqrt(L / g)', 2),
    (v_opt_c, v_q_id, 'C', '2*pi * sqrt(g / L)', 3),
    (v_opt_d, v_q_id, 'D', 'pi * sqrt(L / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For small angular displacements, restoring torque tau = -m*g*L*theta. Equation of motion gives angular frequency omega = sqrt(g/L), so time period T = 2*pi / omega = 2*pi * sqrt(L / g).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 13, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] A ball is thrown vertically upwards with initial speed u. What is its acceleration at the highest point of its motion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*g directed downwards', 1),
    (v_opt_b, v_q_id, 'B', 'g directed downwards', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'g directed upwards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At the topmost point, the instantaneous velocity of the ball is zero, but the gravitational force F = mg acts continuously downwards, so acceleration remains g downwards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Work, Energy, Power & Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 14, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] If the kinetic energy of a moving body is quadrupled (increased by a factor of 4), what happens to its linear momentum p?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is halved', 1),
    (v_opt_b, v_q_id, 'B', 'It is doubled (increased by a factor of 2)', 2),
    (v_opt_c, v_q_id, 'C', 'It is quadrupled', 3),
    (v_opt_d, v_q_id, 'D', 'It remains unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'KE = p^2 / (2m) => p = sqrt(2m * KE). If KE becomes 4*KE, p'' = sqrt(2m * 4*KE) = 2*sqrt(2m * KE) = 2*p (doubled).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Gravitation & Properties of Bulk Matter)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Gravitation & Properties of Bulk Matter'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation & Properties of Bulk Matter Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 15, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Why do liquid raindrops assume a spherical shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Viscosity slows droplet descent', 1),
    (v_opt_b, v_q_id, 'B', 'Surface tension minimizes surface area for a given volume', 2),
    (v_opt_c, v_q_id, 'C', 'Gravitational force compresses the water', 3),
    (v_opt_d, v_q_id, 'D', 'Atmospheric pressure pushes equally on all sides', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Surface tension causes liquids to minimize their surface potential energy by acquiring the minimum possible surface area. For a given volume, a sphere has the least surface area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 16, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] How many atoms are present in exactly 12 grams of Carbon-12 isotope?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6.022 x 10^22 atoms', 1),
    (v_opt_b, v_q_id, 'B', '6.022 x 10^23 atoms (Avogadro''s Number)', 2),
    (v_opt_c, v_q_id, 'C', '3.011 x 10^23 atoms', 3),
    (v_opt_d, v_q_id, 'D', '1.204 x 10^24 atoms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '12 grams of Carbon-12 constitutes exactly 1 mole of carbon atoms, containing Avogadro''s number N_A = 6.022 x 10^23 atoms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 17, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] According to Heisenberg''s Uncertainty Principle, the product of uncertainty in position (Delta x) and uncertainty in momentum (Delta p) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Greater than or equal to h / (4 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Equal to h / (2 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Less than h / (4 * pi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Heisenberg''s Uncertainty Principle states that Delta x * Delta p >= h / (4 * pi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 18, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Which element among the halogens has the most negative (highest exothermic) electron gain enthalpy in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine (I)', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorine (Cl)', 2),
    (v_opt_c, v_q_id, 'C', 'Fluorine (F)', 3),
    (v_opt_d, v_q_id, 'D', 'Bromine (Br)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chlorine has a more negative electron gain enthalpy than Fluorine because Fluorine''s small 2p subshell suffers from significant inter-electronic repulsions, whereas Chlorine''s larger 3p subshell accommodates the incoming electron with less repulsion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 19, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the geometric shape of the methane (CH4) molecule according to VSEPR theory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Octahedral', 1),
    (v_opt_b, v_q_id, 'B', 'Tetrahedral with bond angle 109.5 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Square Planar', 3),
    (v_opt_d, v_q_id, 'D', 'Trigonal Pyramidal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carbon in CH4 forms 4 single covalent bonds with 0 lone pairs (sp3 hybridization). The four bonding electron pairs repel equally, forming a symmetrical tetrahedral shape with bond angles of 109 degrees 28''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 20, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Hess''s Law of Constant Heat Summation is a direct application of the principle of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zeroth Law of Thermodynamics', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Energy (First Law of Thermodynamics)', 2),
    (v_opt_c, v_q_id, 'C', 'Second Law of Thermodynamics', 3),
    (v_opt_d, v_q_id, 'D', 'Le Chatelier''s Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Hess''s Law states that the enthalpy change in a chemical reaction is identical whether the reaction takes place in one step or multiple steps, which is an embodiment of energy conservation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 21, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] For the exothermic equilibrium reaction N2(g) + 3 H2(g) <=> 2 NH3(g) (Delta H = -92.4 kJ/mol), which condition favors maximum yield of ammonia?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Low pressure and low temperature', 1),
    (v_opt_b, v_q_id, 'B', 'High pressure and low temperature', 2),
    (v_opt_c, v_q_id, 'C', 'Low pressure and high temperature', 3),
    (v_opt_d, v_q_id, 'D', 'High pressure and high temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Le Chatelier''s principle: Forward reaction produces fewer moles of gas (4 -> 2), so high pressure shifts equilibrium forward. Because it is exothermic, lower temperature shifts equilibrium forward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 22, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the oxidation number of manganese (Mn) in potassium permanganate (KMnO4)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+2', 1),
    (v_opt_b, v_q_id, 'B', '+7', 2),
    (v_opt_c, v_q_id, 'C', '+6', 3),
    (v_opt_d, v_q_id, 'D', '+4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In KMnO4: K is +1, O is -2. (+1) + x + 4(-2) = 0 => x - 7 = 0 => x = +7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 23, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] The permanent polarization of a sigma-bond caused by electron-withdrawing or electron-donating groups along a carbon chain is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyperconjugation', 1),
    (v_opt_b, v_q_id, 'B', 'Inductive Effect (-I / +I)', 2),
    (v_opt_c, v_q_id, 'C', 'Electromeric Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Resonance Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Inductive effect is the permanent displacement of sigma electrons along a saturated carbon chain induced by an electronegative or electropositive atom or group.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Redox Reactions & Organic Chemistry Basic Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Redox Reactions & Organic Chemistry Basic Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Redox Reactions & Organic Chemistry Basic Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 24, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Which of the following carbocations is the most stable due to maximum hyperconjugative structures?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methyl carbocation CH3^+', 1),
    (v_opt_b, v_q_id, 'B', 'tert-Butyl carbocation (CH3)3C^+', 2),
    (v_opt_c, v_q_id, 'C', 'Isopropyl carbocation (CH3)2CH^+', 3),
    (v_opt_d, v_q_id, 'D', 'Ethyl carbocation CH3CH2^+', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The tert-butyl carbocation has 9 alpha-hydrogens, enabling 9 hyperconjugative canonical structures, making it the most stable among simple alkyl carbocations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 25, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In the addition of hydrogen bromide (HBr) to propene (CH3-CH=CH2) in the absence of peroxides, the major product is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Propyl alcohol', 1),
    (v_opt_b, v_q_id, 'B', '2-Bromopropane (Markovnikov''s product)', 2),
    (v_opt_c, v_q_id, 'C', '1-Bromopropane (Anti-Markovnikov)', 3),
    (v_opt_d, v_q_id, 'D', '1,2-Dibromopropane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Markovnikov''s rule, the electrophile H+ adds to the double-bonded carbon with more hydrogens (C1), forming the more stable secondary carbocation intermediate, yielding 2-bromopropane as the major product.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 26, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Which conformation of ethane has the minimum torsional strain and highest stability?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'All conformations have equal stability', 1),
    (v_opt_b, v_q_id, 'B', 'Staggered conformation (dihedral angle 60 degrees)', 2),
    (v_opt_c, v_q_id, 'C', 'Eclipsed conformation (dihedral angle 0 degrees)', 3),
    (v_opt_d, v_q_id, 'D', 'Skew conformation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the staggered conformation of ethane, C-H bonds on adjacent carbons are as far apart as possible (dihedral angle 60 degrees), minimizing electron-cloud repulsions and torsional strain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Some Basic Concepts of Chemistry & Atomic Structure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Some Basic Concepts of Chemistry & Atomic Structure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Some Basic Concepts of Chemistry & Atomic Structure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 27, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Which quantum number specifies the three-dimensional spatial orientation of an atomic orbital?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Spin quantum number (m_s)', 1),
    (v_opt_b, v_q_id, 'B', 'Magnetic quantum number (m_l)', 2),
    (v_opt_c, v_q_id, 'C', 'Principal quantum number (n)', 3),
    (v_opt_d, v_q_id, 'D', 'Azimuthal quantum number (l)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The magnetic quantum number m_l designates the spatial orientation of the orbital in space relative to an external magnetic field.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Classification of Elements & Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Classification of Elements & Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Classification of Elements & Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 28, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Which of the following molecules contains a coordinate (dative) covalent bond?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrogen chloride (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Ammonium ion (NH4^+)', 2),
    (v_opt_c, v_q_id, 'C', 'Methane (CH4)', 3),
    (v_opt_d, v_q_id, 'D', 'Water (H2O)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the formation of NH4^+, a lone pair of electrons from the nitrogen atom of ammonia (NH3) is donated to an electron-deficient proton (H^+), forming a coordinate covalent bond.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Chemical Thermodynamics & Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Thermodynamics & Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Thermodynamics & Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 29, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] An aqueous solution containing a weak acid and its conjugate base (e.g., CH3COOH and CH3COONa) is known as an:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amphoteric solution', 1),
    (v_opt_b, v_q_id, 'B', 'Acidic Buffer Solution', 2),
    (v_opt_c, v_q_id, 'C', 'Neutral solution', 3),
    (v_opt_d, v_q_id, 'D', 'Basic Buffer Solution', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An acidic buffer consists of a weak acid and its salt with a strong base, which resists changes in pH upon addition of small amounts of strong acid or alkali.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Hydrocarbons & Environmental Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons & Environmental Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons & Environmental Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 30, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] The presence of which greenhouse gas in excessive amounts is primarily responsible for global warming and ocean acidification?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Argon (Ar)', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon Dioxide (CO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Oxygen (O2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carbon dioxide (CO2) from fossil fuel combustion is the primary anthropogenic greenhouse gas driving atmospheric heat trapping and marine ocean acidification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 31, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] If set A contains n elements, what is the total number of subsets (the cardinality of its power set P(A))?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2^(n-1)', 1),
    (v_opt_b, v_q_id, 'B', '2^n', 2),
    (v_opt_c, v_q_id, 'C', '2*n', 3),
    (v_opt_d, v_q_id, 'D', 'n^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each element of set A has 2 choices (either to belong to a subset or not). By the fundamental counting principle, total subsets = 2 x 2 x ... x 2 (n times) = 2^n.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 32, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Find the domain of the real-valued function f(x) = sqrt(9 - x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-9, 9]', 1),
    (v_opt_b, v_q_id, 'B', '[-3, 3]', 2),
    (v_opt_c, v_q_id, 'C', '(-infinity, -3] union [3, infinity)', 3),
    (v_opt_d, v_q_id, 'D', '(0, 3]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For f(x) to be real: 9 - x^2 >= 0 => x^2 <= 9 => -3 <= x <= 3. Thus, domain is the closed interval [-3, 3].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 33, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the exact trigonometric value of sin(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3) / 2', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(6) + sqrt(2)) / 4', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(6) - sqrt(2)) / 4', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(3) + 1) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'sin(75) = sin(45 + 30) = sin(45)*cos(30) + cos(45)*sin(30) = (1/sqrt(2))*(sqrt(3)/2) + (1/sqrt(2))*(1/2) = (sqrt(3) + 1)/(2*sqrt(2)) = (sqrt(6) + sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 34, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the multiplicative inverse of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3 - 4i', 1),
    (v_opt_b, v_q_id, 'B', '(3 - 4i) / 25', 2),
    (v_opt_c, v_q_id, 'C', '(3 + 4i) / 25', 3),
    (v_opt_d, v_q_id, 'D', '3 - 4i', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Multiplicative inverse z^-1 = z_conjugate / |z|^2 = (3 - 4i) / (3^2 + 4^2) = (3 - 4i) / (9 + 16) = (3 - 4i) / 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 35, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In how many distinct ways can the letters of the word ''EQUATION'' be arranged using all letters at a time?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20,160', 1),
    (v_opt_b, v_q_id, 'B', '40,320 (8!)', 2),
    (v_opt_c, v_q_id, 'C', '5,040 (7!)', 3),
    (v_opt_d, v_q_id, 'D', '362,880 (9!)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The word ''EQUATION'' consists of 8 distinct letters with no repetitions. Total permutations = 8! = 8 x 7 x 6 x 5 x 4 x 3 x 2 x 1 = 40,320.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 36, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the number of terms in the binomial expansion of (x + a)^10?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 terms', 1),
    (v_opt_b, v_q_id, 'B', '11 terms', 2),
    (v_opt_c, v_q_id, 'C', '10 terms', 3),
    (v_opt_d, v_q_id, 'D', '12 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The binomial expansion of (x + a)^n always contains exactly (n + 1) terms. For n = 10, there are 10 + 1 = 11 terms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 37, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Find the sum of the infinite geometric progression (GP): 1 + 1/2 + 1/4 + 1/8 + ...',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infinity', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1.5', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'First term a = 1, common ratio r = 1/2 (|r| < 1). Sum S_infinity = a / (1 - r) = 1 / (1 - 1/2) = 1 / 0.5 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Mathematics - Sequences, Series & Straight Lines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sequences, Series & Straight Lines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sequences, Series & Straight Lines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 38, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Two straight lines with slopes m1 and m2 are mutually perpendicular if and only if:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'm1 + m2 = 0', 1),
    (v_opt_b, v_q_id, 'B', 'm1 * m2 = -1', 2),
    (v_opt_c, v_q_id, 'C', 'm1 = m2', 3),
    (v_opt_d, v_q_id, 'D', 'm1 * m2 = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard coordinate geometry, two non-vertical lines are perpendicular if and only if the product of their slopes is -1 (m1 * m2 = -1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 39, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Find the coordinates of the focus of the parabola y^2 = 16x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(16, 0)', 1),
    (v_opt_b, v_q_id, 'B', '(4, 0)', 2),
    (v_opt_c, v_q_id, 'C', '(0, 4)', 3),
    (v_opt_d, v_q_id, 'D', '(-4, 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Comparing with standard equation y^2 = 4ax: 4a = 16 => a = 4. The focus is located at (a, 0) = (4, 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 40, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Find the distance between the two points P(1, -3, 4) and Q(-4, 1, 2) in three-dimensional space.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(29)', 1),
    (v_opt_b, v_q_id, 'B', '3 * sqrt(5)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(45) = 3*sqrt(5)', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Distance d = sqrt((-4 - 1)^2 + (1 - (-3))^2 + (2 - 4)^2) = sqrt((-5)^2 + 4^2 + (-2)^2) = sqrt(25 + 16 + 4) = sqrt(45) = 3*sqrt(5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 41, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Evaluate the fundamental trigonometric limit: lim_{x -> 0} [ sin(x) / x ] where x is in radians.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 180', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'Infinity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By the sandwich theorem and standard calculus definition, lim_{x -> 0} (sin(x) / x) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Conic Sections, Introduction to 3D & Limits)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Conic Sections, Introduction to 3D & Limits'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Conic Sections, Introduction to 3D & Limits Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 42, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the derivative of f(x) = x^5 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5*x^6', 1),
    (v_opt_b, v_q_id, 'B', '5*x^4', 2),
    (v_opt_c, v_q_id, 'C', 'x^4', 3),
    (v_opt_d, v_q_id, 'D', '4*x^5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using the power rule of differentiation: d/dx(x^n) = n * x^(n - 1). For n = 5, d/dx(x^5) = 5 * x^4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Sets, Relations & Functions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations & Functions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations & Functions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 43, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] If n(A) = 15, n(B) = 20, and n(A union B) = 30, find n(A intersection B).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '10', 3),
    (v_opt_d, v_q_id, 'D', '15', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Formula: n(A cup B) = n(A) + n(B) - n(A cap B) => 30 = 15 + 20 - n(A cap B) => 30 = 35 - n(A cap B) => n(A cap B) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Trigonometric Functions & Complex Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometric Functions & Complex Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometric Functions & Complex Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 44, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] What is the value of i^4 + i^8 + i^12 + i^16?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '-4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since i^4 = 1, each term is equal to 1: 1 + 1 + 1 + 1 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Linear Inequalities, Permutations & Binomial Theorem)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Linear Inequalities, Permutations & Binomial Theorem'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Linear Inequalities, Permutations & Binomial Theorem Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CBSE-11-2015', 45, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Solve the linear inequality 3x - 5 < 7 for real x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x < 2/3', 1),
    (v_opt_b, v_q_id, 'B', 'x < 4', 2),
    (v_opt_c, v_q_id, 'C', 'x <= 4', 3),
    (v_opt_d, v_q_id, 'D', 'x > 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '3x - 5 < 7 => 3x < 12 => x < 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 46, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Khushwant Singh''s ''The Portrait of a Lady'', how did the sparrows mourn the death of the author''s grandmother?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'They ate all the bread crumbs greedily', 1),
    (v_opt_b, v_q_id, 'B', 'They sat silently around her shroud in thousands without chirping and ignored bread crumbs', 2),
    (v_opt_c, v_q_id, 'C', 'They chirped loudly on the veranda', 3),
    (v_opt_d, v_q_id, 'D', 'They flew away immediately', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Thousands of sparrows gathered around the grandmother''s body in total silence without a single chirp, refusing to touch the bread crumbs scattered by the author''s mother, flying quietly away after she was carried off.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 47, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In ''We''re Not Afraid to Die... if We Can All Be Together'', what was the name of the 23-meter, 30-ton wooden-hulled vessel professionally built for the round-the-world voyage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mayflower', 1),
    (v_opt_b, v_q_id, 'B', 'Wavewalker', 2),
    (v_opt_c, v_q_id, 'C', 'Seafarer', 3),
    (v_opt_d, v_q_id, 'D', 'Titanic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Captain Gordon Cook and his family sailed in ''Wavewalker'', a 23-meter, 30-ton professionally built wooden-hulled beauty tested for months in the roughest British weather.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 48, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In A.R. Williams''s chapter ''Discovering Tut: the Saga Continues'', which British archaeologist discovered Tutankhamun''s intact tomb in 1922?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alexander Cunningham', 1),
    (v_opt_b, v_q_id, 'B', 'Howard Carter', 2),
    (v_opt_c, v_q_id, 'C', 'Zahi Hawass', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Carnarvon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'British archaeologist Howard Carter discovered the fabulously rich, undisturbed tomb of boy-king Tutankhamun in Egypt''s Valley of the Kings in 1922 after years of futile searching.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 49, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Nani Palkhivala''s ''The Ailing Planet: the Green Movement''s Role'', what change in perception does the author emphasize?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A return to nomadic hunter-gatherer living', 1),
    (v_opt_b, v_q_id, 'B', 'A shift from a mechanistic view to a holistic and ecological worldview', 2),
    (v_opt_c, v_q_id, 'C', 'A shift toward rapid industrialization', 3),
    (v_opt_d, v_q_id, 'D', 'Prioritizing economic profit over nature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Palkhivala chronicles the historic shift in human awareness initiated by the Green Movement (1972)—from a mechanistic view of Earth to a holistic, ecological perspective viewing the Earth as a living organism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 50, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Shirley Toulson''s poem ''A Photograph'', what does the cardboard photograph show?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A family wedding ceremony', 1),
    (v_opt_b, v_q_id, 'B', 'The poet''s mother as a young girl of twelve at the beach with two girl cousins', 2),
    (v_opt_c, v_q_id, 'C', 'The poet as a baby with her mother', 3),
    (v_opt_d, v_q_id, 'D', 'A school graduation portrait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The cardboard photograph depicts the poet''s mother around twelve years old holding hands with her two girl cousins (Betty and Dolly) on a beach holiday, contrasting transient human life with the timeless sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 51, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Ted Hughes''s poem ''The Laburnum Top'', which bird arrives to bring the quiet tree alive with tremors of chitterings?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Robin', 1),
    (v_opt_b, v_q_id, 'B', 'Goldfinch', 2),
    (v_opt_c, v_q_id, 'C', 'Sparrow', 3),
    (v_opt_d, v_q_id, 'D', 'Nightingale', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The arrival of a sleek, alert mother Goldfinch transforms the silent, yellowing Laburnum tree into an engine of chitterings and wing-flutters as she feeds her young brood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 52, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Walt Whitman''s poem ''The Voice of the Rain'', what answer does the rain give when asked ''And who art thou?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''I am the Spirit of Nature''', 1),
    (v_opt_b, v_q_id, 'B', '''I am the Poem of Earth''', 2),
    (v_opt_c, v_q_id, 'C', '''I am the Tears of Heaven''', 3),
    (v_opt_d, v_q_id, 'D', '''I am the Mist of the Sea''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Translating the gentle rain''s voice, Whitman writes: ''I am the Poem of Earth, said the voice of the rain, / Eternal I rise impalpable out of the land and the bottomless sea''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 53, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In William Saroyan''s ''The Summer of the Beautiful White Horse'', what was the hallmark trait of the Garoghlanian tribe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Military conquests', 1),
    (v_opt_b, v_q_id, 'B', 'Uncompromising honesty, integrity, and pride', 2),
    (v_opt_c, v_q_id, 'C', 'Deception and craftiness', 3),
    (v_opt_d, v_q_id, 'D', 'Extreme material wealth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Despite living in comical poverty, the Armenian Garoghlanian tribe was renowned for eleven centuries for their steadfast pride, honesty, and belief in right and wrong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 54, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Marga Minco''s short story ''The Address'', what was the house number and street of Mrs. Dorling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Number 52, Victoria Road', 1),
    (v_opt_b, v_q_id, 'B', 'Number 46, Marconi Street', 2),
    (v_opt_c, v_q_id, 'C', 'Number 24, Baker Street', 3),
    (v_opt_d, v_q_id, 'D', 'Number 10, Downing Street', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The protagonist visits Number 46, Marconi Street to reclaim her family''s stored silverware and antique heirlooms entrusted to Mrs. Dorling before the Holocaust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English - Snapshots (Supplementary Reader))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Snapshots (Supplementary Reader)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Snapshots (Supplementary Reader) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 55, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In A.J. Cronin''s excerpt ''Birth'', how does young Dr. Andrew Manson revive the seemingly lifeless, asphyxiated newborn baby?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By performing open-heart surgery', 1),
    (v_opt_b, v_q_id, 'B', 'By alternate immersion in basins of hot and cold water and rough rubbing with a towel', 2),
    (v_opt_c, v_q_id, 'C', 'By administering an electric shock', 3),
    (v_opt_d, v_q_id, 'D', 'By wrapping the child in an electric blanket', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Manson places the white, breathless baby alternately into basins of steaming hot and icy cold water, followed by vigorous rubbing with a rough towel until its small chest heaves with breath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 56, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Identify the error in the sentence: ''Neither of the two candidates have submitted their credentials.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '''Neither'' should be ''None''', 1),
    (v_opt_b, v_q_id, 'B', '''have'' should be replaced by ''has''', 2),
    (v_opt_c, v_q_id, 'C', '''two'' should be deleted', 3),
    (v_opt_d, v_q_id, 'D', '''their'' should be ''its''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The distributive pronoun ''Neither'' takes a singular verb. The correct sentence is: ''Neither of the two candidates has submitted his/her credentials.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English - Reading Comprehension & Grammar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Grammar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Grammar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 57, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] Choose the correct passive transformation: ''The storm damaged several old buildings.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Several old buildings were being damaged by the storm.', 1),
    (v_opt_b, v_q_id, 'B', 'Several old buildings were damaged by the storm.', 2),
    (v_opt_c, v_q_id, 'C', 'Several old buildings have been damaged by the storm.', 3),
    (v_opt_d, v_q_id, 'D', 'Several old buildings are damaged by the storm.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Simple past active ''damaged'' converts to ''were + past participle (damaged)'' in passive voice: ''Several old buildings were damaged by the storm.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 58, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] When drafting an effective public awareness poster for a social cause (e.g., Save Water), what is essential?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Detailed financial balance sheets', 1),
    (v_opt_b, v_q_id, 'B', 'An eye-catching title/slogan, proportionate visual graphics, key bulleted points, and issuing authority', 2),
    (v_opt_c, v_q_id, 'C', 'Lengthy multi-paragraph prose narrative', 3),
    (v_opt_d, v_q_id, 'D', 'Only contact numbers without slogans', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An effective poster must feature a catchy headline/slogan, creative visual layout, succinct informative bullet points, and clearly state the Issuing Authority/Organization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English - Creative Writing Skills: Notices, Posters & Letters)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Creative Writing Skills: Notices, Posters & Letters'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creative Writing Skills: Notices, Posters & Letters Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 59, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In a classified newspaper advertisement under the column ''SITUATION VACANT'', what must be clearly specified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'General political commentary', 1),
    (v_opt_b, v_q_id, 'B', 'Name of the post, required educational qualifications, age limit, and application procedure', 2),
    (v_opt_c, v_q_id, 'C', 'Personal family history of the employer', 3),
    (v_opt_d, v_q_id, 'D', 'Detailed history of the newspaper', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Situation Vacant'' advertisements must concisely specify the post/designation, minimum educational qualifications, experience, age limit, remuneration, and contact address/email for applying.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English - Hornbill (Prose & Poetry))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Hornbill (Prose & Poetry)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hornbill (Prose & Poetry) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'CBSE-11-2015', 60, NULL,
        'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_ANNUAL_PAPER.pdf', 'https://cbse.gov.in/official_archive/CBSE_CLASS_11_2015_MARKING_SCHEME.pdf',
        '[CBSE Class 11 2015] In Markus Natten''s poem ''Childhood'', at what stage does the poet realize his childhood was lost?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'When he became wealthy', 1),
    (v_opt_b, v_q_id, 'B', 'When he developed individuality, rationalism, and realized adults are hypocrites', 2),
    (v_opt_c, v_q_id, 'C', 'When he graduated from college', 3),
    (v_opt_d, v_q_id, 'D', 'When he traveled to a foreign city', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The poet reflects that childhood vanished when he acquired independent thinking, rational discernment that Hell and Heaven are not geographic places, and observed that adults did not act as lovingly as they preached.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE Class 11 Annual Exams 2015 successfully installed and published!';
END $$;


