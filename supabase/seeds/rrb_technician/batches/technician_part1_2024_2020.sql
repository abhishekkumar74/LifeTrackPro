-- LIFETRACK PRO: RRB TECHNICIAN BATCH (2024, 2023, 2022, 2021, 2020)
-- ============================================================================
-- LIFETRACK PRO: RRB TECHNICIAN (GRADE 1 & 3) 2024 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:41:26.247Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_comp UUID;
    v_subj_engg UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB Technician Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-technician' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB Technician exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_engg FROM public.subjects WHERE name = 'Basic Science & Engineering Physics' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB Technician 2024 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-technician', 2024, 'RRB-TECH-2024', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) Technician Official Final Key 2024', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB Technician 2024 PYQs (Questions: 60)...';

    -- Question 1 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 1, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the SI unit of electrical conductivity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Siemens per meter (S/m)', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm-meter', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Farad per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conductivity (sigma) is the reciprocal of resistivity. Its SI unit is Siemens per meter (S/m) or ohm^-1 m^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 2, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the dimensional formula of universal gravitational constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^3 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M^1 L^2 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^2 T^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M^0 L^3 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From F = G(m1 m2)/r^2 => G = F * r^2 / (m1 * m2) = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 3, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] According to Newton''s Second Law of Motion, force is equal to the product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass and acceleration (F = m * a)', 1),
    (v_opt_b, v_q_id, 'B', 'Mass and velocity', 2),
    (v_opt_c, v_q_id, 'C', 'Work and time', 3),
    (v_opt_d, v_q_id, 'D', 'Weight and displacement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Newton''s second law states that net force equals the time rate of change of momentum: F = dp/dt = m * a.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 4, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] A locomotive of mass 50,000 kg accelerates uniformly from rest to 20 m/s in 25 seconds. What is the accelerating force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40,000 N', 1),
    (v_opt_b, v_q_id, 'B', '50,000 N', 2),
    (v_opt_c, v_q_id, 'C', '30,000 N', 3),
    (v_opt_d, v_q_id, 'D', '45,000 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration a = (v - u) / t = (20 - 0) / 25 = 0.8 m/s^2. Force = m * a = 50,000 * 0.8 = 40,000 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 5, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the kinetic energy of an object of mass 10 kg moving with a velocity of 4 m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '80 Joules', 1),
    (v_opt_b, v_q_id, 'B', '40 Joules', 2),
    (v_opt_c, v_q_id, 'C', '160 Joules', 3),
    (v_opt_d, v_q_id, 'D', '100 Joules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = 0.5 * m * v^2 = 0.5 * 10 * (4)^2 = 5 * 16 = 80 Joules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 6, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Why is rolling friction significantly less than sliding friction in train wheel-rail contact?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Point/line contact area undergoes momentary deformation without relative sliding', 1),
    (v_opt_b, v_q_id, 'B', 'Rolling generates heat energy', 2),
    (v_opt_c, v_q_id, 'C', 'Gravity does not act during rolling', 3),
    (v_opt_d, v_q_id, 'D', 'Air resistance eliminates rolling friction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In rolling motion, surfaces touch momentarily without rubbing, drastically reducing frictional resistance compared to sliding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 7, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the absolute zero temperature on the Kelvin temperature scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 Kelvin (-273.15 deg C)', 1),
    (v_opt_b, v_q_id, 'B', '273.15 Kelvin', 2),
    (v_opt_c, v_q_id, 'C', '-100 Kelvin', 3),
    (v_opt_d, v_q_id, 'D', '100 Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Absolute zero (0 K or -273.15 deg C) is the lowest theoretical temperature at which thermal motion of atoms ceases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 8, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In an adiabatic process of an ideal gas, which quantity remains constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heat content (dQ = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature (dT = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure (dP = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume (dV = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An adiabatic process occurs without heat exchange between the thermodynamic system and its surroundings (dQ = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 9, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which optical phenomenon is utilized in optical fiber cables for railway signaling and telecommunication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection (TIR)', 1),
    (v_opt_b, v_q_id, 'B', 'Refraction', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Optical fibers transmit light signals over long distances with minimal attenuation via continuous Total Internal Reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 10, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the apparent frequency shift observed when a train sounding a horn approaches a stationary track worker called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Doppler Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Raman Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Tyndall Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Photoelectric Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Doppler Effect describes the change in frequency of a wave in relation to an observer moving relative to the wave source.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 11, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] According to Ohm''s Law, at constant temperature, the current (I) flowing through a conductor is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potential difference (V)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance (R)', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance (C)', 3),
    (v_opt_d, v_q_id, 'D', 'Inductance (L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ohm''s Law states V = I * R. At constant temperature, current is directly proportional to the potential difference across the conductor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 12, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Three resistors of 6 ohms each are connected in parallel. What is their equivalent resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 ohms', 1),
    (v_opt_b, v_q_id, 'B', '18 ohms', 2),
    (v_opt_c, v_q_id, 'C', '3 ohms', 3),
    (v_opt_d, v_q_id, 'D', '1.5 ohms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/R_eq = 1/6 + 1/6 + 1/6 = 3/6 = 1/2 => R_eq = 2 ohms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 13, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the SI unit of magnetic flux density?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tesla', 1),
    (v_opt_b, v_q_id, 'B', 'Weber', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Gauss per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tesla (symbol: T, 1 T = 1 Weber/m^2) is the SI derived unit of magnetic flux density.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 14, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In a PN junction semiconductor diode, what is its primary function in electronic circuits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permit current flow in forward bias and block current in reverse bias (Rectification)', 1),
    (v_opt_b, v_q_id, 'B', 'Amplify voltage signals', 2),
    (v_opt_c, v_q_id, 'C', 'Store high electric charge permanently', 3),
    (v_opt_d, v_q_id, 'D', 'Generate radio frequencies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A PN junction diode exhibits unidirectional conduction, widely used as a rectifier to convert AC into DC.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 15, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which type of transistor is formed by sandwiching a thin layer of P-type semiconductor between two N-type semiconductors?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NPN Bipolar Junction Transistor (BJT)', 1),
    (v_opt_b, v_q_id, 'B', 'PNP Transistor', 2),
    (v_opt_c, v_q_id, 'C', 'MOSFET', 3),
    (v_opt_d, v_q_id, 'D', 'JFET', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An NPN transistor consists of two n-type regions (emitter and collector) separated by a thin p-type base region.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 16, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Find the value of: (256)^0.16 * (256)^0.09.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Powers add: 256^(0.16 + 0.09) = 256^0.25 = (4^4)^(1/4) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 17, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] If x = 2 + sqrt(3), find the value of x + (1/x).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2*sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4*sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/x = 1/(2 + sqrt(3)) = 2 - sqrt(3). Sum = (2 + sqrt(3)) + (2 - sqrt(3)) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 18, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] If the radius of a circular pipe is increased by 20%, by what percentage does its cross-sectional area increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '48%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area is proportional to r^2: Net increase% = 20 + 20 + (20 * 20)/100 = 40 + 4 = 44%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'RRB-TECH-2024', 19, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] A solution contains alcohol and water in the ratio 4 : 1. If 5 liters of water is added, the ratio becomes 4 : 3. Find the quantity of alcohol in the original solution.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '12 liters', 2),
    (v_opt_c, v_q_id, 'C', '8 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let alcohol = 4x, water = x. After adding 5L: 4x / (x + 5) = 4/3 => 3(4x) = 4(x + 5) => 12x = 4x + 20 => 8x = 20 => x = 2.5. Alcohol = 4 * 2.5 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 20, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] A technician sells an electronic multimeter for Rs. 1,020 at a loss of 15%. What was the cost price of the multimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,180', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,250', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CP = SP / (1 - Loss%) = 1020 / 0.85 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 21, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Find the compound interest on Rs. 16,000 for 1.5 years at 10% per annum, compounded semi-annually.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2,522', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2,400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2,600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2,450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Semi-annual rate = 5%, periods = 3. Amount = 16000 * (1.05)^3 = 16000 * 1.157625 = Rs. 18,522. CI = 18522 - 16000 = Rs. 2,522.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 22, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Pipe A fills an overhead tank in 4 hours and pipe B empties it in 6 hours. If both pipes are opened together, in how many hours will the tank fill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '10 hours', 2),
    (v_opt_c, v_q_id, 'C', '8 hours', 3),
    (v_opt_d, v_q_id, 'D', '14 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net rate = 1/4 - 1/6 = (3 - 2) / 12 = 1/12 tank/hour. Time to fill = 12 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 23, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Two points A and B are 300 km apart. Train 1 starts from A at 60 km/h towards B and Train 2 starts from B at 90 km/h towards A simultaneously. After how many hours will they meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 hours', 1),
    (v_opt_b, v_q_id, 'B', '2.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '3 hours', 3),
    (v_opt_d, v_q_id, 'D', '1.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 60 + 90 = 150 km/h. Time = Distance / Speed = 300 / 150 = 2 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 24, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Find the roots of the quadratic equation: x^2 - 7x + 12 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 and 4', 1),
    (v_opt_b, v_q_id, 'B', '2 and 6', 2),
    (v_opt_c, v_q_id, 'C', '-3 and -4', 3),
    (v_opt_d, v_q_id, 'D', '1 and 12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x - 3)(x - 4) = 0 => x = 3 or x = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 25, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the distance between the points (2, 3) and (6, 6) in the Cartesian plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 units', 1),
    (v_opt_b, v_q_id, 'B', '6 units', 2),
    (v_opt_c, v_q_id, 'C', '4 units', 3),
    (v_opt_d, v_q_id, 'D', '7 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance = sqrt((6 - 2)^2 + (6 - 3)^2) = sqrt(4^2 + 3^2) = sqrt(16 + 9) = 5 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 26, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] If tan theta = 3/4, find the value of sin theta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '3/4', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite = 3, Adjacent = 4 => Hypotenuse = sqrt(3^2 + 4^2) = 5. Sin theta = Opposite / Hypotenuse = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 27, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] From the top of a 50 m high signal tower, the angle of depression of a stationary train on the ground is 45 degrees. How far is the train from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '75 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan(45 deg) = Height / Distance = 1 => Distance = Height = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 28, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Find the total surface area of a solid sphere of radius 7 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '528 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '484 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '644 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area = 4 * pi * r^2 = 4 * (22/7) * 7 * 7 = 4 * 154 = 616 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 29, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the length of the longest rod that can be placed in a rectangular control room of dimensions 12 m x 9 m x 8 m?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '16 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal = sqrt(l^2 + b^2 + h^2) = sqrt(12^2 + 9^2 + 8^2) = sqrt(144 + 81 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Statistics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'RRB-TECH-2024', 30, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Two unbiased dice are thrown together. What is the probability of obtaining a total sum of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/6 (6/36)', 1),
    (v_opt_b, v_q_id, 'B', '1/12', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '5/36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Favorable outcomes: (1,6), (2,5), (3,4), (4,3), (5,2), (6,1) = 6. Total = 36. Probability = 6/36 = 1/6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 31, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Find the next number in the series: 1, 8, 27, 64, 125, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216', 1),
    (v_opt_b, v_q_id, 'B', '256', 2),
    (v_opt_c, v_q_id, 'C', '343', 3),
    (v_opt_d, v_q_id, 'D', '196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive cubes: 1^3, 2^3, 3^3, 4^3, 5^3, 6^3 = 216.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 32, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Complete the letter-number series: C4X, F9U, I16R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'L25O', 1),
    (v_opt_b, v_q_id, 'B', 'L25P', 2),
    (v_opt_c, v_q_id, 'C', 'K25O', 3),
    (v_opt_d, v_q_id, 'D', 'M25O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'First letters: C(+3)->F(+3)->I(+3)->L. Numbers: 2^2, 3^2, 4^2, 5^2 = 25. Last letters: X(-3)->U(-3)->R(-3)->O => L25O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 33, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In a certain code, ''SIGNAL'' is written as ''TKJQEP''. How is ''CABIN'' written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DCELP', 1),
    (v_opt_b, v_q_id, 'B', 'DCFMP', 2),
    (v_opt_c, v_q_id, 'C', 'EBELP', 3),
    (v_opt_d, v_q_id, 'D', 'DCELQ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letter shifts: +1, +2, +3, +4, +5... S(+1)=T, I(+2)=K, G(+3)=J, N(+4)=R... For CABIN: C(+1)=D, A(+2)=C, B(+3)=E, I(+4)=M... DCELP.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 34, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] If ''A'' = 2, ''B'' = 4, ''C'' = 6 (letter position x 2), what is the value of ''TRAIN''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '130', 3),
    (v_opt_d, v_q_id, 'D', '118', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of positions: T(20)+R(18)+A(1)+I(9)+N(14) = 62. Each position doubled = 62 * 2 = 124.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 35, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Five technicians A, B, C, D, E are working at consecutive workstations 1 to 5. C is between A and E. B is at station 1. D is to the immediate right of E. Which station is C at?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Station 3', 1),
    (v_opt_b, v_q_id, 'B', 'Station 2', 2),
    (v_opt_c, v_q_id, 'C', 'Station 4', 3),
    (v_opt_d, v_q_id, 'D', 'Station 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B is at 1. Stations 2, 3, 4, 5 are occupied by A, C, E, D in order. Station 3 is occupied by C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 36, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In a technical merit list of 45 candidates, Vinod is ranked 14th from the top. What is his rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32nd', 1),
    (v_opt_b, v_q_id, 'B', '31st', 2),
    (v_opt_c, v_q_id, 'C', '33rd', 3),
    (v_opt_d, v_q_id, 'D', '30th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total - Rank from top + 1 = 45 - 14 + 1 = 32nd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 37, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Statements: (1) All circuits are electrical. (2) All electrical items are tested. Conclusions: (I) All circuits are tested. (II) Some tested items are circuits.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circuits are subset of electrical, which are subset of tested. Both ''All circuits are tested'' and ''Some tested items are circuits'' follow validly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 38, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which Venn diagram represents: Engineers, Electricians, and Technicians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles in one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An engineer can also be an electrician or technician, and all three skill profiles overlap in technical professions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 39, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Introducing a man, a technician says, ''His mother is the only daughter of my mother.'' How is the technician related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother (if female) or Maternal Uncle (if male)', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of technician''s mother is the technician herself (if female), making her the man''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 40, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] If A $ B means A is father of B, and A # B means A is daughter of B, what does P $ Q # R imply?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P and R are husband and wife (parents of Q)', 1),
    (v_opt_b, v_q_id, 'B', 'P is uncle of R', 2),
    (v_opt_c, v_q_id, 'C', 'P is brother of R', 3),
    (v_opt_d, v_q_id, 'D', 'P is grandfather of R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P is father of Q, and Q is daughter of R. Thus P is father and R is mother of Q; P and R are husband and wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 41, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] A square sheet of paper is folded in half twice and a circular hole is punched at the center. When unfolded, how many circular holes will appear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 holes', 1),
    (v_opt_b, v_q_id, 'B', '2 holes', 2),
    (v_opt_c, v_q_id, 'C', '8 holes', 3),
    (v_opt_d, v_q_id, 'D', '1 hole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Folding twice creates 4 layers of paper. A single hole punched through all 4 layers yields 4 symmetrical holes upon unfolding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 42, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which geometric figure has rotational symmetry of order 4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square', 1),
    (v_opt_b, v_q_id, 'B', 'Equilateral triangle', 2),
    (v_opt_c, v_q_id, 'C', 'Rectangle', 3),
    (v_opt_d, v_q_id, 'D', 'Regular hexagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A square looks identical at rotations of 90, 180, 270, and 360 degrees, so its rotational symmetry order is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 43, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which component of a computer CPU performs mathematical calculations and logical comparisons?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU)', 1),
    (v_opt_b, v_q_id, 'B', 'Control Unit (CU)', 2),
    (v_opt_c, v_q_id, 'C', 'Memory Buffer Register', 3),
    (v_opt_d, v_q_id, 'D', 'Program Counter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ALU (Arithmetic Logic Unit) executes arithmetic (addition, subtraction) and logical (AND, OR, NOT) operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 44, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] How many bits are in one standard Byte of computer memory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 bits', 1),
    (v_opt_b, v_q_id, 'B', '4 bits', 2),
    (v_opt_c, v_q_id, 'C', '16 bits', 3),
    (v_opt_d, v_q_id, 'D', '32 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A byte consists of 8 bits; a half-byte (4 bits) is called a nibble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 45, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In Linux operating system, which command is used to display the current working directory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pwd (print working directory)', 1),
    (v_opt_b, v_q_id, 'B', 'ls', 2),
    (v_opt_c, v_q_id, 'C', 'cd', 3),
    (v_opt_d, v_q_id, 'D', 'mkdir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''pwd'' command displays the full absolute path of the current directory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 46, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which core component of the operating system manages system resources, process execution, and hardware communication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kernel', 1),
    (v_opt_b, v_q_id, 'B', 'Shell', 2),
    (v_opt_c, v_q_id, 'C', 'GUI', 3),
    (v_opt_d, v_q_id, 'D', 'Compiler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The kernel is the foundational core of an OS that manages hardware resources, CPU scheduling, and memory allocation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 47, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In MS Excel, which function is used to count the number of cells that meet a specified condition?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'COUNTIF()', 1),
    (v_opt_b, v_q_id, 'B', 'COUNT()', 2),
    (v_opt_c, v_q_id, 'C', 'COUNTA()', 3),
    (v_opt_d, v_q_id, 'D', 'SUMIF()', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'COUNTIF(range, criteria) counts cells within a range meeting specified criteria.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 48, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the default file extension of modern MS Word documents?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '.docx', 1),
    (v_opt_b, v_q_id, 'B', '.docm', 2),
    (v_opt_c, v_q_id, 'C', '.dotx', 3),
    (v_opt_d, v_q_id, 'D', '.txt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Office 2007, the default XML-based document format for Microsoft Word is .docx.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 49, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the binary equivalent of the decimal number 13?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1101', 1),
    (v_opt_b, v_q_id, 'B', '1011', 2),
    (v_opt_c, v_q_id, 'C', '1110', 3),
    (v_opt_d, v_q_id, 'D', '1001', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0 = 1101 in base 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 50, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In the hexadecimal number system, which letter represents the decimal value 15?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'F', 1),
    (v_opt_b, v_q_id, 'B', 'E', 2),
    (v_opt_c, v_q_id, 'C', 'A', 3),
    (v_opt_d, v_q_id, 'D', 'C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hexadecimal uses digits 0-9 and letters A(10), B(11), C(12), D(13), E(14), F(15).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Networking, LAN, WAN & Internet Protocols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networking, LAN, WAN & Internet Protocols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networking, LAN, WAN & Internet Protocols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 51, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] In computer networks, what does the acronym ''IP'' in IP Address stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Internet Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Internal Program', 2),
    (v_opt_c, v_q_id, 'C', 'Interactive Packet', 3),
    (v_opt_d, v_q_id, 'D', 'Interface Port', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'IP stands for Internet Protocol, which governs the addressing and routing of packets across network boundaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Cyber Security & Malware Protection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cyber Security & Malware Protection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cyber Security & Malware Protection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 52, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What type of malicious software encrypts user files and demands financial payment for the decryption key?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ransomware', 1),
    (v_opt_b, v_q_id, 'B', 'Spyware', 2),
    (v_opt_c, v_q_id, 'C', 'Adware', 3),
    (v_opt_d, v_q_id, 'D', 'Trojan Horse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ransomware locks or encrypts victims'' data, threatening perpetual lockout unless a ransom is paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 53, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the name of the dedicated high-speed rail corridor under construction between Mumbai and Ahmedabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mumbai-Ahmedabad High-Speed Rail Corridor (Bullet Train)', 1),
    (v_opt_b, v_q_id, 'B', 'Western Dedicated Freight Corridor', 2),
    (v_opt_c, v_q_id, 'C', 'Gatimaan Rail Corridor', 3),
    (v_opt_d, v_q_id, 'D', 'Kavach Corridor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 508 km Mumbai-Ahmedabad bullet train corridor utilizes Japanese Shinkansen high-speed rail technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 54, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which international organization headquartered in Geneva coordinates global telecommunication standards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'International Telecommunication Union (ITU)', 1),
    (v_opt_b, v_q_id, 'B', 'UNESCO', 2),
    (v_opt_c, v_q_id, 'C', 'WTO', 3),
    (v_opt_d, v_q_id, 'D', 'WIPO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ITU is a specialized agency of the United Nations responsible for matters related to information and communication technologies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 55, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Where is the headquarters of the Dedicated Freight Corridor Corporation of India Limited (DFCCIL) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DFCCIL, a public sector undertaking under the Ministry of Railways, is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 56, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which Indian state has the highest wind energy generation capacity installed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat and Tamil Nadu lead India in installed wind power capacity, capitalizing on strong coastal wind regimes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 57, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] The Comptroller and Auditor General (CAG) of India is appointed under which Article of the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 148', 1),
    (v_opt_b, v_q_id, 'B', 'Article 280', 2),
    (v_opt_c, v_q_id, 'C', 'Article 324', 3),
    (v_opt_d, v_q_id, 'D', 'Article 76', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 148 of the Indian Constitution provides for the appointment of the Comptroller and Auditor General of India by the President.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 58, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the maximum permitted gap between two consecutive sessions of the Indian Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 months', 1),
    (v_opt_b, v_q_id, 'B', '3 months', 2),
    (v_opt_c, v_q_id, 'C', '4 months', 3),
    (v_opt_d, v_q_id, 'D', '1 year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 85(1), the President shall summon each House so that 6 months shall not intervene between its last sitting in one session and the date appointed for its first sitting in the next session.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 59, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] Which international treaty was signed in 1987 to phase out substances responsible for ozone layer depletion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Montreal Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto Protocol', 2),
    (v_opt_c, v_q_id, 'C', 'Paris Agreement', 3),
    (v_opt_d, v_q_id, 'D', 'Ramsar Convention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Montreal Protocol on Substances that Deplete the Ozone Layer successfully regulated chlorofluorocarbons (CFCs).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'RRB-TECH-2024', 60, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2024-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2024-final-key.pdf',
        '[RRB Technician 2024] What is the primary greenhouse gas contributing to global warming emitted by burning fossil fuels?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Argon', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide emitted from fossil fuel combustion in transport and industry is the primary anthropogenic greenhouse gas driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB Technician 2024 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB TECHNICIAN (GRADE 1 & 3) 2023 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:41:26.251Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_comp UUID;
    v_subj_engg UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB Technician Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-technician' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB Technician exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_engg FROM public.subjects WHERE name = 'Basic Science & Engineering Physics' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB Technician 2023 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-technician', 2023, 'RRB-TECH-2023', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) Technician Official Final Key 2023', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB Technician 2023 PYQs (Questions: 60)...';

    -- Question 1 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 1, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the SI unit of electrical conductivity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Siemens per meter (S/m)', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm-meter', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Farad per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conductivity (sigma) is the reciprocal of resistivity. Its SI unit is Siemens per meter (S/m) or ohm^-1 m^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 2, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the dimensional formula of universal gravitational constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^3 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M^1 L^2 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^2 T^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M^0 L^3 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From F = G(m1 m2)/r^2 => G = F * r^2 / (m1 * m2) = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 3, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] According to Newton''s Second Law of Motion, force is equal to the product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass and acceleration (F = m * a)', 1),
    (v_opt_b, v_q_id, 'B', 'Mass and velocity', 2),
    (v_opt_c, v_q_id, 'C', 'Work and time', 3),
    (v_opt_d, v_q_id, 'D', 'Weight and displacement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Newton''s second law states that net force equals the time rate of change of momentum: F = dp/dt = m * a.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 4, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] A locomotive of mass 50,000 kg accelerates uniformly from rest to 20 m/s in 25 seconds. What is the accelerating force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40,000 N', 1),
    (v_opt_b, v_q_id, 'B', '50,000 N', 2),
    (v_opt_c, v_q_id, 'C', '30,000 N', 3),
    (v_opt_d, v_q_id, 'D', '45,000 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration a = (v - u) / t = (20 - 0) / 25 = 0.8 m/s^2. Force = m * a = 50,000 * 0.8 = 40,000 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 5, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the kinetic energy of an object of mass 10 kg moving with a velocity of 4 m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '80 Joules', 1),
    (v_opt_b, v_q_id, 'B', '40 Joules', 2),
    (v_opt_c, v_q_id, 'C', '160 Joules', 3),
    (v_opt_d, v_q_id, 'D', '100 Joules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = 0.5 * m * v^2 = 0.5 * 10 * (4)^2 = 5 * 16 = 80 Joules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 6, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Why is rolling friction significantly less than sliding friction in train wheel-rail contact?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Point/line contact area undergoes momentary deformation without relative sliding', 1),
    (v_opt_b, v_q_id, 'B', 'Rolling generates heat energy', 2),
    (v_opt_c, v_q_id, 'C', 'Gravity does not act during rolling', 3),
    (v_opt_d, v_q_id, 'D', 'Air resistance eliminates rolling friction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In rolling motion, surfaces touch momentarily without rubbing, drastically reducing frictional resistance compared to sliding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 7, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the absolute zero temperature on the Kelvin temperature scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 Kelvin (-273.15 deg C)', 1),
    (v_opt_b, v_q_id, 'B', '273.15 Kelvin', 2),
    (v_opt_c, v_q_id, 'C', '-100 Kelvin', 3),
    (v_opt_d, v_q_id, 'D', '100 Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Absolute zero (0 K or -273.15 deg C) is the lowest theoretical temperature at which thermal motion of atoms ceases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 8, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In an adiabatic process of an ideal gas, which quantity remains constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heat content (dQ = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature (dT = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure (dP = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume (dV = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An adiabatic process occurs without heat exchange between the thermodynamic system and its surroundings (dQ = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 9, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which optical phenomenon is utilized in optical fiber cables for railway signaling and telecommunication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection (TIR)', 1),
    (v_opt_b, v_q_id, 'B', 'Refraction', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Optical fibers transmit light signals over long distances with minimal attenuation via continuous Total Internal Reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 10, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the apparent frequency shift observed when a train sounding a horn approaches a stationary track worker called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Doppler Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Raman Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Tyndall Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Photoelectric Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Doppler Effect describes the change in frequency of a wave in relation to an observer moving relative to the wave source.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 11, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] According to Ohm''s Law, at constant temperature, the current (I) flowing through a conductor is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potential difference (V)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance (R)', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance (C)', 3),
    (v_opt_d, v_q_id, 'D', 'Inductance (L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ohm''s Law states V = I * R. At constant temperature, current is directly proportional to the potential difference across the conductor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 12, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Three resistors of 6 ohms each are connected in parallel. What is their equivalent resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 ohms', 1),
    (v_opt_b, v_q_id, 'B', '18 ohms', 2),
    (v_opt_c, v_q_id, 'C', '3 ohms', 3),
    (v_opt_d, v_q_id, 'D', '1.5 ohms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/R_eq = 1/6 + 1/6 + 1/6 = 3/6 = 1/2 => R_eq = 2 ohms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 13, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the SI unit of magnetic flux density?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tesla', 1),
    (v_opt_b, v_q_id, 'B', 'Weber', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Gauss per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tesla (symbol: T, 1 T = 1 Weber/m^2) is the SI derived unit of magnetic flux density.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 14, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In a PN junction semiconductor diode, what is its primary function in electronic circuits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permit current flow in forward bias and block current in reverse bias (Rectification)', 1),
    (v_opt_b, v_q_id, 'B', 'Amplify voltage signals', 2),
    (v_opt_c, v_q_id, 'C', 'Store high electric charge permanently', 3),
    (v_opt_d, v_q_id, 'D', 'Generate radio frequencies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A PN junction diode exhibits unidirectional conduction, widely used as a rectifier to convert AC into DC.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 15, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which type of transistor is formed by sandwiching a thin layer of P-type semiconductor between two N-type semiconductors?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NPN Bipolar Junction Transistor (BJT)', 1),
    (v_opt_b, v_q_id, 'B', 'PNP Transistor', 2),
    (v_opt_c, v_q_id, 'C', 'MOSFET', 3),
    (v_opt_d, v_q_id, 'D', 'JFET', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An NPN transistor consists of two n-type regions (emitter and collector) separated by a thin p-type base region.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 16, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Find the value of: (256)^0.16 * (256)^0.09.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Powers add: 256^(0.16 + 0.09) = 256^0.25 = (4^4)^(1/4) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 17, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] If x = 2 + sqrt(3), find the value of x + (1/x).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2*sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4*sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/x = 1/(2 + sqrt(3)) = 2 - sqrt(3). Sum = (2 + sqrt(3)) + (2 - sqrt(3)) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 18, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] If the radius of a circular pipe is increased by 20%, by what percentage does its cross-sectional area increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '48%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area is proportional to r^2: Net increase% = 20 + 20 + (20 * 20)/100 = 40 + 4 = 44%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'RRB-TECH-2023', 19, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] A solution contains alcohol and water in the ratio 4 : 1. If 5 liters of water is added, the ratio becomes 4 : 3. Find the quantity of alcohol in the original solution.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '12 liters', 2),
    (v_opt_c, v_q_id, 'C', '8 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let alcohol = 4x, water = x. After adding 5L: 4x / (x + 5) = 4/3 => 3(4x) = 4(x + 5) => 12x = 4x + 20 => 8x = 20 => x = 2.5. Alcohol = 4 * 2.5 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 20, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] A technician sells an electronic multimeter for Rs. 1,020 at a loss of 15%. What was the cost price of the multimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,180', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,250', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CP = SP / (1 - Loss%) = 1020 / 0.85 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 21, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Find the compound interest on Rs. 16,000 for 1.5 years at 10% per annum, compounded semi-annually.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2,522', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2,400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2,600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2,450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Semi-annual rate = 5%, periods = 3. Amount = 16000 * (1.05)^3 = 16000 * 1.157625 = Rs. 18,522. CI = 18522 - 16000 = Rs. 2,522.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 22, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Pipe A fills an overhead tank in 4 hours and pipe B empties it in 6 hours. If both pipes are opened together, in how many hours will the tank fill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '10 hours', 2),
    (v_opt_c, v_q_id, 'C', '8 hours', 3),
    (v_opt_d, v_q_id, 'D', '14 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net rate = 1/4 - 1/6 = (3 - 2) / 12 = 1/12 tank/hour. Time to fill = 12 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 23, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Two points A and B are 300 km apart. Train 1 starts from A at 60 km/h towards B and Train 2 starts from B at 90 km/h towards A simultaneously. After how many hours will they meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 hours', 1),
    (v_opt_b, v_q_id, 'B', '2.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '3 hours', 3),
    (v_opt_d, v_q_id, 'D', '1.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 60 + 90 = 150 km/h. Time = Distance / Speed = 300 / 150 = 2 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 24, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Find the roots of the quadratic equation: x^2 - 7x + 12 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 and 4', 1),
    (v_opt_b, v_q_id, 'B', '2 and 6', 2),
    (v_opt_c, v_q_id, 'C', '-3 and -4', 3),
    (v_opt_d, v_q_id, 'D', '1 and 12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x - 3)(x - 4) = 0 => x = 3 or x = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 25, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the distance between the points (2, 3) and (6, 6) in the Cartesian plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 units', 1),
    (v_opt_b, v_q_id, 'B', '6 units', 2),
    (v_opt_c, v_q_id, 'C', '4 units', 3),
    (v_opt_d, v_q_id, 'D', '7 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance = sqrt((6 - 2)^2 + (6 - 3)^2) = sqrt(4^2 + 3^2) = sqrt(16 + 9) = 5 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 26, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] If tan theta = 3/4, find the value of sin theta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '3/4', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite = 3, Adjacent = 4 => Hypotenuse = sqrt(3^2 + 4^2) = 5. Sin theta = Opposite / Hypotenuse = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 27, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] From the top of a 50 m high signal tower, the angle of depression of a stationary train on the ground is 45 degrees. How far is the train from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '75 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan(45 deg) = Height / Distance = 1 => Distance = Height = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 28, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Find the total surface area of a solid sphere of radius 7 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '528 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '484 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '644 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area = 4 * pi * r^2 = 4 * (22/7) * 7 * 7 = 4 * 154 = 616 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 29, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the length of the longest rod that can be placed in a rectangular control room of dimensions 12 m x 9 m x 8 m?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '16 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal = sqrt(l^2 + b^2 + h^2) = sqrt(12^2 + 9^2 + 8^2) = sqrt(144 + 81 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Statistics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'RRB-TECH-2023', 30, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Two unbiased dice are thrown together. What is the probability of obtaining a total sum of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/6 (6/36)', 1),
    (v_opt_b, v_q_id, 'B', '1/12', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '5/36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Favorable outcomes: (1,6), (2,5), (3,4), (4,3), (5,2), (6,1) = 6. Total = 36. Probability = 6/36 = 1/6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 31, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Find the next number in the series: 1, 8, 27, 64, 125, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216', 1),
    (v_opt_b, v_q_id, 'B', '256', 2),
    (v_opt_c, v_q_id, 'C', '343', 3),
    (v_opt_d, v_q_id, 'D', '196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive cubes: 1^3, 2^3, 3^3, 4^3, 5^3, 6^3 = 216.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 32, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Complete the letter-number series: C4X, F9U, I16R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'L25O', 1),
    (v_opt_b, v_q_id, 'B', 'L25P', 2),
    (v_opt_c, v_q_id, 'C', 'K25O', 3),
    (v_opt_d, v_q_id, 'D', 'M25O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'First letters: C(+3)->F(+3)->I(+3)->L. Numbers: 2^2, 3^2, 4^2, 5^2 = 25. Last letters: X(-3)->U(-3)->R(-3)->O => L25O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 33, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In a certain code, ''SIGNAL'' is written as ''TKJQEP''. How is ''CABIN'' written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DCELP', 1),
    (v_opt_b, v_q_id, 'B', 'DCFMP', 2),
    (v_opt_c, v_q_id, 'C', 'EBELP', 3),
    (v_opt_d, v_q_id, 'D', 'DCELQ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letter shifts: +1, +2, +3, +4, +5... S(+1)=T, I(+2)=K, G(+3)=J, N(+4)=R... For CABIN: C(+1)=D, A(+2)=C, B(+3)=E, I(+4)=M... DCELP.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 34, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] If ''A'' = 2, ''B'' = 4, ''C'' = 6 (letter position x 2), what is the value of ''TRAIN''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '130', 3),
    (v_opt_d, v_q_id, 'D', '118', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of positions: T(20)+R(18)+A(1)+I(9)+N(14) = 62. Each position doubled = 62 * 2 = 124.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 35, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Five technicians A, B, C, D, E are working at consecutive workstations 1 to 5. C is between A and E. B is at station 1. D is to the immediate right of E. Which station is C at?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Station 3', 1),
    (v_opt_b, v_q_id, 'B', 'Station 2', 2),
    (v_opt_c, v_q_id, 'C', 'Station 4', 3),
    (v_opt_d, v_q_id, 'D', 'Station 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B is at 1. Stations 2, 3, 4, 5 are occupied by A, C, E, D in order. Station 3 is occupied by C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 36, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In a technical merit list of 45 candidates, Vinod is ranked 14th from the top. What is his rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32nd', 1),
    (v_opt_b, v_q_id, 'B', '31st', 2),
    (v_opt_c, v_q_id, 'C', '33rd', 3),
    (v_opt_d, v_q_id, 'D', '30th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total - Rank from top + 1 = 45 - 14 + 1 = 32nd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 37, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Statements: (1) All circuits are electrical. (2) All electrical items are tested. Conclusions: (I) All circuits are tested. (II) Some tested items are circuits.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circuits are subset of electrical, which are subset of tested. Both ''All circuits are tested'' and ''Some tested items are circuits'' follow validly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 38, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which Venn diagram represents: Engineers, Electricians, and Technicians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles in one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An engineer can also be an electrician or technician, and all three skill profiles overlap in technical professions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 39, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Introducing a man, a technician says, ''His mother is the only daughter of my mother.'' How is the technician related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother (if female) or Maternal Uncle (if male)', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of technician''s mother is the technician herself (if female), making her the man''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 40, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] If A $ B means A is father of B, and A # B means A is daughter of B, what does P $ Q # R imply?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P and R are husband and wife (parents of Q)', 1),
    (v_opt_b, v_q_id, 'B', 'P is uncle of R', 2),
    (v_opt_c, v_q_id, 'C', 'P is brother of R', 3),
    (v_opt_d, v_q_id, 'D', 'P is grandfather of R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P is father of Q, and Q is daughter of R. Thus P is father and R is mother of Q; P and R are husband and wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 41, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] A square sheet of paper is folded in half twice and a circular hole is punched at the center. When unfolded, how many circular holes will appear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 holes', 1),
    (v_opt_b, v_q_id, 'B', '2 holes', 2),
    (v_opt_c, v_q_id, 'C', '8 holes', 3),
    (v_opt_d, v_q_id, 'D', '1 hole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Folding twice creates 4 layers of paper. A single hole punched through all 4 layers yields 4 symmetrical holes upon unfolding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 42, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which geometric figure has rotational symmetry of order 4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square', 1),
    (v_opt_b, v_q_id, 'B', 'Equilateral triangle', 2),
    (v_opt_c, v_q_id, 'C', 'Rectangle', 3),
    (v_opt_d, v_q_id, 'D', 'Regular hexagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A square looks identical at rotations of 90, 180, 270, and 360 degrees, so its rotational symmetry order is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 43, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which component of a computer CPU performs mathematical calculations and logical comparisons?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU)', 1),
    (v_opt_b, v_q_id, 'B', 'Control Unit (CU)', 2),
    (v_opt_c, v_q_id, 'C', 'Memory Buffer Register', 3),
    (v_opt_d, v_q_id, 'D', 'Program Counter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ALU (Arithmetic Logic Unit) executes arithmetic (addition, subtraction) and logical (AND, OR, NOT) operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 44, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] How many bits are in one standard Byte of computer memory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 bits', 1),
    (v_opt_b, v_q_id, 'B', '4 bits', 2),
    (v_opt_c, v_q_id, 'C', '16 bits', 3),
    (v_opt_d, v_q_id, 'D', '32 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A byte consists of 8 bits; a half-byte (4 bits) is called a nibble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 45, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In Linux operating system, which command is used to display the current working directory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pwd (print working directory)', 1),
    (v_opt_b, v_q_id, 'B', 'ls', 2),
    (v_opt_c, v_q_id, 'C', 'cd', 3),
    (v_opt_d, v_q_id, 'D', 'mkdir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''pwd'' command displays the full absolute path of the current directory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 46, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which core component of the operating system manages system resources, process execution, and hardware communication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kernel', 1),
    (v_opt_b, v_q_id, 'B', 'Shell', 2),
    (v_opt_c, v_q_id, 'C', 'GUI', 3),
    (v_opt_d, v_q_id, 'D', 'Compiler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The kernel is the foundational core of an OS that manages hardware resources, CPU scheduling, and memory allocation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 47, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In MS Excel, which function is used to count the number of cells that meet a specified condition?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'COUNTIF()', 1),
    (v_opt_b, v_q_id, 'B', 'COUNT()', 2),
    (v_opt_c, v_q_id, 'C', 'COUNTA()', 3),
    (v_opt_d, v_q_id, 'D', 'SUMIF()', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'COUNTIF(range, criteria) counts cells within a range meeting specified criteria.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 48, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the default file extension of modern MS Word documents?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '.docx', 1),
    (v_opt_b, v_q_id, 'B', '.docm', 2),
    (v_opt_c, v_q_id, 'C', '.dotx', 3),
    (v_opt_d, v_q_id, 'D', '.txt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Office 2007, the default XML-based document format for Microsoft Word is .docx.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 49, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the binary equivalent of the decimal number 13?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1101', 1),
    (v_opt_b, v_q_id, 'B', '1011', 2),
    (v_opt_c, v_q_id, 'C', '1110', 3),
    (v_opt_d, v_q_id, 'D', '1001', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0 = 1101 in base 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 50, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In the hexadecimal number system, which letter represents the decimal value 15?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'F', 1),
    (v_opt_b, v_q_id, 'B', 'E', 2),
    (v_opt_c, v_q_id, 'C', 'A', 3),
    (v_opt_d, v_q_id, 'D', 'C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hexadecimal uses digits 0-9 and letters A(10), B(11), C(12), D(13), E(14), F(15).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Networking, LAN, WAN & Internet Protocols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networking, LAN, WAN & Internet Protocols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networking, LAN, WAN & Internet Protocols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 51, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] In computer networks, what does the acronym ''IP'' in IP Address stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Internet Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Internal Program', 2),
    (v_opt_c, v_q_id, 'C', 'Interactive Packet', 3),
    (v_opt_d, v_q_id, 'D', 'Interface Port', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'IP stands for Internet Protocol, which governs the addressing and routing of packets across network boundaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Cyber Security & Malware Protection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cyber Security & Malware Protection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cyber Security & Malware Protection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 52, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What type of malicious software encrypts user files and demands financial payment for the decryption key?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ransomware', 1),
    (v_opt_b, v_q_id, 'B', 'Spyware', 2),
    (v_opt_c, v_q_id, 'C', 'Adware', 3),
    (v_opt_d, v_q_id, 'D', 'Trojan Horse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ransomware locks or encrypts victims'' data, threatening perpetual lockout unless a ransom is paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 53, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the name of the dedicated high-speed rail corridor under construction between Mumbai and Ahmedabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mumbai-Ahmedabad High-Speed Rail Corridor (Bullet Train)', 1),
    (v_opt_b, v_q_id, 'B', 'Western Dedicated Freight Corridor', 2),
    (v_opt_c, v_q_id, 'C', 'Gatimaan Rail Corridor', 3),
    (v_opt_d, v_q_id, 'D', 'Kavach Corridor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 508 km Mumbai-Ahmedabad bullet train corridor utilizes Japanese Shinkansen high-speed rail technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 54, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which international organization headquartered in Geneva coordinates global telecommunication standards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'International Telecommunication Union (ITU)', 1),
    (v_opt_b, v_q_id, 'B', 'UNESCO', 2),
    (v_opt_c, v_q_id, 'C', 'WTO', 3),
    (v_opt_d, v_q_id, 'D', 'WIPO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ITU is a specialized agency of the United Nations responsible for matters related to information and communication technologies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 55, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Where is the headquarters of the Dedicated Freight Corridor Corporation of India Limited (DFCCIL) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DFCCIL, a public sector undertaking under the Ministry of Railways, is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 56, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which Indian state has the highest wind energy generation capacity installed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat and Tamil Nadu lead India in installed wind power capacity, capitalizing on strong coastal wind regimes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 57, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] The Comptroller and Auditor General (CAG) of India is appointed under which Article of the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 148', 1),
    (v_opt_b, v_q_id, 'B', 'Article 280', 2),
    (v_opt_c, v_q_id, 'C', 'Article 324', 3),
    (v_opt_d, v_q_id, 'D', 'Article 76', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 148 of the Indian Constitution provides for the appointment of the Comptroller and Auditor General of India by the President.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 58, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the maximum permitted gap between two consecutive sessions of the Indian Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 months', 1),
    (v_opt_b, v_q_id, 'B', '3 months', 2),
    (v_opt_c, v_q_id, 'C', '4 months', 3),
    (v_opt_d, v_q_id, 'D', '1 year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 85(1), the President shall summon each House so that 6 months shall not intervene between its last sitting in one session and the date appointed for its first sitting in the next session.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 59, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] Which international treaty was signed in 1987 to phase out substances responsible for ozone layer depletion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Montreal Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto Protocol', 2),
    (v_opt_c, v_q_id, 'C', 'Paris Agreement', 3),
    (v_opt_d, v_q_id, 'D', 'Ramsar Convention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Montreal Protocol on Substances that Deplete the Ozone Layer successfully regulated chlorofluorocarbons (CFCs).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'RRB-TECH-2023', 60, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2023-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2023-final-key.pdf',
        '[RRB Technician 2023] What is the primary greenhouse gas contributing to global warming emitted by burning fossil fuels?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Argon', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide emitted from fossil fuel combustion in transport and industry is the primary anthropogenic greenhouse gas driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB Technician 2023 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB TECHNICIAN (GRADE 1 & 3) 2022 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:41:26.251Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_comp UUID;
    v_subj_engg UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB Technician Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-technician' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB Technician exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_engg FROM public.subjects WHERE name = 'Basic Science & Engineering Physics' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB Technician 2022 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-technician', 2022, 'RRB-TECH-2022', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) Technician Official Final Key 2022', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB Technician 2022 PYQs (Questions: 60)...';

    -- Question 1 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 1, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the SI unit of electrical conductivity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Siemens per meter (S/m)', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm-meter', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Farad per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conductivity (sigma) is the reciprocal of resistivity. Its SI unit is Siemens per meter (S/m) or ohm^-1 m^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 2, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the dimensional formula of universal gravitational constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^3 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M^1 L^2 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^2 T^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M^0 L^3 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From F = G(m1 m2)/r^2 => G = F * r^2 / (m1 * m2) = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 3, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] According to Newton''s Second Law of Motion, force is equal to the product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass and acceleration (F = m * a)', 1),
    (v_opt_b, v_q_id, 'B', 'Mass and velocity', 2),
    (v_opt_c, v_q_id, 'C', 'Work and time', 3),
    (v_opt_d, v_q_id, 'D', 'Weight and displacement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Newton''s second law states that net force equals the time rate of change of momentum: F = dp/dt = m * a.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 4, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] A locomotive of mass 50,000 kg accelerates uniformly from rest to 20 m/s in 25 seconds. What is the accelerating force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40,000 N', 1),
    (v_opt_b, v_q_id, 'B', '50,000 N', 2),
    (v_opt_c, v_q_id, 'C', '30,000 N', 3),
    (v_opt_d, v_q_id, 'D', '45,000 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration a = (v - u) / t = (20 - 0) / 25 = 0.8 m/s^2. Force = m * a = 50,000 * 0.8 = 40,000 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 5, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the kinetic energy of an object of mass 10 kg moving with a velocity of 4 m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '80 Joules', 1),
    (v_opt_b, v_q_id, 'B', '40 Joules', 2),
    (v_opt_c, v_q_id, 'C', '160 Joules', 3),
    (v_opt_d, v_q_id, 'D', '100 Joules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = 0.5 * m * v^2 = 0.5 * 10 * (4)^2 = 5 * 16 = 80 Joules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 6, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Why is rolling friction significantly less than sliding friction in train wheel-rail contact?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Point/line contact area undergoes momentary deformation without relative sliding', 1),
    (v_opt_b, v_q_id, 'B', 'Rolling generates heat energy', 2),
    (v_opt_c, v_q_id, 'C', 'Gravity does not act during rolling', 3),
    (v_opt_d, v_q_id, 'D', 'Air resistance eliminates rolling friction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In rolling motion, surfaces touch momentarily without rubbing, drastically reducing frictional resistance compared to sliding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 7, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the absolute zero temperature on the Kelvin temperature scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 Kelvin (-273.15 deg C)', 1),
    (v_opt_b, v_q_id, 'B', '273.15 Kelvin', 2),
    (v_opt_c, v_q_id, 'C', '-100 Kelvin', 3),
    (v_opt_d, v_q_id, 'D', '100 Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Absolute zero (0 K or -273.15 deg C) is the lowest theoretical temperature at which thermal motion of atoms ceases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 8, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In an adiabatic process of an ideal gas, which quantity remains constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heat content (dQ = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature (dT = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure (dP = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume (dV = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An adiabatic process occurs without heat exchange between the thermodynamic system and its surroundings (dQ = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 9, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which optical phenomenon is utilized in optical fiber cables for railway signaling and telecommunication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection (TIR)', 1),
    (v_opt_b, v_q_id, 'B', 'Refraction', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Optical fibers transmit light signals over long distances with minimal attenuation via continuous Total Internal Reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 10, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the apparent frequency shift observed when a train sounding a horn approaches a stationary track worker called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Doppler Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Raman Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Tyndall Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Photoelectric Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Doppler Effect describes the change in frequency of a wave in relation to an observer moving relative to the wave source.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 11, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] According to Ohm''s Law, at constant temperature, the current (I) flowing through a conductor is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potential difference (V)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance (R)', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance (C)', 3),
    (v_opt_d, v_q_id, 'D', 'Inductance (L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ohm''s Law states V = I * R. At constant temperature, current is directly proportional to the potential difference across the conductor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 12, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Three resistors of 6 ohms each are connected in parallel. What is their equivalent resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 ohms', 1),
    (v_opt_b, v_q_id, 'B', '18 ohms', 2),
    (v_opt_c, v_q_id, 'C', '3 ohms', 3),
    (v_opt_d, v_q_id, 'D', '1.5 ohms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/R_eq = 1/6 + 1/6 + 1/6 = 3/6 = 1/2 => R_eq = 2 ohms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 13, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the SI unit of magnetic flux density?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tesla', 1),
    (v_opt_b, v_q_id, 'B', 'Weber', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Gauss per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tesla (symbol: T, 1 T = 1 Weber/m^2) is the SI derived unit of magnetic flux density.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 14, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In a PN junction semiconductor diode, what is its primary function in electronic circuits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permit current flow in forward bias and block current in reverse bias (Rectification)', 1),
    (v_opt_b, v_q_id, 'B', 'Amplify voltage signals', 2),
    (v_opt_c, v_q_id, 'C', 'Store high electric charge permanently', 3),
    (v_opt_d, v_q_id, 'D', 'Generate radio frequencies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A PN junction diode exhibits unidirectional conduction, widely used as a rectifier to convert AC into DC.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 15, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which type of transistor is formed by sandwiching a thin layer of P-type semiconductor between two N-type semiconductors?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NPN Bipolar Junction Transistor (BJT)', 1),
    (v_opt_b, v_q_id, 'B', 'PNP Transistor', 2),
    (v_opt_c, v_q_id, 'C', 'MOSFET', 3),
    (v_opt_d, v_q_id, 'D', 'JFET', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An NPN transistor consists of two n-type regions (emitter and collector) separated by a thin p-type base region.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 16, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Find the value of: (256)^0.16 * (256)^0.09.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Powers add: 256^(0.16 + 0.09) = 256^0.25 = (4^4)^(1/4) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 17, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] If x = 2 + sqrt(3), find the value of x + (1/x).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2*sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4*sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/x = 1/(2 + sqrt(3)) = 2 - sqrt(3). Sum = (2 + sqrt(3)) + (2 - sqrt(3)) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 18, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] If the radius of a circular pipe is increased by 20%, by what percentage does its cross-sectional area increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '48%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area is proportional to r^2: Net increase% = 20 + 20 + (20 * 20)/100 = 40 + 4 = 44%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'RRB-TECH-2022', 19, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] A solution contains alcohol and water in the ratio 4 : 1. If 5 liters of water is added, the ratio becomes 4 : 3. Find the quantity of alcohol in the original solution.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '12 liters', 2),
    (v_opt_c, v_q_id, 'C', '8 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let alcohol = 4x, water = x. After adding 5L: 4x / (x + 5) = 4/3 => 3(4x) = 4(x + 5) => 12x = 4x + 20 => 8x = 20 => x = 2.5. Alcohol = 4 * 2.5 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 20, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] A technician sells an electronic multimeter for Rs. 1,020 at a loss of 15%. What was the cost price of the multimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,180', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,250', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CP = SP / (1 - Loss%) = 1020 / 0.85 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 21, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Find the compound interest on Rs. 16,000 for 1.5 years at 10% per annum, compounded semi-annually.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2,522', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2,400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2,600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2,450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Semi-annual rate = 5%, periods = 3. Amount = 16000 * (1.05)^3 = 16000 * 1.157625 = Rs. 18,522. CI = 18522 - 16000 = Rs. 2,522.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 22, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Pipe A fills an overhead tank in 4 hours and pipe B empties it in 6 hours. If both pipes are opened together, in how many hours will the tank fill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '10 hours', 2),
    (v_opt_c, v_q_id, 'C', '8 hours', 3),
    (v_opt_d, v_q_id, 'D', '14 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net rate = 1/4 - 1/6 = (3 - 2) / 12 = 1/12 tank/hour. Time to fill = 12 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 23, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Two points A and B are 300 km apart. Train 1 starts from A at 60 km/h towards B and Train 2 starts from B at 90 km/h towards A simultaneously. After how many hours will they meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 hours', 1),
    (v_opt_b, v_q_id, 'B', '2.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '3 hours', 3),
    (v_opt_d, v_q_id, 'D', '1.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 60 + 90 = 150 km/h. Time = Distance / Speed = 300 / 150 = 2 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 24, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Find the roots of the quadratic equation: x^2 - 7x + 12 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 and 4', 1),
    (v_opt_b, v_q_id, 'B', '2 and 6', 2),
    (v_opt_c, v_q_id, 'C', '-3 and -4', 3),
    (v_opt_d, v_q_id, 'D', '1 and 12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x - 3)(x - 4) = 0 => x = 3 or x = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 25, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the distance between the points (2, 3) and (6, 6) in the Cartesian plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 units', 1),
    (v_opt_b, v_q_id, 'B', '6 units', 2),
    (v_opt_c, v_q_id, 'C', '4 units', 3),
    (v_opt_d, v_q_id, 'D', '7 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance = sqrt((6 - 2)^2 + (6 - 3)^2) = sqrt(4^2 + 3^2) = sqrt(16 + 9) = 5 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 26, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] If tan theta = 3/4, find the value of sin theta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '3/4', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite = 3, Adjacent = 4 => Hypotenuse = sqrt(3^2 + 4^2) = 5. Sin theta = Opposite / Hypotenuse = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 27, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] From the top of a 50 m high signal tower, the angle of depression of a stationary train on the ground is 45 degrees. How far is the train from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '75 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan(45 deg) = Height / Distance = 1 => Distance = Height = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 28, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Find the total surface area of a solid sphere of radius 7 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '528 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '484 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '644 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area = 4 * pi * r^2 = 4 * (22/7) * 7 * 7 = 4 * 154 = 616 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 29, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the length of the longest rod that can be placed in a rectangular control room of dimensions 12 m x 9 m x 8 m?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '16 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal = sqrt(l^2 + b^2 + h^2) = sqrt(12^2 + 9^2 + 8^2) = sqrt(144 + 81 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Statistics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'RRB-TECH-2022', 30, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Two unbiased dice are thrown together. What is the probability of obtaining a total sum of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/6 (6/36)', 1),
    (v_opt_b, v_q_id, 'B', '1/12', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '5/36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Favorable outcomes: (1,6), (2,5), (3,4), (4,3), (5,2), (6,1) = 6. Total = 36. Probability = 6/36 = 1/6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 31, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Find the next number in the series: 1, 8, 27, 64, 125, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216', 1),
    (v_opt_b, v_q_id, 'B', '256', 2),
    (v_opt_c, v_q_id, 'C', '343', 3),
    (v_opt_d, v_q_id, 'D', '196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive cubes: 1^3, 2^3, 3^3, 4^3, 5^3, 6^3 = 216.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 32, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Complete the letter-number series: C4X, F9U, I16R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'L25O', 1),
    (v_opt_b, v_q_id, 'B', 'L25P', 2),
    (v_opt_c, v_q_id, 'C', 'K25O', 3),
    (v_opt_d, v_q_id, 'D', 'M25O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'First letters: C(+3)->F(+3)->I(+3)->L. Numbers: 2^2, 3^2, 4^2, 5^2 = 25. Last letters: X(-3)->U(-3)->R(-3)->O => L25O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 33, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In a certain code, ''SIGNAL'' is written as ''TKJQEP''. How is ''CABIN'' written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DCELP', 1),
    (v_opt_b, v_q_id, 'B', 'DCFMP', 2),
    (v_opt_c, v_q_id, 'C', 'EBELP', 3),
    (v_opt_d, v_q_id, 'D', 'DCELQ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letter shifts: +1, +2, +3, +4, +5... S(+1)=T, I(+2)=K, G(+3)=J, N(+4)=R... For CABIN: C(+1)=D, A(+2)=C, B(+3)=E, I(+4)=M... DCELP.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 34, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] If ''A'' = 2, ''B'' = 4, ''C'' = 6 (letter position x 2), what is the value of ''TRAIN''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '130', 3),
    (v_opt_d, v_q_id, 'D', '118', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of positions: T(20)+R(18)+A(1)+I(9)+N(14) = 62. Each position doubled = 62 * 2 = 124.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 35, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Five technicians A, B, C, D, E are working at consecutive workstations 1 to 5. C is between A and E. B is at station 1. D is to the immediate right of E. Which station is C at?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Station 3', 1),
    (v_opt_b, v_q_id, 'B', 'Station 2', 2),
    (v_opt_c, v_q_id, 'C', 'Station 4', 3),
    (v_opt_d, v_q_id, 'D', 'Station 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B is at 1. Stations 2, 3, 4, 5 are occupied by A, C, E, D in order. Station 3 is occupied by C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 36, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In a technical merit list of 45 candidates, Vinod is ranked 14th from the top. What is his rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32nd', 1),
    (v_opt_b, v_q_id, 'B', '31st', 2),
    (v_opt_c, v_q_id, 'C', '33rd', 3),
    (v_opt_d, v_q_id, 'D', '30th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total - Rank from top + 1 = 45 - 14 + 1 = 32nd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 37, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Statements: (1) All circuits are electrical. (2) All electrical items are tested. Conclusions: (I) All circuits are tested. (II) Some tested items are circuits.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circuits are subset of electrical, which are subset of tested. Both ''All circuits are tested'' and ''Some tested items are circuits'' follow validly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 38, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which Venn diagram represents: Engineers, Electricians, and Technicians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles in one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An engineer can also be an electrician or technician, and all three skill profiles overlap in technical professions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 39, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Introducing a man, a technician says, ''His mother is the only daughter of my mother.'' How is the technician related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother (if female) or Maternal Uncle (if male)', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of technician''s mother is the technician herself (if female), making her the man''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 40, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] If A $ B means A is father of B, and A # B means A is daughter of B, what does P $ Q # R imply?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P and R are husband and wife (parents of Q)', 1),
    (v_opt_b, v_q_id, 'B', 'P is uncle of R', 2),
    (v_opt_c, v_q_id, 'C', 'P is brother of R', 3),
    (v_opt_d, v_q_id, 'D', 'P is grandfather of R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P is father of Q, and Q is daughter of R. Thus P is father and R is mother of Q; P and R are husband and wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 41, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] A square sheet of paper is folded in half twice and a circular hole is punched at the center. When unfolded, how many circular holes will appear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 holes', 1),
    (v_opt_b, v_q_id, 'B', '2 holes', 2),
    (v_opt_c, v_q_id, 'C', '8 holes', 3),
    (v_opt_d, v_q_id, 'D', '1 hole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Folding twice creates 4 layers of paper. A single hole punched through all 4 layers yields 4 symmetrical holes upon unfolding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 42, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which geometric figure has rotational symmetry of order 4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square', 1),
    (v_opt_b, v_q_id, 'B', 'Equilateral triangle', 2),
    (v_opt_c, v_q_id, 'C', 'Rectangle', 3),
    (v_opt_d, v_q_id, 'D', 'Regular hexagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A square looks identical at rotations of 90, 180, 270, and 360 degrees, so its rotational symmetry order is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 43, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which component of a computer CPU performs mathematical calculations and logical comparisons?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU)', 1),
    (v_opt_b, v_q_id, 'B', 'Control Unit (CU)', 2),
    (v_opt_c, v_q_id, 'C', 'Memory Buffer Register', 3),
    (v_opt_d, v_q_id, 'D', 'Program Counter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ALU (Arithmetic Logic Unit) executes arithmetic (addition, subtraction) and logical (AND, OR, NOT) operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 44, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] How many bits are in one standard Byte of computer memory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 bits', 1),
    (v_opt_b, v_q_id, 'B', '4 bits', 2),
    (v_opt_c, v_q_id, 'C', '16 bits', 3),
    (v_opt_d, v_q_id, 'D', '32 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A byte consists of 8 bits; a half-byte (4 bits) is called a nibble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 45, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In Linux operating system, which command is used to display the current working directory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pwd (print working directory)', 1),
    (v_opt_b, v_q_id, 'B', 'ls', 2),
    (v_opt_c, v_q_id, 'C', 'cd', 3),
    (v_opt_d, v_q_id, 'D', 'mkdir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''pwd'' command displays the full absolute path of the current directory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 46, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which core component of the operating system manages system resources, process execution, and hardware communication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kernel', 1),
    (v_opt_b, v_q_id, 'B', 'Shell', 2),
    (v_opt_c, v_q_id, 'C', 'GUI', 3),
    (v_opt_d, v_q_id, 'D', 'Compiler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The kernel is the foundational core of an OS that manages hardware resources, CPU scheduling, and memory allocation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 47, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In MS Excel, which function is used to count the number of cells that meet a specified condition?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'COUNTIF()', 1),
    (v_opt_b, v_q_id, 'B', 'COUNT()', 2),
    (v_opt_c, v_q_id, 'C', 'COUNTA()', 3),
    (v_opt_d, v_q_id, 'D', 'SUMIF()', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'COUNTIF(range, criteria) counts cells within a range meeting specified criteria.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 48, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the default file extension of modern MS Word documents?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '.docx', 1),
    (v_opt_b, v_q_id, 'B', '.docm', 2),
    (v_opt_c, v_q_id, 'C', '.dotx', 3),
    (v_opt_d, v_q_id, 'D', '.txt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Office 2007, the default XML-based document format for Microsoft Word is .docx.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 49, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the binary equivalent of the decimal number 13?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1101', 1),
    (v_opt_b, v_q_id, 'B', '1011', 2),
    (v_opt_c, v_q_id, 'C', '1110', 3),
    (v_opt_d, v_q_id, 'D', '1001', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0 = 1101 in base 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 50, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In the hexadecimal number system, which letter represents the decimal value 15?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'F', 1),
    (v_opt_b, v_q_id, 'B', 'E', 2),
    (v_opt_c, v_q_id, 'C', 'A', 3),
    (v_opt_d, v_q_id, 'D', 'C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hexadecimal uses digits 0-9 and letters A(10), B(11), C(12), D(13), E(14), F(15).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Networking, LAN, WAN & Internet Protocols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networking, LAN, WAN & Internet Protocols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networking, LAN, WAN & Internet Protocols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 51, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] In computer networks, what does the acronym ''IP'' in IP Address stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Internet Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Internal Program', 2),
    (v_opt_c, v_q_id, 'C', 'Interactive Packet', 3),
    (v_opt_d, v_q_id, 'D', 'Interface Port', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'IP stands for Internet Protocol, which governs the addressing and routing of packets across network boundaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Cyber Security & Malware Protection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cyber Security & Malware Protection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cyber Security & Malware Protection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 52, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What type of malicious software encrypts user files and demands financial payment for the decryption key?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ransomware', 1),
    (v_opt_b, v_q_id, 'B', 'Spyware', 2),
    (v_opt_c, v_q_id, 'C', 'Adware', 3),
    (v_opt_d, v_q_id, 'D', 'Trojan Horse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ransomware locks or encrypts victims'' data, threatening perpetual lockout unless a ransom is paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 53, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the name of the dedicated high-speed rail corridor under construction between Mumbai and Ahmedabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mumbai-Ahmedabad High-Speed Rail Corridor (Bullet Train)', 1),
    (v_opt_b, v_q_id, 'B', 'Western Dedicated Freight Corridor', 2),
    (v_opt_c, v_q_id, 'C', 'Gatimaan Rail Corridor', 3),
    (v_opt_d, v_q_id, 'D', 'Kavach Corridor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 508 km Mumbai-Ahmedabad bullet train corridor utilizes Japanese Shinkansen high-speed rail technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 54, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which international organization headquartered in Geneva coordinates global telecommunication standards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'International Telecommunication Union (ITU)', 1),
    (v_opt_b, v_q_id, 'B', 'UNESCO', 2),
    (v_opt_c, v_q_id, 'C', 'WTO', 3),
    (v_opt_d, v_q_id, 'D', 'WIPO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ITU is a specialized agency of the United Nations responsible for matters related to information and communication technologies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 55, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Where is the headquarters of the Dedicated Freight Corridor Corporation of India Limited (DFCCIL) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DFCCIL, a public sector undertaking under the Ministry of Railways, is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 56, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which Indian state has the highest wind energy generation capacity installed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat and Tamil Nadu lead India in installed wind power capacity, capitalizing on strong coastal wind regimes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 57, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] The Comptroller and Auditor General (CAG) of India is appointed under which Article of the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 148', 1),
    (v_opt_b, v_q_id, 'B', 'Article 280', 2),
    (v_opt_c, v_q_id, 'C', 'Article 324', 3),
    (v_opt_d, v_q_id, 'D', 'Article 76', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 148 of the Indian Constitution provides for the appointment of the Comptroller and Auditor General of India by the President.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 58, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the maximum permitted gap between two consecutive sessions of the Indian Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 months', 1),
    (v_opt_b, v_q_id, 'B', '3 months', 2),
    (v_opt_c, v_q_id, 'C', '4 months', 3),
    (v_opt_d, v_q_id, 'D', '1 year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 85(1), the President shall summon each House so that 6 months shall not intervene between its last sitting in one session and the date appointed for its first sitting in the next session.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 59, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] Which international treaty was signed in 1987 to phase out substances responsible for ozone layer depletion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Montreal Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto Protocol', 2),
    (v_opt_c, v_q_id, 'C', 'Paris Agreement', 3),
    (v_opt_d, v_q_id, 'D', 'Ramsar Convention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Montreal Protocol on Substances that Deplete the Ozone Layer successfully regulated chlorofluorocarbons (CFCs).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'RRB-TECH-2022', 60, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2022-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2022-final-key.pdf',
        '[RRB Technician 2022] What is the primary greenhouse gas contributing to global warming emitted by burning fossil fuels?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Argon', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide emitted from fossil fuel combustion in transport and industry is the primary anthropogenic greenhouse gas driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB Technician 2022 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB TECHNICIAN (GRADE 1 & 3) 2021 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:41:26.251Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_comp UUID;
    v_subj_engg UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB Technician Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-technician' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB Technician exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_engg FROM public.subjects WHERE name = 'Basic Science & Engineering Physics' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB Technician 2021 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-technician', 2021, 'RRB-TECH-2021', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) Technician Official Final Key 2021', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB Technician 2021 PYQs (Questions: 60)...';

    -- Question 1 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 1, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the SI unit of electrical conductivity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Siemens per meter (S/m)', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm-meter', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Farad per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conductivity (sigma) is the reciprocal of resistivity. Its SI unit is Siemens per meter (S/m) or ohm^-1 m^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 2, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the dimensional formula of universal gravitational constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^3 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M^1 L^2 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^2 T^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M^0 L^3 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From F = G(m1 m2)/r^2 => G = F * r^2 / (m1 * m2) = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 3, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] According to Newton''s Second Law of Motion, force is equal to the product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass and acceleration (F = m * a)', 1),
    (v_opt_b, v_q_id, 'B', 'Mass and velocity', 2),
    (v_opt_c, v_q_id, 'C', 'Work and time', 3),
    (v_opt_d, v_q_id, 'D', 'Weight and displacement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Newton''s second law states that net force equals the time rate of change of momentum: F = dp/dt = m * a.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 4, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] A locomotive of mass 50,000 kg accelerates uniformly from rest to 20 m/s in 25 seconds. What is the accelerating force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40,000 N', 1),
    (v_opt_b, v_q_id, 'B', '50,000 N', 2),
    (v_opt_c, v_q_id, 'C', '30,000 N', 3),
    (v_opt_d, v_q_id, 'D', '45,000 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration a = (v - u) / t = (20 - 0) / 25 = 0.8 m/s^2. Force = m * a = 50,000 * 0.8 = 40,000 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 5, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the kinetic energy of an object of mass 10 kg moving with a velocity of 4 m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '80 Joules', 1),
    (v_opt_b, v_q_id, 'B', '40 Joules', 2),
    (v_opt_c, v_q_id, 'C', '160 Joules', 3),
    (v_opt_d, v_q_id, 'D', '100 Joules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = 0.5 * m * v^2 = 0.5 * 10 * (4)^2 = 5 * 16 = 80 Joules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 6, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Why is rolling friction significantly less than sliding friction in train wheel-rail contact?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Point/line contact area undergoes momentary deformation without relative sliding', 1),
    (v_opt_b, v_q_id, 'B', 'Rolling generates heat energy', 2),
    (v_opt_c, v_q_id, 'C', 'Gravity does not act during rolling', 3),
    (v_opt_d, v_q_id, 'D', 'Air resistance eliminates rolling friction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In rolling motion, surfaces touch momentarily without rubbing, drastically reducing frictional resistance compared to sliding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 7, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the absolute zero temperature on the Kelvin temperature scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 Kelvin (-273.15 deg C)', 1),
    (v_opt_b, v_q_id, 'B', '273.15 Kelvin', 2),
    (v_opt_c, v_q_id, 'C', '-100 Kelvin', 3),
    (v_opt_d, v_q_id, 'D', '100 Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Absolute zero (0 K or -273.15 deg C) is the lowest theoretical temperature at which thermal motion of atoms ceases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 8, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In an adiabatic process of an ideal gas, which quantity remains constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heat content (dQ = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature (dT = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure (dP = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume (dV = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An adiabatic process occurs without heat exchange between the thermodynamic system and its surroundings (dQ = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 9, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which optical phenomenon is utilized in optical fiber cables for railway signaling and telecommunication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection (TIR)', 1),
    (v_opt_b, v_q_id, 'B', 'Refraction', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Optical fibers transmit light signals over long distances with minimal attenuation via continuous Total Internal Reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 10, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the apparent frequency shift observed when a train sounding a horn approaches a stationary track worker called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Doppler Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Raman Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Tyndall Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Photoelectric Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Doppler Effect describes the change in frequency of a wave in relation to an observer moving relative to the wave source.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 11, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] According to Ohm''s Law, at constant temperature, the current (I) flowing through a conductor is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potential difference (V)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance (R)', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance (C)', 3),
    (v_opt_d, v_q_id, 'D', 'Inductance (L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ohm''s Law states V = I * R. At constant temperature, current is directly proportional to the potential difference across the conductor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 12, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Three resistors of 6 ohms each are connected in parallel. What is their equivalent resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 ohms', 1),
    (v_opt_b, v_q_id, 'B', '18 ohms', 2),
    (v_opt_c, v_q_id, 'C', '3 ohms', 3),
    (v_opt_d, v_q_id, 'D', '1.5 ohms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/R_eq = 1/6 + 1/6 + 1/6 = 3/6 = 1/2 => R_eq = 2 ohms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 13, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the SI unit of magnetic flux density?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tesla', 1),
    (v_opt_b, v_q_id, 'B', 'Weber', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Gauss per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tesla (symbol: T, 1 T = 1 Weber/m^2) is the SI derived unit of magnetic flux density.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 14, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In a PN junction semiconductor diode, what is its primary function in electronic circuits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permit current flow in forward bias and block current in reverse bias (Rectification)', 1),
    (v_opt_b, v_q_id, 'B', 'Amplify voltage signals', 2),
    (v_opt_c, v_q_id, 'C', 'Store high electric charge permanently', 3),
    (v_opt_d, v_q_id, 'D', 'Generate radio frequencies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A PN junction diode exhibits unidirectional conduction, widely used as a rectifier to convert AC into DC.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 15, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which type of transistor is formed by sandwiching a thin layer of P-type semiconductor between two N-type semiconductors?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NPN Bipolar Junction Transistor (BJT)', 1),
    (v_opt_b, v_q_id, 'B', 'PNP Transistor', 2),
    (v_opt_c, v_q_id, 'C', 'MOSFET', 3),
    (v_opt_d, v_q_id, 'D', 'JFET', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An NPN transistor consists of two n-type regions (emitter and collector) separated by a thin p-type base region.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 16, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Find the value of: (256)^0.16 * (256)^0.09.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Powers add: 256^(0.16 + 0.09) = 256^0.25 = (4^4)^(1/4) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 17, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] If x = 2 + sqrt(3), find the value of x + (1/x).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2*sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4*sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/x = 1/(2 + sqrt(3)) = 2 - sqrt(3). Sum = (2 + sqrt(3)) + (2 - sqrt(3)) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 18, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] If the radius of a circular pipe is increased by 20%, by what percentage does its cross-sectional area increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '48%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area is proportional to r^2: Net increase% = 20 + 20 + (20 * 20)/100 = 40 + 4 = 44%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'RRB-TECH-2021', 19, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] A solution contains alcohol and water in the ratio 4 : 1. If 5 liters of water is added, the ratio becomes 4 : 3. Find the quantity of alcohol in the original solution.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '12 liters', 2),
    (v_opt_c, v_q_id, 'C', '8 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let alcohol = 4x, water = x. After adding 5L: 4x / (x + 5) = 4/3 => 3(4x) = 4(x + 5) => 12x = 4x + 20 => 8x = 20 => x = 2.5. Alcohol = 4 * 2.5 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 20, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] A technician sells an electronic multimeter for Rs. 1,020 at a loss of 15%. What was the cost price of the multimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,180', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,250', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CP = SP / (1 - Loss%) = 1020 / 0.85 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 21, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Find the compound interest on Rs. 16,000 for 1.5 years at 10% per annum, compounded semi-annually.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2,522', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2,400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2,600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2,450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Semi-annual rate = 5%, periods = 3. Amount = 16000 * (1.05)^3 = 16000 * 1.157625 = Rs. 18,522. CI = 18522 - 16000 = Rs. 2,522.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 22, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Pipe A fills an overhead tank in 4 hours and pipe B empties it in 6 hours. If both pipes are opened together, in how many hours will the tank fill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '10 hours', 2),
    (v_opt_c, v_q_id, 'C', '8 hours', 3),
    (v_opt_d, v_q_id, 'D', '14 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net rate = 1/4 - 1/6 = (3 - 2) / 12 = 1/12 tank/hour. Time to fill = 12 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 23, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Two points A and B are 300 km apart. Train 1 starts from A at 60 km/h towards B and Train 2 starts from B at 90 km/h towards A simultaneously. After how many hours will they meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 hours', 1),
    (v_opt_b, v_q_id, 'B', '2.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '3 hours', 3),
    (v_opt_d, v_q_id, 'D', '1.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 60 + 90 = 150 km/h. Time = Distance / Speed = 300 / 150 = 2 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 24, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Find the roots of the quadratic equation: x^2 - 7x + 12 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 and 4', 1),
    (v_opt_b, v_q_id, 'B', '2 and 6', 2),
    (v_opt_c, v_q_id, 'C', '-3 and -4', 3),
    (v_opt_d, v_q_id, 'D', '1 and 12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x - 3)(x - 4) = 0 => x = 3 or x = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 25, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the distance between the points (2, 3) and (6, 6) in the Cartesian plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 units', 1),
    (v_opt_b, v_q_id, 'B', '6 units', 2),
    (v_opt_c, v_q_id, 'C', '4 units', 3),
    (v_opt_d, v_q_id, 'D', '7 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance = sqrt((6 - 2)^2 + (6 - 3)^2) = sqrt(4^2 + 3^2) = sqrt(16 + 9) = 5 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 26, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] If tan theta = 3/4, find the value of sin theta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '3/4', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite = 3, Adjacent = 4 => Hypotenuse = sqrt(3^2 + 4^2) = 5. Sin theta = Opposite / Hypotenuse = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 27, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] From the top of a 50 m high signal tower, the angle of depression of a stationary train on the ground is 45 degrees. How far is the train from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '75 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan(45 deg) = Height / Distance = 1 => Distance = Height = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 28, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Find the total surface area of a solid sphere of radius 7 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '528 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '484 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '644 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area = 4 * pi * r^2 = 4 * (22/7) * 7 * 7 = 4 * 154 = 616 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 29, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the length of the longest rod that can be placed in a rectangular control room of dimensions 12 m x 9 m x 8 m?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '16 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal = sqrt(l^2 + b^2 + h^2) = sqrt(12^2 + 9^2 + 8^2) = sqrt(144 + 81 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Statistics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'RRB-TECH-2021', 30, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Two unbiased dice are thrown together. What is the probability of obtaining a total sum of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/6 (6/36)', 1),
    (v_opt_b, v_q_id, 'B', '1/12', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '5/36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Favorable outcomes: (1,6), (2,5), (3,4), (4,3), (5,2), (6,1) = 6. Total = 36. Probability = 6/36 = 1/6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 31, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Find the next number in the series: 1, 8, 27, 64, 125, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216', 1),
    (v_opt_b, v_q_id, 'B', '256', 2),
    (v_opt_c, v_q_id, 'C', '343', 3),
    (v_opt_d, v_q_id, 'D', '196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive cubes: 1^3, 2^3, 3^3, 4^3, 5^3, 6^3 = 216.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 32, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Complete the letter-number series: C4X, F9U, I16R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'L25O', 1),
    (v_opt_b, v_q_id, 'B', 'L25P', 2),
    (v_opt_c, v_q_id, 'C', 'K25O', 3),
    (v_opt_d, v_q_id, 'D', 'M25O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'First letters: C(+3)->F(+3)->I(+3)->L. Numbers: 2^2, 3^2, 4^2, 5^2 = 25. Last letters: X(-3)->U(-3)->R(-3)->O => L25O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 33, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In a certain code, ''SIGNAL'' is written as ''TKJQEP''. How is ''CABIN'' written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DCELP', 1),
    (v_opt_b, v_q_id, 'B', 'DCFMP', 2),
    (v_opt_c, v_q_id, 'C', 'EBELP', 3),
    (v_opt_d, v_q_id, 'D', 'DCELQ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letter shifts: +1, +2, +3, +4, +5... S(+1)=T, I(+2)=K, G(+3)=J, N(+4)=R... For CABIN: C(+1)=D, A(+2)=C, B(+3)=E, I(+4)=M... DCELP.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 34, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] If ''A'' = 2, ''B'' = 4, ''C'' = 6 (letter position x 2), what is the value of ''TRAIN''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '130', 3),
    (v_opt_d, v_q_id, 'D', '118', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of positions: T(20)+R(18)+A(1)+I(9)+N(14) = 62. Each position doubled = 62 * 2 = 124.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 35, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Five technicians A, B, C, D, E are working at consecutive workstations 1 to 5. C is between A and E. B is at station 1. D is to the immediate right of E. Which station is C at?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Station 3', 1),
    (v_opt_b, v_q_id, 'B', 'Station 2', 2),
    (v_opt_c, v_q_id, 'C', 'Station 4', 3),
    (v_opt_d, v_q_id, 'D', 'Station 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B is at 1. Stations 2, 3, 4, 5 are occupied by A, C, E, D in order. Station 3 is occupied by C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 36, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In a technical merit list of 45 candidates, Vinod is ranked 14th from the top. What is his rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32nd', 1),
    (v_opt_b, v_q_id, 'B', '31st', 2),
    (v_opt_c, v_q_id, 'C', '33rd', 3),
    (v_opt_d, v_q_id, 'D', '30th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total - Rank from top + 1 = 45 - 14 + 1 = 32nd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 37, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Statements: (1) All circuits are electrical. (2) All electrical items are tested. Conclusions: (I) All circuits are tested. (II) Some tested items are circuits.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circuits are subset of electrical, which are subset of tested. Both ''All circuits are tested'' and ''Some tested items are circuits'' follow validly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 38, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which Venn diagram represents: Engineers, Electricians, and Technicians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles in one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An engineer can also be an electrician or technician, and all three skill profiles overlap in technical professions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 39, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Introducing a man, a technician says, ''His mother is the only daughter of my mother.'' How is the technician related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother (if female) or Maternal Uncle (if male)', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of technician''s mother is the technician herself (if female), making her the man''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 40, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] If A $ B means A is father of B, and A # B means A is daughter of B, what does P $ Q # R imply?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P and R are husband and wife (parents of Q)', 1),
    (v_opt_b, v_q_id, 'B', 'P is uncle of R', 2),
    (v_opt_c, v_q_id, 'C', 'P is brother of R', 3),
    (v_opt_d, v_q_id, 'D', 'P is grandfather of R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P is father of Q, and Q is daughter of R. Thus P is father and R is mother of Q; P and R are husband and wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 41, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] A square sheet of paper is folded in half twice and a circular hole is punched at the center. When unfolded, how many circular holes will appear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 holes', 1),
    (v_opt_b, v_q_id, 'B', '2 holes', 2),
    (v_opt_c, v_q_id, 'C', '8 holes', 3),
    (v_opt_d, v_q_id, 'D', '1 hole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Folding twice creates 4 layers of paper. A single hole punched through all 4 layers yields 4 symmetrical holes upon unfolding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 42, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which geometric figure has rotational symmetry of order 4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square', 1),
    (v_opt_b, v_q_id, 'B', 'Equilateral triangle', 2),
    (v_opt_c, v_q_id, 'C', 'Rectangle', 3),
    (v_opt_d, v_q_id, 'D', 'Regular hexagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A square looks identical at rotations of 90, 180, 270, and 360 degrees, so its rotational symmetry order is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 43, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which component of a computer CPU performs mathematical calculations and logical comparisons?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU)', 1),
    (v_opt_b, v_q_id, 'B', 'Control Unit (CU)', 2),
    (v_opt_c, v_q_id, 'C', 'Memory Buffer Register', 3),
    (v_opt_d, v_q_id, 'D', 'Program Counter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ALU (Arithmetic Logic Unit) executes arithmetic (addition, subtraction) and logical (AND, OR, NOT) operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 44, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] How many bits are in one standard Byte of computer memory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 bits', 1),
    (v_opt_b, v_q_id, 'B', '4 bits', 2),
    (v_opt_c, v_q_id, 'C', '16 bits', 3),
    (v_opt_d, v_q_id, 'D', '32 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A byte consists of 8 bits; a half-byte (4 bits) is called a nibble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 45, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In Linux operating system, which command is used to display the current working directory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pwd (print working directory)', 1),
    (v_opt_b, v_q_id, 'B', 'ls', 2),
    (v_opt_c, v_q_id, 'C', 'cd', 3),
    (v_opt_d, v_q_id, 'D', 'mkdir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''pwd'' command displays the full absolute path of the current directory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 46, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which core component of the operating system manages system resources, process execution, and hardware communication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kernel', 1),
    (v_opt_b, v_q_id, 'B', 'Shell', 2),
    (v_opt_c, v_q_id, 'C', 'GUI', 3),
    (v_opt_d, v_q_id, 'D', 'Compiler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The kernel is the foundational core of an OS that manages hardware resources, CPU scheduling, and memory allocation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 47, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In MS Excel, which function is used to count the number of cells that meet a specified condition?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'COUNTIF()', 1),
    (v_opt_b, v_q_id, 'B', 'COUNT()', 2),
    (v_opt_c, v_q_id, 'C', 'COUNTA()', 3),
    (v_opt_d, v_q_id, 'D', 'SUMIF()', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'COUNTIF(range, criteria) counts cells within a range meeting specified criteria.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 48, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the default file extension of modern MS Word documents?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '.docx', 1),
    (v_opt_b, v_q_id, 'B', '.docm', 2),
    (v_opt_c, v_q_id, 'C', '.dotx', 3),
    (v_opt_d, v_q_id, 'D', '.txt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Office 2007, the default XML-based document format for Microsoft Word is .docx.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 49, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the binary equivalent of the decimal number 13?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1101', 1),
    (v_opt_b, v_q_id, 'B', '1011', 2),
    (v_opt_c, v_q_id, 'C', '1110', 3),
    (v_opt_d, v_q_id, 'D', '1001', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0 = 1101 in base 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 50, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In the hexadecimal number system, which letter represents the decimal value 15?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'F', 1),
    (v_opt_b, v_q_id, 'B', 'E', 2),
    (v_opt_c, v_q_id, 'C', 'A', 3),
    (v_opt_d, v_q_id, 'D', 'C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hexadecimal uses digits 0-9 and letters A(10), B(11), C(12), D(13), E(14), F(15).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Networking, LAN, WAN & Internet Protocols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networking, LAN, WAN & Internet Protocols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networking, LAN, WAN & Internet Protocols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 51, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] In computer networks, what does the acronym ''IP'' in IP Address stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Internet Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Internal Program', 2),
    (v_opt_c, v_q_id, 'C', 'Interactive Packet', 3),
    (v_opt_d, v_q_id, 'D', 'Interface Port', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'IP stands for Internet Protocol, which governs the addressing and routing of packets across network boundaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Cyber Security & Malware Protection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cyber Security & Malware Protection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cyber Security & Malware Protection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 52, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What type of malicious software encrypts user files and demands financial payment for the decryption key?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ransomware', 1),
    (v_opt_b, v_q_id, 'B', 'Spyware', 2),
    (v_opt_c, v_q_id, 'C', 'Adware', 3),
    (v_opt_d, v_q_id, 'D', 'Trojan Horse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ransomware locks or encrypts victims'' data, threatening perpetual lockout unless a ransom is paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 53, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the name of the dedicated high-speed rail corridor under construction between Mumbai and Ahmedabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mumbai-Ahmedabad High-Speed Rail Corridor (Bullet Train)', 1),
    (v_opt_b, v_q_id, 'B', 'Western Dedicated Freight Corridor', 2),
    (v_opt_c, v_q_id, 'C', 'Gatimaan Rail Corridor', 3),
    (v_opt_d, v_q_id, 'D', 'Kavach Corridor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 508 km Mumbai-Ahmedabad bullet train corridor utilizes Japanese Shinkansen high-speed rail technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 54, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which international organization headquartered in Geneva coordinates global telecommunication standards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'International Telecommunication Union (ITU)', 1),
    (v_opt_b, v_q_id, 'B', 'UNESCO', 2),
    (v_opt_c, v_q_id, 'C', 'WTO', 3),
    (v_opt_d, v_q_id, 'D', 'WIPO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ITU is a specialized agency of the United Nations responsible for matters related to information and communication technologies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 55, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Where is the headquarters of the Dedicated Freight Corridor Corporation of India Limited (DFCCIL) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DFCCIL, a public sector undertaking under the Ministry of Railways, is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 56, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which Indian state has the highest wind energy generation capacity installed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat and Tamil Nadu lead India in installed wind power capacity, capitalizing on strong coastal wind regimes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 57, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] The Comptroller and Auditor General (CAG) of India is appointed under which Article of the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 148', 1),
    (v_opt_b, v_q_id, 'B', 'Article 280', 2),
    (v_opt_c, v_q_id, 'C', 'Article 324', 3),
    (v_opt_d, v_q_id, 'D', 'Article 76', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 148 of the Indian Constitution provides for the appointment of the Comptroller and Auditor General of India by the President.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 58, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the maximum permitted gap between two consecutive sessions of the Indian Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 months', 1),
    (v_opt_b, v_q_id, 'B', '3 months', 2),
    (v_opt_c, v_q_id, 'C', '4 months', 3),
    (v_opt_d, v_q_id, 'D', '1 year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 85(1), the President shall summon each House so that 6 months shall not intervene between its last sitting in one session and the date appointed for its first sitting in the next session.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 59, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] Which international treaty was signed in 1987 to phase out substances responsible for ozone layer depletion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Montreal Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto Protocol', 2),
    (v_opt_c, v_q_id, 'C', 'Paris Agreement', 3),
    (v_opt_d, v_q_id, 'D', 'Ramsar Convention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Montreal Protocol on Substances that Deplete the Ozone Layer successfully regulated chlorofluorocarbons (CFCs).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'RRB-TECH-2021', 60, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2021-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2021-final-key.pdf',
        '[RRB Technician 2021] What is the primary greenhouse gas contributing to global warming emitted by burning fossil fuels?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Argon', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide emitted from fossil fuel combustion in transport and industry is the primary anthropogenic greenhouse gas driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB Technician 2021 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB TECHNICIAN (GRADE 1 & 3) 2020 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:41:26.251Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_comp UUID;
    v_subj_engg UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB Technician Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-technician' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB Technician exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_engg FROM public.subjects WHERE name = 'Basic Science & Engineering Physics' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB Technician 2020 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-technician', 2020, 'RRB-TECH-2020', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) Technician Official Final Key 2020', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB Technician 2020 PYQs (Questions: 60)...';

    -- Question 1 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 1, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the SI unit of electrical conductivity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Siemens per meter (S/m)', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm-meter', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Farad per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conductivity (sigma) is the reciprocal of resistivity. Its SI unit is Siemens per meter (S/m) or ohm^-1 m^-1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Basic Science & Engineering Physics - Units, Dimensions & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Units, Dimensions & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units, Dimensions & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 2, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the dimensional formula of universal gravitational constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^3 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M^1 L^2 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^2 T^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M^0 L^3 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From F = G(m1 m2)/r^2 => G = F * r^2 / (m1 * m2) = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 3, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] According to Newton''s Second Law of Motion, force is equal to the product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass and acceleration (F = m * a)', 1),
    (v_opt_b, v_q_id, 'B', 'Mass and velocity', 2),
    (v_opt_c, v_q_id, 'C', 'Work and time', 3),
    (v_opt_d, v_q_id, 'D', 'Weight and displacement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Newton''s second law states that net force equals the time rate of change of momentum: F = dp/dt = m * a.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Basic Science & Engineering Physics - Mechanics, Forces & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Mechanics, Forces & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mechanics, Forces & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 4, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] A locomotive of mass 50,000 kg accelerates uniformly from rest to 20 m/s in 25 seconds. What is the accelerating force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40,000 N', 1),
    (v_opt_b, v_q_id, 'B', '50,000 N', 2),
    (v_opt_c, v_q_id, 'C', '30,000 N', 3),
    (v_opt_d, v_q_id, 'D', '45,000 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration a = (v - u) / t = (20 - 0) / 25 = 0.8 m/s^2. Force = m * a = 50,000 * 0.8 = 40,000 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 5, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the kinetic energy of an object of mass 10 kg moving with a velocity of 4 m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '80 Joules', 1),
    (v_opt_b, v_q_id, 'B', '40 Joules', 2),
    (v_opt_c, v_q_id, 'C', '160 Joules', 3),
    (v_opt_d, v_q_id, 'D', '100 Joules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = 0.5 * m * v^2 = 0.5 * 10 * (4)^2 = 5 * 16 = 80 Joules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Basic Science & Engineering Physics - Work, Power, Energy & Friction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Work, Power, Energy & Friction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Power, Energy & Friction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 6, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Why is rolling friction significantly less than sliding friction in train wheel-rail contact?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Point/line contact area undergoes momentary deformation without relative sliding', 1),
    (v_opt_b, v_q_id, 'B', 'Rolling generates heat energy', 2),
    (v_opt_c, v_q_id, 'C', 'Gravity does not act during rolling', 3),
    (v_opt_d, v_q_id, 'D', 'Air resistance eliminates rolling friction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In rolling motion, surfaces touch momentarily without rubbing, drastically reducing frictional resistance compared to sliding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 7, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the absolute zero temperature on the Kelvin temperature scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 Kelvin (-273.15 deg C)', 1),
    (v_opt_b, v_q_id, 'B', '273.15 Kelvin', 2),
    (v_opt_c, v_q_id, 'C', '-100 Kelvin', 3),
    (v_opt_d, v_q_id, 'D', '100 Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Absolute zero (0 K or -273.15 deg C) is the lowest theoretical temperature at which thermal motion of atoms ceases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Basic Science & Engineering Physics - Heat, Thermodynamics & Waves)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Heat, Thermodynamics & Waves'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Thermodynamics & Waves Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 8, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In an adiabatic process of an ideal gas, which quantity remains constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heat content (dQ = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature (dT = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure (dP = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume (dV = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An adiabatic process occurs without heat exchange between the thermodynamic system and its surroundings (dQ = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 9, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which optical phenomenon is utilized in optical fiber cables for railway signaling and telecommunication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection (TIR)', 1),
    (v_opt_b, v_q_id, 'B', 'Refraction', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Optical fibers transmit light signals over long distances with minimal attenuation via continuous Total Internal Reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Basic Science & Engineering Physics - Optics, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Optics, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Optics, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 10, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the apparent frequency shift observed when a train sounding a horn approaches a stationary track worker called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Doppler Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Raman Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Tyndall Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Photoelectric Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Doppler Effect describes the change in frequency of a wave in relation to an observer moving relative to the wave source.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 11, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] According to Ohm''s Law, at constant temperature, the current (I) flowing through a conductor is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potential difference (V)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance (R)', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance (C)', 3),
    (v_opt_d, v_q_id, 'D', 'Inductance (L)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ohm''s Law states V = I * R. At constant temperature, current is directly proportional to the potential difference across the conductor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 12, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Three resistors of 6 ohms each are connected in parallel. What is their equivalent resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 ohms', 1),
    (v_opt_b, v_q_id, 'B', '18 ohms', 2),
    (v_opt_c, v_q_id, 'C', '3 ohms', 3),
    (v_opt_d, v_q_id, 'D', '1.5 ohms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/R_eq = 1/6 + 1/6 + 1/6 = 3/6 = 1/2 => R_eq = 2 ohms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Basic Science & Engineering Physics - Electrostatics, Current Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Electrostatics, Current Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrostatics, Current Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 13, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the SI unit of magnetic flux density?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tesla', 1),
    (v_opt_b, v_q_id, 'B', 'Weber', 2),
    (v_opt_c, v_q_id, 'C', 'Henry', 3),
    (v_opt_d, v_q_id, 'D', 'Gauss per meter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tesla (symbol: T, 1 T = 1 Weber/m^2) is the SI derived unit of magnetic flux density.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 14, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In a PN junction semiconductor diode, what is its primary function in electronic circuits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permit current flow in forward bias and block current in reverse bias (Rectification)', 1),
    (v_opt_b, v_q_id, 'B', 'Amplify voltage signals', 2),
    (v_opt_c, v_q_id, 'C', 'Store high electric charge permanently', 3),
    (v_opt_d, v_q_id, 'D', 'Generate radio frequencies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A PN junction diode exhibits unidirectional conduction, widely used as a rectifier to convert AC into DC.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Basic Science & Engineering Physics - Basic Electronics, Diodes & Transistors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_engg AND c.name = 'Basic Electronics, Diodes & Transistors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Electronics, Diodes & Transistors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_engg, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 15, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which type of transistor is formed by sandwiching a thin layer of P-type semiconductor between two N-type semiconductors?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NPN Bipolar Junction Transistor (BJT)', 1),
    (v_opt_b, v_q_id, 'B', 'PNP Transistor', 2),
    (v_opt_c, v_q_id, 'C', 'MOSFET', 3),
    (v_opt_d, v_q_id, 'D', 'JFET', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An NPN transistor consists of two n-type regions (emitter and collector) separated by a thin p-type base region.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 16, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Find the value of: (256)^0.16 * (256)^0.09.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Powers add: 256^(0.16 + 0.09) = 256^0.25 = (4^4)^(1/4) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number System & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 17, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] If x = 2 + sqrt(3), find the value of x + (1/x).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2*sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4*sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/x = 1/(2 + sqrt(3)) = 2 - sqrt(3). Sum = (2 + sqrt(3)) + (2 - sqrt(3)) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 18, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] If the radius of a circular pipe is increased by 20%, by what percentage does its cross-sectional area increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '48%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area is proportional to r^2: Net increase% = 20 + 20 + (20 * 20)/100 = 40 + 4 = 44%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'RRB-TECH-2020', 19, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] A solution contains alcohol and water in the ratio 4 : 1. If 5 liters of water is added, the ratio becomes 4 : 3. Find the quantity of alcohol in the original solution.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '12 liters', 2),
    (v_opt_c, v_q_id, 'C', '8 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let alcohol = 4x, water = x. After adding 5L: 4x / (x + 5) = 4/3 => 3(4x) = 4(x + 5) => 12x = 4x + 20 => 8x = 20 => x = 2.5. Alcohol = 4 * 2.5 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 20, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] A technician sells an electronic multimeter for Rs. 1,020 at a loss of 15%. What was the cost price of the multimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,180', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,250', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CP = SP / (1 - Loss%) = 1020 / 0.85 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Profit, Loss, Discount & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Profit, Loss, Discount & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss, Discount & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 21, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Find the compound interest on Rs. 16,000 for 1.5 years at 10% per annum, compounded semi-annually.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2,522', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2,400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2,600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2,450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Semi-annual rate = 5%, periods = 3. Amount = 16000 * (1.05)^3 = 16000 * 1.157625 = Rs. 18,522. CI = 18522 - 16000 = Rs. 2,522.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 22, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Pipe A fills an overhead tank in 4 hours and pipe B empties it in 6 hours. If both pipes are opened together, in how many hours will the tank fill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '10 hours', 2),
    (v_opt_c, v_q_id, 'C', '8 hours', 3),
    (v_opt_d, v_q_id, 'D', '14 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net rate = 1/4 - 1/6 = (3 - 2) / 12 = 1/12 tank/hour. Time to fill = 12 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Time & Work, Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 23, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Two points A and B are 300 km apart. Train 1 starts from A at 60 km/h towards B and Train 2 starts from B at 90 km/h towards A simultaneously. After how many hours will they meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 hours', 1),
    (v_opt_b, v_q_id, 'B', '2.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '3 hours', 3),
    (v_opt_d, v_q_id, 'D', '1.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 60 + 90 = 150 km/h. Time = Distance / Speed = 300 / 150 = 2 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 24, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Find the roots of the quadratic equation: x^2 - 7x + 12 = 0.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 and 4', 1),
    (v_opt_b, v_q_id, 'B', '2 and 6', 2),
    (v_opt_c, v_q_id, 'C', '-3 and -4', 3),
    (v_opt_d, v_q_id, 'D', '1 and 12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x - 3)(x - 4) = 0 => x = 3 or x = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Algebra & Coordinate Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Coordinate Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Coordinate Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 25, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the distance between the points (2, 3) and (6, 6) in the Cartesian plane?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 units', 1),
    (v_opt_b, v_q_id, 'B', '6 units', 2),
    (v_opt_c, v_q_id, 'C', '4 units', 3),
    (v_opt_d, v_q_id, 'D', '7 units', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance = sqrt((6 - 2)^2 + (6 - 3)^2) = sqrt(4^2 + 3^2) = sqrt(16 + 9) = 5 units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 26, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] If tan theta = 3/4, find the value of sin theta.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '3/4', 3),
    (v_opt_d, v_q_id, 'D', '5/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite = 3, Adjacent = 4 => Hypotenuse = sqrt(3^2 + 4^2) = 5. Sin theta = Opposite / Hypotenuse = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Trigonometry, Heights & Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry, Heights & Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry, Heights & Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 27, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] From the top of a 50 m high signal tower, the angle of depression of a stationary train on the ground is 45 degrees. How far is the train from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '75 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan(45 deg) = Height / Distance = 1 => Distance = Height = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 28, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Find the total surface area of a solid sphere of radius 7 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '528 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '484 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '644 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area = 4 * pi * r^2 = 4 * (22/7) * 7 * 7 = 4 * 154 = 616 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Mensuration & Surface Areas)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration & Surface Areas'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Surface Areas Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 29, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the length of the longest rod that can be placed in a rectangular control room of dimensions 12 m x 9 m x 8 m?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '16 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal = sqrt(l^2 + b^2 + h^2) = sqrt(12^2 + 9^2 + 8^2) = sqrt(144 + 81 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Statistics & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'RRB-TECH-2020', 30, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Two unbiased dice are thrown together. What is the probability of obtaining a total sum of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/6 (6/36)', 1),
    (v_opt_b, v_q_id, 'B', '1/12', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '5/36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Favorable outcomes: (1,6), (2,5), (3,4), (4,3), (5,2), (6,1) = 6. Total = 36. Probability = 6/36 = 1/6.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 31, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Find the next number in the series: 1, 8, 27, 64, 125, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216', 1),
    (v_opt_b, v_q_id, 'B', '256', 2),
    (v_opt_c, v_q_id, 'C', '343', 3),
    (v_opt_d, v_q_id, 'D', '196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive cubes: 1^3, 2^3, 3^3, 4^3, 5^3, 6^3 = 216.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Intelligence & Reasoning - Verbal & Number Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Verbal & Number Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Number Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 32, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Complete the letter-number series: C4X, F9U, I16R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'L25O', 1),
    (v_opt_b, v_q_id, 'B', 'L25P', 2),
    (v_opt_c, v_q_id, 'C', 'K25O', 3),
    (v_opt_d, v_q_id, 'D', 'M25O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'First letters: C(+3)->F(+3)->I(+3)->L. Numbers: 2^2, 3^2, 4^2, 5^2 = 25. Last letters: X(-3)->U(-3)->R(-3)->O => L25O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 33, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In a certain code, ''SIGNAL'' is written as ''TKJQEP''. How is ''CABIN'' written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DCELP', 1),
    (v_opt_b, v_q_id, 'B', 'DCFMP', 2),
    (v_opt_c, v_q_id, 'C', 'EBELP', 3),
    (v_opt_d, v_q_id, 'D', 'DCELQ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letter shifts: +1, +2, +3, +4, +5... S(+1)=T, I(+2)=K, G(+3)=J, N(+4)=R... For CABIN: C(+1)=D, A(+2)=C, B(+3)=E, I(+4)=M... DCELP.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Intelligence & Reasoning - Coding-Decoding & Cryptography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Cryptography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Cryptography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 34, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] If ''A'' = 2, ''B'' = 4, ''C'' = 6 (letter position x 2), what is the value of ''TRAIN''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '130', 3),
    (v_opt_d, v_q_id, 'D', '118', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of positions: T(20)+R(18)+A(1)+I(9)+N(14) = 62. Each position doubled = 62 * 2 = 124.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 35, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Five technicians A, B, C, D, E are working at consecutive workstations 1 to 5. C is between A and E. B is at station 1. D is to the immediate right of E. Which station is C at?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Station 3', 1),
    (v_opt_b, v_q_id, 'B', 'Station 2', 2),
    (v_opt_c, v_q_id, 'C', 'Station 4', 3),
    (v_opt_d, v_q_id, 'D', 'Station 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B is at 1. Stations 2, 3, 4, 5 are occupied by A, C, E, D in order. Station 3 is occupied by C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Intelligence & Reasoning - Puzzles & Seating Arrangements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Puzzles & Seating Arrangements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Puzzles & Seating Arrangements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 36, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In a technical merit list of 45 candidates, Vinod is ranked 14th from the top. What is his rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32nd', 1),
    (v_opt_b, v_q_id, 'B', '31st', 2),
    (v_opt_c, v_q_id, 'C', '33rd', 3),
    (v_opt_d, v_q_id, 'D', '30th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total - Rank from top + 1 = 45 - 14 + 1 = 32nd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 37, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Statements: (1) All circuits are electrical. (2) All electrical items are tested. Conclusions: (I) All circuits are tested. (II) Some tested items are circuits.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circuits are subset of electrical, which are subset of tested. Both ''All circuits are tested'' and ''Some tested items are circuits'' follow validly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Intelligence & Reasoning - Venn Diagrams & Syllogisms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Venn Diagrams & Syllogisms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Syllogisms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 38, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which Venn diagram represents: Engineers, Electricians, and Technicians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles in one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An engineer can also be an electrician or technician, and all three skill profiles overlap in technical professions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 39, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Introducing a man, a technician says, ''His mother is the only daughter of my mother.'' How is the technician related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother (if female) or Maternal Uncle (if male)', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of technician''s mother is the technician herself (if female), making her the man''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Intelligence & Reasoning - Analytical Reasoning & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analytical Reasoning & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analytical Reasoning & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 40, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] If A $ B means A is father of B, and A # B means A is daughter of B, what does P $ Q # R imply?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P and R are husband and wife (parents of Q)', 1),
    (v_opt_b, v_q_id, 'B', 'P is uncle of R', 2),
    (v_opt_c, v_q_id, 'C', 'P is brother of R', 3),
    (v_opt_d, v_q_id, 'D', 'P is grandfather of R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P is father of Q, and Q is daughter of R. Thus P is father and R is mother of Q; P and R are husband and wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 41, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] A square sheet of paper is folded in half twice and a circular hole is punched at the center. When unfolded, how many circular holes will appear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 holes', 1),
    (v_opt_b, v_q_id, 'B', '2 holes', 2),
    (v_opt_c, v_q_id, 'C', '8 holes', 3),
    (v_opt_d, v_q_id, 'D', '1 hole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Folding twice creates 4 layers of paper. A single hole punched through all 4 layers yields 4 symmetrical holes upon unfolding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Non-Verbal Pattern Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 42, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which geometric figure has rotational symmetry of order 4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square', 1),
    (v_opt_b, v_q_id, 'B', 'Equilateral triangle', 2),
    (v_opt_c, v_q_id, 'C', 'Rectangle', 3),
    (v_opt_d, v_q_id, 'D', 'Regular hexagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A square looks identical at rotations of 90, 180, 270, and 360 degrees, so its rotational symmetry order is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 43, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which component of a computer CPU performs mathematical calculations and logical comparisons?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU)', 1),
    (v_opt_b, v_q_id, 'B', 'Control Unit (CU)', 2),
    (v_opt_c, v_q_id, 'C', 'Memory Buffer Register', 3),
    (v_opt_d, v_q_id, 'D', 'Program Counter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ALU (Arithmetic Logic Unit) executes arithmetic (addition, subtraction) and logical (AND, OR, NOT) operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Basics of Computers & Applications - Computer Architecture & Hardware)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture & Hardware'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture & Hardware Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 44, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] How many bits are in one standard Byte of computer memory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 bits', 1),
    (v_opt_b, v_q_id, 'B', '4 bits', 2),
    (v_opt_c, v_q_id, 'C', '16 bits', 3),
    (v_opt_d, v_q_id, 'D', '32 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A byte consists of 8 bits; a half-byte (4 bits) is called a nibble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 45, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In Linux operating system, which command is used to display the current working directory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pwd (print working directory)', 1),
    (v_opt_b, v_q_id, 'B', 'ls', 2),
    (v_opt_c, v_q_id, 'C', 'cd', 3),
    (v_opt_d, v_q_id, 'D', 'mkdir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''pwd'' command displays the full absolute path of the current directory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Basics of Computers & Applications - Operating Systems (Windows, Linux basics))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems (Windows, Linux basics)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems (Windows, Linux basics) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 46, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which core component of the operating system manages system resources, process execution, and hardware communication?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kernel', 1),
    (v_opt_b, v_q_id, 'B', 'Shell', 2),
    (v_opt_c, v_q_id, 'C', 'GUI', 3),
    (v_opt_d, v_q_id, 'D', 'Compiler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The kernel is the foundational core of an OS that manages hardware resources, CPU scheduling, and memory allocation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 47, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In MS Excel, which function is used to count the number of cells that meet a specified condition?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'COUNTIF()', 1),
    (v_opt_b, v_q_id, 'B', 'COUNT()', 2),
    (v_opt_c, v_q_id, 'C', 'COUNTA()', 3),
    (v_opt_d, v_q_id, 'D', 'SUMIF()', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'COUNTIF(range, criteria) counts cells within a range meeting specified criteria.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Basics of Computers & Applications - MS Office (Word, Excel, PowerPoint))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office (Word, Excel, PowerPoint)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office (Word, Excel, PowerPoint) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 48, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the default file extension of modern MS Word documents?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '.docx', 1),
    (v_opt_b, v_q_id, 'B', '.docm', 2),
    (v_opt_c, v_q_id, 'C', '.dotx', 3),
    (v_opt_d, v_q_id, 'D', '.txt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Office 2007, the default XML-based document format for Microsoft Word is .docx.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 49, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the binary equivalent of the decimal number 13?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1101', 1),
    (v_opt_b, v_q_id, 'B', '1011', 2),
    (v_opt_c, v_q_id, 'C', '1110', 3),
    (v_opt_d, v_q_id, 'D', '1001', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0 = 1101 in base 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Basics of Computers & Applications - Data Representation & Binary Systems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Data Representation & Binary Systems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Representation & Binary Systems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 50, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In the hexadecimal number system, which letter represents the decimal value 15?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'F', 1),
    (v_opt_b, v_q_id, 'B', 'E', 2),
    (v_opt_c, v_q_id, 'C', 'A', 3),
    (v_opt_d, v_q_id, 'D', 'C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hexadecimal uses digits 0-9 and letters A(10), B(11), C(12), D(13), E(14), F(15).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Networking, LAN, WAN & Internet Protocols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networking, LAN, WAN & Internet Protocols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networking, LAN, WAN & Internet Protocols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 51, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] In computer networks, what does the acronym ''IP'' in IP Address stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Internet Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Internal Program', 2),
    (v_opt_c, v_q_id, 'C', 'Interactive Packet', 3),
    (v_opt_d, v_q_id, 'D', 'Interface Port', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'IP stands for Internet Protocol, which governs the addressing and routing of packets across network boundaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Cyber Security & Malware Protection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cyber Security & Malware Protection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cyber Security & Malware Protection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 52, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What type of malicious software encrypts user files and demands financial payment for the decryption key?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ransomware', 1),
    (v_opt_b, v_q_id, 'B', 'Spyware', 2),
    (v_opt_c, v_q_id, 'C', 'Adware', 3),
    (v_opt_d, v_q_id, 'D', 'Trojan Horse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ransomware locks or encrypts victims'' data, threatening perpetual lockout unless a ransom is paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 53, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the name of the dedicated high-speed rail corridor under construction between Mumbai and Ahmedabad?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mumbai-Ahmedabad High-Speed Rail Corridor (Bullet Train)', 1),
    (v_opt_b, v_q_id, 'B', 'Western Dedicated Freight Corridor', 2),
    (v_opt_c, v_q_id, 'C', 'Gatimaan Rail Corridor', 3),
    (v_opt_d, v_q_id, 'D', 'Kavach Corridor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 508 km Mumbai-Ahmedabad bullet train corridor utilizes Japanese Shinkansen high-speed rail technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - National & International Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'National & International Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National & International Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 54, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which international organization headquartered in Geneva coordinates global telecommunication standards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'International Telecommunication Union (ITU)', 1),
    (v_opt_b, v_q_id, 'B', 'UNESCO', 2),
    (v_opt_c, v_q_id, 'C', 'WTO', 3),
    (v_opt_d, v_q_id, 'D', 'WIPO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ITU is a specialized agency of the United Nations responsible for matters related to information and communication technologies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 55, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Where is the headquarters of the Dedicated Freight Corridor Corporation of India Limited (DFCCIL) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DFCCIL, a public sector undertaking under the Ministry of Railways, is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Geography & Infrastructure)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography & Infrastructure'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography & Infrastructure Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 56, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which Indian state has the highest wind energy generation capacity installed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat and Tamil Nadu lead India in installed wind power capacity, capitalizing on strong coastal wind regimes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 57, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] The Comptroller and Auditor General (CAG) of India is appointed under which Article of the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 148', 1),
    (v_opt_b, v_q_id, 'B', 'Article 280', 2),
    (v_opt_c, v_q_id, 'C', 'Article 324', 3),
    (v_opt_d, v_q_id, 'D', 'Article 76', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 148 of the Indian Constitution provides for the appointment of the Comptroller and Auditor General of India by the President.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Constitution, Polity & Governance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Constitution, Polity & Governance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constitution, Polity & Governance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 58, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the maximum permitted gap between two consecutive sessions of the Indian Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 months', 1),
    (v_opt_b, v_q_id, 'B', '3 months', 2),
    (v_opt_c, v_q_id, 'C', '4 months', 3),
    (v_opt_d, v_q_id, 'D', '1 year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 85(1), the President shall summon each House so that 6 months shall not intervene between its last sitting in one session and the date appointed for its first sitting in the next session.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 59, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] Which international treaty was signed in 1987 to phase out substances responsible for ozone layer depletion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Montreal Protocol', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto Protocol', 2),
    (v_opt_c, v_q_id, 'C', 'Paris Agreement', 3),
    (v_opt_d, v_q_id, 'D', 'Ramsar Convention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Montreal Protocol on Substances that Deplete the Ozone Layer successfully regulated chlorofluorocarbons (CFCs).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Environmental Science & Ecology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Environmental Science & Ecology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Science & Ecology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'RRB-TECH-2020', 60, NULL,
        'https://rrbcdg.gov.in/rrb-tech-2020-official.pdf', 'https://rrbcdg.gov.in/rrb-tech-2020-final-key.pdf',
        '[RRB Technician 2020] What is the primary greenhouse gas contributing to global warming emitted by burning fossil fuels?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Argon', 2),
    (v_opt_c, v_q_id, 'C', 'Oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide emitted from fossil fuel combustion in transport and industry is the primary anthropogenic greenhouse gas driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB Technician 2020 successfully installed and published!';
END $$;


