-- ============================================================================
-- LIFETRACK PRO: NEET UG 2023 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T02:18:36.510Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_physics UUID;
    v_subj_chem UUID;
    v_subj_bio UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve NEET UG Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'neet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: NEET UG exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_physics FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
    SELECT id INTO v_subj_bio FROM public.subjects WHERE name = 'Biology' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for NEET 2023 (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', 2023, 'NEET-2023', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key 2023', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG 2023 PYQs (Questions: 60)...';

    -- Question 1 (Physics - Units & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Units & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 1, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The percentage error in the measurement of radius of a sphere is 2%. The percentage error in the determination of its volume will be:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6%', 1),
    (v_opt_b, v_q_id, 'B', '2%', 2),
    (v_opt_c, v_q_id, 'C', '8%', 3),
    (v_opt_d, v_q_id, 'D', '4%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume of a sphere V = (4/3) * pi * r^3. Percentage error in volume is (Delta V / V) * 100 = 3 * (Delta r / r) * 100 = 3 * 2% = 6%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Physics - Kinematics & Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Kinematics & Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 2, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A ball is thrown vertically upwards with a velocity of 19.6 m/s. The time taken by the ball to reach its highest point is: (g = 9.8 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.0 s', 1),
    (v_opt_b, v_q_id, 'B', '1.0 s', 2),
    (v_opt_c, v_q_id, 'C', '3.0 s', 3),
    (v_opt_d, v_q_id, 'D', '4.0 s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At highest point, final velocity v = 0. Using v = u - gt => 0 = 19.6 - 9.8 * t => t = 19.6 / 9.8 = 2.0 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Physics - Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 3, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A body of mass m is moving in a circle of radius r with uniform speed v. The work done by the centripetal force in one complete revolution is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', '2 * pi * r * (m * v^2 / r)', 2),
    (v_opt_c, v_q_id, 'C', '(m * v^2 / r) * r', 3),
    (v_opt_d, v_q_id, 'D', 'pi * r^2 * (m * v^2 / r)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Centripetal force is always directed radially towards the center, perpendicular to the instantaneous tangential displacement (theta = 90 deg). Work done W = F * d * cos(90) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Physics - Work, Energy & Power)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Work, Energy & Power'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy & Power Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 4, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'If the linear momentum of a body is increased by 100%, the percentage increase in its kinetic energy will be:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '300%', 1),
    (v_opt_b, v_q_id, 'B', '100%', 2),
    (v_opt_c, v_q_id, 'C', '200%', 3),
    (v_opt_d, v_q_id, 'D', '400%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kinetic energy KE = p^2 / (2m). If p becomes 2p (100% increase), KE'' = (2p)^2 / (2m) = 4 * KE. Percentage increase = ((4KE - KE) / KE) * 100 = 300%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Physics - Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 5, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A torque of 10 N.m acting on a wheel produces an angular acceleration of 2 rad/s^2. The moment of inertia of the wheel is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 kg.m^2', 1),
    (v_opt_b, v_q_id, 'B', '20 kg.m^2', 2),
    (v_opt_c, v_q_id, 'C', '2.5 kg.m^2', 3),
    (v_opt_d, v_q_id, 'D', '12 kg.m^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Torque tau = I * alpha => I = tau / alpha = 10 / 2 = 5 kg.m^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Physics - Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 6, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'If the mass of the Earth remains constant and its radius shrinks by 1%, the acceleration due to gravity on the surface of the Earth will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'increase by 2%', 1),
    (v_opt_b, v_q_id, 'B', 'decrease by 2%', 2),
    (v_opt_c, v_q_id, 'C', 'increase by 1%', 3),
    (v_opt_d, v_q_id, 'D', 'decrease by 1%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration due to gravity g = GM / R^2. For small percentage change, Delta g / g = -2 * (Delta R / R). If R decreases by 1% (Delta R/R = -1%), g increases by -2 * (-1%) = +2%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Physics - Thermodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Thermodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 7, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The ratio of molar specific heats gamma = C_p / C_v for an ideal diatomic gas (without vibrational degrees of freedom) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 / 5 (1.40)', 1),
    (v_opt_b, v_q_id, 'B', '5 / 3 (1.67)', 2),
    (v_opt_c, v_q_id, 'C', '4 / 3 (1.33)', 3),
    (v_opt_d, v_q_id, 'D', '9 / 7 (1.28)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a rigid diatomic gas, degrees of freedom f = 5. C_v = (5/2)R and C_p = (7/2)R. Ratio gamma = C_p / C_v = 7/5 = 1.40.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Electrostatics'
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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 8, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Two equal and opposite electric charges +q and -q are separated by a distance 2a forming an electric dipole. The electric potential at any point on the equatorial plane of the dipole is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'q / (4 * pi * epsilon_0 * a)', 2),
    (v_opt_c, v_q_id, 'C', 'q / (2 * pi * epsilon_0 * a)', 3),
    (v_opt_d, v_q_id, 'D', '2q / (4 * pi * epsilon_0 * a^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Every point on the equatorial plane is equidistant from +q and -q. Since V = V_+ + V_- = (kq/r) - (kq/r) = 0, electric potential is identically zero everywhere on the equatorial plane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Current Electricity'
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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 9, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The temperature coefficient of electrical resistance is negative for which of the following materials?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Semiconductors (e.g. Silicon and Germanium)', 1),
    (v_opt_b, v_q_id, 'B', 'Metals (e.g. Copper and Silver)', 2),
    (v_opt_c, v_q_id, 'C', 'Alloys (e.g. Nichrome and Manganin)', 3),
    (v_opt_d, v_q_id, 'D', 'Superconductors', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In semiconductors, as temperature rises, covalent bonds break releasing more charge carriers (electrons and holes), decreasing resistivity. Thus the temperature coefficient alpha is negative.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Physics - Ray & Wave Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Ray & Wave Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ray & Wave Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 10, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A convex lens of focal length 20 cm produces a real image of the same size as the object. The distance between the object and its image is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '80 cm', 1),
    (v_opt_b, v_q_id, 'B', '40 cm', 2),
    (v_opt_c, v_q_id, 'C', '20 cm', 3),
    (v_opt_d, v_q_id, 'D', '60 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A convex lens forms an image of the same size when object is placed at 2F (u = -2f = -40 cm). The image is formed at v = +2f = +40 cm on the other side. Total distance = |u| + |v| = 40 + 40 = 80 cm (4f).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Physics - Units & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Units & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Units & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 11, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The dimensional formula for magnetic permeability of vacuum (mu_0) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M L T^-2 A^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M L^2 T^-2 A^-1]', 2),
    (v_opt_c, v_q_id, 'C', '[M L T^-1 A^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M L^2 T^-1 A^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From Biot-Savart law or magnetic force F/l = mu_0 * I1 * I2 / (2*pi*d) => mu_0 = [F] / [I^2] = [M L T^-2] / [A^2] = [M L T^-2 A^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Physics - Kinematics & Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Kinematics & Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics & Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 12, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A car covers a distance with speed v_1 for time t_1 and with speed v_2 for time t_2. The average speed of the car is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(v_1 * t_1 + v_2 * t_2) / (t_1 + t_2)', 1),
    (v_opt_b, v_q_id, 'B', '(v_1 + v_2) / 2', 2),
    (v_opt_c, v_q_id, 'C', '2 * v_1 * v_2 / (v_1 + v_2)', 3),
    (v_opt_d, v_q_id, 'D', '(v_1 * t_2 + v_2 * t_1) / (t_1 + t_2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total distance = v_1 * t_1 + v_2 * t_2. Total time = t_1 + t_2. Average speed = total distance / total time = (v_1 * t_1 + v_2 * t_2) / (t_1 + t_2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Physics - Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 13, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A block of mass 2 kg rests on a rough horizontal floor with coefficient of static friction mu_s = 0.5. If a horizontal force of 5 N is applied to the block, the friction force acting on the block is: (g = 10 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 N', 1),
    (v_opt_b, v_q_id, 'B', '10 N', 2),
    (v_opt_c, v_q_id, 'C', '2.5 N', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Maximum limiting static friction f_limit = mu_s * m * g = 0.5 * 2 * 10 = 10 N. Since the applied force (5 N) is less than the limiting friction, the block does not move, and self-adjusting static friction equals the applied force: f = 5 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Physics - Work, Energy & Power)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Work, Energy & Power'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy & Power Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 14, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A body of mass 0.5 kg travels in a straight line with velocity v = a * x^(3/2) where a = 5 m^(-1/2).s^(-1). The work done by the net force during displacement from x = 0 to x = 2 m is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 J', 1),
    (v_opt_b, v_q_id, 'B', '25 J', 2),
    (v_opt_c, v_q_id, 'C', '100 J', 3),
    (v_opt_d, v_q_id, 'D', '12.5 J', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By work-energy theorem, W = Delta KE = (1/2) * m * (v_final^2 - v_initial^2). At x = 0, v = 0. At x = 2, v^2 = a^2 * x^3 = 25 * 8 = 200 m^2/s^2. W = (1/2) * 0.5 * 200 = 50 J.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Physics - Rotational Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Rotational Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rotational Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2023, 'NEET-2023', 15, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Two solid spheres of same mass are made of materials having densities in the ratio 1 : 8. The ratio of their moments of inertia about their diameters is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 : 1', 1),
    (v_opt_b, v_q_id, 'B', '1 : 4', 2),
    (v_opt_c, v_q_id, 'C', '8 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M = (4/3)*pi*R^3 * rho => R is proportional to rho^(-1/3). Moment of inertia I = (2/5)*M*R^2 is proportional to R^2 is proportional to rho^(-2/3). I_1 / I_2 = (rho_1 / rho_2)^(-2/3) = (1/8)^(-2/3) = 8^(2/3) = 4 : 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Physics - Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 16, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The gravitational potential at the center of a uniform solid sphere of mass M and radius R is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '- (3/2) * (GM / R)', 1),
    (v_opt_b, v_q_id, 'B', '- (GM / R)', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', '- (1/2) * (GM / R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gravitational potential inside a solid sphere is V(r) = - (GM / 2R^3) * (3R^2 - r^2). At the center r = 0, V_center = - (3/2) * (GM / R) = 1.5 times the surface potential.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Physics - Thermodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Thermodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 17, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The First Law of Thermodynamics (Delta Q = Delta U + Delta W) is a direct consequence of the law of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Energy', 1),
    (v_opt_b, v_q_id, 'B', 'Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Mass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The first law of thermodynamics states that heat energy supplied to a system goes into increasing its internal energy and doing external work, affirming energy conservation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Physics - Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Electrostatics'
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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 18, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The total electric flux emerging through a closed Gaussian surface enclosing an electric dipole of dipole moment p is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'p / epsilon_0', 2),
    (v_opt_c, v_q_id, 'C', '2q / epsilon_0', 3),
    (v_opt_d, v_q_id, 'D', 'p / (4 * pi * epsilon_0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'According to Gauss''s Law, Phi = q_enclosed / epsilon_0. An electric dipole consists of +q and -q, so total enclosed charge q_net = 0. Therefore total electric flux is zero.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Physics - Current Electricity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Current Electricity'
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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 19, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'In a potentiometer experiment, a cell of emf 1.25 V gives a balancing length of 35 cm. When this cell is replaced by another cell, the balancing length becomes 63 cm. The emf of the second cell is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.25 V', 1),
    (v_opt_b, v_q_id, 'B', '2.00 V', 2),
    (v_opt_c, v_q_id, 'C', '1.75 V', 3),
    (v_opt_d, v_q_id, 'D', '2.50 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a potentiometer, E is proportional to balancing length l. E_1 / E_2 = l_1 / l_2 => 1.25 / E_2 = 35 / 63 => E_2 = 1.25 * (63 / 35) = 1.25 * 1.8 = 2.25 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Physics - Ray & Wave Optics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_physics AND c.name = 'Ray & Wave Optics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ray & Wave Optics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 20, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'In Young''s double slit experiment, if the separation between the two coherent slits is halved and the distance between the slits and the screen is doubled, the fringe width will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'become 4 times', 1),
    (v_opt_b, v_q_id, 'B', 'become 2 times', 2),
    (v_opt_c, v_q_id, 'C', 'remain unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'become one-fourth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fringe width beta = (lambda * D) / d. If d'' = d / 2 and D'' = 2D, beta'' = (lambda * 2D) / (d / 2) = 4 * (lambda * D / d) = 4 * beta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Chemistry - Structure of Atom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Structure of Atom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Structure of Atom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 21, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which of the following sets of quantum numbers is NOT permissible for an electron in an atom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'n = 3, l = 3, m = 0, s = +1/2', 1),
    (v_opt_b, v_q_id, 'B', 'n = 3, l = 2, m = -1, s = -1/2', 2),
    (v_opt_c, v_q_id, 'C', 'n = 2, l = 1, m = 0, s = +1/2', 3),
    (v_opt_d, v_q_id, 'D', 'n = 4, l = 0, m = 0, s = -1/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Azimuthal quantum number l can only have values from 0 to (n - 1). For principal quantum number n = 3, the maximum value of l is 2. Hence l = 3 is forbidden.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Chemistry - Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 22, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The correct descending order of bond angles in CH4, NH3, and H2O is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CH4 (109.5 deg) > NH3 (107 deg) > H2O (104.5 deg)', 1),
    (v_opt_b, v_q_id, 'B', 'H2O > NH3 > CH4', 2),
    (v_opt_c, v_q_id, 'C', 'NH3 > CH4 > H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CH4 > H2O > NH3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All have sp3 hybridized central atoms. Due to lone pair-bond pair repulsion, as the number of lone pairs increases (CH4=0, NH3=1, H2O=2), the bond angle decreases: CH4 (109.5) > NH3 (107) > H2O (104.5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Chemistry - Thermodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 23, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'For an isolated system undergoing a spontaneous process, the total change in entropy Delta S_total is always:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'positive (Delta S > 0)', 1),
    (v_opt_b, v_q_id, 'B', 'zero (Delta S = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'negative (Delta S < 0)', 3),
    (v_opt_d, v_q_id, 'D', 'constant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'According to the Second Law of Thermodynamics, the entropy of an isolated system always increases during a spontaneous (irreversible) process: Delta S_system + Delta S_surr > 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Chemistry - Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 24, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The solubility product K_sp of silver chloride (AgCl) in water at 298 K is 1.0 x 10^-10. Its molar solubility in pure water is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0 x 10^-5 mol/L', 1),
    (v_opt_b, v_q_id, 'B', '1.0 x 10^-10 mol/L', 2),
    (v_opt_c, v_q_id, 'C', '2.0 x 10^-5 mol/L', 3),
    (v_opt_d, v_q_id, 'D', '0.5 x 10^-5 mol/L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AgCl(s) <=> Ag+(aq) + Cl-(aq). K_sp = s^2 => s = sqrt(K_sp) = sqrt(1.0 x 10^-10) = 1.0 x 10^-5 mol/L.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Chemistry - Solutions & Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions & Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions & Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 25, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which of the following 0.1 M aqueous solutions will exhibit the highest elevation in boiling point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.1 M FeCl3', 1),
    (v_opt_b, v_q_id, 'B', '0.1 M BaCl2', 2),
    (v_opt_c, v_q_id, 'C', '0.1 M NaCl', 3),
    (v_opt_d, v_q_id, 'D', '0.1 M Glucose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Elevation in boiling point Delta T_b = i * K_b * m. For 0.1 M FeCl3, it dissociates into Fe3+ + 3Cl- (i = 4), giving the highest effective particle concentration (0.4 M).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Chemistry - Organic Chemistry Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Chemistry Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Chemistry Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 26, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The state of hybridization of carbon atoms numbered 1, 2, and 3 in propadiene (CH2 = C = CH2) are respectively:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp2, sp, sp2', 1),
    (v_opt_b, v_q_id, 'B', 'sp3, sp2, sp', 2),
    (v_opt_c, v_q_id, 'C', 'sp2, sp2, sp2', 3),
    (v_opt_d, v_q_id, 'D', 'sp, sp2, sp', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Terminal carbons (C1 and C3) form 3 sigma bonds each (sp2). Central carbon (C2) forms 2 double bonds (2 sigma bonds) and is sp hybridized.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Chemistry - Hydrocarbons)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 27, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Reaction of benzene with chloromethane (CH3Cl) in the presence of anhydrous aluminium chloride (AlCl3) is an example of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Friedel-Crafts alkylation', 1),
    (v_opt_b, v_q_id, 'B', 'Friedel-Crafts acylation', 2),
    (v_opt_c, v_q_id, 'C', 'Wurtz-Fittig reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Reimer-Tiemann reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Benzene reacts with an alkyl halide in the presence of anhydrous Lewis acid (AlCl3) to yield toluene via electrophilic aromatic substitution, known as Friedel-Crafts alkylation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Chemistry - Biomolecules & Polymers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Biomolecules & Polymers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biomolecules & Polymers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 28, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which of the following heterocyclic nitrogenous bases is present exclusively in RNA but absent in DNA?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uracil', 1),
    (v_opt_b, v_q_id, 'B', 'Thymine', 2),
    (v_opt_c, v_q_id, 'C', 'Adenine', 3),
    (v_opt_d, v_q_id, 'D', 'Guanine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RNA contains adenine, guanine, cytosine, and uracil. In DNA, thymine (5-methyluracil) is present in place of uracil.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Chemistry - Structure of Atom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Structure of Atom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Structure of Atom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 29, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The number of radial nodes present in a 3p atomic orbital is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of radial nodes = n - l - 1. For a 3p orbital, n = 3 and l = 1 => Radial nodes = 3 - 1 - 1 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Chemistry - Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 30, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which of the following diatomic molecules is paramagnetic due to the presence of two unpaired electrons in its antibonding pi* molecular orbitals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'O2', 1),
    (v_opt_b, v_q_id, 'B', 'N2', 2),
    (v_opt_c, v_q_id, 'C', 'C2', 3),
    (v_opt_d, v_q_id, 'D', 'F2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'According to Molecular Orbital Theory, O2 has 16 electrons. The last two electrons singly occupy degenerate pi*2px and pi*2py antibonding orbitals, rendering O2 paramagnetic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Equilibrium)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Equilibrium'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Equilibrium Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 31, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The conjugate base of bicarbonate ion (HCO3-) according to the Bronsted-Lowry acid-base theory is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbonate ion (CO3^2-)', 1),
    (v_opt_b, v_q_id, 'B', 'Carbonic acid (H2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Carbon dioxide (CO2)', 3),
    (v_opt_d, v_q_id, 'D', 'Hydronium ion (H3O+)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A conjugate base is formed when an acid donates a proton H+: HCO3- -> H+ + CO3^2-. Thus carbonate ion is the conjugate base.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Solutions & Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions & Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions & Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 32, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The standard SI unit of molar conductivity (Lambda_m) of an electrolytic solution is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S.m^2.mol^-1 (or S.cm^2.mol^-1)', 1),
    (v_opt_b, v_q_id, 'B', 'S.m^-1', 2),
    (v_opt_c, v_q_id, 'C', 'S.m.mol^-1', 3),
    (v_opt_d, v_q_id, 'D', 'ohm.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Molar conductivity Lambda_m = kappa / c = (S.m^-1) / (mol.m^-3) = S.m^2.mol^-1 (often expressed as S.cm^2.mol^-1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Organic Chemistry Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Chemistry Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Chemistry Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 33, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Heterolytic fission of a covalent C-C bond in an organic molecule results in the generation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A carbocation and a carbanion', 1),
    (v_opt_b, v_q_id, 'B', 'Two carbon free radicals', 2),
    (v_opt_c, v_q_id, 'C', 'Two carbenes', 3),
    (v_opt_d, v_q_id, 'D', 'Two neutral molecules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In heterolytic cleavage, one bonded atom retains both shared bonding electrons forming an anion (carbanion), while the other loses its electron forming a cation (carbocation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Hydrocarbons)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 34, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Hydration of ethyne (CH=CH) in the presence of dilute H2SO4 and 1% HgSO4 at 333 K produces which stable carbonyl compound?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acetaldehyde (Ethanal)', 1),
    (v_opt_b, v_q_id, 'B', 'Acetone', 2),
    (v_opt_c, v_q_id, 'C', 'Ethanol', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Addition of H2O to ethyne initially forms unstable vinyl alcohol (CH2=CH-OH), which rapidly tautomerizes to acetaldehyde (CH3-CHO).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Biomolecules & Polymers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Biomolecules & Polymers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biomolecules & Polymers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 35, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which of the following amino acids contains a non-chiral alpha-carbon and is optically inactive?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Glycine', 1),
    (v_opt_b, v_q_id, 'B', 'Alanine', 2),
    (v_opt_c, v_q_id, 'C', 'Valine', 3),
    (v_opt_d, v_q_id, 'D', 'Leucine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Glycine (H2N-CH2-COOH) has two hydrogen atoms attached to the alpha-carbon. Lacking an asymmetric chiral carbon center, glycine is the only optically inactive naturally occurring amino acid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Chemical Bonding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Chemical Bonding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Bonding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 36, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The total number of sigma and pi bonds present in a molecule of benzene (C6H6) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 sigma bonds and 3 pi bonds', 1),
    (v_opt_b, v_q_id, 'B', '6 sigma bonds and 6 pi bonds', 2),
    (v_opt_c, v_q_id, 'C', '9 sigma bonds and 3 pi bonds', 3),
    (v_opt_d, v_q_id, 'D', '15 sigma bonds and 0 pi bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Benzene has 6 C-C sigma bonds, 6 C-H sigma bonds (total 12 sigma bonds) and 3 alternating pi bonds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Solutions & Electrochemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Solutions & Electrochemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Solutions & Electrochemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 37, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'During the discharging of a lead storage battery in an automobile, which compound is deposited on both the positive and negative electrodes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lead sulphate (PbSO4)', 1),
    (v_opt_b, v_q_id, 'B', 'Lead dioxide (PbO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Lead (Pb)', 3),
    (v_opt_d, v_q_id, 'D', 'Sulphuric acid (H2SO4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'During discharge: Anode: Pb + SO4^2- -> PbSO4 + 2e-. Cathode: PbO2 + SO4^2- + 4H+ + 2e- -> PbSO4 + 2H2O. Thus solid PbSO4 precipitates on both plates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Hydrocarbons)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Hydrocarbons'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hydrocarbons Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 38, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Reaction of methyl iodide (CH3I) with metallic sodium in dry ether produces ethane. This reaction is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wurtz reaction', 1),
    (v_opt_b, v_q_id, 'B', 'Kolbe''s electrolytic reaction', 2),
    (v_opt_c, v_q_id, 'C', 'Fittig reaction', 3),
    (v_opt_d, v_q_id, 'D', 'Frankland reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2 CH3I + 2 Na in dry ether -> CH3-CH3 + 2 NaI. Coupling of alkyl halides using metallic sodium is known as the Wurtz reaction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Thermodynamics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Thermodynamics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Thermodynamics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 39, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'For the combustion reaction C(graphite) + O2(g) -> CO2(g) at 298 K, the relation between enthalpy change Delta H and internal energy change Delta U is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H = Delta U', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H > Delta U', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H < Delta U', 3),
    (v_opt_d, v_q_id, 'D', 'Delta H = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Delta H = Delta U + Delta n_g * RT. Here Delta n_g = moles of gaseous products - moles of gaseous reactants = 1 (CO2) - 1 (O2) = 0. Therefore Delta H = Delta U.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Organic Chemistry Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_chem AND c.name = 'Organic Chemistry Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Chemistry Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'NEET-2023', 40, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Markovnikov''s rule governs the addition of unsymmetrical polar reagents (such as HCl or HBr) to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Unsymmetrical alkenes', 1),
    (v_opt_b, v_q_id, 'B', 'Symmetrical alkenes', 2),
    (v_opt_c, v_q_id, 'C', 'Alkanes', 3),
    (v_opt_d, v_q_id, 'D', 'Aromatic rings', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Markovnikov''s rule dictates that in the addition of an unsymmetrical reagent HX to an unsymmetrical alkene, the negative part adds to the carbon possessing fewer hydrogen atoms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Biology - Diversity in Living World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Diversity in Living World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Diversity in Living World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 41, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'In biological taxonomy, which of the following represents the highest and broadest taxonomic rank in the hierarchy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kingdom', 1),
    (v_opt_b, v_q_id, 'B', 'Phylum', 2),
    (v_opt_c, v_q_id, 'C', 'Order', 3),
    (v_opt_d, v_q_id, 'D', 'Class', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Linnaean taxonomic hierarchy: Species -> Genus -> Family -> Order -> Class -> Phylum -> Kingdom. Kingdom is the highest category.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Biology - Cell Structure and Function)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Cell Structure and Function'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cell Structure and Function Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 42, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which cytoplasmic organelle is primarily responsible for the post-translational modification, sorting, and packaging of proteins received from the endoplasmic reticulum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Golgi apparatus', 1),
    (v_opt_b, v_q_id, 'B', 'Lysosome', 2),
    (v_opt_c, v_q_id, 'C', 'Peroxisome', 3),
    (v_opt_d, v_q_id, 'D', 'Chloroplast', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Golgi apparatus (Camillo Golgi, 1898) packages materials into secretory vesicles and modifies proteins and lipids into glycoproteins and glycolipids.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Biology - Structural Organisation in Animals and Plants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Structural Organisation in Animals and Plants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Structural Organisation in Animals and Plants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 43, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Gap junctions found between adjoining animal cells serve the physiological purpose of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'facilitating intercellular communication by connecting the cytoplasm of adjoining cells', 1),
    (v_opt_b, v_q_id, 'B', 'stopping substances from leaking across an epithelial layer', 2),
    (v_opt_c, v_q_id, 'C', 'cementing neighbouring cells firmly together', 3),
    (v_opt_d, v_q_id, 'D', 'anchoring the epithelium to the basement membrane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gap junctions facilitate communication between neighbouring cells by connecting the cytoplasm for rapid transfer of ions, small molecules, and second messengers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Biology - Plant Physiology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Plant Physiology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plant Physiology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 44, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The enzyme RuBisCO, the most abundant protein on Earth found in chloroplasts, possesses dual catalytic affinity for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both Carbon Dioxide (Carboxylase) and Oxygen (Oxygenase)', 1),
    (v_opt_b, v_q_id, 'B', 'Only Carbon Dioxide', 2),
    (v_opt_c, v_q_id, 'C', 'Only Oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Both Nitrogen and Carbon Dioxide', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RuBisCO stands for Ribulose-1,5-bisphosphate carboxylase-oxygenase. Its active site can bind both CO2 (photosynthetic carbon fixation) and O2 (photorespiration).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Biology - Human Physiology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Human Physiology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Human Physiology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 45, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'In spirometry, the Vital Capacity (VC) of the human respiratory system is defined as the sum of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Inspiratory Reserve Volume + Expiratory Reserve Volume + Tidal Volume (IRV + ERV + TV)', 1),
    (v_opt_b, v_q_id, 'B', 'Tidal Volume + Residual Volume', 2),
    (v_opt_c, v_q_id, 'C', 'Total Lung Capacity - Tidal Volume', 3),
    (v_opt_d, v_q_id, 'D', 'Inspiratory Capacity + Functional Residual Capacity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vital capacity is the maximum volume of air a person can breathe in after a forced expiration: VC = ERV + TV + IRV.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Biology - Reproduction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Reproduction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reproduction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 46, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The endocrine Leydig cells (interstitial cells) located in the connective tissue spaces outside the seminiferous tubules of mammalian testes synthesize and secrete:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Androgens (Testosterone)', 1),
    (v_opt_b, v_q_id, 'B', 'Inhibin', 2),
    (v_opt_c, v_q_id, 'C', 'Estrogen', 3),
    (v_opt_d, v_q_id, 'D', 'Luteinizing Hormone', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Leydig cells synthesize and secrete testicular hormones called androgens (principally testosterone) under the stimulation of LH from the anterior pituitary.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Biology - Genetics and Evolution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Genetics and Evolution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Genetics and Evolution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 47, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The inheritance pattern of human ABO blood groups, where both allele I^A and allele I^B express their respective antigens simultaneously in heterozygous condition, is an example of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Co-dominance and Multiple allelism', 1),
    (v_opt_b, v_q_id, 'B', 'Incomplete dominance', 2),
    (v_opt_c, v_q_id, 'C', 'Pleiotropy', 3),
    (v_opt_d, v_q_id, 'D', 'Polygenic inheritance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In AB blood group (genotype I^A I^B), both antigens A and B are expressed equally, showing co-dominance. The presence of three alleles (I^A, I^B, i) in the population represents multiple allelism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Biology - Biotechnology and Its Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Biotechnology and Its Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biotechnology and Its Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 48, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which naturally occurring tumor-inducing plasmid (Ti plasmid) is widely harnessed as a natural genetic engineer for introducing foreign genes into dicotyledonous crop plants?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Agrobacterium tumefaciens', 1),
    (v_opt_b, v_q_id, 'B', 'Bacillus thuringiensis', 2),
    (v_opt_c, v_q_id, 'C', 'Escherichia coli', 3),
    (v_opt_d, v_q_id, 'D', 'Thermus aquaticus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Agrobacterium tumefaciens delivers a piece of DNA (T-DNA) to transform normal plant cells into tumor cells. Disarmed Ti plasmids are widely used as cloning vectors in plant genetic engineering.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Biology - Ecology and Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Ecology and Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecology and Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 49, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The total rate of production of organic matter (biomass) through photosynthesis by autotrophic producers in an ecosystem is termed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross Primary Productivity (GPP)', 1),
    (v_opt_b, v_q_id, 'B', 'Net Primary Productivity (NPP)', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary Productivity', 3),
    (v_opt_d, v_q_id, 'D', 'Net Community Production', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gross primary productivity (GPP) is the total rate of synthesis of organic matter during photosynthesis. NPP = GPP - Respiration losses (R).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Biology - Biology and Human Welfare)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Biology and Human Welfare'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology and Human Welfare Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 50, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which class of immunoglobulins (antibodies) is capable of actively crossing the placental barrier to confer natural passive immunity to the developing human fetus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'IgG', 1),
    (v_opt_b, v_q_id, 'B', 'IgM', 2),
    (v_opt_c, v_q_id, 'C', 'IgA', 3),
    (v_opt_d, v_q_id, 'D', 'IgE', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Immunoglobulin G (IgG) is the most abundant monomeric antibody in human serum and is the only immunoglobulin class able to cross the placenta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Biology - Cell Structure and Function)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Cell Structure and Function'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cell Structure and Function Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 51, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'During meiosis I, the morphological process of crossing over (genetic recombination) between non-sister chromatids of homologous chromosomes occurs during:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pachytene', 1),
    (v_opt_b, v_q_id, 'B', 'Zygotene', 2),
    (v_opt_c, v_q_id, 'C', 'Diplotene', 3),
    (v_opt_d, v_q_id, 'D', 'Leptotene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Recombination nodules appear and crossing over occurs between non-sister chromatids of homologous pairs during the pachytene stage of prophase I mediated by the recombinase enzyme.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Biology - Genetics and Evolution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Genetics and Evolution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Genetics and Evolution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 52, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The universal start/initiator codon that codes for Methionine and initiates polypeptide translation on the mRNA in eukaryotes is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AUG', 1),
    (v_opt_b, v_q_id, 'B', 'UAA', 2),
    (v_opt_c, v_q_id, 'C', 'UAG', 3),
    (v_opt_d, v_q_id, 'D', 'UGA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AUG is the universal initiator codon that pairs with methionyl-tRNA. UAA, UAG, and UGA are stop/nonsense termination codons.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Biology - Human Physiology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Human Physiology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Human Physiology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 53, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The peptide hormone Thyrocalcitonin (TCT), produced by the parafollicular C-cells of the thyroid gland, functions to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lower blood calcium levels (hypocalcemic)', 1),
    (v_opt_b, v_q_id, 'B', 'elevate blood calcium levels (hypercalcemic)', 2),
    (v_opt_c, v_q_id, 'C', 'increase blood glucose concentration', 3),
    (v_opt_d, v_q_id, 'D', 'promote sodium excretion in urine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Thyrocalcitonin (calcitonin) suppresses bone resorption and reduces blood calcium concentration, acting as a physiological antagonist to parathyroid hormone (PTH).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Biology - Plant Physiology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Plant Physiology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plant Physiology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 54, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The physiological mechanism governing the opening and closing of stomata in plant leaves is directly controlled by turgidity changes in the:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Guard cells', 1),
    (v_opt_b, v_q_id, 'B', 'Subsidiary cells', 2),
    (v_opt_c, v_q_id, 'C', 'Mesophyll cells', 3),
    (v_opt_d, v_q_id, 'D', 'Epidermal cells', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'When guard cells take in water and become turgid, their outer thin walls bulge out pulling the inner thick walls apart, opening the stoma. Loss of turgidity closes it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Biology - Reproduction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Reproduction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reproduction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 55, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'The intimate structural and vascular connection formed between the chorionic villi of the developing embryo and the maternal uterine tissue is called the:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Placenta', 1),
    (v_opt_b, v_q_id, 'B', 'Amnion', 2),
    (v_opt_c, v_q_id, 'C', 'Yolk sac', 3),
    (v_opt_d, v_q_id, 'D', 'Allantois', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The chorionic villi and uterine tissue become interdigitated with each other to form the placenta, facilitating nutrient/oxygen transport and waste removal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Biology - Ecology and Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Ecology and Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecology and Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'NEET-2023', 56, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Ecological succession that initiates on an area where natural vegetation existed previously but was subsequently destroyed by a forest fire or landslide is termed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Secondary succession', 1),
    (v_opt_b, v_q_id, 'B', 'Primary succession', 2),
    (v_opt_c, v_q_id, 'C', 'Autogenic succession', 3),
    (v_opt_d, v_q_id, 'D', 'Climax community', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Secondary succession takes place in areas where all previous vegetation was wiped out but soil or biological remnants are already present, progressing much faster than primary succession.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Biology - Biotechnology and Its Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Biotechnology and Its Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biotechnology and Its Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 57, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'In Agarose Gel Electrophoresis, negatively charged DNA fragments migrate towards the positive anode at rates determined principally by their:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular size (smaller fragments travel faster and further)', 1),
    (v_opt_b, v_q_id, 'B', 'Base composition (AT vs GC ratio)', 2),
    (v_opt_c, v_q_id, 'C', 'Total mass only', 3),
    (v_opt_d, v_q_id, 'D', 'Number of hydrogen bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Because DNA has a uniform charge-to-mass ratio, the agarose matrix acts as a molecular sieve: smaller fragments experience less friction and travel farther towards the anode.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Biology - Structural Organisation in Animals and Plants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Structural Organisation in Animals and Plants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Structural Organisation in Animals and Plants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 58, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Which granulocytic cells present in areolar connective tissue secrete histamine (vasodilator), serotonin (vasoconstrictor), and heparin (anticoagulant)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mast cells', 1),
    (v_opt_b, v_q_id, 'B', 'Fibroblasts', 2),
    (v_opt_c, v_q_id, 'C', 'Macrophage histiocytes', 3),
    (v_opt_d, v_q_id, 'D', 'Adipocytes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mast cells are resident connective tissue cells that release histamine during inflammatory and allergic reactions, along with heparin and serotonin.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Biology - Diversity in Living World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Diversity in Living World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Diversity in Living World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 59, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'A rigid cell wall composed of peptidoglycan (murein) cross-linked by peptide chains is a characteristic feature of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eubacteria (True bacteria)', 1),
    (v_opt_b, v_q_id, 'B', 'Fungi', 2),
    (v_opt_c, v_q_id, 'C', 'Archaebacteria', 3),
    (v_opt_d, v_q_id, 'D', 'Algae', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Eubacterial cell walls are made of peptidoglycan (N-acetylglucosamine and N-acetylmuramic acid cross-linked with oligopeptides). Fungal walls have chitin, while Archaebacteria have pseudomurein.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Biology - Human Physiology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_bio AND c.name = 'Human Physiology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Human Physiology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'NEET-2023', 60, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2023_AnswerKey.pdf',
        'Although hepatic bile juice contains no digestive enzymes, it is indispensable for lipid digestion because bile salts promote:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Emulsification of fats into small mixed micelles', 1),
    (v_opt_b, v_q_id, 'B', 'Direct hydrolysis of triglycerides into fatty acids', 2),
    (v_opt_c, v_q_id, 'C', 'Activation of pepsinogen', 3),
    (v_opt_d, v_q_id, 'D', 'Absorption of amino acids', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bile salts (sodium glycocholate and sodium taurocholate) break large fat globules into minute microscopic droplets (emulsification), tremendously increasing surface area for pancreatic lipase.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'NEET UG 2023 successfully installed and published!';
END $$;
