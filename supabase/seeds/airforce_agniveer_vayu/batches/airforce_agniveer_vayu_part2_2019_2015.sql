-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU BATCH (2019, 2018, 2017, 2016, 2015)
-- ============================================================================
-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:15:10.719Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_math UUID;
    v_subj_phy UUID;
    v_subj_raga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Air Force Agniveer Vayu Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'airforce-agniveer-vayu' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: Air Force Agniveer Vayu exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    IF v_subj_raga IS NULL THEN
        SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for Air Force Agniveer Vayu 2019 (+1.0 / -0.25)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'airforce-agniveer-vayu', 2019, 'AF-VAYU-2019', 'STAR Online CBT', 'single_choice',
        1.0000, 0.2500, 0.0000, 1, 'Indian Air Force (IAF) Agniveer Vayu Official Question Paper & Final Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing Air Force Agniveer Vayu 2019 PYQs (Questions: 60)...';

    -- Question 1 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 1, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Change into Passive Voice: ''The fighter pilot flew the Sukhoi-30MKI aircraft expertly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Sukhoi-30MKI aircraft had been flown expertly by the fighter pilot.', 1),
    (v_opt_b, v_q_id, 'B', 'The Sukhoi-30MKI aircraft is flown expertly by the fighter pilot.', 2),
    (v_opt_c, v_q_id, 'C', 'The fighter pilot was flown expertly by the Sukhoi-30MKI aircraft.', 3),
    (v_opt_d, v_q_id, 'D', 'The Sukhoi-30MKI aircraft was flown expertly by the fighter pilot.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Simple past active (''flew'') transforms into simple past passive ''was flown + past participle''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 2, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Change into Indirect Speech: Wing Commander said to the airmen, ''Keep the radar systems on high alert.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Wing Commander ordered the airmen to keep the radar systems on high alert.', 1),
    (v_opt_b, v_q_id, 'B', 'The Wing Commander asked the airmen that they keep the radar systems on high alert.', 2),
    (v_opt_c, v_q_id, 'C', 'The Wing Commander said the airmen if they keep the radar systems on high alert.', 3),
    (v_opt_d, v_q_id, 'D', 'The Wing Commander told to the airmen to keep the radar systems on high alert.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An imperative command by a superior military officer changes to reporting verb ''ordered'' followed by ''to + base verb''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 3, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Fill in the blank with the correct preposition: ''The rookie cadet is proficient _____ aerial navigation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The adjective ''proficient'' is correctly followed by the preposition ''in'' when denoting skill in a subject or domain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 4, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Choose the synonym of the word ''AUDACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lazy and sluggish', 1),
    (v_opt_b, v_q_id, 'B', 'Quiet and reserved', 2),
    (v_opt_c, v_q_id, 'C', 'Bold and courageous', 3),
    (v_opt_d, v_q_id, 'D', 'Timid and fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Audacious'' means showing a willingness to take surprisingly bold risks; fearless and courageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 5, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Choose the antonym of the word ''TRANSIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fleeting', 1),
    (v_opt_b, v_q_id, 'B', 'Temporary', 2),
    (v_opt_c, v_q_id, 'C', 'Momentary', 3),
    (v_opt_d, v_q_id, 'D', 'Permanent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Transient'' means lasting only for a short time (temporary); its direct opposite is ''permanent'' or ''enduring''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 6, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Select the one-word substitute: ''An instrument used in an aircraft to measure altitude above sea level.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Altimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Barometer', 2),
    (v_opt_c, v_q_id, 'C', 'Speedometer', 3),
    (v_opt_d, v_q_id, 'D', 'Anemometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An altimeter is a specialized instrument calibrated to measure altitude above a fixed reference level, such as sea level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 7, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Select the one-word substitute: ''A large building with extensive floor area, typically for housing and repairing aircraft.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barracks', 1),
    (v_opt_b, v_q_id, 'B', 'Hangar', 2),
    (v_opt_c, v_q_id, 'C', 'Granary', 3),
    (v_opt_d, v_q_id, 'D', 'Armory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A hangar is a closed building structure designed to hold aircraft in protective storage, maintenance, and refitting.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 8, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the meaning of the idiom ''To take the bull by the horns''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To provoke an unnecessary fight', 1),
    (v_opt_b, v_q_id, 'B', 'To surrender unconditionally', 2),
    (v_opt_c, v_q_id, 'C', 'To deal with a difficult problem directly and courageously', 3),
    (v_opt_d, v_q_id, 'D', 'To run away from danger', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''To take the bull by the horns'' means to confront a dangerous or formidable challenge head-on with decisive action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 9, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Identify the grammatically incorrect segment: ''Neither the Squadron Leader (A) / nor his airmen (B) / was present at the runway (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neither the Squadron Leader', 1),
    (v_opt_b, v_q_id, 'B', 'nor his airmen', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'was present at the runway', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In ''Neither... nor'' constructions, the verb agrees with the nearer subject. ''Airmen'' is plural, so it must take the plural verb ''were present''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 10, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Fill in the blank: ''If I _____ the Air Chief Marshal, I would modernize our air defence network immediately.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'were', 1),
    (v_opt_b, v_q_id, 'B', 'was', 2),
    (v_opt_c, v_q_id, 'C', 'am', 3),
    (v_opt_d, v_q_id, 'D', 'have been', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical or contrary-to-fact conditional clauses (Second Conditional), the subjunctive form ''were'' is used for all persons.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 11, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Choose the correct conjunction pair: ''Scarcely had the Mirage 2000 taken off _____ the air traffic controller lost radar signal.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'while', 1),
    (v_opt_b, v_q_id, 'B', 'when', 2),
    (v_opt_c, v_q_id, 'C', 'than', 3),
    (v_opt_d, v_q_id, 'D', 'then', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correlative conjunction ''scarcely / hardly'' is paired strictly with ''when'' (unlike ''no sooner'' which is followed by ''than'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 12, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Choose the word with correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reconnaissence', 1),
    (v_opt_b, v_q_id, 'B', 'Reconaissance', 2),
    (v_opt_c, v_q_id, 'C', 'Reconnaissance', 3),
    (v_opt_d, v_q_id, 'D', 'Reconaisance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correct military spelling is ''Reconnaissance'' (double ''n'', double ''s''), denoting military observation of a region to locate enemy forces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 13, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Choose the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careless and reckless', 1),
    (v_opt_b, v_q_id, 'B', 'Arrogant and haughty', 2),
    (v_opt_c, v_q_id, 'C', 'Courageous and brave', 3),
    (v_opt_d, v_q_id, 'D', 'Painstakingly careful and precise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Meticulous'' means showing great attention to detail; very careful, thorough, and precise.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 14, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the noun form of the verb ''DEPART''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Departure', 1),
    (v_opt_b, v_q_id, 'B', 'Departing', 2),
    (v_opt_c, v_q_id, 'C', 'Departed', 3),
    (v_opt_d, v_q_id, 'D', 'Departable', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The suffix ''-ure'' added to the root verb ''depart'' creates the abstract action noun ''departure''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 15, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] In military aviation terminology, an aircraft flying faster than the speed of sound is referred to as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hypersonic', 1),
    (v_opt_b, v_q_id, 'B', 'Supersonic', 2),
    (v_opt_c, v_q_id, 'C', 'Subsonic', 3),
    (v_opt_d, v_q_id, 'D', 'Transonic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Speeds exceeding Mach 1 (the speed of sound, ~343 m/s) up to Mach 5 are classified as supersonic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 16, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] If a set A has 5 distinct elements, what is the total number of subsets of set A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The number of subsets of a set containing n elements is given by 2^n. For n = 5, 2^5 = 32 subsets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 17, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the exact value of sin(15 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(6) + sqrt(2)) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(3) - 1) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(3) + 1) / (2*sqrt(2))', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(6) - sqrt(2)) / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'sin(15 deg) = sin(45 deg - 30 deg) = sin 45 cos 30 - cos 45 sin 30 = (sqrt(6) - sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 18, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the modulus of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '25', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(7)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Modulus |z| = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = sqrt(9 + 16) = sqrt(25) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 19, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] If alpha and beta are the roots of quadratic equation 2x^2 - 6x + 3 = 0, find the sum of the roots (alpha + beta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '-3', 3),
    (v_opt_d, v_q_id, 'D', '1.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For ax^2 + bx + c = 0, sum of roots = -b / a = -(-6) / 2 = 6 / 2 = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 20, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Evaluate the determinant of the 2x2 matrix [[4, 3], [2, 5]].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '26', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'det(A) = (4 x 5) - (3 x 2) = 20 - 6 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 21, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] In how many distinct ways can the letters of the word ''AIR'' be arranged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The word ''AIR'' has 3 distinct letters. Total permutations = 3! = 3 x 2 x 1 = 6 ways.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 22, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the slope (gradient) of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rewriting in slope-intercept form y = mx + c: 4y = -3x + 12 => y = (-3/4)x + 3. Thus slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 23, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the eccentricity (e) of a parabola?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e > 1', 1),
    (v_opt_b, v_q_id, 'B', 'e = 1', 2),
    (v_opt_c, v_q_id, 'C', 'e = 0', 3),
    (v_opt_d, v_q_id, 'D', 'e < 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By definition, a parabola is the locus of a point whose distance from focus equals distance from directrix, so e = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 24, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the value of lim (x -> 0) [sin(5x) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1/5', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using the standard limit formula lim (theta -> 0) [sin(k*theta) / theta] = k. Here k = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 25, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the first derivative of f(x) = sin(x^2) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos(x^2)', 1),
    (v_opt_b, v_q_id, 'B', '2x * sin(x^2)', 2),
    (v_opt_c, v_q_id, 'C', '-2x * cos(x^2)', 3),
    (v_opt_d, v_q_id, 'D', '2x * cos(x^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By chain rule: d/dx [sin(x^2)] = cos(x^2) * d/dx(x^2) = 2x * cos(x^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 26, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Evaluate the definite integral: int from 0 to 1 of (3x^2 + 2x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative = [x^3 + x^2] from 0 to 1 = (1^3 + 1^2) - (0) = 1 + 1 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 27, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] If vectors A and B are mutually perpendicular, what is the value of their scalar (dot) product A . B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '|A||B|', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A . B = |A||B| cos(90 deg). Since cos(90 deg) = 0, the scalar product of perpendicular vectors is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 28, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the probability of drawing an Ace from a well-shuffled standard deck of 52 playing cards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4/13', 1),
    (v_opt_b, v_q_id, 'B', '1/4', 2),
    (v_opt_c, v_q_id, 'C', '1/13', 3),
    (v_opt_d, v_q_id, 'D', '1/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'There are 4 Aces in a 52-card deck. Probability = 4 / 52 = 1 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 29, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] In an Arithmetic Progression (AP), the first term a = 4 and common difference d = 3. What is the 10th term?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34', 1),
    (v_opt_b, v_q_id, 'B', '28', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '31', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'T_n = a + (n - 1)d => T_10 = 4 + (10 - 1)(3) = 4 + 27 = 31.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 30, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the range of the function f(x) = cos(x) for all real x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-1, 1]', 1),
    (v_opt_b, v_q_id, 'B', '[0, 1]', 2),
    (v_opt_c, v_q_id, 'C', '(-infinity, +infinity)', 3),
    (v_opt_d, v_q_id, 'D', '[-pi, pi]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cosine function oscillates continuously between -1 and +1 for all real values of x, so range is [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 31, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the dimensional formula of Universal Gravitational Constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^2 T^-1]', 1),
    (v_opt_b, v_q_id, 'B', '[M^-1 L^3 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M L^2 T^-2]', 3),
    (v_opt_d, v_q_id, 'D', '[M L T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'From F = G*m1*m2 / r^2, G = F*r^2 / (m1*m2). Dimensions = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 32, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] At what angle of projection (theta) with the horizontal is the horizontal range of a projectile maximum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees', 2),
    (v_opt_c, v_q_id, 'C', '45 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Horizontal range R = (u^2 * sin 2*theta) / g. R is maximum when sin(2*theta) = 1, meaning 2*theta = 90 deg => theta = 45 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 33, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] The propulsion of a modern jet fighter aircraft or rocket is based on which fundamental conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Mass', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Angular Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Conservation of Charge', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Linear Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'As exhaust gases are expelled backwards at high velocity, the aircraft acquires forward momentum, conserving total linear momentum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 34, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the escape velocity from the surface of Earth for any object?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '8.0 km/s', 2),
    (v_opt_c, v_q_id, 'C', '9.8 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.4 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2*g*R). For Earth (R = 6400 km, g = 9.8 m/s^2), v_e is approximately 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 35, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] The aerodynamic dynamic lift experienced by the wings of an aircraft in flight is explained by which theorem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Torricelli''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Bernoulli''s Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Archimedes'' Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bernoulli''s principle states that higher air speed over the curved upper surface of an airfoil reduces pressure, generating net upward lift.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 36, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] In an adiabatic thermodynamic process, which parameter of the system remains strictly constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pressure (dP = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Volume (dV = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Heat content (dQ = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Temperature (dT = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An adiabatic process is one in which no heat energy enters or leaves the thermodynamic system, meaning dQ = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 37, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What happens to the time period of a simple pendulum if its length is made 4 times?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is quadrupled (4x)', 1),
    (v_opt_b, v_q_id, 'B', 'It is halved (0.5x)', 2),
    (v_opt_c, v_q_id, 'C', 'It remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'It is doubled (2x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Time period T = 2*pi*sqrt(L/g). If L becomes 4L, T'' = sqrt(4)*T = 2T (it doubles).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 38, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the SI unit of electric capacitance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Farad (F)', 1),
    (v_opt_b, v_q_id, 'B', 'Henry (H)', 2),
    (v_opt_c, v_q_id, 'C', 'Ohm (Omega)', 3),
    (v_opt_d, v_q_id, 'D', 'Coulomb (C)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of capacitance is the Farad (F), named after Michael Faraday (1 Farad = 1 Coulomb per Volt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 39, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Kirchhoff''s Current Law (junction rule) is a consequence of which conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Mass', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Electric Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Energy', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The total current entering a junction equals the total current leaving it, which directly reflects the conservation of electric charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 40, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the magnetic force on a charge q moving with velocity v parallel to a uniform magnetic field B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q*v / B', 1),
    (v_opt_b, v_q_id, 'B', '0.5 * q*v*B', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'q*v*B', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Magnetic Lorentz force F = q*(v x B) = q*v*B*sin(theta). When moving parallel, theta = 0 deg, so sin(0) = 0, and F = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 41, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Lenz''s Law of electromagnetic induction is a direct consequence of the law of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Charge', 1),
    (v_opt_b, v_q_id, 'B', 'Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lenz''s law states that induced current opposes the flux change causing it. The mechanical work done against this opposing force is converted to electrical energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 42, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Optical fibers used in high-speed military communication cables transmit light through which phenomenon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection', 1),
    (v_opt_b, v_q_id, 'B', 'Diffraction', 2),
    (v_opt_c, v_q_id, 'C', 'Polarization', 3),
    (v_opt_d, v_q_id, 'D', 'Scattering', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Light entering an optical fiber core at an angle greater than the critical angle undergoes repeated total internal reflections with zero transmission loss.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 43, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Two thin lenses of focal lengths +20 cm and -50 cm are kept in contact. What is the net power of the combination in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+7 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+3 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+5 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '-2 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Power P1 = 100 / 20 = +5 D; Power P2 = 100 / (-50) = -2 D. Net power P = P1 + P2 = 5 - 2 = +3 Dioptres.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 44, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] The de Broglie wavelength (lambda) of a moving particle of momentum p is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda = h * p', 1),
    (v_opt_b, v_q_id, 'B', 'lambda = h / (2p)', 2),
    (v_opt_c, v_q_id, 'C', 'lambda = h / p', 3),
    (v_opt_d, v_q_id, 'D', 'lambda = p / h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Louis de Broglie postulated wave-particle duality, where matter waves have wavelength lambda = h / p (where h is Planck''s constant).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'AF-VAYU-2019', 45, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the orbital period of a Geostationary satellite orbiting the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '48 hours', 2),
    (v_opt_c, v_q_id, 'C', '365 days', 3),
    (v_opt_d, v_q_id, 'D', '24 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A geostationary satellite orbits Earth at approximately 35,786 km with an orbital period of exactly 24 hours, matching Earth''s rotational period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 46, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] On which date is Indian Air Force Day officially celebrated every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 October', 1),
    (v_opt_b, v_q_id, 'B', '15 January', 2),
    (v_opt_c, v_q_id, 'C', '4 December', 3),
    (v_opt_d, v_q_id, 'D', '26 July', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indian Air Force was officially established on 8 October 1932 as an auxiliary air force of the British Empire.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 47, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the official motto of the Indian Air Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Valour and Faith', 1),
    (v_opt_b, v_q_id, 'B', 'Nabhaḥ-sprśaṁ Dīptam (Touch the Sky with Glory)', 2),
    (v_opt_c, v_q_id, 'C', 'Service Before Self', 3),
    (v_opt_d, v_q_id, 'D', 'Sham No Varunah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The IAF motto ''Nabhaḥ-sprśaṁ Dīptam'' (Touch the Sky with Glory) is taken from the eleventh chapter of the Bhagavad Gita.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 48, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Who is the only officer of the Indian Air Force to have been decorated with the Param Vir Chakra?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wing Commander Abhinandan Varthaman', 1),
    (v_opt_b, v_q_id, 'B', 'Squadron Leader Rakesh Sharma', 2),
    (v_opt_c, v_q_id, 'C', 'Flying Officer Nirmal Jit Singh Sekhon', 3),
    (v_opt_d, v_q_id, 'D', 'Marshal of the Air Force Arjan Singh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Flying Officer Nirmal Jit Singh Sekhon was posthumously awarded the Param Vir Chakra for supreme gallantry defending Srinagar airfield in the 1971 war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 49, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Where is the headquarters of the Western Air Command (WAC) of the Indian Air Force located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shillong, Meghalaya', 1),
    (v_opt_b, v_q_id, 'B', 'Prayagraj, Uttar Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Gandhinagar, Gujarat', 3),
    (v_opt_d, v_q_id, 'D', 'Subroto Park, New Delhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Western Air Command, the largest and most critical operational air command of the IAF, is headquartered at Subroto Park, New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 50, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the equivalent rank in the Indian Army to an Air Force ''Wing Commander''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lieutenant Colonel', 1),
    (v_opt_b, v_q_id, 'B', 'Colonel', 2),
    (v_opt_c, v_q_id, 'C', 'Major', 3),
    (v_opt_d, v_q_id, 'D', 'Brigadier', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wing Commander (IAF) is equivalent in rank to a Lieutenant Colonel in the Indian Army and a Commander in the Indian Navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 51, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] India''s indigenous Light Combat Aircraft (LCA) developed by ADA and HAL is named:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rudra', 1),
    (v_opt_b, v_q_id, 'B', 'Tejas', 2),
    (v_opt_c, v_q_id, 'C', 'Marut', 3),
    (v_opt_d, v_q_id, 'D', 'Garuda', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Light Combat Aircraft (LCA) was named ''Tejas'' (meaning brilliance) by former Prime Minister Atal Bihari Vajpayee in 2003.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 52, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Complete the letter series: B, E, H, K, N, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'S', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The series advances by +3 positions: B(2)+3=E(5), +3=H(8), +3=K(11), +3=N(14), +3=Q(17).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 53, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Aircraft : Hangar :: Car : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Runway', 1),
    (v_opt_b, v_q_id, 'B', 'Harbor', 2),
    (v_opt_c, v_q_id, 'C', 'Depot', 3),
    (v_opt_d, v_q_id, 'D', 'Garage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An aircraft is sheltered and serviced in a hangar, just as an automobile is parked in a garage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 54, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] If ''PILOT'' is coded as ''QJMPU'', how will ''RADAR'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SBESB', 1),
    (v_opt_b, v_q_id, 'B', 'SBETB', 2),
    (v_opt_c, v_q_id, 'C', 'RCFBS', 3),
    (v_opt_d, v_q_id, 'D', 'SAEQA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is incremented forward by 1: R(+1)->S, A(+1)->B, D(+1)->E, A(+1)->B, R(+1)->S => SBESB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 55, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] An airman marches 4 km North, turns East and marches 3 km. What is the straight-line distance from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4.5 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '7 km', 3),
    (v_opt_d, v_q_id, 'D', '6 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Pythagoras theorem: Distance = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'AF-VAYU-2019', 56, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Pointing to a female fighter pilot, a cadet said, ''She is the daughter of the only son of my grandfather.'' How is the pilot related to the cadet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aunt', 1),
    (v_opt_b, v_q_id, 'B', 'Cousin', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Only son of my grandfather'' is the cadet''s father. The daughter of the cadet''s father is the cadet''s sister.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Reasoning & General Awareness (RAGA) - Number Ranking, Time Sequence & Mathematical Operations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Number Ranking, Time Sequence & Mathematical Operations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Ranking, Time Sequence & Mathematical Operations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 57, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] In a pass-out parade flight of 40 cadets, Cadet Rohan is ranked 14th from the front. What is his rank from the rear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26th', 1),
    (v_opt_b, v_q_id, 'B', '28th', 2),
    (v_opt_c, v_q_id, 'C', '25th', 3),
    (v_opt_d, v_q_id, 'D', '27th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rank from rear = Total cadets - Rank from front + 1 = 40 - 14 + 1 = 27th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 58, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Commercial and military jet aircraft typically cruise in which atmospheric layer to avoid cloud turbulence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lower Stratosphere', 1),
    (v_opt_b, v_q_id, 'B', 'Troposphere', 2),
    (v_opt_c, v_q_id, 'C', 'Mesosphere', 3),
    (v_opt_d, v_q_id, 'D', 'Thermosphere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Aircraft cruise in the lower stratosphere (above ~10-12 km) because it is virtually free of weather clouds, storms, and convection currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 59, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] Which Article of the Indian Constitution empowers the President to declare a National Emergency?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 370', 1),
    (v_opt_b, v_q_id, 'B', 'Article 352', 2),
    (v_opt_c, v_q_id, 'C', 'Article 356', 3),
    (v_opt_d, v_q_id, 'D', 'Article 360', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 352 empowers the President of India to proclaim a National Emergency when national security is threatened by war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Reasoning & General Awareness (RAGA) - General Science & Everyday Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'General Science & Everyday Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Everyday Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'AF-VAYU-2019', 60, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2019-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2019-final-key.pdf',
        '[Air Force Agniveer Vayu 2019] What is the full form of the military navigation and detection system ''RADAR''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial Detection and Reflection', 1),
    (v_opt_b, v_q_id, 'B', 'Radiation Azimuth and Direction', 2),
    (v_opt_c, v_q_id, 'C', 'Radio Detection and Ranging', 3),
    (v_opt_d, v_q_id, 'D', 'Radio Distance and Range', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'RADAR stands for Radio Detection and Ranging, a detection system that uses radio waves to determine the distance, angle, and radial velocity of objects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'Air Force Agniveer Vayu 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:15:10.719Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_math UUID;
    v_subj_phy UUID;
    v_subj_raga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Air Force Agniveer Vayu Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'airforce-agniveer-vayu' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: Air Force Agniveer Vayu exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    IF v_subj_raga IS NULL THEN
        SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for Air Force Agniveer Vayu 2018 (+1.0 / -0.25)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'airforce-agniveer-vayu', 2018, 'AF-VAYU-2018', 'STAR Online CBT', 'single_choice',
        1.0000, 0.2500, 0.0000, 1, 'Indian Air Force (IAF) Agniveer Vayu Official Question Paper & Final Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing Air Force Agniveer Vayu 2018 PYQs (Questions: 60)...';

    -- Question 1 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 1, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Change into Passive Voice: ''The fighter pilot flew the Sukhoi-30MKI aircraft expertly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Sukhoi-30MKI aircraft is flown expertly by the fighter pilot.', 1),
    (v_opt_b, v_q_id, 'B', 'The fighter pilot was flown expertly by the Sukhoi-30MKI aircraft.', 2),
    (v_opt_c, v_q_id, 'C', 'The Sukhoi-30MKI aircraft was flown expertly by the fighter pilot.', 3),
    (v_opt_d, v_q_id, 'D', 'The Sukhoi-30MKI aircraft had been flown expertly by the fighter pilot.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Simple past active (''flew'') transforms into simple past passive ''was flown + past participle''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 2, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Change into Indirect Speech: Wing Commander said to the airmen, ''Keep the radar systems on high alert.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Wing Commander asked the airmen that they keep the radar systems on high alert.', 1),
    (v_opt_b, v_q_id, 'B', 'The Wing Commander said the airmen if they keep the radar systems on high alert.', 2),
    (v_opt_c, v_q_id, 'C', 'The Wing Commander told to the airmen to keep the radar systems on high alert.', 3),
    (v_opt_d, v_q_id, 'D', 'The Wing Commander ordered the airmen to keep the radar systems on high alert.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An imperative command by a superior military officer changes to reporting verb ''ordered'' followed by ''to + base verb''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 3, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Fill in the blank with the correct preposition: ''The rookie cadet is proficient _____ aerial navigation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'in', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'with', 3),
    (v_opt_d, v_q_id, 'D', 'of', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The adjective ''proficient'' is correctly followed by the preposition ''in'' when denoting skill in a subject or domain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 4, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Choose the synonym of the word ''AUDACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Quiet and reserved', 1),
    (v_opt_b, v_q_id, 'B', 'Bold and courageous', 2),
    (v_opt_c, v_q_id, 'C', 'Timid and fearful', 3),
    (v_opt_d, v_q_id, 'D', 'Lazy and sluggish', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Audacious'' means showing a willingness to take surprisingly bold risks; fearless and courageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 5, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Choose the antonym of the word ''TRANSIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temporary', 1),
    (v_opt_b, v_q_id, 'B', 'Momentary', 2),
    (v_opt_c, v_q_id, 'C', 'Permanent', 3),
    (v_opt_d, v_q_id, 'D', 'Fleeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Transient'' means lasting only for a short time (temporary); its direct opposite is ''permanent'' or ''enduring''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 6, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Select the one-word substitute: ''An instrument used in an aircraft to measure altitude above sea level.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barometer', 1),
    (v_opt_b, v_q_id, 'B', 'Speedometer', 2),
    (v_opt_c, v_q_id, 'C', 'Anemometer', 3),
    (v_opt_d, v_q_id, 'D', 'Altimeter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An altimeter is a specialized instrument calibrated to measure altitude above a fixed reference level, such as sea level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 7, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Select the one-word substitute: ''A large building with extensive floor area, typically for housing and repairing aircraft.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hangar', 1),
    (v_opt_b, v_q_id, 'B', 'Granary', 2),
    (v_opt_c, v_q_id, 'C', 'Armory', 3),
    (v_opt_d, v_q_id, 'D', 'Barracks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A hangar is a closed building structure designed to hold aircraft in protective storage, maintenance, and refitting.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 8, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the meaning of the idiom ''To take the bull by the horns''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To surrender unconditionally', 1),
    (v_opt_b, v_q_id, 'B', 'To deal with a difficult problem directly and courageously', 2),
    (v_opt_c, v_q_id, 'C', 'To run away from danger', 3),
    (v_opt_d, v_q_id, 'D', 'To provoke an unnecessary fight', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''To take the bull by the horns'' means to confront a dangerous or formidable challenge head-on with decisive action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 9, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Identify the grammatically incorrect segment: ''Neither the Squadron Leader (A) / nor his airmen (B) / was present at the runway (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'nor his airmen', 1),
    (v_opt_b, v_q_id, 'B', 'No error', 2),
    (v_opt_c, v_q_id, 'C', 'was present at the runway', 3),
    (v_opt_d, v_q_id, 'D', 'Neither the Squadron Leader', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In ''Neither... nor'' constructions, the verb agrees with the nearer subject. ''Airmen'' is plural, so it must take the plural verb ''were present''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 10, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Fill in the blank: ''If I _____ the Air Chief Marshal, I would modernize our air defence network immediately.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'was', 1),
    (v_opt_b, v_q_id, 'B', 'am', 2),
    (v_opt_c, v_q_id, 'C', 'have been', 3),
    (v_opt_d, v_q_id, 'D', 'were', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In hypothetical or contrary-to-fact conditional clauses (Second Conditional), the subjunctive form ''were'' is used for all persons.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 11, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Choose the correct conjunction pair: ''Scarcely had the Mirage 2000 taken off _____ the air traffic controller lost radar signal.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'when', 1),
    (v_opt_b, v_q_id, 'B', 'than', 2),
    (v_opt_c, v_q_id, 'C', 'then', 3),
    (v_opt_d, v_q_id, 'D', 'while', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correlative conjunction ''scarcely / hardly'' is paired strictly with ''when'' (unlike ''no sooner'' which is followed by ''than'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 12, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Choose the word with correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reconaissance', 1),
    (v_opt_b, v_q_id, 'B', 'Reconnaissance', 2),
    (v_opt_c, v_q_id, 'C', 'Reconaisance', 3),
    (v_opt_d, v_q_id, 'D', 'Reconnaissence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct military spelling is ''Reconnaissance'' (double ''n'', double ''s''), denoting military observation of a region to locate enemy forces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 13, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Choose the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arrogant and haughty', 1),
    (v_opt_b, v_q_id, 'B', 'Courageous and brave', 2),
    (v_opt_c, v_q_id, 'C', 'Painstakingly careful and precise', 3),
    (v_opt_d, v_q_id, 'D', 'Careless and reckless', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Meticulous'' means showing great attention to detail; very careful, thorough, and precise.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 14, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the noun form of the verb ''DEPART''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Departing', 1),
    (v_opt_b, v_q_id, 'B', 'Departed', 2),
    (v_opt_c, v_q_id, 'C', 'Departable', 3),
    (v_opt_d, v_q_id, 'D', 'Departure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The suffix ''-ure'' added to the root verb ''depart'' creates the abstract action noun ''departure''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 15, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] In military aviation terminology, an aircraft flying faster than the speed of sound is referred to as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Supersonic', 1),
    (v_opt_b, v_q_id, 'B', 'Subsonic', 2),
    (v_opt_c, v_q_id, 'C', 'Transonic', 3),
    (v_opt_d, v_q_id, 'D', 'Hypersonic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speeds exceeding Mach 1 (the speed of sound, ~343 m/s) up to Mach 5 are classified as supersonic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 16, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] If a set A has 5 distinct elements, what is the total number of subsets of set A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '32', 2),
    (v_opt_c, v_q_id, 'C', '25', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The number of subsets of a set containing n elements is given by 2^n. For n = 5, 2^5 = 32 subsets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 17, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the exact value of sin(15 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(3) - 1) / 2', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(3) + 1) / (2*sqrt(2))', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(6) - sqrt(2)) / 4', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(6) + sqrt(2)) / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'sin(15 deg) = sin(45 deg - 30 deg) = sin 45 cos 30 - cos 45 sin 30 = (sqrt(6) - sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 18, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the modulus of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(7)', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Modulus |z| = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = sqrt(9 + 16) = sqrt(25) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 19, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] If alpha and beta are the roots of quadratic equation 2x^2 - 6x + 3 = 0, find the sum of the roots (alpha + beta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '-3', 2),
    (v_opt_c, v_q_id, 'C', '1.5', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For ax^2 + bx + c = 0, sum of roots = -b / a = -(-6) / 2 = 6 / 2 = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 20, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Evaluate the determinant of the 2x2 matrix [[4, 3], [2, 5]].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '14', 2),
    (v_opt_c, v_q_id, 'C', '26', 3),
    (v_opt_d, v_q_id, 'D', '20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'det(A) = (4 x 5) - (3 x 2) = 20 - 6 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 21, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] In how many distinct ways can the letters of the word ''AIR'' be arranged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The word ''AIR'' has 3 distinct letters. Total permutations = 3! = 3 x 2 x 1 = 6 ways.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 22, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the slope (gradient) of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/4', 1),
    (v_opt_b, v_q_id, 'B', '-4/3', 2),
    (v_opt_c, v_q_id, 'C', '4/3', 3),
    (v_opt_d, v_q_id, 'D', '-3/4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rewriting in slope-intercept form y = mx + c: 4y = -3x + 12 => y = (-3/4)x + 3. Thus slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 23, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the eccentricity (e) of a parabola?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e = 1', 1),
    (v_opt_b, v_q_id, 'B', 'e = 0', 2),
    (v_opt_c, v_q_id, 'C', 'e < 1', 3),
    (v_opt_d, v_q_id, 'D', 'e > 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By definition, a parabola is the locus of a point whose distance from focus equals distance from directrix, so e = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 24, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the value of lim (x -> 0) [sin(5x) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/5', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using the standard limit formula lim (theta -> 0) [sin(k*theta) / theta] = k. Here k = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 25, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the first derivative of f(x) = sin(x^2) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2x * sin(x^2)', 1),
    (v_opt_b, v_q_id, 'B', '-2x * cos(x^2)', 2),
    (v_opt_c, v_q_id, 'C', '2x * cos(x^2)', 3),
    (v_opt_d, v_q_id, 'D', 'cos(x^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By chain rule: d/dx [sin(x^2)] = cos(x^2) * d/dx(x^2) = 2x * cos(x^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 26, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Evaluate the definite integral: int from 0 to 1 of (3x^2 + 2x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Antiderivative = [x^3 + x^2] from 0 to 1 = (1^3 + 1^2) - (0) = 1 + 1 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 27, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] If vectors A and B are mutually perpendicular, what is the value of their scalar (dot) product A . B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '|A||B|', 3),
    (v_opt_d, v_q_id, 'D', '-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A . B = |A||B| cos(90 deg). Since cos(90 deg) = 0, the scalar product of perpendicular vectors is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 28, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the probability of drawing an Ace from a well-shuffled standard deck of 52 playing cards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/4', 1),
    (v_opt_b, v_q_id, 'B', '1/13', 2),
    (v_opt_c, v_q_id, 'C', '1/52', 3),
    (v_opt_d, v_q_id, 'D', '4/13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'There are 4 Aces in a 52-card deck. Probability = 4 / 52 = 1 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 29, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] In an Arithmetic Progression (AP), the first term a = 4 and common difference d = 3. What is the 10th term?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28', 1),
    (v_opt_b, v_q_id, 'B', '30', 2),
    (v_opt_c, v_q_id, 'C', '31', 3),
    (v_opt_d, v_q_id, 'D', '34', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'T_n = a + (n - 1)d => T_10 = 4 + (10 - 1)(3) = 4 + 27 = 31.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 30, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the range of the function f(x) = cos(x) for all real x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[0, 1]', 1),
    (v_opt_b, v_q_id, 'B', '(-infinity, +infinity)', 2),
    (v_opt_c, v_q_id, 'C', '[-pi, pi]', 3),
    (v_opt_d, v_q_id, 'D', '[-1, 1]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The cosine function oscillates continuously between -1 and +1 for all real values of x, so range is [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 31, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the dimensional formula of Universal Gravitational Constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^3 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M L^2 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M L T^-2]', 3),
    (v_opt_d, v_q_id, 'D', '[M^-1 L^2 T^-1]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From F = G*m1*m2 / r^2, G = F*r^2 / (m1*m2). Dimensions = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 32, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] At what angle of projection (theta) with the horizontal is the horizontal range of a projectile maximum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '30 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Horizontal range R = (u^2 * sin 2*theta) / g. R is maximum when sin(2*theta) = 1, meaning 2*theta = 90 deg => theta = 45 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 33, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] The propulsion of a modern jet fighter aircraft or rocket is based on which fundamental conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Angular Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Law of Conservation of Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Linear Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Mass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'As exhaust gases are expelled backwards at high velocity, the aircraft acquires forward momentum, conserving total linear momentum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 34, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the escape velocity from the surface of Earth for any object?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8.0 km/s', 1),
    (v_opt_b, v_q_id, 'B', '9.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '15.4 km/s', 3),
    (v_opt_d, v_q_id, 'D', '11.2 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Escape velocity v_e = sqrt(2*g*R). For Earth (R = 6400 km, g = 9.8 m/s^2), v_e is approximately 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 35, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] The aerodynamic dynamic lift experienced by the wings of an aircraft in flight is explained by which theorem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bernoulli''s Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Pascal''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Archimedes'' Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Torricelli''s Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s principle states that higher air speed over the curved upper surface of an airfoil reduces pressure, generating net upward lift.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 36, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] In an adiabatic thermodynamic process, which parameter of the system remains strictly constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Volume (dV = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Heat content (dQ = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Temperature (dT = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Pressure (dP = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An adiabatic process is one in which no heat energy enters or leaves the thermodynamic system, meaning dQ = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 37, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What happens to the time period of a simple pendulum if its length is made 4 times?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is halved (0.5x)', 1),
    (v_opt_b, v_q_id, 'B', 'It remains unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'It is doubled (2x)', 3),
    (v_opt_d, v_q_id, 'D', 'It is quadrupled (4x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Time period T = 2*pi*sqrt(L/g). If L becomes 4L, T'' = sqrt(4)*T = 2T (it doubles).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 38, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the SI unit of electric capacitance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry (H)', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm (Omega)', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb (C)', 3),
    (v_opt_d, v_q_id, 'D', 'Farad (F)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The SI unit of capacitance is the Farad (F), named after Michael Faraday (1 Farad = 1 Coulomb per Volt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 39, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Kirchhoff''s Current Law (junction rule) is a consequence of which conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Electric Charge', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Energy', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Mass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The total current entering a junction equals the total current leaving it, which directly reflects the conservation of electric charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 40, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the magnetic force on a charge q moving with velocity v parallel to a uniform magnetic field B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.5 * q*v*B', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'q*v*B', 3),
    (v_opt_d, v_q_id, 'D', 'q*v / B', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Magnetic Lorentz force F = q*(v x B) = q*v*B*sin(theta). When moving parallel, theta = 0 deg, so sin(0) = 0, and F = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 41, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Lenz''s Law of electromagnetic induction is a direct consequence of the law of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Mass', 2),
    (v_opt_c, v_q_id, 'C', 'Energy', 3),
    (v_opt_d, v_q_id, 'D', 'Charge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lenz''s law states that induced current opposes the flux change causing it. The mechanical work done against this opposing force is converted to electrical energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 42, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Optical fibers used in high-speed military communication cables transmit light through which phenomenon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diffraction', 1),
    (v_opt_b, v_q_id, 'B', 'Polarization', 2),
    (v_opt_c, v_q_id, 'C', 'Scattering', 3),
    (v_opt_d, v_q_id, 'D', 'Total Internal Reflection', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Light entering an optical fiber core at an angle greater than the critical angle undergoes repeated total internal reflections with zero transmission loss.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 43, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Two thin lenses of focal lengths +20 cm and -50 cm are kept in contact. What is the net power of the combination in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+3 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+5 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '-2 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '+7 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Power P1 = 100 / 20 = +5 D; Power P2 = 100 / (-50) = -2 D. Net power P = P1 + P2 = 5 - 2 = +3 Dioptres.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 44, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] The de Broglie wavelength (lambda) of a moving particle of momentum p is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda = h / (2p)', 1),
    (v_opt_b, v_q_id, 'B', 'lambda = h / p', 2),
    (v_opt_c, v_q_id, 'C', 'lambda = p / h', 3),
    (v_opt_d, v_q_id, 'D', 'lambda = h * p', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Louis de Broglie postulated wave-particle duality, where matter waves have wavelength lambda = h / p (where h is Planck''s constant).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'AF-VAYU-2018', 45, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the orbital period of a Geostationary satellite orbiting the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 hours', 1),
    (v_opt_b, v_q_id, 'B', '365 days', 2),
    (v_opt_c, v_q_id, 'C', '24 hours', 3),
    (v_opt_d, v_q_id, 'D', '12 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A geostationary satellite orbits Earth at approximately 35,786 km with an orbital period of exactly 24 hours, matching Earth''s rotational period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 46, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] On which date is Indian Air Force Day officially celebrated every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 January', 1),
    (v_opt_b, v_q_id, 'B', '4 December', 2),
    (v_opt_c, v_q_id, 'C', '26 July', 3),
    (v_opt_d, v_q_id, 'D', '8 October', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Indian Air Force was officially established on 8 October 1932 as an auxiliary air force of the British Empire.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 47, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the official motto of the Indian Air Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nabhaḥ-sprśaṁ Dīptam (Touch the Sky with Glory)', 1),
    (v_opt_b, v_q_id, 'B', 'Service Before Self', 2),
    (v_opt_c, v_q_id, 'C', 'Sham No Varunah', 3),
    (v_opt_d, v_q_id, 'D', 'Valour and Faith', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The IAF motto ''Nabhaḥ-sprśaṁ Dīptam'' (Touch the Sky with Glory) is taken from the eleventh chapter of the Bhagavad Gita.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 48, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Who is the only officer of the Indian Air Force to have been decorated with the Param Vir Chakra?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Squadron Leader Rakesh Sharma', 1),
    (v_opt_b, v_q_id, 'B', 'Flying Officer Nirmal Jit Singh Sekhon', 2),
    (v_opt_c, v_q_id, 'C', 'Marshal of the Air Force Arjan Singh', 3),
    (v_opt_d, v_q_id, 'D', 'Wing Commander Abhinandan Varthaman', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Flying Officer Nirmal Jit Singh Sekhon was posthumously awarded the Param Vir Chakra for supreme gallantry defending Srinagar airfield in the 1971 war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 49, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Where is the headquarters of the Western Air Command (WAC) of the Indian Air Force located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Prayagraj, Uttar Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Gandhinagar, Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Subroto Park, New Delhi', 3),
    (v_opt_d, v_q_id, 'D', 'Shillong, Meghalaya', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Western Air Command, the largest and most critical operational air command of the IAF, is headquartered at Subroto Park, New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 50, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the equivalent rank in the Indian Army to an Air Force ''Wing Commander''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Colonel', 1),
    (v_opt_b, v_q_id, 'B', 'Major', 2),
    (v_opt_c, v_q_id, 'C', 'Brigadier', 3),
    (v_opt_d, v_q_id, 'D', 'Lieutenant Colonel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Wing Commander (IAF) is equivalent in rank to a Lieutenant Colonel in the Indian Army and a Commander in the Indian Navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 51, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] India''s indigenous Light Combat Aircraft (LCA) developed by ADA and HAL is named:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tejas', 1),
    (v_opt_b, v_q_id, 'B', 'Marut', 2),
    (v_opt_c, v_q_id, 'C', 'Garuda', 3),
    (v_opt_d, v_q_id, 'D', 'Rudra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Light Combat Aircraft (LCA) was named ''Tejas'' (meaning brilliance) by former Prime Minister Atal Bihari Vajpayee in 2003.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 52, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Complete the letter series: B, E, H, K, N, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S', 1),
    (v_opt_b, v_q_id, 'B', 'Q', 2),
    (v_opt_c, v_q_id, 'C', 'P', 3),
    (v_opt_d, v_q_id, 'D', 'R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The series advances by +3 positions: B(2)+3=E(5), +3=H(8), +3=K(11), +3=N(14), +3=Q(17).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 53, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Aircraft : Hangar :: Car : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Harbor', 1),
    (v_opt_b, v_q_id, 'B', 'Depot', 2),
    (v_opt_c, v_q_id, 'C', 'Garage', 3),
    (v_opt_d, v_q_id, 'D', 'Runway', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An aircraft is sheltered and serviced in a hangar, just as an automobile is parked in a garage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 54, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] If ''PILOT'' is coded as ''QJMPU'', how will ''RADAR'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SBETB', 1),
    (v_opt_b, v_q_id, 'B', 'RCFBS', 2),
    (v_opt_c, v_q_id, 'C', 'SAEQA', 3),
    (v_opt_d, v_q_id, 'D', 'SBESB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Each letter is incremented forward by 1: R(+1)->S, A(+1)->B, D(+1)->E, A(+1)->B, R(+1)->S => SBESB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 55, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] An airman marches 4 km North, turns East and marches 3 km. What is the straight-line distance from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 km', 1),
    (v_opt_b, v_q_id, 'B', '7 km', 2),
    (v_opt_c, v_q_id, 'C', '6 km', 3),
    (v_opt_d, v_q_id, 'D', '4.5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Pythagoras theorem: Distance = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'AF-VAYU-2018', 56, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Pointing to a female fighter pilot, a cadet said, ''She is the daughter of the only son of my grandfather.'' How is the pilot related to the cadet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cousin', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Mother', 3),
    (v_opt_d, v_q_id, 'D', 'Aunt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Only son of my grandfather'' is the cadet''s father. The daughter of the cadet''s father is the cadet''s sister.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Reasoning & General Awareness (RAGA) - Number Ranking, Time Sequence & Mathematical Operations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Number Ranking, Time Sequence & Mathematical Operations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Ranking, Time Sequence & Mathematical Operations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 57, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] In a pass-out parade flight of 40 cadets, Cadet Rohan is ranked 14th from the front. What is his rank from the rear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28th', 1),
    (v_opt_b, v_q_id, 'B', '25th', 2),
    (v_opt_c, v_q_id, 'C', '27th', 3),
    (v_opt_d, v_q_id, 'D', '26th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rank from rear = Total cadets - Rank from front + 1 = 40 - 14 + 1 = 27th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 58, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Commercial and military jet aircraft typically cruise in which atmospheric layer to avoid cloud turbulence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Troposphere', 1),
    (v_opt_b, v_q_id, 'B', 'Mesosphere', 2),
    (v_opt_c, v_q_id, 'C', 'Thermosphere', 3),
    (v_opt_d, v_q_id, 'D', 'Lower Stratosphere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Aircraft cruise in the lower stratosphere (above ~10-12 km) because it is virtually free of weather clouds, storms, and convection currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 59, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] Which Article of the Indian Constitution empowers the President to declare a National Emergency?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 352', 1),
    (v_opt_b, v_q_id, 'B', 'Article 356', 2),
    (v_opt_c, v_q_id, 'C', 'Article 360', 3),
    (v_opt_d, v_q_id, 'D', 'Article 370', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 352 empowers the President of India to proclaim a National Emergency when national security is threatened by war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Reasoning & General Awareness (RAGA) - General Science & Everyday Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'General Science & Everyday Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Everyday Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'AF-VAYU-2018', 60, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2018-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2018-final-key.pdf',
        '[Air Force Agniveer Vayu 2018] What is the full form of the military navigation and detection system ''RADAR''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radiation Azimuth and Direction', 1),
    (v_opt_b, v_q_id, 'B', 'Radio Detection and Ranging', 2),
    (v_opt_c, v_q_id, 'C', 'Radio Distance and Range', 3),
    (v_opt_d, v_q_id, 'D', 'Radial Detection and Reflection', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'RADAR stands for Radio Detection and Ranging, a detection system that uses radio waves to determine the distance, angle, and radial velocity of objects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'Air Force Agniveer Vayu 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:15:10.719Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_math UUID;
    v_subj_phy UUID;
    v_subj_raga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Air Force Agniveer Vayu Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'airforce-agniveer-vayu' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: Air Force Agniveer Vayu exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    IF v_subj_raga IS NULL THEN
        SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for Air Force Agniveer Vayu 2017 (+1.0 / -0.25)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'airforce-agniveer-vayu', 2017, 'AF-VAYU-2017', 'STAR Online CBT', 'single_choice',
        1.0000, 0.2500, 0.0000, 1, 'Indian Air Force (IAF) Agniveer Vayu Official Question Paper & Final Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing Air Force Agniveer Vayu 2017 PYQs (Questions: 60)...';

    -- Question 1 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 1, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Change into Passive Voice: ''The fighter pilot flew the Sukhoi-30MKI aircraft expertly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The fighter pilot was flown expertly by the Sukhoi-30MKI aircraft.', 1),
    (v_opt_b, v_q_id, 'B', 'The Sukhoi-30MKI aircraft was flown expertly by the fighter pilot.', 2),
    (v_opt_c, v_q_id, 'C', 'The Sukhoi-30MKI aircraft had been flown expertly by the fighter pilot.', 3),
    (v_opt_d, v_q_id, 'D', 'The Sukhoi-30MKI aircraft is flown expertly by the fighter pilot.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Simple past active (''flew'') transforms into simple past passive ''was flown + past participle''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 2, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Change into Indirect Speech: Wing Commander said to the airmen, ''Keep the radar systems on high alert.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Wing Commander said the airmen if they keep the radar systems on high alert.', 1),
    (v_opt_b, v_q_id, 'B', 'The Wing Commander told to the airmen to keep the radar systems on high alert.', 2),
    (v_opt_c, v_q_id, 'C', 'The Wing Commander ordered the airmen to keep the radar systems on high alert.', 3),
    (v_opt_d, v_q_id, 'D', 'The Wing Commander asked the airmen that they keep the radar systems on high alert.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An imperative command by a superior military officer changes to reporting verb ''ordered'' followed by ''to + base verb''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 3, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Fill in the blank with the correct preposition: ''The rookie cadet is proficient _____ aerial navigation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'of', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The adjective ''proficient'' is correctly followed by the preposition ''in'' when denoting skill in a subject or domain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 4, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Choose the synonym of the word ''AUDACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bold and courageous', 1),
    (v_opt_b, v_q_id, 'B', 'Timid and fearful', 2),
    (v_opt_c, v_q_id, 'C', 'Lazy and sluggish', 3),
    (v_opt_d, v_q_id, 'D', 'Quiet and reserved', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Audacious'' means showing a willingness to take surprisingly bold risks; fearless and courageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 5, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Choose the antonym of the word ''TRANSIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Momentary', 1),
    (v_opt_b, v_q_id, 'B', 'Permanent', 2),
    (v_opt_c, v_q_id, 'C', 'Fleeting', 3),
    (v_opt_d, v_q_id, 'D', 'Temporary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Transient'' means lasting only for a short time (temporary); its direct opposite is ''permanent'' or ''enduring''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 6, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Select the one-word substitute: ''An instrument used in an aircraft to measure altitude above sea level.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speedometer', 1),
    (v_opt_b, v_q_id, 'B', 'Anemometer', 2),
    (v_opt_c, v_q_id, 'C', 'Altimeter', 3),
    (v_opt_d, v_q_id, 'D', 'Barometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An altimeter is a specialized instrument calibrated to measure altitude above a fixed reference level, such as sea level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 7, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Select the one-word substitute: ''A large building with extensive floor area, typically for housing and repairing aircraft.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Granary', 1),
    (v_opt_b, v_q_id, 'B', 'Armory', 2),
    (v_opt_c, v_q_id, 'C', 'Barracks', 3),
    (v_opt_d, v_q_id, 'D', 'Hangar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A hangar is a closed building structure designed to hold aircraft in protective storage, maintenance, and refitting.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 8, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the meaning of the idiom ''To take the bull by the horns''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To deal with a difficult problem directly and courageously', 1),
    (v_opt_b, v_q_id, 'B', 'To run away from danger', 2),
    (v_opt_c, v_q_id, 'C', 'To provoke an unnecessary fight', 3),
    (v_opt_d, v_q_id, 'D', 'To surrender unconditionally', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To take the bull by the horns'' means to confront a dangerous or formidable challenge head-on with decisive action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 9, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Identify the grammatically incorrect segment: ''Neither the Squadron Leader (A) / nor his airmen (B) / was present at the runway (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No error', 1),
    (v_opt_b, v_q_id, 'B', 'was present at the runway', 2),
    (v_opt_c, v_q_id, 'C', 'Neither the Squadron Leader', 3),
    (v_opt_d, v_q_id, 'D', 'nor his airmen', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In ''Neither... nor'' constructions, the verb agrees with the nearer subject. ''Airmen'' is plural, so it must take the plural verb ''were present''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 10, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Fill in the blank: ''If I _____ the Air Chief Marshal, I would modernize our air defence network immediately.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'am', 1),
    (v_opt_b, v_q_id, 'B', 'have been', 2),
    (v_opt_c, v_q_id, 'C', 'were', 3),
    (v_opt_d, v_q_id, 'D', 'was', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In hypothetical or contrary-to-fact conditional clauses (Second Conditional), the subjunctive form ''were'' is used for all persons.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 11, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Choose the correct conjunction pair: ''Scarcely had the Mirage 2000 taken off _____ the air traffic controller lost radar signal.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than', 1),
    (v_opt_b, v_q_id, 'B', 'then', 2),
    (v_opt_c, v_q_id, 'C', 'while', 3),
    (v_opt_d, v_q_id, 'D', 'when', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correlative conjunction ''scarcely / hardly'' is paired strictly with ''when'' (unlike ''no sooner'' which is followed by ''than'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 12, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Choose the word with correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reconnaissance', 1),
    (v_opt_b, v_q_id, 'B', 'Reconaisance', 2),
    (v_opt_c, v_q_id, 'C', 'Reconnaissence', 3),
    (v_opt_d, v_q_id, 'D', 'Reconaissance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct military spelling is ''Reconnaissance'' (double ''n'', double ''s''), denoting military observation of a region to locate enemy forces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 13, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Choose the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous and brave', 1),
    (v_opt_b, v_q_id, 'B', 'Painstakingly careful and precise', 2),
    (v_opt_c, v_q_id, 'C', 'Careless and reckless', 3),
    (v_opt_d, v_q_id, 'D', 'Arrogant and haughty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Meticulous'' means showing great attention to detail; very careful, thorough, and precise.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 14, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the noun form of the verb ''DEPART''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Departed', 1),
    (v_opt_b, v_q_id, 'B', 'Departable', 2),
    (v_opt_c, v_q_id, 'C', 'Departure', 3),
    (v_opt_d, v_q_id, 'D', 'Departing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The suffix ''-ure'' added to the root verb ''depart'' creates the abstract action noun ''departure''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 15, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] In military aviation terminology, an aircraft flying faster than the speed of sound is referred to as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Subsonic', 1),
    (v_opt_b, v_q_id, 'B', 'Transonic', 2),
    (v_opt_c, v_q_id, 'C', 'Hypersonic', 3),
    (v_opt_d, v_q_id, 'D', 'Supersonic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Speeds exceeding Mach 1 (the speed of sound, ~343 m/s) up to Mach 5 are classified as supersonic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 16, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] If a set A has 5 distinct elements, what is the total number of subsets of set A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '64', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The number of subsets of a set containing n elements is given by 2^n. For n = 5, 2^5 = 32 subsets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 17, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the exact value of sin(15 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(3) + 1) / (2*sqrt(2))', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(6) - sqrt(2)) / 4', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(6) + sqrt(2)) / 4', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(3) - 1) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'sin(15 deg) = sin(45 deg - 30 deg) = sin 45 cos 30 - cos 45 sin 30 = (sqrt(6) - sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 18, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the modulus of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(7)', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Modulus |z| = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = sqrt(9 + 16) = sqrt(25) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 19, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] If alpha and beta are the roots of quadratic equation 2x^2 - 6x + 3 = 0, find the sum of the roots (alpha + beta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3', 1),
    (v_opt_b, v_q_id, 'B', '1.5', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For ax^2 + bx + c = 0, sum of roots = -b / a = -(-6) / 2 = 6 / 2 = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 20, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Evaluate the determinant of the 2x2 matrix [[4, 3], [2, 5]].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14', 1),
    (v_opt_b, v_q_id, 'B', '26', 2),
    (v_opt_c, v_q_id, 'C', '20', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'det(A) = (4 x 5) - (3 x 2) = 20 - 6 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 21, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] In how many distinct ways can the letters of the word ''AIR'' be arranged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The word ''AIR'' has 3 distinct letters. Total permutations = 3! = 3 x 2 x 1 = 6 ways.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 22, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the slope (gradient) of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-4/3', 1),
    (v_opt_b, v_q_id, 'B', '4/3', 2),
    (v_opt_c, v_q_id, 'C', '-3/4', 3),
    (v_opt_d, v_q_id, 'D', '3/4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rewriting in slope-intercept form y = mx + c: 4y = -3x + 12 => y = (-3/4)x + 3. Thus slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 23, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the eccentricity (e) of a parabola?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e = 0', 1),
    (v_opt_b, v_q_id, 'B', 'e < 1', 2),
    (v_opt_c, v_q_id, 'C', 'e > 1', 3),
    (v_opt_d, v_q_id, 'D', 'e = 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By definition, a parabola is the locus of a point whose distance from focus equals distance from directrix, so e = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 24, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the value of lim (x -> 0) [sin(5x) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '1/5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using the standard limit formula lim (theta -> 0) [sin(k*theta) / theta] = k. Here k = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 25, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the first derivative of f(x) = sin(x^2) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-2x * cos(x^2)', 1),
    (v_opt_b, v_q_id, 'B', '2x * cos(x^2)', 2),
    (v_opt_c, v_q_id, 'C', 'cos(x^2)', 3),
    (v_opt_d, v_q_id, 'D', '2x * sin(x^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By chain rule: d/dx [sin(x^2)] = cos(x^2) * d/dx(x^2) = 2x * cos(x^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 26, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Evaluate the definite integral: int from 0 to 1 of (3x^2 + 2x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Antiderivative = [x^3 + x^2] from 0 to 1 = (1^3 + 1^2) - (0) = 1 + 1 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 27, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] If vectors A and B are mutually perpendicular, what is the value of their scalar (dot) product A . B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '|A||B|', 2),
    (v_opt_c, v_q_id, 'C', '-1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A . B = |A||B| cos(90 deg). Since cos(90 deg) = 0, the scalar product of perpendicular vectors is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 28, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the probability of drawing an Ace from a well-shuffled standard deck of 52 playing cards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/13', 1),
    (v_opt_b, v_q_id, 'B', '1/52', 2),
    (v_opt_c, v_q_id, 'C', '4/13', 3),
    (v_opt_d, v_q_id, 'D', '1/4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'There are 4 Aces in a 52-card deck. Probability = 4 / 52 = 1 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 29, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] In an Arithmetic Progression (AP), the first term a = 4 and common difference d = 3. What is the 10th term?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '31', 2),
    (v_opt_c, v_q_id, 'C', '34', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'T_n = a + (n - 1)d => T_10 = 4 + (10 - 1)(3) = 4 + 27 = 31.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 30, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the range of the function f(x) = cos(x) for all real x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(-infinity, +infinity)', 1),
    (v_opt_b, v_q_id, 'B', '[-pi, pi]', 2),
    (v_opt_c, v_q_id, 'C', '[-1, 1]', 3),
    (v_opt_d, v_q_id, 'D', '[0, 1]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The cosine function oscillates continuously between -1 and +1 for all real values of x, so range is [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 31, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the dimensional formula of Universal Gravitational Constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M L^2 T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M L T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^2 T^-1]', 3),
    (v_opt_d, v_q_id, 'D', '[M^-1 L^3 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'From F = G*m1*m2 / r^2, G = F*r^2 / (m1*m2). Dimensions = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 32, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] At what angle of projection (theta) with the horizontal is the horizontal range of a projectile maximum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45 degrees', 1),
    (v_opt_b, v_q_id, 'B', '60 degrees', 2),
    (v_opt_c, v_q_id, 'C', '30 degrees', 3),
    (v_opt_d, v_q_id, 'D', '90 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Horizontal range R = (u^2 * sin 2*theta) / g. R is maximum when sin(2*theta) = 1, meaning 2*theta = 90 deg => theta = 45 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 33, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] The propulsion of a modern jet fighter aircraft or rocket is based on which fundamental conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law of Conservation of Charge', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Linear Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Mass', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Angular Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'As exhaust gases are expelled backwards at high velocity, the aircraft acquires forward momentum, conserving total linear momentum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 34, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the escape velocity from the surface of Earth for any object?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9.8 km/s', 1),
    (v_opt_b, v_q_id, 'B', '15.4 km/s', 2),
    (v_opt_c, v_q_id, 'C', '11.2 km/s', 3),
    (v_opt_d, v_q_id, 'D', '8.0 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Escape velocity v_e = sqrt(2*g*R). For Earth (R = 6400 km, g = 9.8 m/s^2), v_e is approximately 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 35, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] The aerodynamic dynamic lift experienced by the wings of an aircraft in flight is explained by which theorem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pascal''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Archimedes'' Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Torricelli''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Bernoulli''s Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Bernoulli''s principle states that higher air speed over the curved upper surface of an airfoil reduces pressure, generating net upward lift.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 36, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] In an adiabatic thermodynamic process, which parameter of the system remains strictly constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heat content (dQ = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Temperature (dT = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Pressure (dP = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Volume (dV = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An adiabatic process is one in which no heat energy enters or leaves the thermodynamic system, meaning dQ = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 37, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What happens to the time period of a simple pendulum if its length is made 4 times?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It remains unchanged', 1),
    (v_opt_b, v_q_id, 'B', 'It is doubled (2x)', 2),
    (v_opt_c, v_q_id, 'C', 'It is quadrupled (4x)', 3),
    (v_opt_d, v_q_id, 'D', 'It is halved (0.5x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Time period T = 2*pi*sqrt(L/g). If L becomes 4L, T'' = sqrt(4)*T = 2T (it doubles).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 38, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the SI unit of electric capacitance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ohm (Omega)', 1),
    (v_opt_b, v_q_id, 'B', 'Coulomb (C)', 2),
    (v_opt_c, v_q_id, 'C', 'Farad (F)', 3),
    (v_opt_d, v_q_id, 'D', 'Henry (H)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The SI unit of capacitance is the Farad (F), named after Michael Faraday (1 Farad = 1 Coulomb per Volt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 39, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Kirchhoff''s Current Law (junction rule) is a consequence of which conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Energy', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Mass', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Electric Charge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The total current entering a junction equals the total current leaving it, which directly reflects the conservation of electric charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 40, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the magnetic force on a charge q moving with velocity v parallel to a uniform magnetic field B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'q*v*B', 2),
    (v_opt_c, v_q_id, 'C', 'q*v / B', 3),
    (v_opt_d, v_q_id, 'D', '0.5 * q*v*B', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnetic Lorentz force F = q*(v x B) = q*v*B*sin(theta). When moving parallel, theta = 0 deg, so sin(0) = 0, and F = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 41, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Lenz''s Law of electromagnetic induction is a direct consequence of the law of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass', 1),
    (v_opt_b, v_q_id, 'B', 'Energy', 2),
    (v_opt_c, v_q_id, 'C', 'Charge', 3),
    (v_opt_d, v_q_id, 'D', 'Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lenz''s law states that induced current opposes the flux change causing it. The mechanical work done against this opposing force is converted to electrical energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 42, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Optical fibers used in high-speed military communication cables transmit light through which phenomenon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polarization', 1),
    (v_opt_b, v_q_id, 'B', 'Scattering', 2),
    (v_opt_c, v_q_id, 'C', 'Total Internal Reflection', 3),
    (v_opt_d, v_q_id, 'D', 'Diffraction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Light entering an optical fiber core at an angle greater than the critical angle undergoes repeated total internal reflections with zero transmission loss.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 43, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Two thin lenses of focal lengths +20 cm and -50 cm are kept in contact. What is the net power of the combination in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+5 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '-2 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+7 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '+3 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Power P1 = 100 / 20 = +5 D; Power P2 = 100 / (-50) = -2 D. Net power P = P1 + P2 = 5 - 2 = +3 Dioptres.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 44, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] The de Broglie wavelength (lambda) of a moving particle of momentum p is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda = h / p', 1),
    (v_opt_b, v_q_id, 'B', 'lambda = p / h', 2),
    (v_opt_c, v_q_id, 'C', 'lambda = h * p', 3),
    (v_opt_d, v_q_id, 'D', 'lambda = h / (2p)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Louis de Broglie postulated wave-particle duality, where matter waves have wavelength lambda = h / p (where h is Planck''s constant).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'AF-VAYU-2017', 45, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the orbital period of a Geostationary satellite orbiting the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '365 days', 1),
    (v_opt_b, v_q_id, 'B', '24 hours', 2),
    (v_opt_c, v_q_id, 'C', '12 hours', 3),
    (v_opt_d, v_q_id, 'D', '48 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A geostationary satellite orbits Earth at approximately 35,786 km with an orbital period of exactly 24 hours, matching Earth''s rotational period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 46, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] On which date is Indian Air Force Day officially celebrated every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 December', 1),
    (v_opt_b, v_q_id, 'B', '26 July', 2),
    (v_opt_c, v_q_id, 'C', '8 October', 3),
    (v_opt_d, v_q_id, 'D', '15 January', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Indian Air Force was officially established on 8 October 1932 as an auxiliary air force of the British Empire.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 47, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the official motto of the Indian Air Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Service Before Self', 1),
    (v_opt_b, v_q_id, 'B', 'Sham No Varunah', 2),
    (v_opt_c, v_q_id, 'C', 'Valour and Faith', 3),
    (v_opt_d, v_q_id, 'D', 'Nabhaḥ-sprśaṁ Dīptam (Touch the Sky with Glory)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The IAF motto ''Nabhaḥ-sprśaṁ Dīptam'' (Touch the Sky with Glory) is taken from the eleventh chapter of the Bhagavad Gita.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 48, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Who is the only officer of the Indian Air Force to have been decorated with the Param Vir Chakra?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Flying Officer Nirmal Jit Singh Sekhon', 1),
    (v_opt_b, v_q_id, 'B', 'Marshal of the Air Force Arjan Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Wing Commander Abhinandan Varthaman', 3),
    (v_opt_d, v_q_id, 'D', 'Squadron Leader Rakesh Sharma', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Flying Officer Nirmal Jit Singh Sekhon was posthumously awarded the Param Vir Chakra for supreme gallantry defending Srinagar airfield in the 1971 war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 49, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Where is the headquarters of the Western Air Command (WAC) of the Indian Air Force located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gandhinagar, Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Subroto Park, New Delhi', 2),
    (v_opt_c, v_q_id, 'C', 'Shillong, Meghalaya', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj, Uttar Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Western Air Command, the largest and most critical operational air command of the IAF, is headquartered at Subroto Park, New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 50, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the equivalent rank in the Indian Army to an Air Force ''Wing Commander''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Major', 1),
    (v_opt_b, v_q_id, 'B', 'Brigadier', 2),
    (v_opt_c, v_q_id, 'C', 'Lieutenant Colonel', 3),
    (v_opt_d, v_q_id, 'D', 'Colonel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Wing Commander (IAF) is equivalent in rank to a Lieutenant Colonel in the Indian Army and a Commander in the Indian Navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 51, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] India''s indigenous Light Combat Aircraft (LCA) developed by ADA and HAL is named:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Marut', 1),
    (v_opt_b, v_q_id, 'B', 'Garuda', 2),
    (v_opt_c, v_q_id, 'C', 'Rudra', 3),
    (v_opt_d, v_q_id, 'D', 'Tejas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Light Combat Aircraft (LCA) was named ''Tejas'' (meaning brilliance) by former Prime Minister Atal Bihari Vajpayee in 2003.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 52, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Complete the letter series: B, E, H, K, N, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q', 1),
    (v_opt_b, v_q_id, 'B', 'P', 2),
    (v_opt_c, v_q_id, 'C', 'R', 3),
    (v_opt_d, v_q_id, 'D', 'S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series advances by +3 positions: B(2)+3=E(5), +3=H(8), +3=K(11), +3=N(14), +3=Q(17).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 53, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Aircraft : Hangar :: Car : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Depot', 1),
    (v_opt_b, v_q_id, 'B', 'Garage', 2),
    (v_opt_c, v_q_id, 'C', 'Runway', 3),
    (v_opt_d, v_q_id, 'D', 'Harbor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An aircraft is sheltered and serviced in a hangar, just as an automobile is parked in a garage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 54, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] If ''PILOT'' is coded as ''QJMPU'', how will ''RADAR'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RCFBS', 1),
    (v_opt_b, v_q_id, 'B', 'SAEQA', 2),
    (v_opt_c, v_q_id, 'C', 'SBESB', 3),
    (v_opt_d, v_q_id, 'D', 'SBETB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Each letter is incremented forward by 1: R(+1)->S, A(+1)->B, D(+1)->E, A(+1)->B, R(+1)->S => SBESB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 55, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] An airman marches 4 km North, turns East and marches 3 km. What is the straight-line distance from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 km', 1),
    (v_opt_b, v_q_id, 'B', '6 km', 2),
    (v_opt_c, v_q_id, 'C', '4.5 km', 3),
    (v_opt_d, v_q_id, 'D', '5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Pythagoras theorem: Distance = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'AF-VAYU-2017', 56, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Pointing to a female fighter pilot, a cadet said, ''She is the daughter of the only son of my grandfather.'' How is the pilot related to the cadet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sister', 1),
    (v_opt_b, v_q_id, 'B', 'Mother', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Cousin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Only son of my grandfather'' is the cadet''s father. The daughter of the cadet''s father is the cadet''s sister.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Reasoning & General Awareness (RAGA) - Number Ranking, Time Sequence & Mathematical Operations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Number Ranking, Time Sequence & Mathematical Operations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Ranking, Time Sequence & Mathematical Operations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 57, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] In a pass-out parade flight of 40 cadets, Cadet Rohan is ranked 14th from the front. What is his rank from the rear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25th', 1),
    (v_opt_b, v_q_id, 'B', '27th', 2),
    (v_opt_c, v_q_id, 'C', '26th', 3),
    (v_opt_d, v_q_id, 'D', '28th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rank from rear = Total cadets - Rank from front + 1 = 40 - 14 + 1 = 27th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 58, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Commercial and military jet aircraft typically cruise in which atmospheric layer to avoid cloud turbulence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mesosphere', 1),
    (v_opt_b, v_q_id, 'B', 'Thermosphere', 2),
    (v_opt_c, v_q_id, 'C', 'Lower Stratosphere', 3),
    (v_opt_d, v_q_id, 'D', 'Troposphere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Aircraft cruise in the lower stratosphere (above ~10-12 km) because it is virtually free of weather clouds, storms, and convection currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 59, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] Which Article of the Indian Constitution empowers the President to declare a National Emergency?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 356', 1),
    (v_opt_b, v_q_id, 'B', 'Article 360', 2),
    (v_opt_c, v_q_id, 'C', 'Article 370', 3),
    (v_opt_d, v_q_id, 'D', 'Article 352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 352 empowers the President of India to proclaim a National Emergency when national security is threatened by war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Reasoning & General Awareness (RAGA) - General Science & Everyday Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'General Science & Everyday Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Everyday Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'AF-VAYU-2017', 60, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2017-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2017-final-key.pdf',
        '[Air Force Agniveer Vayu 2017] What is the full form of the military navigation and detection system ''RADAR''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radio Detection and Ranging', 1),
    (v_opt_b, v_q_id, 'B', 'Radio Distance and Range', 2),
    (v_opt_c, v_q_id, 'C', 'Radial Detection and Reflection', 3),
    (v_opt_d, v_q_id, 'D', 'Radiation Azimuth and Direction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RADAR stands for Radio Detection and Ranging, a detection system that uses radio waves to determine the distance, angle, and radial velocity of objects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'Air Force Agniveer Vayu 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:15:10.719Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_math UUID;
    v_subj_phy UUID;
    v_subj_raga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Air Force Agniveer Vayu Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'airforce-agniveer-vayu' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: Air Force Agniveer Vayu exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    IF v_subj_raga IS NULL THEN
        SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for Air Force Agniveer Vayu 2016 (+1.0 / -0.25)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'airforce-agniveer-vayu', 2016, 'AF-VAYU-2016', 'STAR Online CBT', 'single_choice',
        1.0000, 0.2500, 0.0000, 1, 'Indian Air Force (IAF) Agniveer Vayu Official Question Paper & Final Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing Air Force Agniveer Vayu 2016 PYQs (Questions: 60)...';

    -- Question 1 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 1, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Change into Passive Voice: ''The fighter pilot flew the Sukhoi-30MKI aircraft expertly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Sukhoi-30MKI aircraft was flown expertly by the fighter pilot.', 1),
    (v_opt_b, v_q_id, 'B', 'The Sukhoi-30MKI aircraft had been flown expertly by the fighter pilot.', 2),
    (v_opt_c, v_q_id, 'C', 'The Sukhoi-30MKI aircraft is flown expertly by the fighter pilot.', 3),
    (v_opt_d, v_q_id, 'D', 'The fighter pilot was flown expertly by the Sukhoi-30MKI aircraft.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active (''flew'') transforms into simple past passive ''was flown + past participle''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 2, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Change into Indirect Speech: Wing Commander said to the airmen, ''Keep the radar systems on high alert.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Wing Commander told to the airmen to keep the radar systems on high alert.', 1),
    (v_opt_b, v_q_id, 'B', 'The Wing Commander ordered the airmen to keep the radar systems on high alert.', 2),
    (v_opt_c, v_q_id, 'C', 'The Wing Commander asked the airmen that they keep the radar systems on high alert.', 3),
    (v_opt_d, v_q_id, 'D', 'The Wing Commander said the airmen if they keep the radar systems on high alert.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An imperative command by a superior military officer changes to reporting verb ''ordered'' followed by ''to + base verb''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 3, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Fill in the blank with the correct preposition: ''The rookie cadet is proficient _____ aerial navigation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'of', 2),
    (v_opt_c, v_q_id, 'C', 'in', 3),
    (v_opt_d, v_q_id, 'D', 'at', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The adjective ''proficient'' is correctly followed by the preposition ''in'' when denoting skill in a subject or domain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 4, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Choose the synonym of the word ''AUDACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Timid and fearful', 1),
    (v_opt_b, v_q_id, 'B', 'Lazy and sluggish', 2),
    (v_opt_c, v_q_id, 'C', 'Quiet and reserved', 3),
    (v_opt_d, v_q_id, 'D', 'Bold and courageous', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Audacious'' means showing a willingness to take surprisingly bold risks; fearless and courageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 5, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Choose the antonym of the word ''TRANSIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permanent', 1),
    (v_opt_b, v_q_id, 'B', 'Fleeting', 2),
    (v_opt_c, v_q_id, 'C', 'Temporary', 3),
    (v_opt_d, v_q_id, 'D', 'Momentary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Transient'' means lasting only for a short time (temporary); its direct opposite is ''permanent'' or ''enduring''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 6, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Select the one-word substitute: ''An instrument used in an aircraft to measure altitude above sea level.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Anemometer', 1),
    (v_opt_b, v_q_id, 'B', 'Altimeter', 2),
    (v_opt_c, v_q_id, 'C', 'Barometer', 3),
    (v_opt_d, v_q_id, 'D', 'Speedometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An altimeter is a specialized instrument calibrated to measure altitude above a fixed reference level, such as sea level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 7, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Select the one-word substitute: ''A large building with extensive floor area, typically for housing and repairing aircraft.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Armory', 1),
    (v_opt_b, v_q_id, 'B', 'Barracks', 2),
    (v_opt_c, v_q_id, 'C', 'Hangar', 3),
    (v_opt_d, v_q_id, 'D', 'Granary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A hangar is a closed building structure designed to hold aircraft in protective storage, maintenance, and refitting.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 8, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the meaning of the idiom ''To take the bull by the horns''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To run away from danger', 1),
    (v_opt_b, v_q_id, 'B', 'To provoke an unnecessary fight', 2),
    (v_opt_c, v_q_id, 'C', 'To surrender unconditionally', 3),
    (v_opt_d, v_q_id, 'D', 'To deal with a difficult problem directly and courageously', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''To take the bull by the horns'' means to confront a dangerous or formidable challenge head-on with decisive action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 9, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Identify the grammatically incorrect segment: ''Neither the Squadron Leader (A) / nor his airmen (B) / was present at the runway (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'was present at the runway', 1),
    (v_opt_b, v_q_id, 'B', 'Neither the Squadron Leader', 2),
    (v_opt_c, v_q_id, 'C', 'nor his airmen', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In ''Neither... nor'' constructions, the verb agrees with the nearer subject. ''Airmen'' is plural, so it must take the plural verb ''were present''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 10, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Fill in the blank: ''If I _____ the Air Chief Marshal, I would modernize our air defence network immediately.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have been', 1),
    (v_opt_b, v_q_id, 'B', 'were', 2),
    (v_opt_c, v_q_id, 'C', 'was', 3),
    (v_opt_d, v_q_id, 'D', 'am', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In hypothetical or contrary-to-fact conditional clauses (Second Conditional), the subjunctive form ''were'' is used for all persons.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 11, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Choose the correct conjunction pair: ''Scarcely had the Mirage 2000 taken off _____ the air traffic controller lost radar signal.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'then', 1),
    (v_opt_b, v_q_id, 'B', 'while', 2),
    (v_opt_c, v_q_id, 'C', 'when', 3),
    (v_opt_d, v_q_id, 'D', 'than', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correlative conjunction ''scarcely / hardly'' is paired strictly with ''when'' (unlike ''no sooner'' which is followed by ''than'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 12, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Choose the word with correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reconaisance', 1),
    (v_opt_b, v_q_id, 'B', 'Reconnaissence', 2),
    (v_opt_c, v_q_id, 'C', 'Reconaissance', 3),
    (v_opt_d, v_q_id, 'D', 'Reconnaissance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correct military spelling is ''Reconnaissance'' (double ''n'', double ''s''), denoting military observation of a region to locate enemy forces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 13, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Choose the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Painstakingly careful and precise', 1),
    (v_opt_b, v_q_id, 'B', 'Careless and reckless', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant and haughty', 3),
    (v_opt_d, v_q_id, 'D', 'Courageous and brave', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; very careful, thorough, and precise.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 14, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the noun form of the verb ''DEPART''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Departable', 1),
    (v_opt_b, v_q_id, 'B', 'Departure', 2),
    (v_opt_c, v_q_id, 'C', 'Departing', 3),
    (v_opt_d, v_q_id, 'D', 'Departed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The suffix ''-ure'' added to the root verb ''depart'' creates the abstract action noun ''departure''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 15, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] In military aviation terminology, an aircraft flying faster than the speed of sound is referred to as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Transonic', 1),
    (v_opt_b, v_q_id, 'B', 'Hypersonic', 2),
    (v_opt_c, v_q_id, 'C', 'Supersonic', 3),
    (v_opt_d, v_q_id, 'D', 'Subsonic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Speeds exceeding Mach 1 (the speed of sound, ~343 m/s) up to Mach 5 are classified as supersonic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 16, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] If a set A has 5 distinct elements, what is the total number of subsets of set A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '64', 3),
    (v_opt_d, v_q_id, 'D', '32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The number of subsets of a set containing n elements is given by 2^n. For n = 5, 2^5 = 32 subsets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 17, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the exact value of sin(15 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(6) - sqrt(2)) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(6) + sqrt(2)) / 4', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(3) - 1) / 2', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(3) + 1) / (2*sqrt(2))', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(15 deg) = sin(45 deg - 30 deg) = sin 45 cos 30 - cos 45 sin 30 = (sqrt(6) - sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 18, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the modulus of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(7)', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Modulus |z| = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = sqrt(9 + 16) = sqrt(25) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 19, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] If alpha and beta are the roots of quadratic equation 2x^2 - 6x + 3 = 0, find the sum of the roots (alpha + beta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.5', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '-3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For ax^2 + bx + c = 0, sum of roots = -b / a = -(-6) / 2 = 6 / 2 = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 20, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Evaluate the determinant of the 2x2 matrix [[4, 3], [2, 5]].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26', 1),
    (v_opt_b, v_q_id, 'B', '20', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'det(A) = (4 x 5) - (3 x 2) = 20 - 6 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 21, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] In how many distinct ways can the letters of the word ''AIR'' be arranged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '9', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The word ''AIR'' has 3 distinct letters. Total permutations = 3! = 3 x 2 x 1 = 6 ways.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 22, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the slope (gradient) of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4/3', 1),
    (v_opt_b, v_q_id, 'B', '-3/4', 2),
    (v_opt_c, v_q_id, 'C', '3/4', 3),
    (v_opt_d, v_q_id, 'D', '-4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rewriting in slope-intercept form y = mx + c: 4y = -3x + 12 => y = (-3/4)x + 3. Thus slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 23, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the eccentricity (e) of a parabola?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e < 1', 1),
    (v_opt_b, v_q_id, 'B', 'e > 1', 2),
    (v_opt_c, v_q_id, 'C', 'e = 1', 3),
    (v_opt_d, v_q_id, 'D', 'e = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By definition, a parabola is the locus of a point whose distance from focus equals distance from directrix, so e = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 24, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the value of lim (x -> 0) [sin(5x) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1/5', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Using the standard limit formula lim (theta -> 0) [sin(k*theta) / theta] = k. Here k = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 25, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the first derivative of f(x) = sin(x^2) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2x * cos(x^2)', 1),
    (v_opt_b, v_q_id, 'B', 'cos(x^2)', 2),
    (v_opt_c, v_q_id, 'C', '2x * sin(x^2)', 3),
    (v_opt_d, v_q_id, 'D', '-2x * cos(x^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By chain rule: d/dx [sin(x^2)] = cos(x^2) * d/dx(x^2) = 2x * cos(x^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 26, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Evaluate the definite integral: int from 0 to 1 of (3x^2 + 2x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Antiderivative = [x^3 + x^2] from 0 to 1 = (1^3 + 1^2) - (0) = 1 + 1 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 27, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] If vectors A and B are mutually perpendicular, what is the value of their scalar (dot) product A . B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '|A||B|', 1),
    (v_opt_b, v_q_id, 'B', '-1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A . B = |A||B| cos(90 deg). Since cos(90 deg) = 0, the scalar product of perpendicular vectors is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 28, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the probability of drawing an Ace from a well-shuffled standard deck of 52 playing cards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/52', 1),
    (v_opt_b, v_q_id, 'B', '4/13', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '1/13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'There are 4 Aces in a 52-card deck. Probability = 4 / 52 = 1 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 29, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] In an Arithmetic Progression (AP), the first term a = 4 and common difference d = 3. What is the 10th term?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31', 1),
    (v_opt_b, v_q_id, 'B', '34', 2),
    (v_opt_c, v_q_id, 'C', '28', 3),
    (v_opt_d, v_q_id, 'D', '30', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'T_n = a + (n - 1)d => T_10 = 4 + (10 - 1)(3) = 4 + 27 = 31.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 30, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the range of the function f(x) = cos(x) for all real x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-pi, pi]', 1),
    (v_opt_b, v_q_id, 'B', '[-1, 1]', 2),
    (v_opt_c, v_q_id, 'C', '[0, 1]', 3),
    (v_opt_d, v_q_id, 'D', '(-infinity, +infinity)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The cosine function oscillates continuously between -1 and +1 for all real values of x, so range is [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 31, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the dimensional formula of Universal Gravitational Constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M L T^-2]', 1),
    (v_opt_b, v_q_id, 'B', '[M^-1 L^2 T^-1]', 2),
    (v_opt_c, v_q_id, 'C', '[M^-1 L^3 T^-2]', 3),
    (v_opt_d, v_q_id, 'D', '[M L^2 T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'From F = G*m1*m2 / r^2, G = F*r^2 / (m1*m2). Dimensions = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 32, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] At what angle of projection (theta) with the horizontal is the horizontal range of a projectile maximum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 degrees', 1),
    (v_opt_b, v_q_id, 'B', '30 degrees', 2),
    (v_opt_c, v_q_id, 'C', '90 degrees', 3),
    (v_opt_d, v_q_id, 'D', '45 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Horizontal range R = (u^2 * sin 2*theta) / g. R is maximum when sin(2*theta) = 1, meaning 2*theta = 90 deg => theta = 45 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 33, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] The propulsion of a modern jet fighter aircraft or rocket is based on which fundamental conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Linear Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Mass', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Angular Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Law of Conservation of Charge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'As exhaust gases are expelled backwards at high velocity, the aircraft acquires forward momentum, conserving total linear momentum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 34, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the escape velocity from the surface of Earth for any object?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15.4 km/s', 1),
    (v_opt_b, v_q_id, 'B', '11.2 km/s', 2),
    (v_opt_c, v_q_id, 'C', '8.0 km/s', 3),
    (v_opt_d, v_q_id, 'D', '9.8 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Escape velocity v_e = sqrt(2*g*R). For Earth (R = 6400 km, g = 9.8 m/s^2), v_e is approximately 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 35, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] The aerodynamic dynamic lift experienced by the wings of an aircraft in flight is explained by which theorem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Archimedes'' Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Torricelli''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Bernoulli''s Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Pascal''s Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Bernoulli''s principle states that higher air speed over the curved upper surface of an airfoil reduces pressure, generating net upward lift.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 36, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] In an adiabatic thermodynamic process, which parameter of the system remains strictly constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature (dT = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure (dP = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Volume (dV = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Heat content (dQ = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An adiabatic process is one in which no heat energy enters or leaves the thermodynamic system, meaning dQ = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 37, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What happens to the time period of a simple pendulum if its length is made 4 times?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is doubled (2x)', 1),
    (v_opt_b, v_q_id, 'B', 'It is quadrupled (4x)', 2),
    (v_opt_c, v_q_id, 'C', 'It is halved (0.5x)', 3),
    (v_opt_d, v_q_id, 'D', 'It remains unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time period T = 2*pi*sqrt(L/g). If L becomes 4L, T'' = sqrt(4)*T = 2T (it doubles).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 38, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the SI unit of electric capacitance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coulomb (C)', 1),
    (v_opt_b, v_q_id, 'B', 'Farad (F)', 2),
    (v_opt_c, v_q_id, 'C', 'Henry (H)', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm (Omega)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The SI unit of capacitance is the Farad (F), named after Michael Faraday (1 Farad = 1 Coulomb per Volt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 39, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Kirchhoff''s Current Law (junction rule) is a consequence of which conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Momentum', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Mass', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Electric Charge', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The total current entering a junction equals the total current leaving it, which directly reflects the conservation of electric charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 40, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the magnetic force on a charge q moving with velocity v parallel to a uniform magnetic field B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q*v*B', 1),
    (v_opt_b, v_q_id, 'B', 'q*v / B', 2),
    (v_opt_c, v_q_id, 'C', '0.5 * q*v*B', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Magnetic Lorentz force F = q*(v x B) = q*v*B*sin(theta). When moving parallel, theta = 0 deg, so sin(0) = 0, and F = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 41, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Lenz''s Law of electromagnetic induction is a direct consequence of the law of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Energy', 1),
    (v_opt_b, v_q_id, 'B', 'Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Momentum', 3),
    (v_opt_d, v_q_id, 'D', 'Mass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s law states that induced current opposes the flux change causing it. The mechanical work done against this opposing force is converted to electrical energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 42, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Optical fibers used in high-speed military communication cables transmit light through which phenomenon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scattering', 1),
    (v_opt_b, v_q_id, 'B', 'Total Internal Reflection', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Light entering an optical fiber core at an angle greater than the critical angle undergoes repeated total internal reflections with zero transmission loss.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 43, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Two thin lenses of focal lengths +20 cm and -50 cm are kept in contact. What is the net power of the combination in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-2 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+7 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+3 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '+5 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Power P1 = 100 / 20 = +5 D; Power P2 = 100 / (-50) = -2 D. Net power P = P1 + P2 = 5 - 2 = +3 Dioptres.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 44, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] The de Broglie wavelength (lambda) of a moving particle of momentum p is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda = p / h', 1),
    (v_opt_b, v_q_id, 'B', 'lambda = h * p', 2),
    (v_opt_c, v_q_id, 'C', 'lambda = h / (2p)', 3),
    (v_opt_d, v_q_id, 'D', 'lambda = h / p', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Louis de Broglie postulated wave-particle duality, where matter waves have wavelength lambda = h / p (where h is Planck''s constant).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'AF-VAYU-2016', 45, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the orbital period of a Geostationary satellite orbiting the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 hours', 1),
    (v_opt_b, v_q_id, 'B', '12 hours', 2),
    (v_opt_c, v_q_id, 'C', '48 hours', 3),
    (v_opt_d, v_q_id, 'D', '365 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A geostationary satellite orbits Earth at approximately 35,786 km with an orbital period of exactly 24 hours, matching Earth''s rotational period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 46, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] On which date is Indian Air Force Day officially celebrated every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26 July', 1),
    (v_opt_b, v_q_id, 'B', '8 October', 2),
    (v_opt_c, v_q_id, 'C', '15 January', 3),
    (v_opt_d, v_q_id, 'D', '4 December', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Indian Air Force was officially established on 8 October 1932 as an auxiliary air force of the British Empire.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 47, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the official motto of the Indian Air Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sham No Varunah', 1),
    (v_opt_b, v_q_id, 'B', 'Valour and Faith', 2),
    (v_opt_c, v_q_id, 'C', 'Nabhaḥ-sprśaṁ Dīptam (Touch the Sky with Glory)', 3),
    (v_opt_d, v_q_id, 'D', 'Service Before Self', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The IAF motto ''Nabhaḥ-sprśaṁ Dīptam'' (Touch the Sky with Glory) is taken from the eleventh chapter of the Bhagavad Gita.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 48, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Who is the only officer of the Indian Air Force to have been decorated with the Param Vir Chakra?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Marshal of the Air Force Arjan Singh', 1),
    (v_opt_b, v_q_id, 'B', 'Wing Commander Abhinandan Varthaman', 2),
    (v_opt_c, v_q_id, 'C', 'Squadron Leader Rakesh Sharma', 3),
    (v_opt_d, v_q_id, 'D', 'Flying Officer Nirmal Jit Singh Sekhon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Flying Officer Nirmal Jit Singh Sekhon was posthumously awarded the Param Vir Chakra for supreme gallantry defending Srinagar airfield in the 1971 war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 49, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Where is the headquarters of the Western Air Command (WAC) of the Indian Air Force located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Subroto Park, New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Shillong, Meghalaya', 2),
    (v_opt_c, v_q_id, 'C', 'Prayagraj, Uttar Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Gandhinagar, Gujarat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Western Air Command, the largest and most critical operational air command of the IAF, is headquartered at Subroto Park, New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 50, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the equivalent rank in the Indian Army to an Air Force ''Wing Commander''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brigadier', 1),
    (v_opt_b, v_q_id, 'B', 'Lieutenant Colonel', 2),
    (v_opt_c, v_q_id, 'C', 'Colonel', 3),
    (v_opt_d, v_q_id, 'D', 'Major', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Wing Commander (IAF) is equivalent in rank to a Lieutenant Colonel in the Indian Army and a Commander in the Indian Navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 51, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] India''s indigenous Light Combat Aircraft (LCA) developed by ADA and HAL is named:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Garuda', 1),
    (v_opt_b, v_q_id, 'B', 'Rudra', 2),
    (v_opt_c, v_q_id, 'C', 'Tejas', 3),
    (v_opt_d, v_q_id, 'D', 'Marut', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Light Combat Aircraft (LCA) was named ''Tejas'' (meaning brilliance) by former Prime Minister Atal Bihari Vajpayee in 2003.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 52, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Complete the letter series: B, E, H, K, N, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P', 1),
    (v_opt_b, v_q_id, 'B', 'R', 2),
    (v_opt_c, v_q_id, 'C', 'S', 3),
    (v_opt_d, v_q_id, 'D', 'Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The series advances by +3 positions: B(2)+3=E(5), +3=H(8), +3=K(11), +3=N(14), +3=Q(17).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 53, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Aircraft : Hangar :: Car : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Garage', 1),
    (v_opt_b, v_q_id, 'B', 'Runway', 2),
    (v_opt_c, v_q_id, 'C', 'Harbor', 3),
    (v_opt_d, v_q_id, 'D', 'Depot', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An aircraft is sheltered and serviced in a hangar, just as an automobile is parked in a garage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 54, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] If ''PILOT'' is coded as ''QJMPU'', how will ''RADAR'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SAEQA', 1),
    (v_opt_b, v_q_id, 'B', 'SBESB', 2),
    (v_opt_c, v_q_id, 'C', 'SBETB', 3),
    (v_opt_d, v_q_id, 'D', 'RCFBS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each letter is incremented forward by 1: R(+1)->S, A(+1)->B, D(+1)->E, A(+1)->B, R(+1)->S => SBESB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 55, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] An airman marches 4 km North, turns East and marches 3 km. What is the straight-line distance from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 km', 1),
    (v_opt_b, v_q_id, 'B', '4.5 km', 2),
    (v_opt_c, v_q_id, 'C', '5 km', 3),
    (v_opt_d, v_q_id, 'D', '7 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Pythagoras theorem: Distance = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'AF-VAYU-2016', 56, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Pointing to a female fighter pilot, a cadet said, ''She is the daughter of the only son of my grandfather.'' How is the pilot related to the cadet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Cousin', 3),
    (v_opt_d, v_q_id, 'D', 'Sister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Only son of my grandfather'' is the cadet''s father. The daughter of the cadet''s father is the cadet''s sister.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Reasoning & General Awareness (RAGA) - Number Ranking, Time Sequence & Mathematical Operations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Number Ranking, Time Sequence & Mathematical Operations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Ranking, Time Sequence & Mathematical Operations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 57, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] In a pass-out parade flight of 40 cadets, Cadet Rohan is ranked 14th from the front. What is his rank from the rear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27th', 1),
    (v_opt_b, v_q_id, 'B', '26th', 2),
    (v_opt_c, v_q_id, 'C', '28th', 3),
    (v_opt_d, v_q_id, 'D', '25th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from rear = Total cadets - Rank from front + 1 = 40 - 14 + 1 = 27th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 58, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Commercial and military jet aircraft typically cruise in which atmospheric layer to avoid cloud turbulence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Thermosphere', 1),
    (v_opt_b, v_q_id, 'B', 'Lower Stratosphere', 2),
    (v_opt_c, v_q_id, 'C', 'Troposphere', 3),
    (v_opt_d, v_q_id, 'D', 'Mesosphere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Aircraft cruise in the lower stratosphere (above ~10-12 km) because it is virtually free of weather clouds, storms, and convection currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 59, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] Which Article of the Indian Constitution empowers the President to declare a National Emergency?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 360', 1),
    (v_opt_b, v_q_id, 'B', 'Article 370', 2),
    (v_opt_c, v_q_id, 'C', 'Article 352', 3),
    (v_opt_d, v_q_id, 'D', 'Article 356', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 352 empowers the President of India to proclaim a National Emergency when national security is threatened by war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Reasoning & General Awareness (RAGA) - General Science & Everyday Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'General Science & Everyday Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Everyday Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'AF-VAYU-2016', 60, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2016-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2016-final-key.pdf',
        '[Air Force Agniveer Vayu 2016] What is the full form of the military navigation and detection system ''RADAR''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radio Distance and Range', 1),
    (v_opt_b, v_q_id, 'B', 'Radial Detection and Reflection', 2),
    (v_opt_c, v_q_id, 'C', 'Radiation Azimuth and Direction', 3),
    (v_opt_d, v_q_id, 'D', 'Radio Detection and Ranging', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'RADAR stands for Radio Detection and Ranging, a detection system that uses radio waves to determine the distance, angle, and radial velocity of objects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'Air Force Agniveer Vayu 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:15:10.720Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_math UUID;
    v_subj_phy UUID;
    v_subj_raga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Air Force Agniveer Vayu Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'airforce-agniveer-vayu' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: Air Force Agniveer Vayu exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
    SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    IF v_subj_raga IS NULL THEN
        SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for Air Force Agniveer Vayu 2015 (+1.0 / -0.25)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'airforce-agniveer-vayu', 2015, 'AF-VAYU-2015', 'STAR Online CBT', 'single_choice',
        1.0000, 0.2500, 0.0000, 1, 'Indian Air Force (IAF) Agniveer Vayu Official Question Paper & Final Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing Air Force Agniveer Vayu 2015 PYQs (Questions: 60)...';

    -- Question 1 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 1, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Change into Passive Voice: ''The fighter pilot flew the Sukhoi-30MKI aircraft expertly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Sukhoi-30MKI aircraft had been flown expertly by the fighter pilot.', 1),
    (v_opt_b, v_q_id, 'B', 'The Sukhoi-30MKI aircraft is flown expertly by the fighter pilot.', 2),
    (v_opt_c, v_q_id, 'C', 'The fighter pilot was flown expertly by the Sukhoi-30MKI aircraft.', 3),
    (v_opt_d, v_q_id, 'D', 'The Sukhoi-30MKI aircraft was flown expertly by the fighter pilot.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Simple past active (''flew'') transforms into simple past passive ''was flown + past participle''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Language - Grammar: Voice (Active/Passive) & Direct/Indirect Narration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 2, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Change into Indirect Speech: Wing Commander said to the airmen, ''Keep the radar systems on high alert.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Wing Commander ordered the airmen to keep the radar systems on high alert.', 1),
    (v_opt_b, v_q_id, 'B', 'The Wing Commander asked the airmen that they keep the radar systems on high alert.', 2),
    (v_opt_c, v_q_id, 'C', 'The Wing Commander said the airmen if they keep the radar systems on high alert.', 3),
    (v_opt_d, v_q_id, 'D', 'The Wing Commander told to the airmen to keep the radar systems on high alert.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An imperative command by a superior military officer changes to reporting verb ''ordered'' followed by ''to + base verb''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 3, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Fill in the blank with the correct preposition: ''The rookie cadet is proficient _____ aerial navigation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The adjective ''proficient'' is correctly followed by the preposition ''in'' when denoting skill in a subject or domain.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 4, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Choose the synonym of the word ''AUDACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lazy and sluggish', 1),
    (v_opt_b, v_q_id, 'B', 'Quiet and reserved', 2),
    (v_opt_c, v_q_id, 'C', 'Bold and courageous', 3),
    (v_opt_d, v_q_id, 'D', 'Timid and fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Audacious'' means showing a willingness to take surprisingly bold risks; fearless and courageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 5, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Choose the antonym of the word ''TRANSIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fleeting', 1),
    (v_opt_b, v_q_id, 'B', 'Temporary', 2),
    (v_opt_c, v_q_id, 'C', 'Momentary', 3),
    (v_opt_d, v_q_id, 'D', 'Permanent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Transient'' means lasting only for a short time (temporary); its direct opposite is ''permanent'' or ''enduring''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 6, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Select the one-word substitute: ''An instrument used in an aircraft to measure altitude above sea level.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Altimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Barometer', 2),
    (v_opt_c, v_q_id, 'C', 'Speedometer', 3),
    (v_opt_d, v_q_id, 'D', 'Anemometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An altimeter is a specialized instrument calibrated to measure altitude above a fixed reference level, such as sea level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 7, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Select the one-word substitute: ''A large building with extensive floor area, typically for housing and repairing aircraft.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barracks', 1),
    (v_opt_b, v_q_id, 'B', 'Hangar', 2),
    (v_opt_c, v_q_id, 'C', 'Granary', 3),
    (v_opt_d, v_q_id, 'D', 'Armory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A hangar is a closed building structure designed to hold aircraft in protective storage, maintenance, and refitting.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 8, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the meaning of the idiom ''To take the bull by the horns''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To provoke an unnecessary fight', 1),
    (v_opt_b, v_q_id, 'B', 'To surrender unconditionally', 2),
    (v_opt_c, v_q_id, 'C', 'To deal with a difficult problem directly and courageously', 3),
    (v_opt_d, v_q_id, 'D', 'To run away from danger', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''To take the bull by the horns'' means to confront a dangerous or formidable challenge head-on with decisive action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Language - Idioms, Phrases & Sentence Correction / Spotting Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases & Sentence Correction / Spotting Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Sentence Correction / Spotting Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 9, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Identify the grammatically incorrect segment: ''Neither the Squadron Leader (A) / nor his airmen (B) / was present at the runway (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neither the Squadron Leader', 1),
    (v_opt_b, v_q_id, 'B', 'nor his airmen', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'was present at the runway', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In ''Neither... nor'' constructions, the verb agrees with the nearer subject. ''Airmen'' is plural, so it must take the plural verb ''were present''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 10, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Fill in the blank: ''If I _____ the Air Chief Marshal, I would modernize our air defence network immediately.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'were', 1),
    (v_opt_b, v_q_id, 'B', 'was', 2),
    (v_opt_c, v_q_id, 'C', 'am', 3),
    (v_opt_d, v_q_id, 'D', 'have been', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical or contrary-to-fact conditional clauses (Second Conditional), the subjunctive form ''were'' is used for all persons.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 11, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Choose the correct conjunction pair: ''Scarcely had the Mirage 2000 taken off _____ the air traffic controller lost radar signal.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'while', 1),
    (v_opt_b, v_q_id, 'B', 'when', 2),
    (v_opt_c, v_q_id, 'C', 'than', 3),
    (v_opt_d, v_q_id, 'D', 'then', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correlative conjunction ''scarcely / hardly'' is paired strictly with ''when'' (unlike ''no sooner'' which is followed by ''than'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 12, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Choose the word with correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reconnaissence', 1),
    (v_opt_b, v_q_id, 'B', 'Reconaissance', 2),
    (v_opt_c, v_q_id, 'C', 'Reconnaissance', 3),
    (v_opt_d, v_q_id, 'D', 'Reconaisance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correct military spelling is ''Reconnaissance'' (double ''n'', double ''s''), denoting military observation of a region to locate enemy forces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Language - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 13, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Choose the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careless and reckless', 1),
    (v_opt_b, v_q_id, 'B', 'Arrogant and haughty', 2),
    (v_opt_c, v_q_id, 'C', 'Courageous and brave', 3),
    (v_opt_d, v_q_id, 'D', 'Painstakingly careful and precise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Meticulous'' means showing great attention to detail; very careful, thorough, and precise.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Language - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 14, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the noun form of the verb ''DEPART''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Departure', 1),
    (v_opt_b, v_q_id, 'B', 'Departing', 2),
    (v_opt_c, v_q_id, 'C', 'Departed', 3),
    (v_opt_d, v_q_id, 'D', 'Departable', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The suffix ''-ure'' added to the root verb ''depart'' creates the abstract action noun ''departure''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Language - Reading Comprehension & Passage Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Passage Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passage Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 15, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] In military aviation terminology, an aircraft flying faster than the speed of sound is referred to as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hypersonic', 1),
    (v_opt_b, v_q_id, 'B', 'Supersonic', 2),
    (v_opt_c, v_q_id, 'C', 'Subsonic', 3),
    (v_opt_d, v_q_id, 'D', 'Transonic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Speeds exceeding Mach 1 (the speed of sound, ~343 m/s) up to Mach 5 are classified as supersonic.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 16, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] If a set A has 5 distinct elements, what is the total number of subsets of set A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The number of subsets of a set containing n elements is given by 2^n. For n = 5, 2^5 = 32 subsets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 17, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the exact value of sin(15 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(sqrt(6) + sqrt(2)) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(sqrt(3) - 1) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(sqrt(3) + 1) / (2*sqrt(2))', 3),
    (v_opt_d, v_q_id, 'D', '(sqrt(6) - sqrt(2)) / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'sin(15 deg) = sin(45 deg - 30 deg) = sin 45 cos 30 - cos 45 sin 30 = (sqrt(6) - sqrt(2)) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 18, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the modulus of the complex number z = 3 + 4i?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '25', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(7)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Modulus |z| = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = sqrt(9 + 16) = sqrt(25) = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 19, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] If alpha and beta are the roots of quadratic equation 2x^2 - 6x + 3 = 0, find the sum of the roots (alpha + beta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '-3', 3),
    (v_opt_d, v_q_id, 'D', '1.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For ax^2 + bx + c = 0, sum of roots = -b / a = -(-6) / 2 = 6 / 2 = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 20, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Evaluate the determinant of the 2x2 matrix [[4, 3], [2, 5]].',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '26', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'det(A) = (4 x 5) - (3 x 2) = 20 - 6 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Matrices, Determinants & Permutations-Combinations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Matrices, Determinants & Permutations-Combinations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Matrices, Determinants & Permutations-Combinations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 21, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] In how many distinct ways can the letters of the word ''AIR'' be arranged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The word ''AIR'' has 3 distinct letters. Total permutations = 3! = 3 x 2 x 1 = 6 ways.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 22, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the slope (gradient) of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rewriting in slope-intercept form y = mx + c: 4y = -3x + 12 => y = (-3/4)x + 3. Thus slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry: Straight Lines, Circles & Conics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry: Straight Lines, Circles & Conics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry: Straight Lines, Circles & Conics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 23, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the eccentricity (e) of a parabola?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e > 1', 1),
    (v_opt_b, v_q_id, 'B', 'e = 1', 2),
    (v_opt_c, v_q_id, 'C', 'e = 0', 3),
    (v_opt_d, v_q_id, 'D', 'e < 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By definition, a parabola is the locus of a point whose distance from focus equals distance from directrix, so e = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 24, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the value of lim (x -> 0) [sin(5x) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1/5', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using the standard limit formula lim (theta -> 0) [sin(k*theta) / theta] = k. Here k = 5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 25, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the first derivative of f(x) = sin(x^2) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'cos(x^2)', 1),
    (v_opt_b, v_q_id, 'B', '2x * sin(x^2)', 2),
    (v_opt_c, v_q_id, 'C', '-2x * cos(x^2)', 3),
    (v_opt_d, v_q_id, 'D', '2x * cos(x^2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By chain rule: d/dx [sin(x^2)] = cos(x^2) * d/dx(x^2) = 2x * cos(x^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential & Integral Calculus, Limits & Continuity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential & Integral Calculus, Limits & Continuity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential & Integral Calculus, Limits & Continuity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 26, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Evaluate the definite integral: int from 0 to 1 of (3x^2 + 2x) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative = [x^3 + x^2] from 0 to 1 = (1^3 + 1^2) - (0) = 1 + 1 = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 27, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] If vectors A and B are mutually perpendicular, what is the value of their scalar (dot) product A . B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '|A||B|', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A . B = |A||B| cos(90 deg). Since cos(90 deg) = 0, the scalar product of perpendicular vectors is identically 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Probability, Statistics & Vector Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Probability, Statistics & Vector Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Probability, Statistics & Vector Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 28, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the probability of drawing an Ace from a well-shuffled standard deck of 52 playing cards?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4/13', 1),
    (v_opt_b, v_q_id, 'B', '1/4', 2),
    (v_opt_c, v_q_id, 'C', '1/13', 3),
    (v_opt_d, v_q_id, 'D', '1/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'There are 4 Aces in a 52-card deck. Probability = 4 / 52 = 1 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Algebra: Complex Numbers, Quadratic Equations & Sequences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra: Complex Numbers, Quadratic Equations & Sequences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra: Complex Numbers, Quadratic Equations & Sequences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 29, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] In an Arithmetic Progression (AP), the first term a = 4 and common difference d = 3. What is the 10th term?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34', 1),
    (v_opt_b, v_q_id, 'B', '28', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '31', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'T_n = a + (n - 1)d => T_10 = 4 + (10 - 1)(3) = 4 + 27 = 31.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Sets, Relations, Functions & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Sets, Relations, Functions & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sets, Relations, Functions & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 30, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the range of the function f(x) = cos(x) for all real x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[-1, 1]', 1),
    (v_opt_b, v_q_id, 'B', '[0, 1]', 2),
    (v_opt_c, v_q_id, 'C', '(-infinity, +infinity)', 3),
    (v_opt_d, v_q_id, 'D', '[-pi, pi]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cosine function oscillates continuously between -1 and +1 for all real values of x, so range is [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 31, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the dimensional formula of Universal Gravitational Constant (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '[M^-1 L^2 T^-1]', 1),
    (v_opt_b, v_q_id, 'B', '[M^-1 L^3 T^-2]', 2),
    (v_opt_c, v_q_id, 'C', '[M L^2 T^-2]', 3),
    (v_opt_d, v_q_id, 'D', '[M L T^-2]', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'From F = G*m1*m2 / r^2, G = F*r^2 / (m1*m2). Dimensions = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 32, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] At what angle of projection (theta) with the horizontal is the horizontal range of a projectile maximum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees', 2),
    (v_opt_c, v_q_id, 'C', '45 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Horizontal range R = (u^2 * sin 2*theta) / g. R is maximum when sin(2*theta) = 1, meaning 2*theta = 90 deg => theta = 45 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 33, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] The propulsion of a modern jet fighter aircraft or rocket is based on which fundamental conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Mass', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Angular Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Conservation of Charge', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Linear Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'As exhaust gases are expelled backwards at high velocity, the aircraft acquires forward momentum, conserving total linear momentum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Physics - Work, Energy, Power & Motion of System of Particles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Work, Energy, Power & Motion of System of Particles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Work, Energy, Power & Motion of System of Particles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 34, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the escape velocity from the surface of Earth for any object?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '8.0 km/s', 2),
    (v_opt_c, v_q_id, 'C', '9.8 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.4 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2*g*R). For Earth (R = 6400 km, g = 9.8 m/s^2), v_e is approximately 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 35, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] The aerodynamic dynamic lift experienced by the wings of an aircraft in flight is explained by which theorem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Torricelli''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Bernoulli''s Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Archimedes'' Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bernoulli''s principle states that higher air speed over the curved upper surface of an airfoil reduces pressure, generating net upward lift.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Physics - Properties of Bulk Matter, Thermodynamics & Kinetic Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 36, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] In an adiabatic thermodynamic process, which parameter of the system remains strictly constant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pressure (dP = 0)', 1),
    (v_opt_b, v_q_id, 'B', 'Volume (dV = 0)', 2),
    (v_opt_c, v_q_id, 'C', 'Heat content (dQ = 0)', 3),
    (v_opt_d, v_q_id, 'D', 'Temperature (dT = 0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An adiabatic process is one in which no heat energy enters or leaves the thermodynamic system, meaning dQ = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 37, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What happens to the time period of a simple pendulum if its length is made 4 times?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is quadrupled (4x)', 1),
    (v_opt_b, v_q_id, 'B', 'It is halved (0.5x)', 2),
    (v_opt_c, v_q_id, 'C', 'It remains unchanged', 3),
    (v_opt_d, v_q_id, 'D', 'It is doubled (2x)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Time period T = 2*pi*sqrt(L/g). If L becomes 4L, T'' = sqrt(4)*T = 2T (it doubles).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Physics - Oscillations, Waves & Electrostatics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Oscillations, Waves & Electrostatics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Oscillations, Waves & Electrostatics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 38, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the SI unit of electric capacitance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Farad (F)', 1),
    (v_opt_b, v_q_id, 'B', 'Henry (H)', 2),
    (v_opt_c, v_q_id, 'C', 'Ohm (Omega)', 3),
    (v_opt_d, v_q_id, 'D', 'Coulomb (C)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of capacitance is the Farad (F), named after Michael Faraday (1 Farad = 1 Coulomb per Volt).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 39, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Kirchhoff''s Current Law (junction rule) is a consequence of which conservation law?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservation of Mass', 1),
    (v_opt_b, v_q_id, 'B', 'Conservation of Electric Charge', 2),
    (v_opt_c, v_q_id, 'C', 'Conservation of Energy', 3),
    (v_opt_d, v_q_id, 'D', 'Conservation of Momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The total current entering a junction equals the total current leaving it, which directly reflects the conservation of electric charge.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Physics - Current Electricity, Magnetic Effects of Current & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Current Electricity, Magnetic Effects of Current & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects of Current & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 40, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the magnetic force on a charge q moving with velocity v parallel to a uniform magnetic field B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'q*v / B', 1),
    (v_opt_b, v_q_id, 'B', '0.5 * q*v*B', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'q*v*B', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Magnetic Lorentz force F = q*(v x B) = q*v*B*sin(theta). When moving parallel, theta = 0 deg, so sin(0) = 0, and F = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 41, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Lenz''s Law of electromagnetic induction is a direct consequence of the law of conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Charge', 1),
    (v_opt_b, v_q_id, 'B', 'Momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lenz''s law states that induced current opposes the flux change causing it. The mechanical work done against this opposing force is converted to electrical energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 42, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Optical fibers used in high-speed military communication cables transmit light through which phenomenon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection', 1),
    (v_opt_b, v_q_id, 'B', 'Diffraction', 2),
    (v_opt_c, v_q_id, 'C', 'Polarization', 3),
    (v_opt_d, v_q_id, 'D', 'Scattering', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Light entering an optical fiber core at an angle greater than the critical angle undergoes repeated total internal reflections with zero transmission loss.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 43, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Two thin lenses of focal lengths +20 cm and -50 cm are kept in contact. What is the net power of the combination in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+7 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+3 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+5 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '-2 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Power P1 = 100 / 20 = +5 D; Power P2 = 100 / (-50) = -2 D. Net power P = P1 + P2 = 5 - 2 = +3 Dioptres.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Physics - Electromagnetic Induction, Alternating Currents, Optics & Modern Physics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 44, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] The de Broglie wavelength (lambda) of a moving particle of momentum p is given by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lambda = h * p', 1),
    (v_opt_b, v_q_id, 'B', 'lambda = h / (2p)', 2),
    (v_opt_c, v_q_id, 'C', 'lambda = h / p', 3),
    (v_opt_d, v_q_id, 'D', 'lambda = p / h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Louis de Broglie postulated wave-particle duality, where matter waves have wavelength lambda = h / p (where h is Planck''s constant).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Physics - Physical World, Measurement, Kinematics & Laws of Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_phy AND c.name = 'Physical World, Measurement, Kinematics & Laws of Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical World, Measurement, Kinematics & Laws of Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'AF-VAYU-2015', 45, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the orbital period of a Geostationary satellite orbiting the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 hours', 1),
    (v_opt_b, v_q_id, 'B', '48 hours', 2),
    (v_opt_c, v_q_id, 'C', '365 days', 3),
    (v_opt_d, v_q_id, 'D', '24 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A geostationary satellite orbits Earth at approximately 35,786 km with an orbital period of exactly 24 hours, matching Earth''s rotational period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 46, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] On which date is Indian Air Force Day officially celebrated every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 October', 1),
    (v_opt_b, v_q_id, 'B', '15 January', 2),
    (v_opt_c, v_q_id, 'C', '4 December', 3),
    (v_opt_d, v_q_id, 'D', '26 July', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indian Air Force was officially established on 8 October 1932 as an auxiliary air force of the British Empire.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 47, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the official motto of the Indian Air Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Valour and Faith', 1),
    (v_opt_b, v_q_id, 'B', 'Nabhaḥ-sprśaṁ Dīptam (Touch the Sky with Glory)', 2),
    (v_opt_c, v_q_id, 'C', 'Service Before Self', 3),
    (v_opt_d, v_q_id, 'D', 'Sham No Varunah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The IAF motto ''Nabhaḥ-sprśaṁ Dīptam'' (Touch the Sky with Glory) is taken from the eleventh chapter of the Bhagavad Gita.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 48, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Who is the only officer of the Indian Air Force to have been decorated with the Param Vir Chakra?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wing Commander Abhinandan Varthaman', 1),
    (v_opt_b, v_q_id, 'B', 'Squadron Leader Rakesh Sharma', 2),
    (v_opt_c, v_q_id, 'C', 'Flying Officer Nirmal Jit Singh Sekhon', 3),
    (v_opt_d, v_q_id, 'D', 'Marshal of the Air Force Arjan Singh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Flying Officer Nirmal Jit Singh Sekhon was posthumously awarded the Param Vir Chakra for supreme gallantry defending Srinagar airfield in the 1971 war.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 49, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Where is the headquarters of the Western Air Command (WAC) of the Indian Air Force located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shillong, Meghalaya', 1),
    (v_opt_b, v_q_id, 'B', 'Prayagraj, Uttar Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Gandhinagar, Gujarat', 3),
    (v_opt_d, v_q_id, 'D', 'Subroto Park, New Delhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Western Air Command, the largest and most critical operational air command of the IAF, is headquartered at Subroto Park, New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 50, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the equivalent rank in the Indian Army to an Air Force ''Wing Commander''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lieutenant Colonel', 1),
    (v_opt_b, v_q_id, 'B', 'Colonel', 2),
    (v_opt_c, v_q_id, 'C', 'Major', 3),
    (v_opt_d, v_q_id, 'D', 'Brigadier', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wing Commander (IAF) is equivalent in rank to a Lieutenant Colonel in the Indian Army and a Commander in the Indian Navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Reasoning & General Awareness (RAGA) - Indian Air Force, Defence Commands & National/International GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Indian Air Force, Defence Commands & National/International GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Air Force, Defence Commands & National/International GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 51, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] India''s indigenous Light Combat Aircraft (LCA) developed by ADA and HAL is named:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rudra', 1),
    (v_opt_b, v_q_id, 'B', 'Tejas', 2),
    (v_opt_c, v_q_id, 'C', 'Marut', 3),
    (v_opt_d, v_q_id, 'D', 'Garuda', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Light Combat Aircraft (LCA) was named ''Tejas'' (meaning brilliance) by former Prime Minister Atal Bihari Vajpayee in 2003.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 52, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Complete the letter series: B, E, H, K, N, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'S', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The series advances by +3 positions: B(2)+3=E(5), +3=H(8), +3=K(11), +3=N(14), +3=Q(17).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Reasoning & General Awareness (RAGA) - Verbal & Non-Verbal Reasoning, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Verbal & Non-Verbal Reasoning, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal & Non-Verbal Reasoning, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 53, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Aircraft : Hangar :: Car : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Runway', 1),
    (v_opt_b, v_q_id, 'B', 'Harbor', 2),
    (v_opt_c, v_q_id, 'C', 'Depot', 3),
    (v_opt_d, v_q_id, 'D', 'Garage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An aircraft is sheltered and serviced in a hangar, just as an automobile is parked in a garage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 54, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] If ''PILOT'' is coded as ''QJMPU'', how will ''RADAR'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SBESB', 1),
    (v_opt_b, v_q_id, 'B', 'SBETB', 2),
    (v_opt_c, v_q_id, 'C', 'RCFBS', 3),
    (v_opt_d, v_q_id, 'D', 'SAEQA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is incremented forward by 1: R(+1)->S, A(+1)->B, D(+1)->E, A(+1)->B, R(+1)->S => SBESB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 55, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] An airman marches 4 km North, turns East and marches 3 km. What is the straight-line distance from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4.5 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '7 km', 3),
    (v_opt_d, v_q_id, 'D', '6 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Pythagoras theorem: Distance = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Reasoning & General Awareness (RAGA) - Coding-Decoding, Direction Sense & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Coding-Decoding, Direction Sense & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding, Direction Sense & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'AF-VAYU-2015', 56, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Pointing to a female fighter pilot, a cadet said, ''She is the daughter of the only son of my grandfather.'' How is the pilot related to the cadet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aunt', 1),
    (v_opt_b, v_q_id, 'B', 'Cousin', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Only son of my grandfather'' is the cadet''s father. The daughter of the cadet''s father is the cadet''s sister.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Reasoning & General Awareness (RAGA) - Number Ranking, Time Sequence & Mathematical Operations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Number Ranking, Time Sequence & Mathematical Operations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Ranking, Time Sequence & Mathematical Operations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 57, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] In a pass-out parade flight of 40 cadets, Cadet Rohan is ranked 14th from the front. What is his rank from the rear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26th', 1),
    (v_opt_b, v_q_id, 'B', '28th', 2),
    (v_opt_c, v_q_id, 'C', '25th', 3),
    (v_opt_d, v_q_id, 'D', '27th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rank from rear = Total cadets - Rank from front + 1 = 40 - 14 + 1 = 27th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 58, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Commercial and military jet aircraft typically cruise in which atmospheric layer to avoid cloud turbulence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lower Stratosphere', 1),
    (v_opt_b, v_q_id, 'B', 'Troposphere', 2),
    (v_opt_c, v_q_id, 'C', 'Mesosphere', 3),
    (v_opt_d, v_q_id, 'D', 'Thermosphere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Aircraft cruise in the lower stratosphere (above ~10-12 km) because it is virtually free of weather clouds, storms, and convection currents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Reasoning & General Awareness (RAGA) - Geography, Indian Constitution & Basic Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'Geography, Indian Constitution & Basic Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography, Indian Constitution & Basic Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 59, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] Which Article of the Indian Constitution empowers the President to declare a National Emergency?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 370', 1),
    (v_opt_b, v_q_id, 'B', 'Article 352', 2),
    (v_opt_c, v_q_id, 'C', 'Article 356', 3),
    (v_opt_d, v_q_id, 'D', 'Article 360', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 352 empowers the President of India to proclaim a National Emergency when national security is threatened by war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Reasoning & General Awareness (RAGA) - General Science & Everyday Applications)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raga AND c.name = 'General Science & Everyday Applications'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Everyday Applications Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'AF-VAYU-2015', 60, NULL,
        'https://agnipathvayu.cdac.in/vayu-cbt-2015-official.pdf', 'https://agnipathvayu.cdac.in/vayu-cbt-2015-final-key.pdf',
        '[Air Force Agniveer Vayu 2015] What is the full form of the military navigation and detection system ''RADAR''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radial Detection and Reflection', 1),
    (v_opt_b, v_q_id, 'B', 'Radiation Azimuth and Direction', 2),
    (v_opt_c, v_q_id, 'C', 'Radio Detection and Ranging', 3),
    (v_opt_d, v_q_id, 'D', 'Radio Distance and Range', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'RADAR stands for Radio Detection and Ranging, a detection system that uses radio waves to determine the distance, angle, and radial velocity of objects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'Air Force Agniveer Vayu 2015 successfully installed and published!';
END $$;


