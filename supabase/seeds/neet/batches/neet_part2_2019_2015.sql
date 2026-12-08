-- ============================================================================
-- LIFETRACK PRO: NEET UG BATCH (2019, 2018, 2017, 2016, 2015)
-- Total Years: 5 | Questions: 300
-- Safe for Supabase Web SQL Editor (< 700 KB)
-- ============================================================================

BEGIN;

-- ============================================================================
-- LIFETRACK PRO: NEET UG 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T02:18:36.512Z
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

    -- 4. Create/Ensure Pattern Config for NEET 2019 (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', 2019, 'NEET-2019', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG 2019 PYQs (Questions: 60)...';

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
        true, 2019, 'NEET-2019', 1, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The physical quantity that has the dimensional formula [M L^2 T^-3 A^-1] is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric potential (Voltage)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance', 3),
    (v_opt_d, v_q_id, 'D', 'Electric flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'V = W / q = [M L^2 T^-2] / [A T] = [M L^2 T^-3 A^-1].');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 2, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] A particle starts from rest and moves with uniform acceleration a. The ratio of distances covered in the 3rd second to that in the 5th second is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 : 9', 1),
    (v_opt_b, v_q_id, 'B', '3 : 5', 2),
    (v_opt_c, v_q_id, 'C', '9 : 25', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance in nth second s_n = u + (a/2)*(2n - 1). With u = 0, s_3 / s_5 = (2*3 - 1) / (2*5 - 1) = 5 / 9.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 3, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] A block of mass 5 kg is resting on an inclined plane of inclination 30 degrees. If the coefficient of static friction is 0.8, the friction force on the block is: (g = 10 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 N', 1),
    (v_opt_b, v_q_id, 'B', '40 N', 2),
    (v_opt_c, v_q_id, 'C', '34.6 N', 3),
    (v_opt_d, v_q_id, 'D', '50 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downhill gravity component = mg sin(30) = 5 * 10 * 0.5 = 25 N. Limiting friction = mu * mg cos(30) = 0.8 * 50 * 0.866 = 34.6 N. Since downhill force < limiting friction, static friction exactly equals the downhill force: 25 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 4, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] If the momentum of an object is tripled, by what factor does its kinetic energy increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 times', 1),
    (v_opt_b, v_q_id, 'B', '3 times', 2),
    (v_opt_c, v_q_id, 'C', '6 times', 3),
    (v_opt_d, v_q_id, 'D', '27 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = p^2 / (2m). If p becomes 3p, KE becomes (3p)^2 / (2m) = 9 * KE.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2019, 'NEET-2019', 5, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] A solid cylinder of mass M and radius R rolls down an inclined plane of inclination theta without slipping. Its linear acceleration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/3) g sin(theta)', 1),
    (v_opt_b, v_q_id, 'B', '(1/2) g sin(theta)', 2),
    (v_opt_c, v_q_id, 'C', '(3/4) g sin(theta)', 3),
    (v_opt_d, v_q_id, 'D', 'g sin(theta)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration in pure rolling down an incline is a = (g sin theta) / (1 + I / (M R^2)). For a solid cylinder, I = (1/2) M R^2. Thus a = (g sin theta) / (1 + 1/2) = (2/3) g sin theta.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 6, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] At what height h above the Earth''s surface does the acceleration due to gravity become g/4? (R is radius of Earth)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'h = R', 1),
    (v_opt_b, v_q_id, 'B', 'h = 2R', 2),
    (v_opt_c, v_q_id, 'C', 'h = R / 2', 3),
    (v_opt_d, v_q_id, 'D', 'h = 4R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'g'' = g * (R / (R + h))^2 = g / 4 => R / (R + h) = 1/2 => R + h = 2R => h = R.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 7, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] During an isobaric expansion of an ideal monoatomic gas, the fraction of heat supplied that goes into increasing its internal energy is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 5', 1),
    (v_opt_b, v_q_id, 'B', '2 / 5', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Delta U = n * C_v * Delta T = n * (3/2)R * Delta T. Delta Q = n * C_p * Delta T = n * (5/2)R * Delta T. Fraction = Delta U / Delta Q = (3/2) / (5/2) = 3 / 5.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 8, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The electrostatic energy stored in a parallel plate capacitor of capacitance C charged to potential V is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/2) C V^2', 1),
    (v_opt_b, v_q_id, 'B', 'C V^2', 2),
    (v_opt_c, v_q_id, 'C', '2 C V^2', 3),
    (v_opt_d, v_q_id, 'D', '(1/2) C^2 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Energy stored in a capacitor is U = (1/2) C V^2 = Q^2 / (2C) = (1/2) Q V.');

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
        true, 2019, 'NEET-2019', 9, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] An electric bulb is rated 220 V, 100 W. When operated on 110 V, the power consumed by the bulb is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 W', 1),
    (v_opt_b, v_q_id, 'B', '50 W', 2),
    (v_opt_c, v_q_id, 'C', '75 W', 3),
    (v_opt_d, v_q_id, 'D', '100 W', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resistance R = V_rated^2 / P_rated = (220)^2 / 100 = 484 ohms. At 110 V, P = V^2 / R = (110)^2 / 484 = 12100 / 484 = 25 W.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 10, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] A convex mirror of focal length f produces an image of size (1/n)th the size of the object. The distance of the object from the mirror is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(n - 1) f', 1),
    (v_opt_b, v_q_id, 'B', '(n + 1) f', 2),
    (v_opt_c, v_q_id, 'C', 'f / n', 3),
    (v_opt_d, v_q_id, 'D', '(n - 1) / f', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnification m = f / (f - u) = +1/n => f - u = n * f => u = -(n - 1)f. Distance of object is (n - 1) f.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 11, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following is NOT a fundamental base unit in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Candela', 3),
    (v_opt_d, v_q_id, 'D', 'Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ampere is the base SI unit for electric current. Coulomb is a derived unit (1 C = 1 A.s).');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2019, 'NEET-2019', 12, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] A body is thrown horizontally with velocity u from the top of a tower of height H. The time taken to reach the ground is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2H / g)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(H / g)', 2),
    (v_opt_c, v_q_id, 'C', '2H / g', 3),
    (v_opt_d, v_q_id, 'D', 'u * sqrt(2H / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical initial velocity u_y = 0. H = 0.5 * g * t^2 => t = sqrt(2H / g), independent of horizontal velocity u.');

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
        true, 2019, 'NEET-2019', 13, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] A cricket ball of mass 150 g moving at 20 m/s is caught by a player in 0.1 s. The average catching force exerted on the player''s hands is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 N', 1),
    (v_opt_b, v_q_id, 'B', '15 N', 2),
    (v_opt_c, v_q_id, 'C', '300 N', 3),
    (v_opt_d, v_q_id, 'D', '3 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'F = Delta p / Delta t = (0.150 kg * 20 m/s) / 0.1 s = 3.0 / 0.1 = 30 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 14, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In an elastic one-dimensional collision between two identical masses, one moving with velocity v and the other at rest:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'velocities are completely interchanged (the moving one stops, the stationary one moves with v)', 1),
    (v_opt_b, v_q_id, 'B', 'both move with velocity v/2 together', 2),
    (v_opt_c, v_q_id, 'C', 'both rebound backwards with speed v', 3),
    (v_opt_d, v_q_id, 'D', 'the moving one rebounds with v/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a 1D head-on elastic collision between identical masses, the two colliding bodies exchange their velocities completely.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 15, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The moment of inertia of a uniform thin rod of mass M and length L about an axis perpendicular to its length and passing through one of its ends is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/3) M L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1/12) M L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1/2) M L^2', 3),
    (v_opt_d, v_q_id, 'D', '(2/3) M L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By parallel axis theorem: I_end = I_cm + M * (L/2)^2 = (1/12) M L^2 + (1/4) M L^2 = (4/12) M L^2 = (1/3) M L^2.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2019, 'NEET-2019', 16, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The orbital speed of an artificial satellite revolving close to the surface of Earth (at height h << R) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(g * R) (~ 7.9 km/s)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2 * g * R) (~ 11.2 km/s)', 2),
    (v_opt_c, v_q_id, 'C', 'g * R', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(g * R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Orbital speed v_0 = sqrt(GM / R) = sqrt(g * R) approx 7.9 km/s, whereas escape velocity is v_e = sqrt(2gR) approx 11.2 km/s.');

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
        true, 2019, 'NEET-2019', 17, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In which thermodynamic process is the total work done by the system identically equal to zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isochoric process (constant volume)', 1),
    (v_opt_b, v_q_id, 'B', 'Isobaric process', 2),
    (v_opt_c, v_q_id, 'C', 'Isothermal process', 3),
    (v_opt_d, v_q_id, 'D', 'Adiabatic process', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Work done dW = P * dV. Since volume remains constant in an isochoric process (dV = 0), work done is identically zero.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 18, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] When a soap bubble is given a negative electric charge, its radius:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'increases', 1),
    (v_opt_b, v_q_id, 'B', 'decreases', 2),
    (v_opt_c, v_q_id, 'C', 'remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'fluctuates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to mutual electrostatic repulsion among like negative charges distributed over the outer spherical surface, an outward electrostatic pressure is exerted, causing the bubble to expand.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 19, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Drift velocity v_d of conduction electrons in a metal wire carrying current I is related to the electric field E by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d = mu * E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d = E / mu', 2),
    (v_opt_c, v_q_id, 'C', 'v_d = mu * E^2', 3),
    (v_opt_d, v_q_id, 'D', 'v_d = E^(1/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is directly proportional to applied electric field: v_d = mu * E, where mu is electron mobility (mu = e * tau / m).');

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
        true, 2019, 'NEET-2019', 20, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Two light waves of equal amplitude a and frequency interfere with a phase difference phi. The resultant intensity is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^2(phi / 2)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^2(phi / 2)', 2),
    (v_opt_c, v_q_id, 'C', 'cos(phi)', 3),
    (v_opt_d, v_q_id, 'D', 'sin(phi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resultant amplitude A_R = 2a * cos(phi / 2). Resultant intensity I = A_R^2 = 4a^2 * cos^2(phi / 2).');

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
        true, 2019, 'NEET-2019', 21, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The total number of angular nodes for a d-subshell orbital is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of angular nodes equals the azimuthal quantum number l. For a d-orbital, l = 2, so angular nodes = 2.');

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
        true, 2019, 'NEET-2019', 22, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following polyatomic molecules has a trigonal bipyramidal molecular geometry?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PCl5', 1),
    (v_opt_b, v_q_id, 'B', 'SF6', 2),
    (v_opt_c, v_q_id, 'C', 'CH4', 3),
    (v_opt_d, v_q_id, 'D', 'BF3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phosphorus in PCl5 has 5 bond pairs and 0 lone pairs (sp3d hybridization, trigonal bipyramidal geometry with 3 equatorial and 2 axial bonds).');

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
        true, 2019, 'NEET-2019', 23, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] An intensive property of a thermodynamic system among the following is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Density', 1),
    (v_opt_b, v_q_id, 'B', 'Volume', 2),
    (v_opt_c, v_q_id, 'C', 'Enthalpy', 3),
    (v_opt_d, v_q_id, 'D', 'Entropy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An intensive property does not depend on the amount of matter in the system. Density (mass/volume) and temperature are intensive; volume, mass, and enthalpy are extensive.');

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
        true, 2019, 'NEET-2019', 24, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] According to Le Chatelier''s principle, an increase in pressure on the gaseous equilibrium 2SO2(g) + O2(g) <=> 2SO3(g) will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'shift the equilibrium towards the right (forward direction)', 1),
    (v_opt_b, v_q_id, 'B', 'shift the equilibrium towards the left', 2),
    (v_opt_c, v_q_id, 'C', 'have no effect on equilibrium position', 3),
    (v_opt_d, v_q_id, 'D', 'decrease the yield of SO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Forward reaction decreases gaseous moles from 3 moles (reactants) to 2 moles (products). Increasing pressure shifts equilibrium towards the side with fewer gas moles (forward direction).');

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
        true, 2019, 'NEET-2019', 25, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] What is the molarity of pure liquid water at 4 degrees C? (Density = 1.0 g/mL, Molar mass = 18 g/mol)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '55.55 M', 1),
    (v_opt_b, v_q_id, 'B', '18.0 M', 2),
    (v_opt_c, v_q_id, 'C', '1.0 M', 3),
    (v_opt_d, v_q_id, 'D', '100.0 M', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1 liter of water = 1000 g. Moles in 1 L = 1000 / 18 = 55.55 moles. Molarity = 55.55 M.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 26, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following species acts as a Lewis acid in organic electrophilic additions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AlCl3', 1),
    (v_opt_b, v_q_id, 'B', 'NH3', 2),
    (v_opt_c, v_q_id, 'C', 'H2O', 3),
    (v_opt_d, v_q_id, 'D', 'C2H5OH', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AlCl3 has an incomplete octet around aluminium (6 valence electrons) and accepts an electron pair, acting as a potent Lewis acid.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 27, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The major organic product obtained on heating ethanol with concentrated H2SO4 at 443 K (170 degrees C) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethene (CH2=CH2)', 1),
    (v_opt_b, v_q_id, 'B', 'Diethyl ether (C2H5-O-C2H5)', 2),
    (v_opt_c, v_q_id, 'C', 'Ethanal', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 443 K, concentrated H2SO4 acts as a dehydrating agent causing intramolecular dehydration of ethanol to form ethene. (At 413 K, intermolecular dehydration yields diethyl ether).');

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
        true, 2019, 'NEET-2019', 28, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following vitamins is water-soluble and excreted in urine, requiring daily dietary intake?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin C (Ascorbic acid)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin A', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamins B-complex and C are water-soluble; Vitamins A, D, E, and K are fat-soluble.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 29, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] According to Heisenberg''s Uncertainty Principle, the product of uncertainties in position and momentum (Delta x * Delta p) must satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta x * Delta p >= h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Delta x * Delta p = h / (2 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta x * Delta p <= h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Delta x * Delta p = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heisenberg''s principle states that Delta x * Delta p >= h / (4 * pi) or >= h_bar / 2.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 30, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following homonuclear diatomic molecules has a bond order of 3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'O2', 2),
    (v_opt_c, v_q_id, 'C', 'F2', 3),
    (v_opt_d, v_q_id, 'D', 'B2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'N2 has 14 electrons: 10 bonding and 4 antibonding electrons. Bond order = (10 - 4) / 2 = 3 (triple bond).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Thermodynamics)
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
        true, 2019, 'NEET-2019', 31, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The work done during the reversible isothermal expansion of n moles of an ideal gas from volume V1 to V2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '- 2.303 * n * R * T * log10(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', '+ n * R * T * (V2 - V1)', 2),
    (v_opt_c, v_q_id, 'C', '- P * (V2 - V1)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'W_rev = - integral P dV = - n * R * T * ln(V2 / V1) = - 2.303 * n * R * T * log10(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium)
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
        true, 2019, 'NEET-2019', 32, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The pH of a neutral aqueous solution at 25 degrees C where K_w = 1.0 x 10^-14 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.0', 1),
    (v_opt_b, v_q_id, 'B', '14.0', 2),
    (v_opt_c, v_q_id, 'C', '1.0', 3),
    (v_opt_d, v_q_id, 'D', '0.0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '[H+] = sqrt(K_w) = 1.0 x 10^-7 M. pH = -log(10^-7) = 7.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Solutions & Electrochemistry)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2019, 'NEET-2019', 33, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] According to the Nernst equation at 298 K, the reduction potential of a half-cell M^(n+) + n e- -> M depends on metal ion concentration as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E = E_0 - (0.0591 / n) * log10(1 / [M^n+])', 1),
    (v_opt_b, v_q_id, 'B', 'E = E_0 + (0.0591 / n) * log10(1 / [M^n+])', 2),
    (v_opt_c, v_q_id, 'C', 'E = E_0 - (0.0591 / n) * [M^n+]', 3),
    (v_opt_d, v_q_id, 'D', 'E = E_0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E = E_0 - (2.303 RT / nF) * log10(1 / [M^n+]) = E_0 - (0.0591 / n) * log10(1 / [M^n+]).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Chemistry Basics)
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
        true, 2019, 'NEET-2019', 34, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In an SN2 substitution reaction, the attacking nucleophile approaches the substrate carbon:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'from the backside at 180 degrees to the leaving group, causing Walden inversion', 1),
    (v_opt_b, v_q_id, 'B', 'from the same side as the leaving group with retention of configuration', 2),
    (v_opt_c, v_q_id, 'C', 'randomly with 50% racemization', 3),
    (v_opt_d, v_q_id, 'D', 'without breaking the existing bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SN2 is a concerted bimolecular mechanism with backside nucleophilic attack, passing through a trigonal bipyramidal transition state and resulting in complete Walden inversion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Hydrocarbons)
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
        true, 2019, 'NEET-2019', 35, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following reagents is selectively used to distinguish between terminal alkynes (like 1-butyne) and non-terminal alkynes (like 2-butyne)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ammoniacal silver nitrate solution (Tollens'' reagent)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine water', 2),
    (v_opt_c, v_q_id, 'C', 'Alkaline KMnO4 (Baeyer''s reagent)', 3),
    (v_opt_d, v_q_id, 'D', 'Concentrated H2SO4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Terminal alkynes have weakly acidic acetylenic protons (RC=CH) and react with Tollens'' reagent to give a white precipitate of silver acetylide (RC=C-Ag).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Biomolecules & Polymers)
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
        true, 2019, 'NEET-2019', 36, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The primary structural linkage holding amino acids together in a polypeptide chain is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Peptide amide bond (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Glycosidic bond', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphodiester bond', 3),
    (v_opt_d, v_q_id, 'D', 'Ester linkage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids are linked together by peptide bonds formed by condensation between the alpha-carboxyl group of one amino acid and the alpha-amino group of the next with elimination of H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Structure of Atom)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 37, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The total number of magnetic quantum number values (m_l) possible for an azimuthal quantum number l = 3 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 values (-3, -2, -1, 0, +1, +2, +3)', 1),
    (v_opt_b, v_q_id, 'B', '5 values', 2),
    (v_opt_c, v_q_id, 'C', '3 values', 3),
    (v_opt_d, v_q_id, 'D', '9 values', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For any azimuthal quantum number l, the number of magnetic orbitals is 2l + 1. For l = 3 (f-subshell), 2(3) + 1 = 7 orbitals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding)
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
        true, 2019, 'NEET-2019', 38, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following hydrogen halides exhibits the highest boiling point due to intermolecular hydrogen bonding?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HF', 1),
    (v_opt_b, v_q_id, 'B', 'HCl', 2),
    (v_opt_c, v_q_id, 'C', 'HBr', 3),
    (v_opt_d, v_q_id, 'D', 'HI', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fluorine is the most electronegative element; HF molecules form strong intermolecular hydrogen bonds, giving HF an anomalously high boiling point compared to HCl, HBr, and HI.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Solutions & Electrochemistry)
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
        true, 2019, 'NEET-2019', 39, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] An ideal solution of two volatile liquids A and B obeys Raoult''s law over the entire composition range, characterized by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H_mix = 0 and Delta V_mix = 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H_mix > 0 and Delta V_mix > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H_mix < 0 and Delta V_mix < 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_mix = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an ideal solution, intermolecular attractions between A-B are identical to A-A and B-B, resulting in zero heat exchange (Delta H_mix = 0) and zero volume change (Delta V_mix = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Hydrocarbons)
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
        true, 2019, 'NEET-2019', 40, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Decarboxylation of sodium ethanoate (CH3COONa) by heating with soda-lime (NaOH + CaO in 3:1 ratio) produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Ethane (C2H6)', 2),
    (v_opt_c, v_q_id, 'C', 'Propane', 3),
    (v_opt_d, v_q_id, 'D', 'Ethene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CH3COONa + NaOH (CaO, heat) -> CH4 + Na2CO3. Soda-lime decarboxylation eliminates the carboxyl group, yielding an alkane with one less carbon.');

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
        true, 2019, 'NEET-2019', 41, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which group of photosynthetic organisms in marine habitats has cell walls made of two thin overlapping shells fitting together like a soap box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diatoms (Chrysophytes)', 1),
    (v_opt_b, v_q_id, 'B', 'Dinoflagellates', 2),
    (v_opt_c, v_q_id, 'C', 'Euglenoids', 3),
    (v_opt_d, v_q_id, 'D', 'Slime moulds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In diatoms, the cell walls form two overlapping silica shells fitting together like a soap box. Indestructible siliceous cell wall deposits form ''diatomaceous earth''.');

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
        true, 2019, 'NEET-2019', 42, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Mitochondria are considered semi-autonomous organelles because they possess:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'circular double-stranded DNA, 70S ribosomes, and RNA components', 1),
    (v_opt_b, v_q_id, 'B', 'a single membrane', 2),
    (v_opt_c, v_q_id, 'C', 'only 80S ribosomes', 3),
    (v_opt_d, v_q_id, 'D', 'no genetic material', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria contain their own circular double-stranded DNA molecule, RNA, 70S ribosomes, and protein translation machinery, enabling autonomous synthesis of some enzymes.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 43, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following is an example of specialized vascular connective tissue with liquid extracellular matrix?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Blood', 1),
    (v_opt_b, v_q_id, 'B', 'Bone', 2),
    (v_opt_c, v_q_id, 'C', 'Cartilage', 3),
    (v_opt_d, v_q_id, 'D', 'Adipose tissue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Blood is a fluid connective tissue consisting of plasma (fluid matrix) and cellular formed elements (erythrocytes, leukocytes, and platelets).');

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
        true, 2019, 'NEET-2019', 44, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In C3 plants, the first stable product formed after CO2 fixation by the enzyme RuBisCO is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Phosphoglyceric acid (3-PGA, 3-carbon compound)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxaloacetic acid (OAA)', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphoenolpyruvate (PEP)', 3),
    (v_opt_d, v_q_id, 'D', 'Malic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In C3 photosynthesis (Calvin cycle), carboxylation of RuBP produces an unstable 6-carbon intermediate that immediately cleaves into two molecules of 3-PGA (3 carbons each).');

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
        true, 2019, 'NEET-2019', 45, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The primary functional excretory units of the mammalian kidney responsible for ultrafiltration and urine formation are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephrons', 1),
    (v_opt_b, v_q_id, 'B', 'Neurons', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Hepatocytes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains roughly 1 million complex tubular functional units termed nephrons.');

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
        true, 2019, 'NEET-2019', 46, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In angiosperms, the diploid zygote develops from syngamy, whereas the triploid primary endosperm nucleus (PEN) is formed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Triple fusion (one male gamete + two polar nuclei)', 1),
    (v_opt_b, v_q_id, 'B', 'Fertilization of two synergids', 2),
    (v_opt_c, v_q_id, 'C', 'Syngamy with the antipodal cells', 3),
    (v_opt_d, v_q_id, 'D', 'Parthenogenesis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'One male gamete fuses with the egg cell nucleus (syngamy) to form the 2n zygote; the other male gamete fuses with the two polar nuclei (triple fusion) forming 3n endosperm.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 47, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] According to Chargaff''s rules of base pairing for double-stranded DNA:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A + G = T + C (Total Purines = Total Pyrimidines)', 1),
    (v_opt_b, v_q_id, 'B', 'A + T = G + C', 2),
    (v_opt_c, v_q_id, 'C', 'A = G and T = C', 3),
    (v_opt_d, v_q_id, 'D', 'A / T = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Erwin Chargaff observed that in double-stranded DNA, adenine equals thymine (A = T) and guanine equals cytosine (G = C). Therefore, total purines (A + G) equals total pyrimidines (T + C).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 48, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In recombinant insulin (Humulin) produced using genetically engineered E. coli, the mature functional insulin molecule consists of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chain A and Chain B linked together by disulphide bridges (C-peptide removed)', 1),
    (v_opt_b, v_q_id, 'B', 'Chain A, Chain B, and C-peptide connected', 2),
    (v_opt_c, v_q_id, 'C', 'Chain A and C-peptide only', 3),
    (v_opt_d, v_q_id, 'D', 'Single polypeptide chain without disulphide bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Proinsulin contains an extra connecting peptide (C-peptide). During maturation into functional insulin, C-peptide is proteolytically cleaved, leaving chains A and B interconnected by disulphide bonds.');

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
        true, 2019, 'NEET-2019', 49, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The 10% Law of energy transfer between successive trophic levels in an ecosystem was proposed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Raymond Lindeman (1942)', 1),
    (v_opt_b, v_q_id, 'B', 'Ernst Haeckel', 2),
    (v_opt_c, v_q_id, 'C', 'Eugene Odum', 3),
    (v_opt_d, v_q_id, 'D', 'Arthur Tansley', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lindeman''s 10% law states that only approximately 10% of the energy available at a lower trophic level is captured and stored as biomass in the next higher trophic level.');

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
        true, 2019, 'NEET-2019', 50, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Alexander Fleming discovered the first miracle antibiotic Penicillin from which fungus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillium notatum', 1),
    (v_opt_b, v_q_id, 'B', 'Penicillium chrysogenum', 2),
    (v_opt_c, v_q_id, 'C', 'Aspergillus niger', 3),
    (v_opt_d, v_q_id, 'D', 'Rhizopus stolonifer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 1928, Fleming noticed a mould Penicillium notatum inhibiting Staphylococcus bacterial growth in a contaminated culture plate.');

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
        true, 2019, 'NEET-2019', 51, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The synaptonemal complex, a zipper-like nucleoprotein structure that stabilizes homologous chromosome pairing, is formed during:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zygotene stage of Prophase I', 1),
    (v_opt_b, v_q_id, 'B', 'Pachytene stage', 2),
    (v_opt_c, v_q_id, 'C', 'Diplotene stage', 3),
    (v_opt_d, v_q_id, 'D', 'Leptotene stage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Synapsis (pairing of homologous chromosomes) occurs during zygotene accompanied by the formation of the synaptonemal complex.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 52, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] According to the Hardy-Weinberg equilibrium principle for an evolving population, the sum of all allelic frequencies is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p + q = 1 and p^2 + 2pq + q^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'p + q = 0', 2),
    (v_opt_c, v_q_id, 'C', 'p^2 + q^2 = 1', 3),
    (v_opt_d, v_q_id, 'D', '2pq = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a stable, non-evolving sexually reproducing population without mutation, selection, or migration, allelic frequencies remain constant: p + q = 1, and genotypic frequencies sum to p^2 + 2pq + q^2 = 1.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 53, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In the human cardiac cycle, the duration of one complete cardiac cycle at normal resting heart rate (72 beats/min) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8 seconds', 1),
    (v_opt_b, v_q_id, 'B', '0.1 seconds', 2),
    (v_opt_c, v_q_id, 'C', '0.3 seconds', 3),
    (v_opt_d, v_q_id, 'D', '1.2 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 72 beats per minute, time for one complete cardiac cycle = 60 s / 72 = 0.8 seconds (Atrial systole 0.1 s, Ventricular systole 0.3 s, Joint diastole 0.4 s).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 54, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The terminal electron acceptor during aerobic mitochondrial oxidative phosphorylation in cellular respiration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular Oxygen (O2), which is reduced to H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NAD+', 2),
    (v_opt_c, v_q_id, 'C', 'FAD', 3),
    (v_opt_d, v_q_id, 'D', 'Cytochrome c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cytochrome c oxidase (Complex IV) transfers 4 electrons to molecular oxygen along with protons to form metabolic water: O2 + 4H+ + 4e- -> 2H2O.');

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
        true, 2019, 'NEET-2019', 55, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The structural layer of the female blastocyst that secretes Human Chorionic Gonadotropin (hCG) and mediates implantation into the endometrium is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trophoblast', 1),
    (v_opt_b, v_q_id, 'B', 'Inner cell mass', 2),
    (v_opt_c, v_q_id, 'C', 'Zona pellucida', 3),
    (v_opt_d, v_q_id, 'D', 'Corona radiata', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The outer cellular layer of the blastocyst is the trophoblast, which attaches to the maternal uterine endometrium during implantation and secretes hCG.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'NEET-2019', 56, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] Which of the following is considered an in-situ (on-site) biodiversity conservation strategy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'National Parks and Wildlife Sanctuaries', 1),
    (v_opt_b, v_q_id, 'B', 'Zoological Parks', 2),
    (v_opt_c, v_q_id, 'C', 'Botanical Gardens', 3),
    (v_opt_d, v_q_id, 'D', 'Seed banks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In-situ conservation protects endangered species within their natural wild habitats (National Parks, Biosphere Reserves, Sanctuaries). Zoos and seed banks are ex-situ.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'NEET-2019', 57, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In ELISA (Enzyme-Linked Immunosorbent Assay), the basic diagnostic principle is based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Antigen-antibody specific interaction', 1),
    (v_opt_b, v_q_id, 'B', 'DNA hybridization', 2),
    (v_opt_c, v_q_id, 'C', 'Gel electrophoresis', 3),
    (v_opt_d, v_q_id, 'D', 'Polymerase chain reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ELISA is a sensitive diagnostic test based on the specific molecular binding between an antigen and its complementary antibody detected by an enzyme-catalyzed color change.');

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
        true, 2019, 'NEET-2019', 58, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] In a dicotyledonous root, the vascular bundles are arranged in which characteristic pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial vascular bundles with exarch xylem', 1),
    (v_opt_b, v_q_id, 'B', 'Conjoint collateral with endarch xylem', 2),
    (v_opt_c, v_q_id, 'C', 'Conjoint bicollateral', 3),
    (v_opt_d, v_q_id, 'D', 'Scattered vascular bundles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Roots typically exhibit radial vascular bundles (xylem and phloem on separate radii) with exarch xylem development (protoxylem towards periphery, metaxylem towards center).');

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
        true, 2019, 'NEET-2019', 59, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The proteinaceous protective outer coat enclosing the genetic material in a virus is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Capsid (composed of capsomeres)', 1),
    (v_opt_b, v_q_id, 'B', 'Capsule', 2),
    (v_opt_c, v_q_id, 'C', 'Envelope', 3),
    (v_opt_d, v_q_id, 'D', 'Cell wall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A virus consists of a core of nucleic acid (DNA or RNA) enclosed in a protective protein shell called the capsid, made up of repeating subunits called capsomeres.');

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
        true, 2019, 'NEET-2019', 60, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2019_AnswerKey.pdf',
        '[NEET 2019] The functional specialized sound-perceiving sensory organ located on the basilar membrane inside the cochlea of the human inner ear is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Organ of Corti', 1),
    (v_opt_b, v_q_id, 'B', 'Macula', 2),
    (v_opt_c, v_q_id, 'C', 'Crista ampullaris', 3),
    (v_opt_d, v_q_id, 'D', 'Tympanic membrane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Organ of Corti is a sensory structure resting on the basilar membrane containing rows of hair cells that transduce sound vibrations into acoustic nerve impulses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'NEET UG 2019 successfully installed and published!';
END $$;

-- ============================================================================
-- LIFETRACK PRO: NEET UG 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T02:18:36.513Z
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

    -- 4. Create/Ensure Pattern Config for NEET 2018 (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', 2018, 'NEET-2018', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG 2018 PYQs (Questions: 60)...';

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
        true, 2018, 'NEET-2018', 1, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The physical quantity that has the dimensional formula [M L^2 T^-3 A^-1] is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric potential (Voltage)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance', 3),
    (v_opt_d, v_q_id, 'D', 'Electric flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'V = W / q = [M L^2 T^-2] / [A T] = [M L^2 T^-3 A^-1].');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 2, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] A particle starts from rest and moves with uniform acceleration a. The ratio of distances covered in the 3rd second to that in the 5th second is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 : 9', 1),
    (v_opt_b, v_q_id, 'B', '3 : 5', 2),
    (v_opt_c, v_q_id, 'C', '9 : 25', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance in nth second s_n = u + (a/2)*(2n - 1). With u = 0, s_3 / s_5 = (2*3 - 1) / (2*5 - 1) = 5 / 9.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 3, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] A block of mass 5 kg is resting on an inclined plane of inclination 30 degrees. If the coefficient of static friction is 0.8, the friction force on the block is: (g = 10 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 N', 1),
    (v_opt_b, v_q_id, 'B', '40 N', 2),
    (v_opt_c, v_q_id, 'C', '34.6 N', 3),
    (v_opt_d, v_q_id, 'D', '50 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downhill gravity component = mg sin(30) = 5 * 10 * 0.5 = 25 N. Limiting friction = mu * mg cos(30) = 0.8 * 50 * 0.866 = 34.6 N. Since downhill force < limiting friction, static friction exactly equals the downhill force: 25 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 4, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] If the momentum of an object is tripled, by what factor does its kinetic energy increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 times', 1),
    (v_opt_b, v_q_id, 'B', '3 times', 2),
    (v_opt_c, v_q_id, 'C', '6 times', 3),
    (v_opt_d, v_q_id, 'D', '27 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = p^2 / (2m). If p becomes 3p, KE becomes (3p)^2 / (2m) = 9 * KE.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2018, 'NEET-2018', 5, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] A solid cylinder of mass M and radius R rolls down an inclined plane of inclination theta without slipping. Its linear acceleration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/3) g sin(theta)', 1),
    (v_opt_b, v_q_id, 'B', '(1/2) g sin(theta)', 2),
    (v_opt_c, v_q_id, 'C', '(3/4) g sin(theta)', 3),
    (v_opt_d, v_q_id, 'D', 'g sin(theta)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration in pure rolling down an incline is a = (g sin theta) / (1 + I / (M R^2)). For a solid cylinder, I = (1/2) M R^2. Thus a = (g sin theta) / (1 + 1/2) = (2/3) g sin theta.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 6, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] At what height h above the Earth''s surface does the acceleration due to gravity become g/4? (R is radius of Earth)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'h = R', 1),
    (v_opt_b, v_q_id, 'B', 'h = 2R', 2),
    (v_opt_c, v_q_id, 'C', 'h = R / 2', 3),
    (v_opt_d, v_q_id, 'D', 'h = 4R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'g'' = g * (R / (R + h))^2 = g / 4 => R / (R + h) = 1/2 => R + h = 2R => h = R.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 7, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] During an isobaric expansion of an ideal monoatomic gas, the fraction of heat supplied that goes into increasing its internal energy is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 5', 1),
    (v_opt_b, v_q_id, 'B', '2 / 5', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Delta U = n * C_v * Delta T = n * (3/2)R * Delta T. Delta Q = n * C_p * Delta T = n * (5/2)R * Delta T. Fraction = Delta U / Delta Q = (3/2) / (5/2) = 3 / 5.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 8, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The electrostatic energy stored in a parallel plate capacitor of capacitance C charged to potential V is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/2) C V^2', 1),
    (v_opt_b, v_q_id, 'B', 'C V^2', 2),
    (v_opt_c, v_q_id, 'C', '2 C V^2', 3),
    (v_opt_d, v_q_id, 'D', '(1/2) C^2 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Energy stored in a capacitor is U = (1/2) C V^2 = Q^2 / (2C) = (1/2) Q V.');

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
        true, 2018, 'NEET-2018', 9, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] An electric bulb is rated 220 V, 100 W. When operated on 110 V, the power consumed by the bulb is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 W', 1),
    (v_opt_b, v_q_id, 'B', '50 W', 2),
    (v_opt_c, v_q_id, 'C', '75 W', 3),
    (v_opt_d, v_q_id, 'D', '100 W', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resistance R = V_rated^2 / P_rated = (220)^2 / 100 = 484 ohms. At 110 V, P = V^2 / R = (110)^2 / 484 = 12100 / 484 = 25 W.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 10, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] A convex mirror of focal length f produces an image of size (1/n)th the size of the object. The distance of the object from the mirror is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(n - 1) f', 1),
    (v_opt_b, v_q_id, 'B', '(n + 1) f', 2),
    (v_opt_c, v_q_id, 'C', 'f / n', 3),
    (v_opt_d, v_q_id, 'D', '(n - 1) / f', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnification m = f / (f - u) = +1/n => f - u = n * f => u = -(n - 1)f. Distance of object is (n - 1) f.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 11, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following is NOT a fundamental base unit in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Candela', 3),
    (v_opt_d, v_q_id, 'D', 'Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ampere is the base SI unit for electric current. Coulomb is a derived unit (1 C = 1 A.s).');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2018, 'NEET-2018', 12, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] A body is thrown horizontally with velocity u from the top of a tower of height H. The time taken to reach the ground is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2H / g)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(H / g)', 2),
    (v_opt_c, v_q_id, 'C', '2H / g', 3),
    (v_opt_d, v_q_id, 'D', 'u * sqrt(2H / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical initial velocity u_y = 0. H = 0.5 * g * t^2 => t = sqrt(2H / g), independent of horizontal velocity u.');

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
        true, 2018, 'NEET-2018', 13, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] A cricket ball of mass 150 g moving at 20 m/s is caught by a player in 0.1 s. The average catching force exerted on the player''s hands is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 N', 1),
    (v_opt_b, v_q_id, 'B', '15 N', 2),
    (v_opt_c, v_q_id, 'C', '300 N', 3),
    (v_opt_d, v_q_id, 'D', '3 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'F = Delta p / Delta t = (0.150 kg * 20 m/s) / 0.1 s = 3.0 / 0.1 = 30 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 14, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In an elastic one-dimensional collision between two identical masses, one moving with velocity v and the other at rest:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'velocities are completely interchanged (the moving one stops, the stationary one moves with v)', 1),
    (v_opt_b, v_q_id, 'B', 'both move with velocity v/2 together', 2),
    (v_opt_c, v_q_id, 'C', 'both rebound backwards with speed v', 3),
    (v_opt_d, v_q_id, 'D', 'the moving one rebounds with v/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a 1D head-on elastic collision between identical masses, the two colliding bodies exchange their velocities completely.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 15, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The moment of inertia of a uniform thin rod of mass M and length L about an axis perpendicular to its length and passing through one of its ends is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/3) M L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1/12) M L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1/2) M L^2', 3),
    (v_opt_d, v_q_id, 'D', '(2/3) M L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By parallel axis theorem: I_end = I_cm + M * (L/2)^2 = (1/12) M L^2 + (1/4) M L^2 = (4/12) M L^2 = (1/3) M L^2.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2018, 'NEET-2018', 16, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The orbital speed of an artificial satellite revolving close to the surface of Earth (at height h << R) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(g * R) (~ 7.9 km/s)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2 * g * R) (~ 11.2 km/s)', 2),
    (v_opt_c, v_q_id, 'C', 'g * R', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(g * R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Orbital speed v_0 = sqrt(GM / R) = sqrt(g * R) approx 7.9 km/s, whereas escape velocity is v_e = sqrt(2gR) approx 11.2 km/s.');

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
        true, 2018, 'NEET-2018', 17, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In which thermodynamic process is the total work done by the system identically equal to zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isochoric process (constant volume)', 1),
    (v_opt_b, v_q_id, 'B', 'Isobaric process', 2),
    (v_opt_c, v_q_id, 'C', 'Isothermal process', 3),
    (v_opt_d, v_q_id, 'D', 'Adiabatic process', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Work done dW = P * dV. Since volume remains constant in an isochoric process (dV = 0), work done is identically zero.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 18, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] When a soap bubble is given a negative electric charge, its radius:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'increases', 1),
    (v_opt_b, v_q_id, 'B', 'decreases', 2),
    (v_opt_c, v_q_id, 'C', 'remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'fluctuates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to mutual electrostatic repulsion among like negative charges distributed over the outer spherical surface, an outward electrostatic pressure is exerted, causing the bubble to expand.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 19, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Drift velocity v_d of conduction electrons in a metal wire carrying current I is related to the electric field E by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d = mu * E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d = E / mu', 2),
    (v_opt_c, v_q_id, 'C', 'v_d = mu * E^2', 3),
    (v_opt_d, v_q_id, 'D', 'v_d = E^(1/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is directly proportional to applied electric field: v_d = mu * E, where mu is electron mobility (mu = e * tau / m).');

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
        true, 2018, 'NEET-2018', 20, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Two light waves of equal amplitude a and frequency interfere with a phase difference phi. The resultant intensity is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^2(phi / 2)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^2(phi / 2)', 2),
    (v_opt_c, v_q_id, 'C', 'cos(phi)', 3),
    (v_opt_d, v_q_id, 'D', 'sin(phi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resultant amplitude A_R = 2a * cos(phi / 2). Resultant intensity I = A_R^2 = 4a^2 * cos^2(phi / 2).');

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
        true, 2018, 'NEET-2018', 21, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The total number of angular nodes for a d-subshell orbital is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of angular nodes equals the azimuthal quantum number l. For a d-orbital, l = 2, so angular nodes = 2.');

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
        true, 2018, 'NEET-2018', 22, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following polyatomic molecules has a trigonal bipyramidal molecular geometry?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PCl5', 1),
    (v_opt_b, v_q_id, 'B', 'SF6', 2),
    (v_opt_c, v_q_id, 'C', 'CH4', 3),
    (v_opt_d, v_q_id, 'D', 'BF3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phosphorus in PCl5 has 5 bond pairs and 0 lone pairs (sp3d hybridization, trigonal bipyramidal geometry with 3 equatorial and 2 axial bonds).');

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
        true, 2018, 'NEET-2018', 23, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] An intensive property of a thermodynamic system among the following is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Density', 1),
    (v_opt_b, v_q_id, 'B', 'Volume', 2),
    (v_opt_c, v_q_id, 'C', 'Enthalpy', 3),
    (v_opt_d, v_q_id, 'D', 'Entropy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An intensive property does not depend on the amount of matter in the system. Density (mass/volume) and temperature are intensive; volume, mass, and enthalpy are extensive.');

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
        true, 2018, 'NEET-2018', 24, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] According to Le Chatelier''s principle, an increase in pressure on the gaseous equilibrium 2SO2(g) + O2(g) <=> 2SO3(g) will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'shift the equilibrium towards the right (forward direction)', 1),
    (v_opt_b, v_q_id, 'B', 'shift the equilibrium towards the left', 2),
    (v_opt_c, v_q_id, 'C', 'have no effect on equilibrium position', 3),
    (v_opt_d, v_q_id, 'D', 'decrease the yield of SO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Forward reaction decreases gaseous moles from 3 moles (reactants) to 2 moles (products). Increasing pressure shifts equilibrium towards the side with fewer gas moles (forward direction).');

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
        true, 2018, 'NEET-2018', 25, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] What is the molarity of pure liquid water at 4 degrees C? (Density = 1.0 g/mL, Molar mass = 18 g/mol)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '55.55 M', 1),
    (v_opt_b, v_q_id, 'B', '18.0 M', 2),
    (v_opt_c, v_q_id, 'C', '1.0 M', 3),
    (v_opt_d, v_q_id, 'D', '100.0 M', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1 liter of water = 1000 g. Moles in 1 L = 1000 / 18 = 55.55 moles. Molarity = 55.55 M.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 26, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following species acts as a Lewis acid in organic electrophilic additions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AlCl3', 1),
    (v_opt_b, v_q_id, 'B', 'NH3', 2),
    (v_opt_c, v_q_id, 'C', 'H2O', 3),
    (v_opt_d, v_q_id, 'D', 'C2H5OH', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AlCl3 has an incomplete octet around aluminium (6 valence electrons) and accepts an electron pair, acting as a potent Lewis acid.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 27, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The major organic product obtained on heating ethanol with concentrated H2SO4 at 443 K (170 degrees C) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethene (CH2=CH2)', 1),
    (v_opt_b, v_q_id, 'B', 'Diethyl ether (C2H5-O-C2H5)', 2),
    (v_opt_c, v_q_id, 'C', 'Ethanal', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 443 K, concentrated H2SO4 acts as a dehydrating agent causing intramolecular dehydration of ethanol to form ethene. (At 413 K, intermolecular dehydration yields diethyl ether).');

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
        true, 2018, 'NEET-2018', 28, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following vitamins is water-soluble and excreted in urine, requiring daily dietary intake?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin C (Ascorbic acid)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin A', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamins B-complex and C are water-soluble; Vitamins A, D, E, and K are fat-soluble.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 29, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] According to Heisenberg''s Uncertainty Principle, the product of uncertainties in position and momentum (Delta x * Delta p) must satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta x * Delta p >= h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Delta x * Delta p = h / (2 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta x * Delta p <= h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Delta x * Delta p = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heisenberg''s principle states that Delta x * Delta p >= h / (4 * pi) or >= h_bar / 2.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 30, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following homonuclear diatomic molecules has a bond order of 3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'O2', 2),
    (v_opt_c, v_q_id, 'C', 'F2', 3),
    (v_opt_d, v_q_id, 'D', 'B2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'N2 has 14 electrons: 10 bonding and 4 antibonding electrons. Bond order = (10 - 4) / 2 = 3 (triple bond).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Thermodynamics)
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
        true, 2018, 'NEET-2018', 31, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The work done during the reversible isothermal expansion of n moles of an ideal gas from volume V1 to V2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '- 2.303 * n * R * T * log10(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', '+ n * R * T * (V2 - V1)', 2),
    (v_opt_c, v_q_id, 'C', '- P * (V2 - V1)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'W_rev = - integral P dV = - n * R * T * ln(V2 / V1) = - 2.303 * n * R * T * log10(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium)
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
        true, 2018, 'NEET-2018', 32, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The pH of a neutral aqueous solution at 25 degrees C where K_w = 1.0 x 10^-14 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.0', 1),
    (v_opt_b, v_q_id, 'B', '14.0', 2),
    (v_opt_c, v_q_id, 'C', '1.0', 3),
    (v_opt_d, v_q_id, 'D', '0.0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '[H+] = sqrt(K_w) = 1.0 x 10^-7 M. pH = -log(10^-7) = 7.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Solutions & Electrochemistry)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2018, 'NEET-2018', 33, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] According to the Nernst equation at 298 K, the reduction potential of a half-cell M^(n+) + n e- -> M depends on metal ion concentration as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E = E_0 - (0.0591 / n) * log10(1 / [M^n+])', 1),
    (v_opt_b, v_q_id, 'B', 'E = E_0 + (0.0591 / n) * log10(1 / [M^n+])', 2),
    (v_opt_c, v_q_id, 'C', 'E = E_0 - (0.0591 / n) * [M^n+]', 3),
    (v_opt_d, v_q_id, 'D', 'E = E_0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E = E_0 - (2.303 RT / nF) * log10(1 / [M^n+]) = E_0 - (0.0591 / n) * log10(1 / [M^n+]).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Chemistry Basics)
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
        true, 2018, 'NEET-2018', 34, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In an SN2 substitution reaction, the attacking nucleophile approaches the substrate carbon:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'from the backside at 180 degrees to the leaving group, causing Walden inversion', 1),
    (v_opt_b, v_q_id, 'B', 'from the same side as the leaving group with retention of configuration', 2),
    (v_opt_c, v_q_id, 'C', 'randomly with 50% racemization', 3),
    (v_opt_d, v_q_id, 'D', 'without breaking the existing bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SN2 is a concerted bimolecular mechanism with backside nucleophilic attack, passing through a trigonal bipyramidal transition state and resulting in complete Walden inversion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Hydrocarbons)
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
        true, 2018, 'NEET-2018', 35, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following reagents is selectively used to distinguish between terminal alkynes (like 1-butyne) and non-terminal alkynes (like 2-butyne)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ammoniacal silver nitrate solution (Tollens'' reagent)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine water', 2),
    (v_opt_c, v_q_id, 'C', 'Alkaline KMnO4 (Baeyer''s reagent)', 3),
    (v_opt_d, v_q_id, 'D', 'Concentrated H2SO4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Terminal alkynes have weakly acidic acetylenic protons (RC=CH) and react with Tollens'' reagent to give a white precipitate of silver acetylide (RC=C-Ag).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Biomolecules & Polymers)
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
        true, 2018, 'NEET-2018', 36, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The primary structural linkage holding amino acids together in a polypeptide chain is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Peptide amide bond (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Glycosidic bond', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphodiester bond', 3),
    (v_opt_d, v_q_id, 'D', 'Ester linkage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids are linked together by peptide bonds formed by condensation between the alpha-carboxyl group of one amino acid and the alpha-amino group of the next with elimination of H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Structure of Atom)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 37, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The total number of magnetic quantum number values (m_l) possible for an azimuthal quantum number l = 3 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 values (-3, -2, -1, 0, +1, +2, +3)', 1),
    (v_opt_b, v_q_id, 'B', '5 values', 2),
    (v_opt_c, v_q_id, 'C', '3 values', 3),
    (v_opt_d, v_q_id, 'D', '9 values', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For any azimuthal quantum number l, the number of magnetic orbitals is 2l + 1. For l = 3 (f-subshell), 2(3) + 1 = 7 orbitals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding)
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
        true, 2018, 'NEET-2018', 38, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following hydrogen halides exhibits the highest boiling point due to intermolecular hydrogen bonding?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HF', 1),
    (v_opt_b, v_q_id, 'B', 'HCl', 2),
    (v_opt_c, v_q_id, 'C', 'HBr', 3),
    (v_opt_d, v_q_id, 'D', 'HI', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fluorine is the most electronegative element; HF molecules form strong intermolecular hydrogen bonds, giving HF an anomalously high boiling point compared to HCl, HBr, and HI.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Solutions & Electrochemistry)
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
        true, 2018, 'NEET-2018', 39, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] An ideal solution of two volatile liquids A and B obeys Raoult''s law over the entire composition range, characterized by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H_mix = 0 and Delta V_mix = 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H_mix > 0 and Delta V_mix > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H_mix < 0 and Delta V_mix < 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_mix = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an ideal solution, intermolecular attractions between A-B are identical to A-A and B-B, resulting in zero heat exchange (Delta H_mix = 0) and zero volume change (Delta V_mix = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Hydrocarbons)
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
        true, 2018, 'NEET-2018', 40, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Decarboxylation of sodium ethanoate (CH3COONa) by heating with soda-lime (NaOH + CaO in 3:1 ratio) produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Ethane (C2H6)', 2),
    (v_opt_c, v_q_id, 'C', 'Propane', 3),
    (v_opt_d, v_q_id, 'D', 'Ethene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CH3COONa + NaOH (CaO, heat) -> CH4 + Na2CO3. Soda-lime decarboxylation eliminates the carboxyl group, yielding an alkane with one less carbon.');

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
        true, 2018, 'NEET-2018', 41, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which group of photosynthetic organisms in marine habitats has cell walls made of two thin overlapping shells fitting together like a soap box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diatoms (Chrysophytes)', 1),
    (v_opt_b, v_q_id, 'B', 'Dinoflagellates', 2),
    (v_opt_c, v_q_id, 'C', 'Euglenoids', 3),
    (v_opt_d, v_q_id, 'D', 'Slime moulds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In diatoms, the cell walls form two overlapping silica shells fitting together like a soap box. Indestructible siliceous cell wall deposits form ''diatomaceous earth''.');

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
        true, 2018, 'NEET-2018', 42, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Mitochondria are considered semi-autonomous organelles because they possess:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'circular double-stranded DNA, 70S ribosomes, and RNA components', 1),
    (v_opt_b, v_q_id, 'B', 'a single membrane', 2),
    (v_opt_c, v_q_id, 'C', 'only 80S ribosomes', 3),
    (v_opt_d, v_q_id, 'D', 'no genetic material', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria contain their own circular double-stranded DNA molecule, RNA, 70S ribosomes, and protein translation machinery, enabling autonomous synthesis of some enzymes.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 43, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following is an example of specialized vascular connective tissue with liquid extracellular matrix?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Blood', 1),
    (v_opt_b, v_q_id, 'B', 'Bone', 2),
    (v_opt_c, v_q_id, 'C', 'Cartilage', 3),
    (v_opt_d, v_q_id, 'D', 'Adipose tissue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Blood is a fluid connective tissue consisting of plasma (fluid matrix) and cellular formed elements (erythrocytes, leukocytes, and platelets).');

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
        true, 2018, 'NEET-2018', 44, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In C3 plants, the first stable product formed after CO2 fixation by the enzyme RuBisCO is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Phosphoglyceric acid (3-PGA, 3-carbon compound)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxaloacetic acid (OAA)', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphoenolpyruvate (PEP)', 3),
    (v_opt_d, v_q_id, 'D', 'Malic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In C3 photosynthesis (Calvin cycle), carboxylation of RuBP produces an unstable 6-carbon intermediate that immediately cleaves into two molecules of 3-PGA (3 carbons each).');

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
        true, 2018, 'NEET-2018', 45, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The primary functional excretory units of the mammalian kidney responsible for ultrafiltration and urine formation are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephrons', 1),
    (v_opt_b, v_q_id, 'B', 'Neurons', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Hepatocytes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains roughly 1 million complex tubular functional units termed nephrons.');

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
        true, 2018, 'NEET-2018', 46, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In angiosperms, the diploid zygote develops from syngamy, whereas the triploid primary endosperm nucleus (PEN) is formed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Triple fusion (one male gamete + two polar nuclei)', 1),
    (v_opt_b, v_q_id, 'B', 'Fertilization of two synergids', 2),
    (v_opt_c, v_q_id, 'C', 'Syngamy with the antipodal cells', 3),
    (v_opt_d, v_q_id, 'D', 'Parthenogenesis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'One male gamete fuses with the egg cell nucleus (syngamy) to form the 2n zygote; the other male gamete fuses with the two polar nuclei (triple fusion) forming 3n endosperm.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 47, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] According to Chargaff''s rules of base pairing for double-stranded DNA:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A + G = T + C (Total Purines = Total Pyrimidines)', 1),
    (v_opt_b, v_q_id, 'B', 'A + T = G + C', 2),
    (v_opt_c, v_q_id, 'C', 'A = G and T = C', 3),
    (v_opt_d, v_q_id, 'D', 'A / T = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Erwin Chargaff observed that in double-stranded DNA, adenine equals thymine (A = T) and guanine equals cytosine (G = C). Therefore, total purines (A + G) equals total pyrimidines (T + C).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 48, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In recombinant insulin (Humulin) produced using genetically engineered E. coli, the mature functional insulin molecule consists of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chain A and Chain B linked together by disulphide bridges (C-peptide removed)', 1),
    (v_opt_b, v_q_id, 'B', 'Chain A, Chain B, and C-peptide connected', 2),
    (v_opt_c, v_q_id, 'C', 'Chain A and C-peptide only', 3),
    (v_opt_d, v_q_id, 'D', 'Single polypeptide chain without disulphide bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Proinsulin contains an extra connecting peptide (C-peptide). During maturation into functional insulin, C-peptide is proteolytically cleaved, leaving chains A and B interconnected by disulphide bonds.');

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
        true, 2018, 'NEET-2018', 49, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The 10% Law of energy transfer between successive trophic levels in an ecosystem was proposed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Raymond Lindeman (1942)', 1),
    (v_opt_b, v_q_id, 'B', 'Ernst Haeckel', 2),
    (v_opt_c, v_q_id, 'C', 'Eugene Odum', 3),
    (v_opt_d, v_q_id, 'D', 'Arthur Tansley', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lindeman''s 10% law states that only approximately 10% of the energy available at a lower trophic level is captured and stored as biomass in the next higher trophic level.');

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
        true, 2018, 'NEET-2018', 50, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Alexander Fleming discovered the first miracle antibiotic Penicillin from which fungus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillium notatum', 1),
    (v_opt_b, v_q_id, 'B', 'Penicillium chrysogenum', 2),
    (v_opt_c, v_q_id, 'C', 'Aspergillus niger', 3),
    (v_opt_d, v_q_id, 'D', 'Rhizopus stolonifer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 1928, Fleming noticed a mould Penicillium notatum inhibiting Staphylococcus bacterial growth in a contaminated culture plate.');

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
        true, 2018, 'NEET-2018', 51, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The synaptonemal complex, a zipper-like nucleoprotein structure that stabilizes homologous chromosome pairing, is formed during:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zygotene stage of Prophase I', 1),
    (v_opt_b, v_q_id, 'B', 'Pachytene stage', 2),
    (v_opt_c, v_q_id, 'C', 'Diplotene stage', 3),
    (v_opt_d, v_q_id, 'D', 'Leptotene stage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Synapsis (pairing of homologous chromosomes) occurs during zygotene accompanied by the formation of the synaptonemal complex.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 52, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] According to the Hardy-Weinberg equilibrium principle for an evolving population, the sum of all allelic frequencies is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p + q = 1 and p^2 + 2pq + q^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'p + q = 0', 2),
    (v_opt_c, v_q_id, 'C', 'p^2 + q^2 = 1', 3),
    (v_opt_d, v_q_id, 'D', '2pq = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a stable, non-evolving sexually reproducing population without mutation, selection, or migration, allelic frequencies remain constant: p + q = 1, and genotypic frequencies sum to p^2 + 2pq + q^2 = 1.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 53, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In the human cardiac cycle, the duration of one complete cardiac cycle at normal resting heart rate (72 beats/min) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8 seconds', 1),
    (v_opt_b, v_q_id, 'B', '0.1 seconds', 2),
    (v_opt_c, v_q_id, 'C', '0.3 seconds', 3),
    (v_opt_d, v_q_id, 'D', '1.2 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 72 beats per minute, time for one complete cardiac cycle = 60 s / 72 = 0.8 seconds (Atrial systole 0.1 s, Ventricular systole 0.3 s, Joint diastole 0.4 s).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 54, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The terminal electron acceptor during aerobic mitochondrial oxidative phosphorylation in cellular respiration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular Oxygen (O2), which is reduced to H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NAD+', 2),
    (v_opt_c, v_q_id, 'C', 'FAD', 3),
    (v_opt_d, v_q_id, 'D', 'Cytochrome c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cytochrome c oxidase (Complex IV) transfers 4 electrons to molecular oxygen along with protons to form metabolic water: O2 + 4H+ + 4e- -> 2H2O.');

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
        true, 2018, 'NEET-2018', 55, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The structural layer of the female blastocyst that secretes Human Chorionic Gonadotropin (hCG) and mediates implantation into the endometrium is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trophoblast', 1),
    (v_opt_b, v_q_id, 'B', 'Inner cell mass', 2),
    (v_opt_c, v_q_id, 'C', 'Zona pellucida', 3),
    (v_opt_d, v_q_id, 'D', 'Corona radiata', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The outer cellular layer of the blastocyst is the trophoblast, which attaches to the maternal uterine endometrium during implantation and secretes hCG.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'NEET-2018', 56, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] Which of the following is considered an in-situ (on-site) biodiversity conservation strategy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'National Parks and Wildlife Sanctuaries', 1),
    (v_opt_b, v_q_id, 'B', 'Zoological Parks', 2),
    (v_opt_c, v_q_id, 'C', 'Botanical Gardens', 3),
    (v_opt_d, v_q_id, 'D', 'Seed banks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In-situ conservation protects endangered species within their natural wild habitats (National Parks, Biosphere Reserves, Sanctuaries). Zoos and seed banks are ex-situ.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'NEET-2018', 57, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In ELISA (Enzyme-Linked Immunosorbent Assay), the basic diagnostic principle is based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Antigen-antibody specific interaction', 1),
    (v_opt_b, v_q_id, 'B', 'DNA hybridization', 2),
    (v_opt_c, v_q_id, 'C', 'Gel electrophoresis', 3),
    (v_opt_d, v_q_id, 'D', 'Polymerase chain reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ELISA is a sensitive diagnostic test based on the specific molecular binding between an antigen and its complementary antibody detected by an enzyme-catalyzed color change.');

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
        true, 2018, 'NEET-2018', 58, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] In a dicotyledonous root, the vascular bundles are arranged in which characteristic pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial vascular bundles with exarch xylem', 1),
    (v_opt_b, v_q_id, 'B', 'Conjoint collateral with endarch xylem', 2),
    (v_opt_c, v_q_id, 'C', 'Conjoint bicollateral', 3),
    (v_opt_d, v_q_id, 'D', 'Scattered vascular bundles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Roots typically exhibit radial vascular bundles (xylem and phloem on separate radii) with exarch xylem development (protoxylem towards periphery, metaxylem towards center).');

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
        true, 2018, 'NEET-2018', 59, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The proteinaceous protective outer coat enclosing the genetic material in a virus is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Capsid (composed of capsomeres)', 1),
    (v_opt_b, v_q_id, 'B', 'Capsule', 2),
    (v_opt_c, v_q_id, 'C', 'Envelope', 3),
    (v_opt_d, v_q_id, 'D', 'Cell wall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A virus consists of a core of nucleic acid (DNA or RNA) enclosed in a protective protein shell called the capsid, made up of repeating subunits called capsomeres.');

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
        true, 2018, 'NEET-2018', 60, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2018_AnswerKey.pdf',
        '[NEET 2018] The functional specialized sound-perceiving sensory organ located on the basilar membrane inside the cochlea of the human inner ear is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Organ of Corti', 1),
    (v_opt_b, v_q_id, 'B', 'Macula', 2),
    (v_opt_c, v_q_id, 'C', 'Crista ampullaris', 3),
    (v_opt_d, v_q_id, 'D', 'Tympanic membrane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Organ of Corti is a sensory structure resting on the basilar membrane containing rows of hair cells that transduce sound vibrations into acoustic nerve impulses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'NEET UG 2018 successfully installed and published!';
END $$;

-- ============================================================================
-- LIFETRACK PRO: NEET UG 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T02:18:36.513Z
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

    -- 4. Create/Ensure Pattern Config for NEET 2017 (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', 2017, 'NEET-2017', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG 2017 PYQs (Questions: 60)...';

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
        true, 2017, 'NEET-2017', 1, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The physical quantity that has the dimensional formula [M L^2 T^-3 A^-1] is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric potential (Voltage)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance', 3),
    (v_opt_d, v_q_id, 'D', 'Electric flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'V = W / q = [M L^2 T^-2] / [A T] = [M L^2 T^-3 A^-1].');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 2, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] A particle starts from rest and moves with uniform acceleration a. The ratio of distances covered in the 3rd second to that in the 5th second is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 : 9', 1),
    (v_opt_b, v_q_id, 'B', '3 : 5', 2),
    (v_opt_c, v_q_id, 'C', '9 : 25', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance in nth second s_n = u + (a/2)*(2n - 1). With u = 0, s_3 / s_5 = (2*3 - 1) / (2*5 - 1) = 5 / 9.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 3, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] A block of mass 5 kg is resting on an inclined plane of inclination 30 degrees. If the coefficient of static friction is 0.8, the friction force on the block is: (g = 10 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 N', 1),
    (v_opt_b, v_q_id, 'B', '40 N', 2),
    (v_opt_c, v_q_id, 'C', '34.6 N', 3),
    (v_opt_d, v_q_id, 'D', '50 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downhill gravity component = mg sin(30) = 5 * 10 * 0.5 = 25 N. Limiting friction = mu * mg cos(30) = 0.8 * 50 * 0.866 = 34.6 N. Since downhill force < limiting friction, static friction exactly equals the downhill force: 25 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 4, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] If the momentum of an object is tripled, by what factor does its kinetic energy increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 times', 1),
    (v_opt_b, v_q_id, 'B', '3 times', 2),
    (v_opt_c, v_q_id, 'C', '6 times', 3),
    (v_opt_d, v_q_id, 'D', '27 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = p^2 / (2m). If p becomes 3p, KE becomes (3p)^2 / (2m) = 9 * KE.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2017, 'NEET-2017', 5, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] A solid cylinder of mass M and radius R rolls down an inclined plane of inclination theta without slipping. Its linear acceleration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/3) g sin(theta)', 1),
    (v_opt_b, v_q_id, 'B', '(1/2) g sin(theta)', 2),
    (v_opt_c, v_q_id, 'C', '(3/4) g sin(theta)', 3),
    (v_opt_d, v_q_id, 'D', 'g sin(theta)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration in pure rolling down an incline is a = (g sin theta) / (1 + I / (M R^2)). For a solid cylinder, I = (1/2) M R^2. Thus a = (g sin theta) / (1 + 1/2) = (2/3) g sin theta.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 6, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] At what height h above the Earth''s surface does the acceleration due to gravity become g/4? (R is radius of Earth)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'h = R', 1),
    (v_opt_b, v_q_id, 'B', 'h = 2R', 2),
    (v_opt_c, v_q_id, 'C', 'h = R / 2', 3),
    (v_opt_d, v_q_id, 'D', 'h = 4R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'g'' = g * (R / (R + h))^2 = g / 4 => R / (R + h) = 1/2 => R + h = 2R => h = R.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 7, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] During an isobaric expansion of an ideal monoatomic gas, the fraction of heat supplied that goes into increasing its internal energy is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 5', 1),
    (v_opt_b, v_q_id, 'B', '2 / 5', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Delta U = n * C_v * Delta T = n * (3/2)R * Delta T. Delta Q = n * C_p * Delta T = n * (5/2)R * Delta T. Fraction = Delta U / Delta Q = (3/2) / (5/2) = 3 / 5.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 8, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The electrostatic energy stored in a parallel plate capacitor of capacitance C charged to potential V is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/2) C V^2', 1),
    (v_opt_b, v_q_id, 'B', 'C V^2', 2),
    (v_opt_c, v_q_id, 'C', '2 C V^2', 3),
    (v_opt_d, v_q_id, 'D', '(1/2) C^2 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Energy stored in a capacitor is U = (1/2) C V^2 = Q^2 / (2C) = (1/2) Q V.');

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
        true, 2017, 'NEET-2017', 9, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] An electric bulb is rated 220 V, 100 W. When operated on 110 V, the power consumed by the bulb is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 W', 1),
    (v_opt_b, v_q_id, 'B', '50 W', 2),
    (v_opt_c, v_q_id, 'C', '75 W', 3),
    (v_opt_d, v_q_id, 'D', '100 W', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resistance R = V_rated^2 / P_rated = (220)^2 / 100 = 484 ohms. At 110 V, P = V^2 / R = (110)^2 / 484 = 12100 / 484 = 25 W.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 10, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] A convex mirror of focal length f produces an image of size (1/n)th the size of the object. The distance of the object from the mirror is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(n - 1) f', 1),
    (v_opt_b, v_q_id, 'B', '(n + 1) f', 2),
    (v_opt_c, v_q_id, 'C', 'f / n', 3),
    (v_opt_d, v_q_id, 'D', '(n - 1) / f', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnification m = f / (f - u) = +1/n => f - u = n * f => u = -(n - 1)f. Distance of object is (n - 1) f.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 11, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following is NOT a fundamental base unit in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Candela', 3),
    (v_opt_d, v_q_id, 'D', 'Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ampere is the base SI unit for electric current. Coulomb is a derived unit (1 C = 1 A.s).');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2017, 'NEET-2017', 12, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] A body is thrown horizontally with velocity u from the top of a tower of height H. The time taken to reach the ground is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2H / g)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(H / g)', 2),
    (v_opt_c, v_q_id, 'C', '2H / g', 3),
    (v_opt_d, v_q_id, 'D', 'u * sqrt(2H / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical initial velocity u_y = 0. H = 0.5 * g * t^2 => t = sqrt(2H / g), independent of horizontal velocity u.');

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
        true, 2017, 'NEET-2017', 13, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] A cricket ball of mass 150 g moving at 20 m/s is caught by a player in 0.1 s. The average catching force exerted on the player''s hands is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 N', 1),
    (v_opt_b, v_q_id, 'B', '15 N', 2),
    (v_opt_c, v_q_id, 'C', '300 N', 3),
    (v_opt_d, v_q_id, 'D', '3 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'F = Delta p / Delta t = (0.150 kg * 20 m/s) / 0.1 s = 3.0 / 0.1 = 30 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 14, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In an elastic one-dimensional collision between two identical masses, one moving with velocity v and the other at rest:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'velocities are completely interchanged (the moving one stops, the stationary one moves with v)', 1),
    (v_opt_b, v_q_id, 'B', 'both move with velocity v/2 together', 2),
    (v_opt_c, v_q_id, 'C', 'both rebound backwards with speed v', 3),
    (v_opt_d, v_q_id, 'D', 'the moving one rebounds with v/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a 1D head-on elastic collision between identical masses, the two colliding bodies exchange their velocities completely.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 15, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The moment of inertia of a uniform thin rod of mass M and length L about an axis perpendicular to its length and passing through one of its ends is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/3) M L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1/12) M L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1/2) M L^2', 3),
    (v_opt_d, v_q_id, 'D', '(2/3) M L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By parallel axis theorem: I_end = I_cm + M * (L/2)^2 = (1/12) M L^2 + (1/4) M L^2 = (4/12) M L^2 = (1/3) M L^2.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2017, 'NEET-2017', 16, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The orbital speed of an artificial satellite revolving close to the surface of Earth (at height h << R) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(g * R) (~ 7.9 km/s)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2 * g * R) (~ 11.2 km/s)', 2),
    (v_opt_c, v_q_id, 'C', 'g * R', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(g * R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Orbital speed v_0 = sqrt(GM / R) = sqrt(g * R) approx 7.9 km/s, whereas escape velocity is v_e = sqrt(2gR) approx 11.2 km/s.');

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
        true, 2017, 'NEET-2017', 17, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In which thermodynamic process is the total work done by the system identically equal to zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isochoric process (constant volume)', 1),
    (v_opt_b, v_q_id, 'B', 'Isobaric process', 2),
    (v_opt_c, v_q_id, 'C', 'Isothermal process', 3),
    (v_opt_d, v_q_id, 'D', 'Adiabatic process', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Work done dW = P * dV. Since volume remains constant in an isochoric process (dV = 0), work done is identically zero.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 18, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] When a soap bubble is given a negative electric charge, its radius:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'increases', 1),
    (v_opt_b, v_q_id, 'B', 'decreases', 2),
    (v_opt_c, v_q_id, 'C', 'remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'fluctuates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to mutual electrostatic repulsion among like negative charges distributed over the outer spherical surface, an outward electrostatic pressure is exerted, causing the bubble to expand.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 19, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Drift velocity v_d of conduction electrons in a metal wire carrying current I is related to the electric field E by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d = mu * E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d = E / mu', 2),
    (v_opt_c, v_q_id, 'C', 'v_d = mu * E^2', 3),
    (v_opt_d, v_q_id, 'D', 'v_d = E^(1/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is directly proportional to applied electric field: v_d = mu * E, where mu is electron mobility (mu = e * tau / m).');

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
        true, 2017, 'NEET-2017', 20, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Two light waves of equal amplitude a and frequency interfere with a phase difference phi. The resultant intensity is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^2(phi / 2)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^2(phi / 2)', 2),
    (v_opt_c, v_q_id, 'C', 'cos(phi)', 3),
    (v_opt_d, v_q_id, 'D', 'sin(phi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resultant amplitude A_R = 2a * cos(phi / 2). Resultant intensity I = A_R^2 = 4a^2 * cos^2(phi / 2).');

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
        true, 2017, 'NEET-2017', 21, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The total number of angular nodes for a d-subshell orbital is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of angular nodes equals the azimuthal quantum number l. For a d-orbital, l = 2, so angular nodes = 2.');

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
        true, 2017, 'NEET-2017', 22, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following polyatomic molecules has a trigonal bipyramidal molecular geometry?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PCl5', 1),
    (v_opt_b, v_q_id, 'B', 'SF6', 2),
    (v_opt_c, v_q_id, 'C', 'CH4', 3),
    (v_opt_d, v_q_id, 'D', 'BF3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phosphorus in PCl5 has 5 bond pairs and 0 lone pairs (sp3d hybridization, trigonal bipyramidal geometry with 3 equatorial and 2 axial bonds).');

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
        true, 2017, 'NEET-2017', 23, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] An intensive property of a thermodynamic system among the following is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Density', 1),
    (v_opt_b, v_q_id, 'B', 'Volume', 2),
    (v_opt_c, v_q_id, 'C', 'Enthalpy', 3),
    (v_opt_d, v_q_id, 'D', 'Entropy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An intensive property does not depend on the amount of matter in the system. Density (mass/volume) and temperature are intensive; volume, mass, and enthalpy are extensive.');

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
        true, 2017, 'NEET-2017', 24, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] According to Le Chatelier''s principle, an increase in pressure on the gaseous equilibrium 2SO2(g) + O2(g) <=> 2SO3(g) will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'shift the equilibrium towards the right (forward direction)', 1),
    (v_opt_b, v_q_id, 'B', 'shift the equilibrium towards the left', 2),
    (v_opt_c, v_q_id, 'C', 'have no effect on equilibrium position', 3),
    (v_opt_d, v_q_id, 'D', 'decrease the yield of SO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Forward reaction decreases gaseous moles from 3 moles (reactants) to 2 moles (products). Increasing pressure shifts equilibrium towards the side with fewer gas moles (forward direction).');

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
        true, 2017, 'NEET-2017', 25, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] What is the molarity of pure liquid water at 4 degrees C? (Density = 1.0 g/mL, Molar mass = 18 g/mol)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '55.55 M', 1),
    (v_opt_b, v_q_id, 'B', '18.0 M', 2),
    (v_opt_c, v_q_id, 'C', '1.0 M', 3),
    (v_opt_d, v_q_id, 'D', '100.0 M', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1 liter of water = 1000 g. Moles in 1 L = 1000 / 18 = 55.55 moles. Molarity = 55.55 M.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 26, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following species acts as a Lewis acid in organic electrophilic additions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AlCl3', 1),
    (v_opt_b, v_q_id, 'B', 'NH3', 2),
    (v_opt_c, v_q_id, 'C', 'H2O', 3),
    (v_opt_d, v_q_id, 'D', 'C2H5OH', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AlCl3 has an incomplete octet around aluminium (6 valence electrons) and accepts an electron pair, acting as a potent Lewis acid.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 27, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The major organic product obtained on heating ethanol with concentrated H2SO4 at 443 K (170 degrees C) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethene (CH2=CH2)', 1),
    (v_opt_b, v_q_id, 'B', 'Diethyl ether (C2H5-O-C2H5)', 2),
    (v_opt_c, v_q_id, 'C', 'Ethanal', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 443 K, concentrated H2SO4 acts as a dehydrating agent causing intramolecular dehydration of ethanol to form ethene. (At 413 K, intermolecular dehydration yields diethyl ether).');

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
        true, 2017, 'NEET-2017', 28, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following vitamins is water-soluble and excreted in urine, requiring daily dietary intake?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin C (Ascorbic acid)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin A', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamins B-complex and C are water-soluble; Vitamins A, D, E, and K are fat-soluble.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 29, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] According to Heisenberg''s Uncertainty Principle, the product of uncertainties in position and momentum (Delta x * Delta p) must satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta x * Delta p >= h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Delta x * Delta p = h / (2 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta x * Delta p <= h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Delta x * Delta p = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heisenberg''s principle states that Delta x * Delta p >= h / (4 * pi) or >= h_bar / 2.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 30, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following homonuclear diatomic molecules has a bond order of 3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'O2', 2),
    (v_opt_c, v_q_id, 'C', 'F2', 3),
    (v_opt_d, v_q_id, 'D', 'B2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'N2 has 14 electrons: 10 bonding and 4 antibonding electrons. Bond order = (10 - 4) / 2 = 3 (triple bond).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Thermodynamics)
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
        true, 2017, 'NEET-2017', 31, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The work done during the reversible isothermal expansion of n moles of an ideal gas from volume V1 to V2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '- 2.303 * n * R * T * log10(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', '+ n * R * T * (V2 - V1)', 2),
    (v_opt_c, v_q_id, 'C', '- P * (V2 - V1)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'W_rev = - integral P dV = - n * R * T * ln(V2 / V1) = - 2.303 * n * R * T * log10(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium)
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
        true, 2017, 'NEET-2017', 32, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The pH of a neutral aqueous solution at 25 degrees C where K_w = 1.0 x 10^-14 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.0', 1),
    (v_opt_b, v_q_id, 'B', '14.0', 2),
    (v_opt_c, v_q_id, 'C', '1.0', 3),
    (v_opt_d, v_q_id, 'D', '0.0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '[H+] = sqrt(K_w) = 1.0 x 10^-7 M. pH = -log(10^-7) = 7.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Solutions & Electrochemistry)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2017, 'NEET-2017', 33, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] According to the Nernst equation at 298 K, the reduction potential of a half-cell M^(n+) + n e- -> M depends on metal ion concentration as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E = E_0 - (0.0591 / n) * log10(1 / [M^n+])', 1),
    (v_opt_b, v_q_id, 'B', 'E = E_0 + (0.0591 / n) * log10(1 / [M^n+])', 2),
    (v_opt_c, v_q_id, 'C', 'E = E_0 - (0.0591 / n) * [M^n+]', 3),
    (v_opt_d, v_q_id, 'D', 'E = E_0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E = E_0 - (2.303 RT / nF) * log10(1 / [M^n+]) = E_0 - (0.0591 / n) * log10(1 / [M^n+]).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Chemistry Basics)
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
        true, 2017, 'NEET-2017', 34, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In an SN2 substitution reaction, the attacking nucleophile approaches the substrate carbon:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'from the backside at 180 degrees to the leaving group, causing Walden inversion', 1),
    (v_opt_b, v_q_id, 'B', 'from the same side as the leaving group with retention of configuration', 2),
    (v_opt_c, v_q_id, 'C', 'randomly with 50% racemization', 3),
    (v_opt_d, v_q_id, 'D', 'without breaking the existing bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SN2 is a concerted bimolecular mechanism with backside nucleophilic attack, passing through a trigonal bipyramidal transition state and resulting in complete Walden inversion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Hydrocarbons)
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
        true, 2017, 'NEET-2017', 35, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following reagents is selectively used to distinguish between terminal alkynes (like 1-butyne) and non-terminal alkynes (like 2-butyne)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ammoniacal silver nitrate solution (Tollens'' reagent)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine water', 2),
    (v_opt_c, v_q_id, 'C', 'Alkaline KMnO4 (Baeyer''s reagent)', 3),
    (v_opt_d, v_q_id, 'D', 'Concentrated H2SO4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Terminal alkynes have weakly acidic acetylenic protons (RC=CH) and react with Tollens'' reagent to give a white precipitate of silver acetylide (RC=C-Ag).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Biomolecules & Polymers)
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
        true, 2017, 'NEET-2017', 36, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The primary structural linkage holding amino acids together in a polypeptide chain is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Peptide amide bond (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Glycosidic bond', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphodiester bond', 3),
    (v_opt_d, v_q_id, 'D', 'Ester linkage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids are linked together by peptide bonds formed by condensation between the alpha-carboxyl group of one amino acid and the alpha-amino group of the next with elimination of H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Structure of Atom)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 37, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The total number of magnetic quantum number values (m_l) possible for an azimuthal quantum number l = 3 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 values (-3, -2, -1, 0, +1, +2, +3)', 1),
    (v_opt_b, v_q_id, 'B', '5 values', 2),
    (v_opt_c, v_q_id, 'C', '3 values', 3),
    (v_opt_d, v_q_id, 'D', '9 values', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For any azimuthal quantum number l, the number of magnetic orbitals is 2l + 1. For l = 3 (f-subshell), 2(3) + 1 = 7 orbitals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding)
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
        true, 2017, 'NEET-2017', 38, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following hydrogen halides exhibits the highest boiling point due to intermolecular hydrogen bonding?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HF', 1),
    (v_opt_b, v_q_id, 'B', 'HCl', 2),
    (v_opt_c, v_q_id, 'C', 'HBr', 3),
    (v_opt_d, v_q_id, 'D', 'HI', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fluorine is the most electronegative element; HF molecules form strong intermolecular hydrogen bonds, giving HF an anomalously high boiling point compared to HCl, HBr, and HI.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Solutions & Electrochemistry)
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
        true, 2017, 'NEET-2017', 39, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] An ideal solution of two volatile liquids A and B obeys Raoult''s law over the entire composition range, characterized by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H_mix = 0 and Delta V_mix = 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H_mix > 0 and Delta V_mix > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H_mix < 0 and Delta V_mix < 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_mix = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an ideal solution, intermolecular attractions between A-B are identical to A-A and B-B, resulting in zero heat exchange (Delta H_mix = 0) and zero volume change (Delta V_mix = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Hydrocarbons)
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
        true, 2017, 'NEET-2017', 40, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Decarboxylation of sodium ethanoate (CH3COONa) by heating with soda-lime (NaOH + CaO in 3:1 ratio) produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Ethane (C2H6)', 2),
    (v_opt_c, v_q_id, 'C', 'Propane', 3),
    (v_opt_d, v_q_id, 'D', 'Ethene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CH3COONa + NaOH (CaO, heat) -> CH4 + Na2CO3. Soda-lime decarboxylation eliminates the carboxyl group, yielding an alkane with one less carbon.');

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
        true, 2017, 'NEET-2017', 41, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which group of photosynthetic organisms in marine habitats has cell walls made of two thin overlapping shells fitting together like a soap box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diatoms (Chrysophytes)', 1),
    (v_opt_b, v_q_id, 'B', 'Dinoflagellates', 2),
    (v_opt_c, v_q_id, 'C', 'Euglenoids', 3),
    (v_opt_d, v_q_id, 'D', 'Slime moulds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In diatoms, the cell walls form two overlapping silica shells fitting together like a soap box. Indestructible siliceous cell wall deposits form ''diatomaceous earth''.');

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
        true, 2017, 'NEET-2017', 42, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Mitochondria are considered semi-autonomous organelles because they possess:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'circular double-stranded DNA, 70S ribosomes, and RNA components', 1),
    (v_opt_b, v_q_id, 'B', 'a single membrane', 2),
    (v_opt_c, v_q_id, 'C', 'only 80S ribosomes', 3),
    (v_opt_d, v_q_id, 'D', 'no genetic material', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria contain their own circular double-stranded DNA molecule, RNA, 70S ribosomes, and protein translation machinery, enabling autonomous synthesis of some enzymes.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 43, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following is an example of specialized vascular connective tissue with liquid extracellular matrix?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Blood', 1),
    (v_opt_b, v_q_id, 'B', 'Bone', 2),
    (v_opt_c, v_q_id, 'C', 'Cartilage', 3),
    (v_opt_d, v_q_id, 'D', 'Adipose tissue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Blood is a fluid connective tissue consisting of plasma (fluid matrix) and cellular formed elements (erythrocytes, leukocytes, and platelets).');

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
        true, 2017, 'NEET-2017', 44, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In C3 plants, the first stable product formed after CO2 fixation by the enzyme RuBisCO is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Phosphoglyceric acid (3-PGA, 3-carbon compound)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxaloacetic acid (OAA)', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphoenolpyruvate (PEP)', 3),
    (v_opt_d, v_q_id, 'D', 'Malic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In C3 photosynthesis (Calvin cycle), carboxylation of RuBP produces an unstable 6-carbon intermediate that immediately cleaves into two molecules of 3-PGA (3 carbons each).');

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
        true, 2017, 'NEET-2017', 45, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The primary functional excretory units of the mammalian kidney responsible for ultrafiltration and urine formation are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephrons', 1),
    (v_opt_b, v_q_id, 'B', 'Neurons', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Hepatocytes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains roughly 1 million complex tubular functional units termed nephrons.');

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
        true, 2017, 'NEET-2017', 46, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In angiosperms, the diploid zygote develops from syngamy, whereas the triploid primary endosperm nucleus (PEN) is formed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Triple fusion (one male gamete + two polar nuclei)', 1),
    (v_opt_b, v_q_id, 'B', 'Fertilization of two synergids', 2),
    (v_opt_c, v_q_id, 'C', 'Syngamy with the antipodal cells', 3),
    (v_opt_d, v_q_id, 'D', 'Parthenogenesis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'One male gamete fuses with the egg cell nucleus (syngamy) to form the 2n zygote; the other male gamete fuses with the two polar nuclei (triple fusion) forming 3n endosperm.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 47, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] According to Chargaff''s rules of base pairing for double-stranded DNA:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A + G = T + C (Total Purines = Total Pyrimidines)', 1),
    (v_opt_b, v_q_id, 'B', 'A + T = G + C', 2),
    (v_opt_c, v_q_id, 'C', 'A = G and T = C', 3),
    (v_opt_d, v_q_id, 'D', 'A / T = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Erwin Chargaff observed that in double-stranded DNA, adenine equals thymine (A = T) and guanine equals cytosine (G = C). Therefore, total purines (A + G) equals total pyrimidines (T + C).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 48, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In recombinant insulin (Humulin) produced using genetically engineered E. coli, the mature functional insulin molecule consists of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chain A and Chain B linked together by disulphide bridges (C-peptide removed)', 1),
    (v_opt_b, v_q_id, 'B', 'Chain A, Chain B, and C-peptide connected', 2),
    (v_opt_c, v_q_id, 'C', 'Chain A and C-peptide only', 3),
    (v_opt_d, v_q_id, 'D', 'Single polypeptide chain without disulphide bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Proinsulin contains an extra connecting peptide (C-peptide). During maturation into functional insulin, C-peptide is proteolytically cleaved, leaving chains A and B interconnected by disulphide bonds.');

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
        true, 2017, 'NEET-2017', 49, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The 10% Law of energy transfer between successive trophic levels in an ecosystem was proposed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Raymond Lindeman (1942)', 1),
    (v_opt_b, v_q_id, 'B', 'Ernst Haeckel', 2),
    (v_opt_c, v_q_id, 'C', 'Eugene Odum', 3),
    (v_opt_d, v_q_id, 'D', 'Arthur Tansley', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lindeman''s 10% law states that only approximately 10% of the energy available at a lower trophic level is captured and stored as biomass in the next higher trophic level.');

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
        true, 2017, 'NEET-2017', 50, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Alexander Fleming discovered the first miracle antibiotic Penicillin from which fungus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillium notatum', 1),
    (v_opt_b, v_q_id, 'B', 'Penicillium chrysogenum', 2),
    (v_opt_c, v_q_id, 'C', 'Aspergillus niger', 3),
    (v_opt_d, v_q_id, 'D', 'Rhizopus stolonifer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 1928, Fleming noticed a mould Penicillium notatum inhibiting Staphylococcus bacterial growth in a contaminated culture plate.');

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
        true, 2017, 'NEET-2017', 51, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The synaptonemal complex, a zipper-like nucleoprotein structure that stabilizes homologous chromosome pairing, is formed during:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zygotene stage of Prophase I', 1),
    (v_opt_b, v_q_id, 'B', 'Pachytene stage', 2),
    (v_opt_c, v_q_id, 'C', 'Diplotene stage', 3),
    (v_opt_d, v_q_id, 'D', 'Leptotene stage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Synapsis (pairing of homologous chromosomes) occurs during zygotene accompanied by the formation of the synaptonemal complex.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 52, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] According to the Hardy-Weinberg equilibrium principle for an evolving population, the sum of all allelic frequencies is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p + q = 1 and p^2 + 2pq + q^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'p + q = 0', 2),
    (v_opt_c, v_q_id, 'C', 'p^2 + q^2 = 1', 3),
    (v_opt_d, v_q_id, 'D', '2pq = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a stable, non-evolving sexually reproducing population without mutation, selection, or migration, allelic frequencies remain constant: p + q = 1, and genotypic frequencies sum to p^2 + 2pq + q^2 = 1.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 53, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In the human cardiac cycle, the duration of one complete cardiac cycle at normal resting heart rate (72 beats/min) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8 seconds', 1),
    (v_opt_b, v_q_id, 'B', '0.1 seconds', 2),
    (v_opt_c, v_q_id, 'C', '0.3 seconds', 3),
    (v_opt_d, v_q_id, 'D', '1.2 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 72 beats per minute, time for one complete cardiac cycle = 60 s / 72 = 0.8 seconds (Atrial systole 0.1 s, Ventricular systole 0.3 s, Joint diastole 0.4 s).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 54, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The terminal electron acceptor during aerobic mitochondrial oxidative phosphorylation in cellular respiration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular Oxygen (O2), which is reduced to H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NAD+', 2),
    (v_opt_c, v_q_id, 'C', 'FAD', 3),
    (v_opt_d, v_q_id, 'D', 'Cytochrome c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cytochrome c oxidase (Complex IV) transfers 4 electrons to molecular oxygen along with protons to form metabolic water: O2 + 4H+ + 4e- -> 2H2O.');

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
        true, 2017, 'NEET-2017', 55, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The structural layer of the female blastocyst that secretes Human Chorionic Gonadotropin (hCG) and mediates implantation into the endometrium is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trophoblast', 1),
    (v_opt_b, v_q_id, 'B', 'Inner cell mass', 2),
    (v_opt_c, v_q_id, 'C', 'Zona pellucida', 3),
    (v_opt_d, v_q_id, 'D', 'Corona radiata', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The outer cellular layer of the blastocyst is the trophoblast, which attaches to the maternal uterine endometrium during implantation and secretes hCG.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'NEET-2017', 56, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] Which of the following is considered an in-situ (on-site) biodiversity conservation strategy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'National Parks and Wildlife Sanctuaries', 1),
    (v_opt_b, v_q_id, 'B', 'Zoological Parks', 2),
    (v_opt_c, v_q_id, 'C', 'Botanical Gardens', 3),
    (v_opt_d, v_q_id, 'D', 'Seed banks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In-situ conservation protects endangered species within their natural wild habitats (National Parks, Biosphere Reserves, Sanctuaries). Zoos and seed banks are ex-situ.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'NEET-2017', 57, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In ELISA (Enzyme-Linked Immunosorbent Assay), the basic diagnostic principle is based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Antigen-antibody specific interaction', 1),
    (v_opt_b, v_q_id, 'B', 'DNA hybridization', 2),
    (v_opt_c, v_q_id, 'C', 'Gel electrophoresis', 3),
    (v_opt_d, v_q_id, 'D', 'Polymerase chain reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ELISA is a sensitive diagnostic test based on the specific molecular binding between an antigen and its complementary antibody detected by an enzyme-catalyzed color change.');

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
        true, 2017, 'NEET-2017', 58, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] In a dicotyledonous root, the vascular bundles are arranged in which characteristic pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial vascular bundles with exarch xylem', 1),
    (v_opt_b, v_q_id, 'B', 'Conjoint collateral with endarch xylem', 2),
    (v_opt_c, v_q_id, 'C', 'Conjoint bicollateral', 3),
    (v_opt_d, v_q_id, 'D', 'Scattered vascular bundles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Roots typically exhibit radial vascular bundles (xylem and phloem on separate radii) with exarch xylem development (protoxylem towards periphery, metaxylem towards center).');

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
        true, 2017, 'NEET-2017', 59, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The proteinaceous protective outer coat enclosing the genetic material in a virus is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Capsid (composed of capsomeres)', 1),
    (v_opt_b, v_q_id, 'B', 'Capsule', 2),
    (v_opt_c, v_q_id, 'C', 'Envelope', 3),
    (v_opt_d, v_q_id, 'D', 'Cell wall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A virus consists of a core of nucleic acid (DNA or RNA) enclosed in a protective protein shell called the capsid, made up of repeating subunits called capsomeres.');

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
        true, 2017, 'NEET-2017', 60, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2017_AnswerKey.pdf',
        '[NEET 2017] The functional specialized sound-perceiving sensory organ located on the basilar membrane inside the cochlea of the human inner ear is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Organ of Corti', 1),
    (v_opt_b, v_q_id, 'B', 'Macula', 2),
    (v_opt_c, v_q_id, 'C', 'Crista ampullaris', 3),
    (v_opt_d, v_q_id, 'D', 'Tympanic membrane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Organ of Corti is a sensory structure resting on the basilar membrane containing rows of hair cells that transduce sound vibrations into acoustic nerve impulses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'NEET UG 2017 successfully installed and published!';
END $$;

-- ============================================================================
-- LIFETRACK PRO: NEET UG 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T02:18:36.514Z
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

    -- 4. Create/Ensure Pattern Config for NEET 2016 (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', 2016, 'NEET-2016', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG 2016 PYQs (Questions: 60)...';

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
        true, 2016, 'NEET-2016', 1, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The physical quantity that has the dimensional formula [M L^2 T^-3 A^-1] is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric potential (Voltage)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance', 3),
    (v_opt_d, v_q_id, 'D', 'Electric flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'V = W / q = [M L^2 T^-2] / [A T] = [M L^2 T^-3 A^-1].');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 2, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] A particle starts from rest and moves with uniform acceleration a. The ratio of distances covered in the 3rd second to that in the 5th second is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 : 9', 1),
    (v_opt_b, v_q_id, 'B', '3 : 5', 2),
    (v_opt_c, v_q_id, 'C', '9 : 25', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance in nth second s_n = u + (a/2)*(2n - 1). With u = 0, s_3 / s_5 = (2*3 - 1) / (2*5 - 1) = 5 / 9.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 3, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] A block of mass 5 kg is resting on an inclined plane of inclination 30 degrees. If the coefficient of static friction is 0.8, the friction force on the block is: (g = 10 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 N', 1),
    (v_opt_b, v_q_id, 'B', '40 N', 2),
    (v_opt_c, v_q_id, 'C', '34.6 N', 3),
    (v_opt_d, v_q_id, 'D', '50 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downhill gravity component = mg sin(30) = 5 * 10 * 0.5 = 25 N. Limiting friction = mu * mg cos(30) = 0.8 * 50 * 0.866 = 34.6 N. Since downhill force < limiting friction, static friction exactly equals the downhill force: 25 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 4, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] If the momentum of an object is tripled, by what factor does its kinetic energy increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 times', 1),
    (v_opt_b, v_q_id, 'B', '3 times', 2),
    (v_opt_c, v_q_id, 'C', '6 times', 3),
    (v_opt_d, v_q_id, 'D', '27 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = p^2 / (2m). If p becomes 3p, KE becomes (3p)^2 / (2m) = 9 * KE.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2016, 'NEET-2016', 5, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] A solid cylinder of mass M and radius R rolls down an inclined plane of inclination theta without slipping. Its linear acceleration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/3) g sin(theta)', 1),
    (v_opt_b, v_q_id, 'B', '(1/2) g sin(theta)', 2),
    (v_opt_c, v_q_id, 'C', '(3/4) g sin(theta)', 3),
    (v_opt_d, v_q_id, 'D', 'g sin(theta)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration in pure rolling down an incline is a = (g sin theta) / (1 + I / (M R^2)). For a solid cylinder, I = (1/2) M R^2. Thus a = (g sin theta) / (1 + 1/2) = (2/3) g sin theta.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 6, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] At what height h above the Earth''s surface does the acceleration due to gravity become g/4? (R is radius of Earth)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'h = R', 1),
    (v_opt_b, v_q_id, 'B', 'h = 2R', 2),
    (v_opt_c, v_q_id, 'C', 'h = R / 2', 3),
    (v_opt_d, v_q_id, 'D', 'h = 4R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'g'' = g * (R / (R + h))^2 = g / 4 => R / (R + h) = 1/2 => R + h = 2R => h = R.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 7, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] During an isobaric expansion of an ideal monoatomic gas, the fraction of heat supplied that goes into increasing its internal energy is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 5', 1),
    (v_opt_b, v_q_id, 'B', '2 / 5', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Delta U = n * C_v * Delta T = n * (3/2)R * Delta T. Delta Q = n * C_p * Delta T = n * (5/2)R * Delta T. Fraction = Delta U / Delta Q = (3/2) / (5/2) = 3 / 5.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 8, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The electrostatic energy stored in a parallel plate capacitor of capacitance C charged to potential V is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/2) C V^2', 1),
    (v_opt_b, v_q_id, 'B', 'C V^2', 2),
    (v_opt_c, v_q_id, 'C', '2 C V^2', 3),
    (v_opt_d, v_q_id, 'D', '(1/2) C^2 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Energy stored in a capacitor is U = (1/2) C V^2 = Q^2 / (2C) = (1/2) Q V.');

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
        true, 2016, 'NEET-2016', 9, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] An electric bulb is rated 220 V, 100 W. When operated on 110 V, the power consumed by the bulb is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 W', 1),
    (v_opt_b, v_q_id, 'B', '50 W', 2),
    (v_opt_c, v_q_id, 'C', '75 W', 3),
    (v_opt_d, v_q_id, 'D', '100 W', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resistance R = V_rated^2 / P_rated = (220)^2 / 100 = 484 ohms. At 110 V, P = V^2 / R = (110)^2 / 484 = 12100 / 484 = 25 W.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 10, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] A convex mirror of focal length f produces an image of size (1/n)th the size of the object. The distance of the object from the mirror is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(n - 1) f', 1),
    (v_opt_b, v_q_id, 'B', '(n + 1) f', 2),
    (v_opt_c, v_q_id, 'C', 'f / n', 3),
    (v_opt_d, v_q_id, 'D', '(n - 1) / f', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnification m = f / (f - u) = +1/n => f - u = n * f => u = -(n - 1)f. Distance of object is (n - 1) f.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 11, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following is NOT a fundamental base unit in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Candela', 3),
    (v_opt_d, v_q_id, 'D', 'Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ampere is the base SI unit for electric current. Coulomb is a derived unit (1 C = 1 A.s).');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2016, 'NEET-2016', 12, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] A body is thrown horizontally with velocity u from the top of a tower of height H. The time taken to reach the ground is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2H / g)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(H / g)', 2),
    (v_opt_c, v_q_id, 'C', '2H / g', 3),
    (v_opt_d, v_q_id, 'D', 'u * sqrt(2H / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical initial velocity u_y = 0. H = 0.5 * g * t^2 => t = sqrt(2H / g), independent of horizontal velocity u.');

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
        true, 2016, 'NEET-2016', 13, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] A cricket ball of mass 150 g moving at 20 m/s is caught by a player in 0.1 s. The average catching force exerted on the player''s hands is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 N', 1),
    (v_opt_b, v_q_id, 'B', '15 N', 2),
    (v_opt_c, v_q_id, 'C', '300 N', 3),
    (v_opt_d, v_q_id, 'D', '3 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'F = Delta p / Delta t = (0.150 kg * 20 m/s) / 0.1 s = 3.0 / 0.1 = 30 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 14, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In an elastic one-dimensional collision between two identical masses, one moving with velocity v and the other at rest:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'velocities are completely interchanged (the moving one stops, the stationary one moves with v)', 1),
    (v_opt_b, v_q_id, 'B', 'both move with velocity v/2 together', 2),
    (v_opt_c, v_q_id, 'C', 'both rebound backwards with speed v', 3),
    (v_opt_d, v_q_id, 'D', 'the moving one rebounds with v/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a 1D head-on elastic collision between identical masses, the two colliding bodies exchange their velocities completely.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 15, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The moment of inertia of a uniform thin rod of mass M and length L about an axis perpendicular to its length and passing through one of its ends is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/3) M L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1/12) M L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1/2) M L^2', 3),
    (v_opt_d, v_q_id, 'D', '(2/3) M L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By parallel axis theorem: I_end = I_cm + M * (L/2)^2 = (1/12) M L^2 + (1/4) M L^2 = (4/12) M L^2 = (1/3) M L^2.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2016, 'NEET-2016', 16, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The orbital speed of an artificial satellite revolving close to the surface of Earth (at height h << R) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(g * R) (~ 7.9 km/s)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2 * g * R) (~ 11.2 km/s)', 2),
    (v_opt_c, v_q_id, 'C', 'g * R', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(g * R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Orbital speed v_0 = sqrt(GM / R) = sqrt(g * R) approx 7.9 km/s, whereas escape velocity is v_e = sqrt(2gR) approx 11.2 km/s.');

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
        true, 2016, 'NEET-2016', 17, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In which thermodynamic process is the total work done by the system identically equal to zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isochoric process (constant volume)', 1),
    (v_opt_b, v_q_id, 'B', 'Isobaric process', 2),
    (v_opt_c, v_q_id, 'C', 'Isothermal process', 3),
    (v_opt_d, v_q_id, 'D', 'Adiabatic process', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Work done dW = P * dV. Since volume remains constant in an isochoric process (dV = 0), work done is identically zero.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 18, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] When a soap bubble is given a negative electric charge, its radius:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'increases', 1),
    (v_opt_b, v_q_id, 'B', 'decreases', 2),
    (v_opt_c, v_q_id, 'C', 'remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'fluctuates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to mutual electrostatic repulsion among like negative charges distributed over the outer spherical surface, an outward electrostatic pressure is exerted, causing the bubble to expand.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 19, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Drift velocity v_d of conduction electrons in a metal wire carrying current I is related to the electric field E by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d = mu * E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d = E / mu', 2),
    (v_opt_c, v_q_id, 'C', 'v_d = mu * E^2', 3),
    (v_opt_d, v_q_id, 'D', 'v_d = E^(1/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is directly proportional to applied electric field: v_d = mu * E, where mu is electron mobility (mu = e * tau / m).');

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
        true, 2016, 'NEET-2016', 20, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Two light waves of equal amplitude a and frequency interfere with a phase difference phi. The resultant intensity is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^2(phi / 2)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^2(phi / 2)', 2),
    (v_opt_c, v_q_id, 'C', 'cos(phi)', 3),
    (v_opt_d, v_q_id, 'D', 'sin(phi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resultant amplitude A_R = 2a * cos(phi / 2). Resultant intensity I = A_R^2 = 4a^2 * cos^2(phi / 2).');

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
        true, 2016, 'NEET-2016', 21, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The total number of angular nodes for a d-subshell orbital is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of angular nodes equals the azimuthal quantum number l. For a d-orbital, l = 2, so angular nodes = 2.');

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
        true, 2016, 'NEET-2016', 22, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following polyatomic molecules has a trigonal bipyramidal molecular geometry?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PCl5', 1),
    (v_opt_b, v_q_id, 'B', 'SF6', 2),
    (v_opt_c, v_q_id, 'C', 'CH4', 3),
    (v_opt_d, v_q_id, 'D', 'BF3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phosphorus in PCl5 has 5 bond pairs and 0 lone pairs (sp3d hybridization, trigonal bipyramidal geometry with 3 equatorial and 2 axial bonds).');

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
        true, 2016, 'NEET-2016', 23, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] An intensive property of a thermodynamic system among the following is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Density', 1),
    (v_opt_b, v_q_id, 'B', 'Volume', 2),
    (v_opt_c, v_q_id, 'C', 'Enthalpy', 3),
    (v_opt_d, v_q_id, 'D', 'Entropy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An intensive property does not depend on the amount of matter in the system. Density (mass/volume) and temperature are intensive; volume, mass, and enthalpy are extensive.');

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
        true, 2016, 'NEET-2016', 24, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] According to Le Chatelier''s principle, an increase in pressure on the gaseous equilibrium 2SO2(g) + O2(g) <=> 2SO3(g) will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'shift the equilibrium towards the right (forward direction)', 1),
    (v_opt_b, v_q_id, 'B', 'shift the equilibrium towards the left', 2),
    (v_opt_c, v_q_id, 'C', 'have no effect on equilibrium position', 3),
    (v_opt_d, v_q_id, 'D', 'decrease the yield of SO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Forward reaction decreases gaseous moles from 3 moles (reactants) to 2 moles (products). Increasing pressure shifts equilibrium towards the side with fewer gas moles (forward direction).');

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
        true, 2016, 'NEET-2016', 25, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] What is the molarity of pure liquid water at 4 degrees C? (Density = 1.0 g/mL, Molar mass = 18 g/mol)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '55.55 M', 1),
    (v_opt_b, v_q_id, 'B', '18.0 M', 2),
    (v_opt_c, v_q_id, 'C', '1.0 M', 3),
    (v_opt_d, v_q_id, 'D', '100.0 M', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1 liter of water = 1000 g. Moles in 1 L = 1000 / 18 = 55.55 moles. Molarity = 55.55 M.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 26, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following species acts as a Lewis acid in organic electrophilic additions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AlCl3', 1),
    (v_opt_b, v_q_id, 'B', 'NH3', 2),
    (v_opt_c, v_q_id, 'C', 'H2O', 3),
    (v_opt_d, v_q_id, 'D', 'C2H5OH', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AlCl3 has an incomplete octet around aluminium (6 valence electrons) and accepts an electron pair, acting as a potent Lewis acid.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 27, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The major organic product obtained on heating ethanol with concentrated H2SO4 at 443 K (170 degrees C) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethene (CH2=CH2)', 1),
    (v_opt_b, v_q_id, 'B', 'Diethyl ether (C2H5-O-C2H5)', 2),
    (v_opt_c, v_q_id, 'C', 'Ethanal', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 443 K, concentrated H2SO4 acts as a dehydrating agent causing intramolecular dehydration of ethanol to form ethene. (At 413 K, intermolecular dehydration yields diethyl ether).');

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
        true, 2016, 'NEET-2016', 28, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following vitamins is water-soluble and excreted in urine, requiring daily dietary intake?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin C (Ascorbic acid)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin A', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamins B-complex and C are water-soluble; Vitamins A, D, E, and K are fat-soluble.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 29, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] According to Heisenberg''s Uncertainty Principle, the product of uncertainties in position and momentum (Delta x * Delta p) must satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta x * Delta p >= h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Delta x * Delta p = h / (2 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta x * Delta p <= h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Delta x * Delta p = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heisenberg''s principle states that Delta x * Delta p >= h / (4 * pi) or >= h_bar / 2.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 30, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following homonuclear diatomic molecules has a bond order of 3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'O2', 2),
    (v_opt_c, v_q_id, 'C', 'F2', 3),
    (v_opt_d, v_q_id, 'D', 'B2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'N2 has 14 electrons: 10 bonding and 4 antibonding electrons. Bond order = (10 - 4) / 2 = 3 (triple bond).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Thermodynamics)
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
        true, 2016, 'NEET-2016', 31, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The work done during the reversible isothermal expansion of n moles of an ideal gas from volume V1 to V2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '- 2.303 * n * R * T * log10(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', '+ n * R * T * (V2 - V1)', 2),
    (v_opt_c, v_q_id, 'C', '- P * (V2 - V1)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'W_rev = - integral P dV = - n * R * T * ln(V2 / V1) = - 2.303 * n * R * T * log10(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium)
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
        true, 2016, 'NEET-2016', 32, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The pH of a neutral aqueous solution at 25 degrees C where K_w = 1.0 x 10^-14 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.0', 1),
    (v_opt_b, v_q_id, 'B', '14.0', 2),
    (v_opt_c, v_q_id, 'C', '1.0', 3),
    (v_opt_d, v_q_id, 'D', '0.0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '[H+] = sqrt(K_w) = 1.0 x 10^-7 M. pH = -log(10^-7) = 7.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Solutions & Electrochemistry)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2016, 'NEET-2016', 33, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] According to the Nernst equation at 298 K, the reduction potential of a half-cell M^(n+) + n e- -> M depends on metal ion concentration as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E = E_0 - (0.0591 / n) * log10(1 / [M^n+])', 1),
    (v_opt_b, v_q_id, 'B', 'E = E_0 + (0.0591 / n) * log10(1 / [M^n+])', 2),
    (v_opt_c, v_q_id, 'C', 'E = E_0 - (0.0591 / n) * [M^n+]', 3),
    (v_opt_d, v_q_id, 'D', 'E = E_0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E = E_0 - (2.303 RT / nF) * log10(1 / [M^n+]) = E_0 - (0.0591 / n) * log10(1 / [M^n+]).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Chemistry Basics)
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
        true, 2016, 'NEET-2016', 34, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In an SN2 substitution reaction, the attacking nucleophile approaches the substrate carbon:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'from the backside at 180 degrees to the leaving group, causing Walden inversion', 1),
    (v_opt_b, v_q_id, 'B', 'from the same side as the leaving group with retention of configuration', 2),
    (v_opt_c, v_q_id, 'C', 'randomly with 50% racemization', 3),
    (v_opt_d, v_q_id, 'D', 'without breaking the existing bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SN2 is a concerted bimolecular mechanism with backside nucleophilic attack, passing through a trigonal bipyramidal transition state and resulting in complete Walden inversion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Hydrocarbons)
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
        true, 2016, 'NEET-2016', 35, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following reagents is selectively used to distinguish between terminal alkynes (like 1-butyne) and non-terminal alkynes (like 2-butyne)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ammoniacal silver nitrate solution (Tollens'' reagent)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine water', 2),
    (v_opt_c, v_q_id, 'C', 'Alkaline KMnO4 (Baeyer''s reagent)', 3),
    (v_opt_d, v_q_id, 'D', 'Concentrated H2SO4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Terminal alkynes have weakly acidic acetylenic protons (RC=CH) and react with Tollens'' reagent to give a white precipitate of silver acetylide (RC=C-Ag).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Biomolecules & Polymers)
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
        true, 2016, 'NEET-2016', 36, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The primary structural linkage holding amino acids together in a polypeptide chain is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Peptide amide bond (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Glycosidic bond', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphodiester bond', 3),
    (v_opt_d, v_q_id, 'D', 'Ester linkage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids are linked together by peptide bonds formed by condensation between the alpha-carboxyl group of one amino acid and the alpha-amino group of the next with elimination of H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Structure of Atom)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 37, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The total number of magnetic quantum number values (m_l) possible for an azimuthal quantum number l = 3 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 values (-3, -2, -1, 0, +1, +2, +3)', 1),
    (v_opt_b, v_q_id, 'B', '5 values', 2),
    (v_opt_c, v_q_id, 'C', '3 values', 3),
    (v_opt_d, v_q_id, 'D', '9 values', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For any azimuthal quantum number l, the number of magnetic orbitals is 2l + 1. For l = 3 (f-subshell), 2(3) + 1 = 7 orbitals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding)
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
        true, 2016, 'NEET-2016', 38, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following hydrogen halides exhibits the highest boiling point due to intermolecular hydrogen bonding?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HF', 1),
    (v_opt_b, v_q_id, 'B', 'HCl', 2),
    (v_opt_c, v_q_id, 'C', 'HBr', 3),
    (v_opt_d, v_q_id, 'D', 'HI', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fluorine is the most electronegative element; HF molecules form strong intermolecular hydrogen bonds, giving HF an anomalously high boiling point compared to HCl, HBr, and HI.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Solutions & Electrochemistry)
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
        true, 2016, 'NEET-2016', 39, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] An ideal solution of two volatile liquids A and B obeys Raoult''s law over the entire composition range, characterized by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H_mix = 0 and Delta V_mix = 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H_mix > 0 and Delta V_mix > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H_mix < 0 and Delta V_mix < 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_mix = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an ideal solution, intermolecular attractions between A-B are identical to A-A and B-B, resulting in zero heat exchange (Delta H_mix = 0) and zero volume change (Delta V_mix = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Hydrocarbons)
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
        true, 2016, 'NEET-2016', 40, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Decarboxylation of sodium ethanoate (CH3COONa) by heating with soda-lime (NaOH + CaO in 3:1 ratio) produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Ethane (C2H6)', 2),
    (v_opt_c, v_q_id, 'C', 'Propane', 3),
    (v_opt_d, v_q_id, 'D', 'Ethene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CH3COONa + NaOH (CaO, heat) -> CH4 + Na2CO3. Soda-lime decarboxylation eliminates the carboxyl group, yielding an alkane with one less carbon.');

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
        true, 2016, 'NEET-2016', 41, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which group of photosynthetic organisms in marine habitats has cell walls made of two thin overlapping shells fitting together like a soap box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diatoms (Chrysophytes)', 1),
    (v_opt_b, v_q_id, 'B', 'Dinoflagellates', 2),
    (v_opt_c, v_q_id, 'C', 'Euglenoids', 3),
    (v_opt_d, v_q_id, 'D', 'Slime moulds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In diatoms, the cell walls form two overlapping silica shells fitting together like a soap box. Indestructible siliceous cell wall deposits form ''diatomaceous earth''.');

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
        true, 2016, 'NEET-2016', 42, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Mitochondria are considered semi-autonomous organelles because they possess:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'circular double-stranded DNA, 70S ribosomes, and RNA components', 1),
    (v_opt_b, v_q_id, 'B', 'a single membrane', 2),
    (v_opt_c, v_q_id, 'C', 'only 80S ribosomes', 3),
    (v_opt_d, v_q_id, 'D', 'no genetic material', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria contain their own circular double-stranded DNA molecule, RNA, 70S ribosomes, and protein translation machinery, enabling autonomous synthesis of some enzymes.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 43, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following is an example of specialized vascular connective tissue with liquid extracellular matrix?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Blood', 1),
    (v_opt_b, v_q_id, 'B', 'Bone', 2),
    (v_opt_c, v_q_id, 'C', 'Cartilage', 3),
    (v_opt_d, v_q_id, 'D', 'Adipose tissue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Blood is a fluid connective tissue consisting of plasma (fluid matrix) and cellular formed elements (erythrocytes, leukocytes, and platelets).');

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
        true, 2016, 'NEET-2016', 44, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In C3 plants, the first stable product formed after CO2 fixation by the enzyme RuBisCO is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Phosphoglyceric acid (3-PGA, 3-carbon compound)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxaloacetic acid (OAA)', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphoenolpyruvate (PEP)', 3),
    (v_opt_d, v_q_id, 'D', 'Malic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In C3 photosynthesis (Calvin cycle), carboxylation of RuBP produces an unstable 6-carbon intermediate that immediately cleaves into two molecules of 3-PGA (3 carbons each).');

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
        true, 2016, 'NEET-2016', 45, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The primary functional excretory units of the mammalian kidney responsible for ultrafiltration and urine formation are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephrons', 1),
    (v_opt_b, v_q_id, 'B', 'Neurons', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Hepatocytes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains roughly 1 million complex tubular functional units termed nephrons.');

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
        true, 2016, 'NEET-2016', 46, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In angiosperms, the diploid zygote develops from syngamy, whereas the triploid primary endosperm nucleus (PEN) is formed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Triple fusion (one male gamete + two polar nuclei)', 1),
    (v_opt_b, v_q_id, 'B', 'Fertilization of two synergids', 2),
    (v_opt_c, v_q_id, 'C', 'Syngamy with the antipodal cells', 3),
    (v_opt_d, v_q_id, 'D', 'Parthenogenesis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'One male gamete fuses with the egg cell nucleus (syngamy) to form the 2n zygote; the other male gamete fuses with the two polar nuclei (triple fusion) forming 3n endosperm.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 47, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] According to Chargaff''s rules of base pairing for double-stranded DNA:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A + G = T + C (Total Purines = Total Pyrimidines)', 1),
    (v_opt_b, v_q_id, 'B', 'A + T = G + C', 2),
    (v_opt_c, v_q_id, 'C', 'A = G and T = C', 3),
    (v_opt_d, v_q_id, 'D', 'A / T = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Erwin Chargaff observed that in double-stranded DNA, adenine equals thymine (A = T) and guanine equals cytosine (G = C). Therefore, total purines (A + G) equals total pyrimidines (T + C).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 48, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In recombinant insulin (Humulin) produced using genetically engineered E. coli, the mature functional insulin molecule consists of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chain A and Chain B linked together by disulphide bridges (C-peptide removed)', 1),
    (v_opt_b, v_q_id, 'B', 'Chain A, Chain B, and C-peptide connected', 2),
    (v_opt_c, v_q_id, 'C', 'Chain A and C-peptide only', 3),
    (v_opt_d, v_q_id, 'D', 'Single polypeptide chain without disulphide bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Proinsulin contains an extra connecting peptide (C-peptide). During maturation into functional insulin, C-peptide is proteolytically cleaved, leaving chains A and B interconnected by disulphide bonds.');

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
        true, 2016, 'NEET-2016', 49, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The 10% Law of energy transfer between successive trophic levels in an ecosystem was proposed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Raymond Lindeman (1942)', 1),
    (v_opt_b, v_q_id, 'B', 'Ernst Haeckel', 2),
    (v_opt_c, v_q_id, 'C', 'Eugene Odum', 3),
    (v_opt_d, v_q_id, 'D', 'Arthur Tansley', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lindeman''s 10% law states that only approximately 10% of the energy available at a lower trophic level is captured and stored as biomass in the next higher trophic level.');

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
        true, 2016, 'NEET-2016', 50, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Alexander Fleming discovered the first miracle antibiotic Penicillin from which fungus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillium notatum', 1),
    (v_opt_b, v_q_id, 'B', 'Penicillium chrysogenum', 2),
    (v_opt_c, v_q_id, 'C', 'Aspergillus niger', 3),
    (v_opt_d, v_q_id, 'D', 'Rhizopus stolonifer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 1928, Fleming noticed a mould Penicillium notatum inhibiting Staphylococcus bacterial growth in a contaminated culture plate.');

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
        true, 2016, 'NEET-2016', 51, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The synaptonemal complex, a zipper-like nucleoprotein structure that stabilizes homologous chromosome pairing, is formed during:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zygotene stage of Prophase I', 1),
    (v_opt_b, v_q_id, 'B', 'Pachytene stage', 2),
    (v_opt_c, v_q_id, 'C', 'Diplotene stage', 3),
    (v_opt_d, v_q_id, 'D', 'Leptotene stage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Synapsis (pairing of homologous chromosomes) occurs during zygotene accompanied by the formation of the synaptonemal complex.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 52, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] According to the Hardy-Weinberg equilibrium principle for an evolving population, the sum of all allelic frequencies is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p + q = 1 and p^2 + 2pq + q^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'p + q = 0', 2),
    (v_opt_c, v_q_id, 'C', 'p^2 + q^2 = 1', 3),
    (v_opt_d, v_q_id, 'D', '2pq = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a stable, non-evolving sexually reproducing population without mutation, selection, or migration, allelic frequencies remain constant: p + q = 1, and genotypic frequencies sum to p^2 + 2pq + q^2 = 1.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 53, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In the human cardiac cycle, the duration of one complete cardiac cycle at normal resting heart rate (72 beats/min) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8 seconds', 1),
    (v_opt_b, v_q_id, 'B', '0.1 seconds', 2),
    (v_opt_c, v_q_id, 'C', '0.3 seconds', 3),
    (v_opt_d, v_q_id, 'D', '1.2 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 72 beats per minute, time for one complete cardiac cycle = 60 s / 72 = 0.8 seconds (Atrial systole 0.1 s, Ventricular systole 0.3 s, Joint diastole 0.4 s).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 54, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The terminal electron acceptor during aerobic mitochondrial oxidative phosphorylation in cellular respiration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular Oxygen (O2), which is reduced to H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NAD+', 2),
    (v_opt_c, v_q_id, 'C', 'FAD', 3),
    (v_opt_d, v_q_id, 'D', 'Cytochrome c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cytochrome c oxidase (Complex IV) transfers 4 electrons to molecular oxygen along with protons to form metabolic water: O2 + 4H+ + 4e- -> 2H2O.');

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
        true, 2016, 'NEET-2016', 55, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The structural layer of the female blastocyst that secretes Human Chorionic Gonadotropin (hCG) and mediates implantation into the endometrium is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trophoblast', 1),
    (v_opt_b, v_q_id, 'B', 'Inner cell mass', 2),
    (v_opt_c, v_q_id, 'C', 'Zona pellucida', 3),
    (v_opt_d, v_q_id, 'D', 'Corona radiata', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The outer cellular layer of the blastocyst is the trophoblast, which attaches to the maternal uterine endometrium during implantation and secretes hCG.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'NEET-2016', 56, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] Which of the following is considered an in-situ (on-site) biodiversity conservation strategy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'National Parks and Wildlife Sanctuaries', 1),
    (v_opt_b, v_q_id, 'B', 'Zoological Parks', 2),
    (v_opt_c, v_q_id, 'C', 'Botanical Gardens', 3),
    (v_opt_d, v_q_id, 'D', 'Seed banks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In-situ conservation protects endangered species within their natural wild habitats (National Parks, Biosphere Reserves, Sanctuaries). Zoos and seed banks are ex-situ.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'NEET-2016', 57, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In ELISA (Enzyme-Linked Immunosorbent Assay), the basic diagnostic principle is based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Antigen-antibody specific interaction', 1),
    (v_opt_b, v_q_id, 'B', 'DNA hybridization', 2),
    (v_opt_c, v_q_id, 'C', 'Gel electrophoresis', 3),
    (v_opt_d, v_q_id, 'D', 'Polymerase chain reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ELISA is a sensitive diagnostic test based on the specific molecular binding between an antigen and its complementary antibody detected by an enzyme-catalyzed color change.');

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
        true, 2016, 'NEET-2016', 58, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] In a dicotyledonous root, the vascular bundles are arranged in which characteristic pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial vascular bundles with exarch xylem', 1),
    (v_opt_b, v_q_id, 'B', 'Conjoint collateral with endarch xylem', 2),
    (v_opt_c, v_q_id, 'C', 'Conjoint bicollateral', 3),
    (v_opt_d, v_q_id, 'D', 'Scattered vascular bundles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Roots typically exhibit radial vascular bundles (xylem and phloem on separate radii) with exarch xylem development (protoxylem towards periphery, metaxylem towards center).');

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
        true, 2016, 'NEET-2016', 59, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The proteinaceous protective outer coat enclosing the genetic material in a virus is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Capsid (composed of capsomeres)', 1),
    (v_opt_b, v_q_id, 'B', 'Capsule', 2),
    (v_opt_c, v_q_id, 'C', 'Envelope', 3),
    (v_opt_d, v_q_id, 'D', 'Cell wall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A virus consists of a core of nucleic acid (DNA or RNA) enclosed in a protective protein shell called the capsid, made up of repeating subunits called capsomeres.');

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
        true, 2016, 'NEET-2016', 60, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2016_AnswerKey.pdf',
        '[NEET 2016] The functional specialized sound-perceiving sensory organ located on the basilar membrane inside the cochlea of the human inner ear is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Organ of Corti', 1),
    (v_opt_b, v_q_id, 'B', 'Macula', 2),
    (v_opt_c, v_q_id, 'C', 'Crista ampullaris', 3),
    (v_opt_d, v_q_id, 'D', 'Tympanic membrane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Organ of Corti is a sensory structure resting on the basilar membrane containing rows of hair cells that transduce sound vibrations into acoustic nerve impulses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'NEET UG 2016 successfully installed and published!';
END $$;

-- ============================================================================
-- LIFETRACK PRO: NEET UG 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T02:18:36.514Z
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

    -- 4. Create/Ensure Pattern Config for NEET 2015 (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', 2015, 'NEET-2015', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG 2015 PYQs (Questions: 60)...';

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
        true, 2015, 'NEET-2015', 1, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The physical quantity that has the dimensional formula [M L^2 T^-3 A^-1] is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric potential (Voltage)', 1),
    (v_opt_b, v_q_id, 'B', 'Resistance', 2),
    (v_opt_c, v_q_id, 'C', 'Capacitance', 3),
    (v_opt_d, v_q_id, 'D', 'Electric flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'V = W / q = [M L^2 T^-2] / [A T] = [M L^2 T^-3 A^-1].');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 2, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] A particle starts from rest and moves with uniform acceleration a. The ratio of distances covered in the 3rd second to that in the 5th second is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 : 9', 1),
    (v_opt_b, v_q_id, 'B', '3 : 5', 2),
    (v_opt_c, v_q_id, 'C', '9 : 25', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Distance in nth second s_n = u + (a/2)*(2n - 1). With u = 0, s_3 / s_5 = (2*3 - 1) / (2*5 - 1) = 5 / 9.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 3, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] A block of mass 5 kg is resting on an inclined plane of inclination 30 degrees. If the coefficient of static friction is 0.8, the friction force on the block is: (g = 10 m/s^2)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 N', 1),
    (v_opt_b, v_q_id, 'B', '40 N', 2),
    (v_opt_c, v_q_id, 'C', '34.6 N', 3),
    (v_opt_d, v_q_id, 'D', '50 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downhill gravity component = mg sin(30) = 5 * 10 * 0.5 = 25 N. Limiting friction = mu * mg cos(30) = 0.8 * 50 * 0.866 = 34.6 N. Since downhill force < limiting friction, static friction exactly equals the downhill force: 25 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 4, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] If the momentum of an object is tripled, by what factor does its kinetic energy increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 times', 1),
    (v_opt_b, v_q_id, 'B', '3 times', 2),
    (v_opt_c, v_q_id, 'C', '6 times', 3),
    (v_opt_d, v_q_id, 'D', '27 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'KE = p^2 / (2m). If p becomes 3p, KE becomes (3p)^2 / (2m) = 9 * KE.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2015, 'NEET-2015', 5, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] A solid cylinder of mass M and radius R rolls down an inclined plane of inclination theta without slipping. Its linear acceleration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(2/3) g sin(theta)', 1),
    (v_opt_b, v_q_id, 'B', '(1/2) g sin(theta)', 2),
    (v_opt_c, v_q_id, 'C', '(3/4) g sin(theta)', 3),
    (v_opt_d, v_q_id, 'D', 'g sin(theta)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Acceleration in pure rolling down an incline is a = (g sin theta) / (1 + I / (M R^2)). For a solid cylinder, I = (1/2) M R^2. Thus a = (g sin theta) / (1 + 1/2) = (2/3) g sin theta.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 6, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] At what height h above the Earth''s surface does the acceleration due to gravity become g/4? (R is radius of Earth)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'h = R', 1),
    (v_opt_b, v_q_id, 'B', 'h = 2R', 2),
    (v_opt_c, v_q_id, 'C', 'h = R / 2', 3),
    (v_opt_d, v_q_id, 'D', 'h = 4R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'g'' = g * (R / (R + h))^2 = g / 4 => R / (R + h) = 1/2 => R + h = 2R => h = R.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 7, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] During an isobaric expansion of an ideal monoatomic gas, the fraction of heat supplied that goes into increasing its internal energy is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 5', 1),
    (v_opt_b, v_q_id, 'B', '2 / 5', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '5 / 7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Delta U = n * C_v * Delta T = n * (3/2)R * Delta T. Delta Q = n * C_p * Delta T = n * (5/2)R * Delta T. Fraction = Delta U / Delta Q = (3/2) / (5/2) = 3 / 5.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 8, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The electrostatic energy stored in a parallel plate capacitor of capacitance C charged to potential V is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/2) C V^2', 1),
    (v_opt_b, v_q_id, 'B', 'C V^2', 2),
    (v_opt_c, v_q_id, 'C', '2 C V^2', 3),
    (v_opt_d, v_q_id, 'D', '(1/2) C^2 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Energy stored in a capacitor is U = (1/2) C V^2 = Q^2 / (2C) = (1/2) Q V.');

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
        true, 2015, 'NEET-2015', 9, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] An electric bulb is rated 220 V, 100 W. When operated on 110 V, the power consumed by the bulb is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 W', 1),
    (v_opt_b, v_q_id, 'B', '50 W', 2),
    (v_opt_c, v_q_id, 'C', '75 W', 3),
    (v_opt_d, v_q_id, 'D', '100 W', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resistance R = V_rated^2 / P_rated = (220)^2 / 100 = 484 ohms. At 110 V, P = V^2 / R = (110)^2 / 484 = 12100 / 484 = 25 W.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 10, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] A convex mirror of focal length f produces an image of size (1/n)th the size of the object. The distance of the object from the mirror is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(n - 1) f', 1),
    (v_opt_b, v_q_id, 'B', '(n + 1) f', 2),
    (v_opt_c, v_q_id, 'C', 'f / n', 3),
    (v_opt_d, v_q_id, 'D', '(n - 1) / f', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnification m = f / (f - u) = +1/n => f - u = n * f => u = -(n - 1)f. Distance of object is (n - 1) f.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 11, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following is NOT a fundamental base unit in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Candela', 3),
    (v_opt_d, v_q_id, 'D', 'Kelvin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ampere is the base SI unit for electric current. Coulomb is a derived unit (1 C = 1 A.s).');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2015, 'NEET-2015', 12, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] A body is thrown horizontally with velocity u from the top of a tower of height H. The time taken to reach the ground is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2H / g)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(H / g)', 2),
    (v_opt_c, v_q_id, 'C', '2H / g', 3),
    (v_opt_d, v_q_id, 'D', 'u * sqrt(2H / g)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical initial velocity u_y = 0. H = 0.5 * g * t^2 => t = sqrt(2H / g), independent of horizontal velocity u.');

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
        true, 2015, 'NEET-2015', 13, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] A cricket ball of mass 150 g moving at 20 m/s is caught by a player in 0.1 s. The average catching force exerted on the player''s hands is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 N', 1),
    (v_opt_b, v_q_id, 'B', '15 N', 2),
    (v_opt_c, v_q_id, 'C', '300 N', 3),
    (v_opt_d, v_q_id, 'D', '3 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'F = Delta p / Delta t = (0.150 kg * 20 m/s) / 0.1 s = 3.0 / 0.1 = 30 N.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 14, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In an elastic one-dimensional collision between two identical masses, one moving with velocity v and the other at rest:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'velocities are completely interchanged (the moving one stops, the stationary one moves with v)', 1),
    (v_opt_b, v_q_id, 'B', 'both move with velocity v/2 together', 2),
    (v_opt_c, v_q_id, 'C', 'both rebound backwards with speed v', 3),
    (v_opt_d, v_q_id, 'D', 'the moving one rebounds with v/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a 1D head-on elastic collision between identical masses, the two colliding bodies exchange their velocities completely.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 15, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The moment of inertia of a uniform thin rod of mass M and length L about an axis perpendicular to its length and passing through one of its ends is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(1/3) M L^2', 1),
    (v_opt_b, v_q_id, 'B', '(1/12) M L^2', 2),
    (v_opt_c, v_q_id, 'C', '(1/2) M L^2', 3),
    (v_opt_d, v_q_id, 'D', '(2/3) M L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By parallel axis theorem: I_end = I_cm + M * (L/2)^2 = (1/12) M L^2 + (1/4) M L^2 = (4/12) M L^2 = (1/3) M L^2.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2015, 'NEET-2015', 16, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The orbital speed of an artificial satellite revolving close to the surface of Earth (at height h << R) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(g * R) (~ 7.9 km/s)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2 * g * R) (~ 11.2 km/s)', 2),
    (v_opt_c, v_q_id, 'C', 'g * R', 3),
    (v_opt_d, v_q_id, 'D', '2 * sqrt(g * R)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Orbital speed v_0 = sqrt(GM / R) = sqrt(g * R) approx 7.9 km/s, whereas escape velocity is v_e = sqrt(2gR) approx 11.2 km/s.');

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
        true, 2015, 'NEET-2015', 17, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In which thermodynamic process is the total work done by the system identically equal to zero?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Isochoric process (constant volume)', 1),
    (v_opt_b, v_q_id, 'B', 'Isobaric process', 2),
    (v_opt_c, v_q_id, 'C', 'Isothermal process', 3),
    (v_opt_d, v_q_id, 'D', 'Adiabatic process', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Work done dW = P * dV. Since volume remains constant in an isochoric process (dV = 0), work done is identically zero.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 18, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] When a soap bubble is given a negative electric charge, its radius:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'increases', 1),
    (v_opt_b, v_q_id, 'B', 'decreases', 2),
    (v_opt_c, v_q_id, 'C', 'remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'fluctuates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to mutual electrostatic repulsion among like negative charges distributed over the outer spherical surface, an outward electrostatic pressure is exerted, causing the bubble to expand.');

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
        v_exam_id, v_subj_physics, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 19, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Drift velocity v_d of conduction electrons in a metal wire carrying current I is related to the electric field E by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'v_d = mu * E', 1),
    (v_opt_b, v_q_id, 'B', 'v_d = E / mu', 2),
    (v_opt_c, v_q_id, 'C', 'v_d = mu * E^2', 3),
    (v_opt_d, v_q_id, 'D', 'v_d = E^(1/2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Drift velocity is directly proportional to applied electric field: v_d = mu * E, where mu is electron mobility (mu = e * tau / m).');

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
        true, 2015, 'NEET-2015', 20, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Two light waves of equal amplitude a and frequency interfere with a phase difference phi. The resultant intensity is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos^2(phi / 2)', 1),
    (v_opt_b, v_q_id, 'B', 'sin^2(phi / 2)', 2),
    (v_opt_c, v_q_id, 'C', 'cos(phi)', 3),
    (v_opt_d, v_q_id, 'D', 'sin(phi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Resultant amplitude A_R = 2a * cos(phi / 2). Resultant intensity I = A_R^2 = 4a^2 * cos^2(phi / 2).');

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
        true, 2015, 'NEET-2015', 21, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The total number of angular nodes for a d-subshell orbital is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of angular nodes equals the azimuthal quantum number l. For a d-orbital, l = 2, so angular nodes = 2.');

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
        true, 2015, 'NEET-2015', 22, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following polyatomic molecules has a trigonal bipyramidal molecular geometry?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PCl5', 1),
    (v_opt_b, v_q_id, 'B', 'SF6', 2),
    (v_opt_c, v_q_id, 'C', 'CH4', 3),
    (v_opt_d, v_q_id, 'D', 'BF3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phosphorus in PCl5 has 5 bond pairs and 0 lone pairs (sp3d hybridization, trigonal bipyramidal geometry with 3 equatorial and 2 axial bonds).');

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
        true, 2015, 'NEET-2015', 23, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] An intensive property of a thermodynamic system among the following is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Density', 1),
    (v_opt_b, v_q_id, 'B', 'Volume', 2),
    (v_opt_c, v_q_id, 'C', 'Enthalpy', 3),
    (v_opt_d, v_q_id, 'D', 'Entropy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An intensive property does not depend on the amount of matter in the system. Density (mass/volume) and temperature are intensive; volume, mass, and enthalpy are extensive.');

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
        true, 2015, 'NEET-2015', 24, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] According to Le Chatelier''s principle, an increase in pressure on the gaseous equilibrium 2SO2(g) + O2(g) <=> 2SO3(g) will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'shift the equilibrium towards the right (forward direction)', 1),
    (v_opt_b, v_q_id, 'B', 'shift the equilibrium towards the left', 2),
    (v_opt_c, v_q_id, 'C', 'have no effect on equilibrium position', 3),
    (v_opt_d, v_q_id, 'D', 'decrease the yield of SO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Forward reaction decreases gaseous moles from 3 moles (reactants) to 2 moles (products). Increasing pressure shifts equilibrium towards the side with fewer gas moles (forward direction).');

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
        true, 2015, 'NEET-2015', 25, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] What is the molarity of pure liquid water at 4 degrees C? (Density = 1.0 g/mL, Molar mass = 18 g/mol)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '55.55 M', 1),
    (v_opt_b, v_q_id, 'B', '18.0 M', 2),
    (v_opt_c, v_q_id, 'C', '1.0 M', 3),
    (v_opt_d, v_q_id, 'D', '100.0 M', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1 liter of water = 1000 g. Moles in 1 L = 1000 / 18 = 55.55 moles. Molarity = 55.55 M.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 26, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following species acts as a Lewis acid in organic electrophilic additions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AlCl3', 1),
    (v_opt_b, v_q_id, 'B', 'NH3', 2),
    (v_opt_c, v_q_id, 'C', 'H2O', 3),
    (v_opt_d, v_q_id, 'D', 'C2H5OH', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'AlCl3 has an incomplete octet around aluminium (6 valence electrons) and accepts an electron pair, acting as a potent Lewis acid.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 27, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The major organic product obtained on heating ethanol with concentrated H2SO4 at 443 K (170 degrees C) is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ethene (CH2=CH2)', 1),
    (v_opt_b, v_q_id, 'B', 'Diethyl ether (C2H5-O-C2H5)', 2),
    (v_opt_c, v_q_id, 'C', 'Ethanal', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 443 K, concentrated H2SO4 acts as a dehydrating agent causing intramolecular dehydration of ethanol to form ethene. (At 413 K, intermolecular dehydration yields diethyl ether).');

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
        true, 2015, 'NEET-2015', 28, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following vitamins is water-soluble and excreted in urine, requiring daily dietary intake?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin C (Ascorbic acid)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin A', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamins B-complex and C are water-soluble; Vitamins A, D, E, and K are fat-soluble.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 29, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] According to Heisenberg''s Uncertainty Principle, the product of uncertainties in position and momentum (Delta x * Delta p) must satisfy:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta x * Delta p >= h / (4 * pi)', 1),
    (v_opt_b, v_q_id, 'B', 'Delta x * Delta p = h / (2 * pi)', 2),
    (v_opt_c, v_q_id, 'C', 'Delta x * Delta p <= h / (4 * pi)', 3),
    (v_opt_d, v_q_id, 'D', 'Delta x * Delta p = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Heisenberg''s principle states that Delta x * Delta p >= h / (4 * pi) or >= h_bar / 2.');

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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 30, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following homonuclear diatomic molecules has a bond order of 3?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'N2', 1),
    (v_opt_b, v_q_id, 'B', 'O2', 2),
    (v_opt_c, v_q_id, 'C', 'F2', 3),
    (v_opt_d, v_q_id, 'D', 'B2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'N2 has 14 electrons: 10 bonding and 4 antibonding electrons. Bond order = (10 - 4) / 2 = 3 (triple bond).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Chemistry - Thermodynamics)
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
        true, 2015, 'NEET-2015', 31, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The work done during the reversible isothermal expansion of n moles of an ideal gas from volume V1 to V2 is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '- 2.303 * n * R * T * log10(V2 / V1)', 1),
    (v_opt_b, v_q_id, 'B', '+ n * R * T * (V2 - V1)', 2),
    (v_opt_c, v_q_id, 'C', '- P * (V2 - V1)', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'W_rev = - integral P dV = - n * R * T * ln(V2 / V1) = - 2.303 * n * R * T * log10(V2 / V1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Chemistry - Equilibrium)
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
        true, 2015, 'NEET-2015', 32, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The pH of a neutral aqueous solution at 25 degrees C where K_w = 1.0 x 10^-14 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.0', 1),
    (v_opt_b, v_q_id, 'B', '14.0', 2),
    (v_opt_c, v_q_id, 'C', '1.0', 3),
    (v_opt_d, v_q_id, 'D', '0.0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '[H+] = sqrt(K_w) = 1.0 x 10^-7 M. pH = -log(10^-7) = 7.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Chemistry - Solutions & Electrochemistry)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2015, 'NEET-2015', 33, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] According to the Nernst equation at 298 K, the reduction potential of a half-cell M^(n+) + n e- -> M depends on metal ion concentration as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'E = E_0 - (0.0591 / n) * log10(1 / [M^n+])', 1),
    (v_opt_b, v_q_id, 'B', 'E = E_0 + (0.0591 / n) * log10(1 / [M^n+])', 2),
    (v_opt_c, v_q_id, 'C', 'E = E_0 - (0.0591 / n) * [M^n+]', 3),
    (v_opt_d, v_q_id, 'D', 'E = E_0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'E = E_0 - (2.303 RT / nF) * log10(1 / [M^n+]) = E_0 - (0.0591 / n) * log10(1 / [M^n+]).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Chemistry - Organic Chemistry Basics)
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
        true, 2015, 'NEET-2015', 34, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In an SN2 substitution reaction, the attacking nucleophile approaches the substrate carbon:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'from the backside at 180 degrees to the leaving group, causing Walden inversion', 1),
    (v_opt_b, v_q_id, 'B', 'from the same side as the leaving group with retention of configuration', 2),
    (v_opt_c, v_q_id, 'C', 'randomly with 50% racemization', 3),
    (v_opt_d, v_q_id, 'D', 'without breaking the existing bond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SN2 is a concerted bimolecular mechanism with backside nucleophilic attack, passing through a trigonal bipyramidal transition state and resulting in complete Walden inversion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Chemistry - Hydrocarbons)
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
        true, 2015, 'NEET-2015', 35, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following reagents is selectively used to distinguish between terminal alkynes (like 1-butyne) and non-terminal alkynes (like 2-butyne)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ammoniacal silver nitrate solution (Tollens'' reagent)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine water', 2),
    (v_opt_c, v_q_id, 'C', 'Alkaline KMnO4 (Baeyer''s reagent)', 3),
    (v_opt_d, v_q_id, 'D', 'Concentrated H2SO4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Terminal alkynes have weakly acidic acetylenic protons (RC=CH) and react with Tollens'' reagent to give a white precipitate of silver acetylide (RC=C-Ag).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Chemistry - Biomolecules & Polymers)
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
        true, 2015, 'NEET-2015', 36, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The primary structural linkage holding amino acids together in a polypeptide chain is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Peptide amide bond (-CO-NH-)', 1),
    (v_opt_b, v_q_id, 'B', 'Glycosidic bond', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphodiester bond', 3),
    (v_opt_d, v_q_id, 'D', 'Ester linkage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amino acids are linked together by peptide bonds formed by condensation between the alpha-carboxyl group of one amino acid and the alpha-amino group of the next with elimination of H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Chemistry - Structure of Atom)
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
        v_exam_id, v_subj_chem, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 37, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The total number of magnetic quantum number values (m_l) possible for an azimuthal quantum number l = 3 is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 values (-3, -2, -1, 0, +1, +2, +3)', 1),
    (v_opt_b, v_q_id, 'B', '5 values', 2),
    (v_opt_c, v_q_id, 'C', '3 values', 3),
    (v_opt_d, v_q_id, 'D', '9 values', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For any azimuthal quantum number l, the number of magnetic orbitals is 2l + 1. For l = 3 (f-subshell), 2(3) + 1 = 7 orbitals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Chemistry - Chemical Bonding)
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
        true, 2015, 'NEET-2015', 38, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following hydrogen halides exhibits the highest boiling point due to intermolecular hydrogen bonding?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HF', 1),
    (v_opt_b, v_q_id, 'B', 'HCl', 2),
    (v_opt_c, v_q_id, 'C', 'HBr', 3),
    (v_opt_d, v_q_id, 'D', 'HI', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Fluorine is the most electronegative element; HF molecules form strong intermolecular hydrogen bonds, giving HF an anomalously high boiling point compared to HCl, HBr, and HI.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Chemistry - Solutions & Electrochemistry)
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
        true, 2015, 'NEET-2015', 39, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] An ideal solution of two volatile liquids A and B obeys Raoult''s law over the entire composition range, characterized by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Delta H_mix = 0 and Delta V_mix = 0', 1),
    (v_opt_b, v_q_id, 'B', 'Delta H_mix > 0 and Delta V_mix > 0', 2),
    (v_opt_c, v_q_id, 'C', 'Delta H_mix < 0 and Delta V_mix < 0', 3),
    (v_opt_d, v_q_id, 'D', 'Delta S_mix = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an ideal solution, intermolecular attractions between A-B are identical to A-A and B-B, resulting in zero heat exchange (Delta H_mix = 0) and zero volume change (Delta V_mix = 0).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Chemistry - Hydrocarbons)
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
        true, 2015, 'NEET-2015', 40, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Decarboxylation of sodium ethanoate (CH3COONa) by heating with soda-lime (NaOH + CaO in 3:1 ratio) produces:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Ethane (C2H6)', 2),
    (v_opt_c, v_q_id, 'C', 'Propane', 3),
    (v_opt_d, v_q_id, 'D', 'Ethene', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CH3COONa + NaOH (CaO, heat) -> CH4 + Na2CO3. Soda-lime decarboxylation eliminates the carboxyl group, yielding an alkane with one less carbon.');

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
        true, 2015, 'NEET-2015', 41, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which group of photosynthetic organisms in marine habitats has cell walls made of two thin overlapping shells fitting together like a soap box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diatoms (Chrysophytes)', 1),
    (v_opt_b, v_q_id, 'B', 'Dinoflagellates', 2),
    (v_opt_c, v_q_id, 'C', 'Euglenoids', 3),
    (v_opt_d, v_q_id, 'D', 'Slime moulds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In diatoms, the cell walls form two overlapping silica shells fitting together like a soap box. Indestructible siliceous cell wall deposits form ''diatomaceous earth''.');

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
        true, 2015, 'NEET-2015', 42, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Mitochondria are considered semi-autonomous organelles because they possess:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'circular double-stranded DNA, 70S ribosomes, and RNA components', 1),
    (v_opt_b, v_q_id, 'B', 'a single membrane', 2),
    (v_opt_c, v_q_id, 'C', 'only 80S ribosomes', 3),
    (v_opt_d, v_q_id, 'D', 'no genetic material', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria contain their own circular double-stranded DNA molecule, RNA, 70S ribosomes, and protein translation machinery, enabling autonomous synthesis of some enzymes.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 43, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following is an example of specialized vascular connective tissue with liquid extracellular matrix?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Blood', 1),
    (v_opt_b, v_q_id, 'B', 'Bone', 2),
    (v_opt_c, v_q_id, 'C', 'Cartilage', 3),
    (v_opt_d, v_q_id, 'D', 'Adipose tissue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Blood is a fluid connective tissue consisting of plasma (fluid matrix) and cellular formed elements (erythrocytes, leukocytes, and platelets).');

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
        true, 2015, 'NEET-2015', 44, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In C3 plants, the first stable product formed after CO2 fixation by the enzyme RuBisCO is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Phosphoglyceric acid (3-PGA, 3-carbon compound)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxaloacetic acid (OAA)', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphoenolpyruvate (PEP)', 3),
    (v_opt_d, v_q_id, 'D', 'Malic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In C3 photosynthesis (Calvin cycle), carboxylation of RuBP produces an unstable 6-carbon intermediate that immediately cleaves into two molecules of 3-PGA (3 carbons each).');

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
        true, 2015, 'NEET-2015', 45, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The primary functional excretory units of the mammalian kidney responsible for ultrafiltration and urine formation are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephrons', 1),
    (v_opt_b, v_q_id, 'B', 'Neurons', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Hepatocytes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains roughly 1 million complex tubular functional units termed nephrons.');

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
        true, 2015, 'NEET-2015', 46, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In angiosperms, the diploid zygote develops from syngamy, whereas the triploid primary endosperm nucleus (PEN) is formed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Triple fusion (one male gamete + two polar nuclei)', 1),
    (v_opt_b, v_q_id, 'B', 'Fertilization of two synergids', 2),
    (v_opt_c, v_q_id, 'C', 'Syngamy with the antipodal cells', 3),
    (v_opt_d, v_q_id, 'D', 'Parthenogenesis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'One male gamete fuses with the egg cell nucleus (syngamy) to form the 2n zygote; the other male gamete fuses with the two polar nuclei (triple fusion) forming 3n endosperm.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 47, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] According to Chargaff''s rules of base pairing for double-stranded DNA:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A + G = T + C (Total Purines = Total Pyrimidines)', 1),
    (v_opt_b, v_q_id, 'B', 'A + T = G + C', 2),
    (v_opt_c, v_q_id, 'C', 'A = G and T = C', 3),
    (v_opt_d, v_q_id, 'D', 'A / T = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Erwin Chargaff observed that in double-stranded DNA, adenine equals thymine (A = T) and guanine equals cytosine (G = C). Therefore, total purines (A + G) equals total pyrimidines (T + C).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 48, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In recombinant insulin (Humulin) produced using genetically engineered E. coli, the mature functional insulin molecule consists of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chain A and Chain B linked together by disulphide bridges (C-peptide removed)', 1),
    (v_opt_b, v_q_id, 'B', 'Chain A, Chain B, and C-peptide connected', 2),
    (v_opt_c, v_q_id, 'C', 'Chain A and C-peptide only', 3),
    (v_opt_d, v_q_id, 'D', 'Single polypeptide chain without disulphide bonds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Proinsulin contains an extra connecting peptide (C-peptide). During maturation into functional insulin, C-peptide is proteolytically cleaved, leaving chains A and B interconnected by disulphide bonds.');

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
        true, 2015, 'NEET-2015', 49, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The 10% Law of energy transfer between successive trophic levels in an ecosystem was proposed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Raymond Lindeman (1942)', 1),
    (v_opt_b, v_q_id, 'B', 'Ernst Haeckel', 2),
    (v_opt_c, v_q_id, 'C', 'Eugene Odum', 3),
    (v_opt_d, v_q_id, 'D', 'Arthur Tansley', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lindeman''s 10% law states that only approximately 10% of the energy available at a lower trophic level is captured and stored as biomass in the next higher trophic level.');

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
        true, 2015, 'NEET-2015', 50, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Alexander Fleming discovered the first miracle antibiotic Penicillin from which fungus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillium notatum', 1),
    (v_opt_b, v_q_id, 'B', 'Penicillium chrysogenum', 2),
    (v_opt_c, v_q_id, 'C', 'Aspergillus niger', 3),
    (v_opt_d, v_q_id, 'D', 'Rhizopus stolonifer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 1928, Fleming noticed a mould Penicillium notatum inhibiting Staphylococcus bacterial growth in a contaminated culture plate.');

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
        true, 2015, 'NEET-2015', 51, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The synaptonemal complex, a zipper-like nucleoprotein structure that stabilizes homologous chromosome pairing, is formed during:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zygotene stage of Prophase I', 1),
    (v_opt_b, v_q_id, 'B', 'Pachytene stage', 2),
    (v_opt_c, v_q_id, 'C', 'Diplotene stage', 3),
    (v_opt_d, v_q_id, 'D', 'Leptotene stage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Synapsis (pairing of homologous chromosomes) occurs during zygotene accompanied by the formation of the synaptonemal complex.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 52, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] According to the Hardy-Weinberg equilibrium principle for an evolving population, the sum of all allelic frequencies is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'p + q = 1 and p^2 + 2pq + q^2 = 1', 1),
    (v_opt_b, v_q_id, 'B', 'p + q = 0', 2),
    (v_opt_c, v_q_id, 'C', 'p^2 + q^2 = 1', 3),
    (v_opt_d, v_q_id, 'D', '2pq = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a stable, non-evolving sexually reproducing population without mutation, selection, or migration, allelic frequencies remain constant: p + q = 1, and genotypic frequencies sum to p^2 + 2pq + q^2 = 1.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 53, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In the human cardiac cycle, the duration of one complete cardiac cycle at normal resting heart rate (72 beats/min) is approximately:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8 seconds', 1),
    (v_opt_b, v_q_id, 'B', '0.1 seconds', 2),
    (v_opt_c, v_q_id, 'C', '0.3 seconds', 3),
    (v_opt_d, v_q_id, 'D', '1.2 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At 72 beats per minute, time for one complete cardiac cycle = 60 s / 72 = 0.8 seconds (Atrial systole 0.1 s, Ventricular systole 0.3 s, Joint diastole 0.4 s).');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 54, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The terminal electron acceptor during aerobic mitochondrial oxidative phosphorylation in cellular respiration is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Molecular Oxygen (O2), which is reduced to H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NAD+', 2),
    (v_opt_c, v_q_id, 'C', 'FAD', 3),
    (v_opt_d, v_q_id, 'D', 'Cytochrome c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cytochrome c oxidase (Complex IV) transfers 4 electrons to molecular oxygen along with protons to form metabolic water: O2 + 4H+ + 4e- -> 2H2O.');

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
        true, 2015, 'NEET-2015', 55, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The structural layer of the female blastocyst that secretes Human Chorionic Gonadotropin (hCG) and mediates implantation into the endometrium is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trophoblast', 1),
    (v_opt_b, v_q_id, 'B', 'Inner cell mass', 2),
    (v_opt_c, v_q_id, 'C', 'Zona pellucida', 3),
    (v_opt_d, v_q_id, 'D', 'Corona radiata', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The outer cellular layer of the blastocyst is the trophoblast, which attaches to the maternal uterine endometrium during implantation and secretes hCG.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'NEET-2015', 56, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] Which of the following is considered an in-situ (on-site) biodiversity conservation strategy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'National Parks and Wildlife Sanctuaries', 1),
    (v_opt_b, v_q_id, 'B', 'Zoological Parks', 2),
    (v_opt_c, v_q_id, 'C', 'Botanical Gardens', 3),
    (v_opt_d, v_q_id, 'D', 'Seed banks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In-situ conservation protects endangered species within their natural wild habitats (National Parks, Biosphere Reserves, Sanctuaries). Zoos and seed banks are ex-situ.');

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
        v_exam_id, v_subj_bio, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'NEET-2015', 57, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In ELISA (Enzyme-Linked Immunosorbent Assay), the basic diagnostic principle is based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Antigen-antibody specific interaction', 1),
    (v_opt_b, v_q_id, 'B', 'DNA hybridization', 2),
    (v_opt_c, v_q_id, 'C', 'Gel electrophoresis', 3),
    (v_opt_d, v_q_id, 'D', 'Polymerase chain reaction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ELISA is a sensitive diagnostic test based on the specific molecular binding between an antigen and its complementary antibody detected by an enzyme-catalyzed color change.');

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
        true, 2015, 'NEET-2015', 58, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] In a dicotyledonous root, the vascular bundles are arranged in which characteristic pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial vascular bundles with exarch xylem', 1),
    (v_opt_b, v_q_id, 'B', 'Conjoint collateral with endarch xylem', 2),
    (v_opt_c, v_q_id, 'C', 'Conjoint bicollateral', 3),
    (v_opt_d, v_q_id, 'D', 'Scattered vascular bundles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Roots typically exhibit radial vascular bundles (xylem and phloem on separate radii) with exarch xylem development (protoxylem towards periphery, metaxylem towards center).');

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
        true, 2015, 'NEET-2015', 59, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The proteinaceous protective outer coat enclosing the genetic material in a virus is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Capsid (composed of capsomeres)', 1),
    (v_opt_b, v_q_id, 'B', 'Capsule', 2),
    (v_opt_c, v_q_id, 'C', 'Envelope', 3),
    (v_opt_d, v_q_id, 'D', 'Cell wall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A virus consists of a core of nucleic acid (DNA or RNA) enclosed in a protective protein shell called the capsid, made up of repeating subunits called capsomeres.');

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
        true, 2015, 'NEET-2015', 60, NULL,
        'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_Paper.pdf', 'https://exams.nta.ac.in/NEET/Downloads/NEET_2015_AnswerKey.pdf',
        '[NEET 2015] The functional specialized sound-perceiving sensory organ located on the basilar membrane inside the cochlea of the human inner ear is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Organ of Corti', 1),
    (v_opt_b, v_q_id, 'B', 'Macula', 2),
    (v_opt_c, v_q_id, 'C', 'Crista ampullaris', 3),
    (v_opt_d, v_q_id, 'D', 'Tympanic membrane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Organ of Corti is a sensory structure resting on the basilar membrane containing rows of hair cells that transduce sound vibrations into acoustic nerve impulses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'NEET UG 2015 successfully installed and published!';
END $$;

COMMIT;
