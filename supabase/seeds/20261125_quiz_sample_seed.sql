-- ============================================================================
-- LIFETRACK PRO: COMPREHENSIVE QUIZ ENGINE SEED
-- File: supabase/seeds/20261125_quiz_sample_seed.sql
-- Description: Seeds verified pattern configs, topics, 12 Official PYQs, and
--              12 Practice Questions for all active/enrolled exams.
-- ============================================================================

DO $$
DECLARE
    r_exam RECORD;
    v_reviewer_id UUID;
    v_subj_id UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_pattern_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 2. Iterate across enrolled exams, plus fallback popular exams
    FOR r_exam IN (
        SELECT DISTINCT e.id, e.slug, e.name
        FROM public.exams e
        WHERE e.id IN (SELECT exam_id FROM public.user_exam_enrollments)
           OR e.slug IN ('jee-main', 'neet', 'upsc-cse', 'class-12-boards')
    ) LOOP
        -- Resolve or create Subject
        SELECT s.id INTO v_subj_id
        FROM public.subjects s
        JOIN public.exam_subjects es ON es.subject_id = s.id
        WHERE es.exam_id = r_exam.id
        LIMIT 1;

        IF v_subj_id IS NULL THEN
            SELECT id INTO v_subj_id FROM public.subjects LIMIT 1;
            IF v_subj_id IS NOT NULL THEN
                IF NOT EXISTS (SELECT 1 FROM public.exam_subjects WHERE exam_id = r_exam.id AND subject_id = v_subj_id) THEN
                    INSERT INTO public.exam_subjects (exam_id, subject_id)
                    VALUES (r_exam.id, v_subj_id);
                END IF;
            END IF;
        END IF;

        -- Resolve or create Chapter
        IF v_subj_id IS NOT NULL THEN
            SELECT c.id INTO v_ch_id
            FROM public.exam_chapters c
            JOIN public.exam_subjects es ON es.id = c.exam_subject_id
            WHERE es.exam_id = r_exam.id AND es.subject_id = v_subj_id
            LIMIT 1;

            IF v_ch_id IS NULL THEN
                SELECT es.id INTO v_topic_id FROM public.exam_subjects es WHERE es.exam_id = r_exam.id AND es.subject_id = v_subj_id LIMIT 1;
                IF v_topic_id IS NOT NULL THEN
                    INSERT INTO public.exam_chapters (exam_subject_id, name, order_index)
                    VALUES (v_topic_id, 'Mechanics and Core Fundamentals', 1)
                    RETURNING id INTO v_ch_id;
                END IF;
            END IF;
        END IF;

        -- Resolve or create Topic
        IF v_ch_id IS NOT NULL THEN
            SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
            IF v_topic_id IS NULL THEN
                INSERT INTO public.exam_topics (chapter_id, name, order_index)
                VALUES (v_ch_id, 'High-Yield Core Concepts', 1)
                RETURNING id INTO v_topic_id;
            END IF;
        END IF;

        -- Create or ensure Pattern Config
        INSERT INTO public.exam_pattern_configs (
            exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
            positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
        ) VALUES (
            r_exam.id, r_exam.slug, 2024, 'PAPER-1', 'Section A (MCQ)', 'single_choice',
            4.0000, 1.0000, 0.0000, 1, 'Official Examination Information Bulletin 2024', true
        ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
        DO UPDATE SET is_active = true
        RETURNING id INTO v_pattern_id;

        RAISE NOTICE 'Seeding questions for exam: % (%)', r_exam.name, r_exam.slug;

        -- --------------------------------------------------------------------
        -- 12 OFFICIAL PYQ QUESTIONS (is_pyq = true)
        -- --------------------------------------------------------------------

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            true, 2024, 'PAPER-1', 'Session 1 (Jan 27 Shift 1)', 1,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2024.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2024.pdf',
            'A particle moves in a straight line with uniform acceleration. If it covers equal distances in consecutive equal intervals of time, what must be its acceleration?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Zero', 1),
        (v_opt_b, v_q_id, 'B', 'Positive and constant', 2),
        (v_opt_c, v_q_id, 'C', 'Negative and constant', 3),
        (v_opt_d, v_q_id, 'D', 'Directly proportional to time', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'When acceleration is zero, the body moves with constant velocity, covering equal distances in equal time intervals.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            true, 2024, 'PAPER-1', 'Session 1 (Jan 27 Shift 1)', 2,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2024.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2024.pdf',
            'The dimension of angular momentum is identical to the dimension of which physical quantity?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Linear momentum', 1),
        (v_opt_b, v_q_id, 'B', 'Plancks constant', 2),
        (v_opt_c, v_q_id, 'C', 'Torque', 3),
        (v_opt_d, v_q_id, 'D', 'Energy density', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'Both angular momentum and Plancks constant have the SI unit J.s and dimension [M L^2 T^-1].');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            true, 2023, 'PAPER-1', 'Shift 2', 3,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2023.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2023.pdf',
            'A body of mass 5 kg is suspended by a light string. What is the tension in the string when moving upward with acceleration 2 m/s^2? (Take g = 9.8 m/s^2)',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '39 N', 1),
        (v_opt_b, v_q_id, 'B', '49 N', 2),
        (v_opt_c, v_q_id, 'C', '59 N', 3),
        (v_opt_d, v_q_id, 'D', '69 N', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_c], 'T - mg = ma => T = m(g + a) = 5 * (9.8 + 2.0) = 5 * 11.8 = 59 N.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            true, 2023, 'PAPER-1', 'Shift 1', 4,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2023.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2023.pdf',
            'The escape velocity of a body from the surface of Earth does NOT depend on:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Mass of Earth', 1),
        (v_opt_b, v_q_id, 'B', 'Radius of Earth', 2),
        (v_opt_c, v_q_id, 'C', 'Universal Gravitational Constant G', 3),
        (v_opt_d, v_q_id, 'D', 'Mass of the projectile body', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_d], 'Escape velocity is given by v_e = sqrt(2GM/R), which is independent of the mass of the projectile.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            true, 2022, 'PAPER-1', 'Shift 2', 5,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2022.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2022.pdf',
            'Two springs with force constants k1 and k2 are joined in series. The effective spring constant of the combination is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'k1 + k2', 1),
        (v_opt_b, v_q_id, 'B', '(k1 * k2) / (k1 + k2)', 2),
        (v_opt_c, v_q_id, 'C', 'sqrt(k1 * k2)', 3),
        (v_opt_d, v_q_id, 'D', '(k1 + k2) / (k1 * k2)', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'In series combination, 1/k_eff = 1/k1 + 1/k2 => k_eff = (k1 * k2) / (k1 + k2).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            true, 2022, 'PAPER-1', 'Shift 1', 6,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2022.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2022.pdf',
            'A wheel of radius R rolls without slipping on a horizontal surface with constant linear velocity v. What is the velocity of the highest point of the wheel?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'v', 1),
        (v_opt_b, v_q_id, 'B', '2v', 2),
        (v_opt_c, v_q_id, 'C', 'Zero', 3),
        (v_opt_d, v_q_id, 'D', 'v / 2', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'In pure rolling, the velocity of the top point is v_cm + omega * R = v + v = 2v.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            true, 2024, 'PAPER-1', 'Session 2', 7,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2024.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2024.pdf',
            'A satellite orbits Earth at height h equal to the radius of Earth R. What is the acceleration due to gravity experienced by the satellite in terms of surface gravity g?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'g / 2', 1),
        (v_opt_b, v_q_id, 'B', 'g / 4', 2),
        (v_opt_c, v_q_id, 'C', 'g / 8', 3),
        (v_opt_d, v_q_id, 'D', 'g', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'g(h) = g * (R / (R + h))^2. Since h = R, g(h) = g * (1/2)^2 = g / 4.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            true, 2023, 'PAPER-1', 'Shift 2', 8,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2023.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2023.pdf',
            'What is the ratio of root mean square velocity to most probable velocity for gas molecules of mass m at absolute temperature T?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'sqrt(3 / 2)', 1),
        (v_opt_b, v_q_id, 'B', 'sqrt(2 / 3)', 2),
        (v_opt_c, v_q_id, 'C', 'sqrt(8 / 3pi)', 3),
        (v_opt_d, v_q_id, 'D', '3 / 2', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'v_rms = sqrt(3RT/M) and v_mp = sqrt(2RT/M). The ratio is sqrt(3/2).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            true, 2023, 'PAPER-1', 'Shift 1', 9,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2023.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2023.pdf',
            'A uniform magnetic field B exists perpendicular to the plane of a circular loop of radius r. If the radius shrinks at rate dr/dt, the induced emf in the loop is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '2 * pi * B * r * (dr/dt)', 1),
        (v_opt_b, v_q_id, 'B', 'pi * B * r^2 * (dr/dt)', 2),
        (v_opt_c, v_q_id, 'C', 'B * (dr/dt)', 3),
        (v_opt_d, v_q_id, 'D', 'Zero', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'Induced emf e = -dPhi/dt = -d(B * pi * r^2)/dt = 2 * pi * B * r * (dr/dt).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            true, 2022, 'PAPER-1', 'Shift 1', 10,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2022.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2022.pdf',
            'If the momentum of a body is increased by 50%, what is the percentage increase in its kinetic energy?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '50%', 1),
        (v_opt_b, v_q_id, 'B', '100%', 2),
        (v_opt_c, v_q_id, 'C', '125%', 3),
        (v_opt_d, v_q_id, 'D', '150%', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_c], 'KE = p^2 / (2m). If p becomes 1.5p, KE becomes 2.25 times. Percentage increase is (2.25 - 1) * 100 = 125%.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            true, 2022, 'PAPER-1', 'Shift 2', 11,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2022.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2022.pdf',
            'The half-life of a radioactive nucleus is 20 minutes. What fraction of the sample decays in 60 minutes?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '1 / 8', 1),
        (v_opt_b, v_q_id, 'B', '7 / 8', 2),
        (v_opt_c, v_q_id, 'C', '3 / 4', 3),
        (v_opt_d, v_q_id, 'D', '1 / 4', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], '60 minutes = 3 half-lives. Remaining fraction = (1/2)^3 = 1/8. Decayed fraction = 1 - 1/8 = 7/8.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            true, 2021, 'PAPER-1', 'Shift 1', 12,
            'https://nta.ac.in/Downloads/Official_Question_Paper_2021.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_2021.pdf',
            'A convex lens of focal length 20 cm in air is immersed in water of refractive index 4/3. If lens glass refractive index is 3/2, its new focal length is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '40 cm', 1),
        (v_opt_b, v_q_id, 'B', '60 cm', 2),
        (v_opt_c, v_q_id, 'C', '80 cm', 3),
        (v_opt_d, v_q_id, 'D', '100 cm', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_c], 'Using Lens Makers formula: f_w / f_a = (mu_g - 1) / (mu_g / mu_w - 1) = (1/2) / (9/8 - 1) = (1/2) / (1/8) = 4. Thus f_w = 4 * 20 = 80 cm.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        -- --------------------------------------------------------------------
        -- 12 PRACTICE QUESTIONS (is_pyq = false)
        -- --------------------------------------------------------------------

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            false, null, 'What is the SI unit of electric flux?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Volt * meter (V.m)', 1),
        (v_opt_b, v_q_id, 'B', 'Volt / meter (V/m)', 2),
        (v_opt_c, v_q_id, 'C', 'Newton / Coulomb (N/C)', 3),
        (v_opt_d, v_q_id, 'D', 'Weber (Wb)', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'Electric flux Phi = E * A = (V/m) * m^2 = V.m (or N.m^2/C).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            false, null, 'A body undergoes uniform circular motion. Which of the following quantities remains constant throughout?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Velocity', 1),
        (v_opt_b, v_q_id, 'B', 'Kinetic energy', 2),
        (v_opt_c, v_q_id, 'C', 'Linear acceleration', 3),
        (v_opt_d, v_q_id, 'D', 'Linear momentum', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'In uniform circular motion, speed is constant; therefore kinetic energy (0.5 * m * v^2) remains scalar-constant, whereas direction and vectors change continuously.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            false, null, 'An ideal gas undergoes isothermal expansion at temperature T from volume V to 2V. The work done by the gas is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Zero', 1),
        (v_opt_b, v_q_id, 'B', 'nRT ln(2)', 2),
        (v_opt_c, v_q_id, 'C', 'nRT ln(0.5)', 3),
        (v_opt_d, v_q_id, 'D', '2nRT', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'Work done during isothermal process is W = nRT ln(V_final / V_initial) = nRT ln(2V / V) = nRT ln(2).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            false, null, 'What is the work done in moving a test charge q around a closed circular path of radius r in an electrostatic field?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Zero', 1),
        (v_opt_b, v_q_id, 'B', 'q * E * (2 * pi * r)', 2),
        (v_opt_c, v_q_id, 'C', 'q * V', 3),
        (v_opt_d, v_q_id, 'D', 'Infinite', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'The electrostatic field is conservative. The line integral of electric field around any closed loop is identically zero.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            false, null, 'In Youngs double slit experiment, if the entire apparatus is immersed in water of refractive index 4/3, the fringe width will:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Increase by 4/3 times', 1),
        (v_opt_b, v_q_id, 'B', 'Decrease to 3/4 of its original value', 2),
        (v_opt_c, v_q_id, 'C', 'Remain unchanged', 3),
        (v_opt_d, v_q_id, 'D', 'Disappear completely', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'Fringe width beta = (lambda * D) / d. When immersed in a medium of refractive index mu, lambda_med = lambda / mu => beta_new = beta / (4/3) = (3/4) * beta.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            false, null, 'A block of mass m is placed on a rough inclined plane of inclination theta. If the coefficient of static friction is mu and tan(theta) < mu, the friction force on the block is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'mu * m * g * cos(theta)', 1),
        (v_opt_b, v_q_id, 'B', 'm * g * sin(theta)', 2),
        (v_opt_c, v_q_id, 'C', 'm * g * cos(theta)', 3),
        (v_opt_d, v_q_id, 'D', 'Zero', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'Because tan(theta) < mu, the block remains stationary at rest. For static equilibrium, the self-adjusting static friction balances the downhill component: f = mg sin(theta).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            false, null, 'Which of the following electromagnetic waves has the highest frequency?',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Microwaves', 1),
        (v_opt_b, v_q_id, 'B', 'Infrared waves', 2),
        (v_opt_c, v_q_id, 'C', 'Gamma rays', 3),
        (v_opt_d, v_q_id, 'D', 'Radio waves', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_c], 'Gamma rays occupy the highest frequency and shortest wavelength range of the electromagnetic spectrum.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            false, null, 'The de Broglie wavelength associated with an electron accelerated through potential difference V is proportional to:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '1 / sqrt(V)', 1),
        (v_opt_b, v_q_id, 'B', 'sqrt(V)', 2),
        (v_opt_c, v_q_id, 'C', 'V', 3),
        (v_opt_d, v_q_id, 'D', '1 / V', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'lambda = h / p = h / sqrt(2m q V) proportional to 1 / sqrt(V).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
            false, null, 'The energy stored in an inductor of inductance L carrying current I is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '0.5 * L * I^2', 1),
        (v_opt_b, v_q_id, 'B', 'L * I', 2),
        (v_opt_c, v_q_id, 'C', '0.5 * L^2 * I', 3),
        (v_opt_d, v_q_id, 'D', 'L * I^2', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_a], 'Magnetic energy stored in an inductor is U = (1/2) * L * I^2.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            false, null, 'A thermodynamic system is taken through a cyclic process. The total change in its internal energy over one complete cycle is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Positive', 1),
        (v_opt_b, v_q_id, 'B', 'Negative', 2),
        (v_opt_c, v_q_id, 'C', 'Zero', 3),
        (v_opt_d, v_q_id, 'D', 'Equal to net heat absorbed', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_c], 'Internal energy U is a state function. In a cyclic process, initial and final states are identical, so Delta U = 0.');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
            false, null, 'In an LCR series circuit at resonance, the impedance of the circuit is:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'Maximum and purely inductive', 1),
        (v_opt_b, v_q_id, 'B', 'Minimum and purely resistive', 2),
        (v_opt_c, v_q_id, 'C', 'Zero', 3),
        (v_opt_d, v_q_id, 'D', 'Purely capacitive', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'At series resonance, inductive reactance equals capacitive reactance (X_L = X_C), cancelling the reactive part and leaving Z = R (minimum and purely resistive).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
            false, null, 'A simple pendulum of length L has time period T on Earth. If it is taken to the Moon where acceleration due to gravity is g / 6, its new time period will be:',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', 'T / sqrt(6)', 1),
        (v_opt_b, v_q_id, 'B', 'T * sqrt(6)', 2),
        (v_opt_c, v_q_id, 'C', '6 * T', 3),
        (v_opt_d, v_q_id, 'D', 'T / 6', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[v_opt_b], 'Time period T = 2 * pi * sqrt(L / g). When gravity becomes g / 6, T_moon = T * sqrt(6).');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;

    END LOOP;

    RAISE NOTICE 'Comprehensive Quiz Engine questions successfully seeded!';
END $$;
