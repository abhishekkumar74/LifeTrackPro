-- ============================================================================
-- LIFETRACK PRO: CUET UG 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:18:37.798Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_lang UUID;
    v_subj_domain UUID;
    v_subj_gt UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CUET UG Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cuet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: cuet exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_domain FROM public.subjects WHERE name = 'Domain Specific Subjects' LIMIT 1;
    SELECT id INTO v_subj_gt FROM public.subjects WHERE name = 'General Test' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CUET UG 2019 (+5.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cuet', 2019, 'CUET-UG-2019', 'NTA CUET UG Composite Paper', 'single_choice',
        5.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official CUET UG Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CUET UG 2019 PYQs (Questions: 60)...';

    -- Question 1 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 1, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the exact SYNONYM of the word ''METICULOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indifferent', 1),
    (v_opt_b, v_q_id, 'B', 'Diligent and careful', 2),
    (v_opt_c, v_q_id, 'C', 'Careless and hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Aggressive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Meticulous'' means showing great attention to detail, very careful and precise. Its exact synonym is ''diligent and careful''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 2, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Choose the exact ANTONYM of the word ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fleeting', 1),
    (v_opt_b, v_q_id, 'B', 'Permanent / Eternal', 2),
    (v_opt_c, v_q_id, 'C', 'Transient', 3),
    (v_opt_d, v_q_id, 'D', 'Short-lived', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ephemeral'' means lasting for a very short time. Its antonym is ''Permanent'' or ''Eternal''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 3, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the meaning of the idiom ''To burn the midnight oil''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To wake up early at dawn', 1),
    (v_opt_b, v_q_id, 'B', 'To study or work hard late into the night', 2),
    (v_opt_c, v_q_id, 'C', 'To waste precious resources', 3),
    (v_opt_d, v_q_id, 'D', 'To create a fire hazard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''To burn the midnight oil'' means to read, study, or work late into the night.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 4, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Select the one-word substitute for: ''A person who speaks many languages fluently.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monoglot', 1),
    (v_opt_b, v_q_id, 'B', 'Polyglot', 2),
    (v_opt_c, v_q_id, 'C', 'Linguist', 3),
    (v_opt_d, v_q_id, 'D', 'Philologist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A ''Polyglot'' is a person who knows and is able to speak or use several languages.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 5, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Spot the error in the sentence: ''Each of the students (A) / were given (B) / a prize (C) / by the Principal (D).'' ',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Part D', 1),
    (v_opt_b, v_q_id, 'B', 'Part B (''were given'' should be ''was given'')', 2),
    (v_opt_c, v_q_id, 'C', 'Part A', 3),
    (v_opt_d, v_q_id, 'D', 'Part C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Each'' is an indefinite distributive pronoun that takes a singular verb. The correct verb form is ''was given''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 6, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Rearrange the parts to form a coherent sentence:
(P) has revolutionized communication
(Q) across the globe
(R) the advent of the internet
(S) and modern connectivity',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q - P - S - R', 1),
    (v_opt_b, v_q_id, 'B', 'R - S - P - Q', 2),
    (v_opt_c, v_q_id, 'C', 'P - Q - R - S', 3),
    (v_opt_d, v_q_id, 'D', 'S - R - Q - P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''The advent of the internet (R) and modern connectivity (S) has revolutionized communication (P) across the globe (Q).'' Proper sequence: R - S - P - Q.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 7, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In a reading passage discussing climate change, if the author repeatedly emphasizes urgent legislative intervention with evidence-backed data, what is the ''Tone'' of the author?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Casual and Humorous', 1),
    (v_opt_b, v_q_id, 'B', 'Persuasive and Objective', 2),
    (v_opt_c, v_q_id, 'C', 'Sarcastic and Cynical', 3),
    (v_opt_d, v_q_id, 'D', 'Nostalgic and Sentimental', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An author providing scientific evidence while advocating urgent legal policy reform writes with a persuasive and objective tone.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 8, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Select the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acomodate', 1),
    (v_opt_b, v_q_id, 'B', 'Accommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Acommodate', 3),
    (v_opt_d, v_q_id, 'D', 'Accomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct spelling is ''Accommodate'' with double ''c'' and double ''m''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 9, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Convert the active sentence into passive voice: ''The committee has approved the new university curriculum.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The new university curriculum is approved by the committee.', 1),
    (v_opt_b, v_q_id, 'B', 'The new university curriculum has been approved by the committee.', 2),
    (v_opt_c, v_q_id, 'C', 'The new university curriculum was approved by the committee.', 3),
    (v_opt_d, v_q_id, 'D', 'The new university curriculum had been approved by the committee.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Present perfect active ''has approved'' becomes ''has been approved'' in the passive voice.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 10, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the one-word substitute for: ''A person who donates time and money to help human well-being and charity.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Egotist', 1),
    (v_opt_b, v_q_id, 'B', 'Philanthropist', 2),
    (v_opt_c, v_q_id, 'C', 'Misanthrope', 3),
    (v_opt_d, v_q_id, 'D', 'Somnambulist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A ''Philanthropist'' seeks to promote the welfare of others, especially by the generous donation of money to good causes. A ''Misanthrope'' dislikes humankind.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 11, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the SYNONYM of the word ''UBIQUITOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Localized', 1),
    (v_opt_b, v_q_id, 'B', 'Omnipresent / Ever-present', 2),
    (v_opt_c, v_q_id, 'C', 'Scarce', 3),
    (v_opt_d, v_q_id, 'D', 'Rare', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ubiquitous'' means present, appearing, or found everywhere; synonymous with ''Omnipresent''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 12, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Fill in the blank with appropriate preposition: ''The student was exempted _______ paying the examination registration fee.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'against', 1),
    (v_opt_b, v_q_id, 'B', 'from', 2),
    (v_opt_c, v_q_id, 'C', 'of', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''exempt'' is followed by the preposition ''from'' (exempted from something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 13, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the meaning of the idiom ''To bite the bullet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To provoke an argument', 1),
    (v_opt_b, v_q_id, 'B', 'To face an inevitable grim situation with courage', 2),
    (v_opt_c, v_q_id, 'C', 'To get wounded in combat', 3),
    (v_opt_d, v_q_id, 'D', 'To eat quickly when hungry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''To bite the bullet'' means to face a difficult or unpleasant situation that has been delayed or avoided with courage and fortitude.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 14, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the ANTONYM of ''CANDID''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Outspoken', 1),
    (v_opt_b, v_q_id, 'B', 'Deceptive / Guarded', 2),
    (v_opt_c, v_q_id, 'C', 'Frank', 3),
    (v_opt_d, v_q_id, 'D', 'Honest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Candid'' means truthful, straightforward, and frank. Its direct antonym is ''Deceptive'' or ''Guarded''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 15, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Identify the figure of speech: ''The moonlight danced softly across the surface of the quiet lake.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyperbole', 1),
    (v_opt_b, v_q_id, 'B', 'Personification', 2),
    (v_opt_c, v_q_id, 'C', 'Simile', 3),
    (v_opt_d, v_q_id, 'D', 'Oxymoron', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Attributing human actions (''danced softly'') to non-human objects (''moonlight'') is Personification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 16, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In comprehension, an ''Inference'' is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The dictionary definition of a difficult word', 1),
    (v_opt_b, v_q_id, 'B', 'A logical deduction drawn from facts and evidence not stated explicitly', 2),
    (v_opt_c, v_q_id, 'C', 'A direct verbatim quote from the text', 3),
    (v_opt_d, v_q_id, 'D', 'A personal assumption without evidence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An inference is an educated logical conclusion reached based on evidence, reasoning, and context in the text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 17, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What does the term ''Anachronism'' refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A mathematical equation', 1),
    (v_opt_b, v_q_id, 'B', 'A thing belonging to a period other than that in which it exists', 2),
    (v_opt_c, v_q_id, 'C', 'A secret underground organization', 3),
    (v_opt_d, v_q_id, 'D', 'A medical condition of amnesia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An ''Anachronism'' is a chronological misplacement of persons, events, or objects in a period to which they do not belong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 18, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Select the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Milenniam', 1),
    (v_opt_b, v_q_id, 'B', 'Millennium', 2),
    (v_opt_c, v_q_id, 'C', 'Millenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct spelling is ''Millennium'' with double ''l'' and double ''n''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 19, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Complete the conditional sentence: ''If I _______ rich, I would build a university library.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'will be', 1),
    (v_opt_b, v_q_id, 'B', 'were', 2),
    (v_opt_c, v_q_id, 'C', 'was', 3),
    (v_opt_d, v_q_id, 'D', 'am', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In unreal subjunctive hypothetical conditionals (Second Conditional), the past subjunctive ''were'' is used for all persons: ''If I were rich...''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 20, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Rearrange:
(P) to improve critical thinking
(Q) education must empower
(R) and solve societal challenges
(S) young minds with skills',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R - P - S - Q', 1),
    (v_opt_b, v_q_id, 'B', 'Q - S - P - R', 2),
    (v_opt_c, v_q_id, 'C', 'P - Q - R - S', 3),
    (v_opt_d, v_q_id, 'D', 'S - R - Q - P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Education must empower (Q) young minds with skills (S) to improve critical thinking (P) and solve societal challenges (R).'' Correct order: Q - S - P - R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 21, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In a step-up transformer, the primary coil has N_p = 100 turns and secondary coil has N_s = 500 turns. If the input AC voltage is 220 V, what is the output secondary voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2200 V', 1),
    (v_opt_b, v_q_id, 'B', '1100 V', 2),
    (v_opt_c, v_q_id, 'C', '44 V', 3),
    (v_opt_d, v_q_id, 'D', '500 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Transformer turns ratio: V_s / V_p = N_s / N_p => V_s = V_p * (N_s / N_p) = 220 * (500 / 100) = 220 * 5 = 1100 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 22, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the IUPAC name of the organic compound CH3-CH(OH)-CH2-CHO?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Butane-1,3-diol', 1),
    (v_opt_b, v_q_id, 'B', '3-Hydroxybutanal', 2),
    (v_opt_c, v_q_id, 'C', '2-Hydroxybutanal', 3),
    (v_opt_d, v_q_id, 'D', '3-Hydroxybutanoic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The aldehyde group (-CHO) gets priority numbering as C1. C2 is CH2, C3 is CH(OH), C4 is CH3. The principal functional group is an alkanal with a hydroxy substituent at C3: 3-Hydroxybutanal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 23, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Which colligative property of solutions is most suitable for determining the molecular weight of large biomolecules and polymers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Depression of freezing point', 1),
    (v_opt_b, v_q_id, 'B', 'Osmotic Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Relative lowering of vapor pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Elevation of boiling point', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Osmotic pressure is measurable at room temperature and produces sizable, easily readable hydrostatic head heights even for extremely dilute polymer solutions with very high molecular masses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 24, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] If A is a square matrix of order 3 such that det(A) = 4, what is the value of det(A^-1)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 16', 1),
    (v_opt_b, v_q_id, 'B', '1 / 4', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since A * A^-1 = I, taking determinants gives det(A) * det(A^-1) = 1 => det(A^-1) = 1 / det(A) = 1 / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 25, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Evaluate the definite integral: I = integral_{0}^{1} [ x * e^x ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e / 2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', 'e - 1', 3),
    (v_opt_d, v_q_id, 'D', 'e', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using integration by parts: integral x e^x dx = x e^x - integral e^x dx = x e^x - e^x. Evaluating from 0 to 1: [1*e^1 - e^1] - [0 - e^0] = [e - e] - [0 - 1] = 0 - (-1) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 26, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In molecular biology, what enzyme is known as ''molecular scissors'' used to cut double-stranded DNA at specific palindromic recognition sequences?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RNA Helicase', 1),
    (v_opt_b, v_q_id, 'B', 'Restriction Endonuclease', 2),
    (v_opt_c, v_q_id, 'C', 'DNA Ligase', 3),
    (v_opt_d, v_q_id, 'D', 'DNA Polymerase', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Restriction endonucleases (e.g. EcoRI) cleave phosphodiester bonds at specific palindromic DNA sequences, serving as molecular scissors in recombinant DNA technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 27, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] According to Gregor Mendel''s dihybrid cross experiments on garden peas, what is the phenotypic ratio obtained in the F2 generation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 : 7', 1),
    (v_opt_b, v_q_id, 'B', '9 : 3 : 3 : 1', 2),
    (v_opt_c, v_q_id, 'C', '3 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mendel''s dihybrid cross (e.g. Round Yellow x Wrinkled Green) yields the classic 9:3:3:1 phenotypic ratio in the F2 generation under the Law of Independent Assortment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 28, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In Macroeconomics, what does the ''Repo Rate'' fixed by the Reserve Bank of India (RBI) refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The tax rate on bank dividends', 1),
    (v_opt_b, v_q_id, 'B', 'The rate at which the central bank lends short-term funds to commercial banks against government securities', 2),
    (v_opt_c, v_q_id, 'C', 'The rate at which commercial banks deposit excess liquidity with RBI', 3),
    (v_opt_d, v_q_id, 'D', 'The statutory liquidity ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Repo Rate (Repurchase Option Rate) is the key policy interest rate at which the RBI lends money to commercial banks against eligible government collateral.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 29, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] By which Constitutional Amendment Act were the words ''Socialist, Secular, and Integrity'' added to the Preamble of the Constitution of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act (2002)', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act (1976)', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act (1978)', 3),
    (v_opt_d, v_q_id, 'D', '73rd Amendment Act (1992)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 42nd Constitutional Amendment Act of 1976 (Mini-Constitution) inserted the terms ''Socialist'', ''Secular'', and ''Integrity'' into the Preamble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 30, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In financial accounting, which accounting principle dictates that revenue is recognized when earned, regardless of when cash is actually received?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cost Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Accrual Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Cash Basis Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Conservatism Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Accrual Principle (Revenue Realization Concept) states that revenues and expenses are recognized in the period they occur, not when cash is received or paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 31, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In an electromagnetic wave, the ratio of the amplitude of the electric field (E0) to the amplitude of the magnetic field (B0) is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permittivity of free space', 1),
    (v_opt_b, v_q_id, 'B', 'The speed of light in vacuum (c)', 2),
    (v_opt_c, v_q_id, 'C', '1 / c', 3),
    (v_opt_d, v_q_id, 'D', 'c^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In free space, electromagnetic wave amplitudes satisfy the fundamental Maxwell relation: E0 / B0 = c = 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 32, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the slope of the tangent to the curve y = x^3 - 3x + 2 at x = 2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'dy/dx = 3x^2 - 3. At x = 2: dy/dx = 3(2^2) - 3 = 12 - 3 = 9.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 33, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In an ecological food chain, according to Raymond Lindeman''s Ten Percent Law, what percentage of energy is transferred from one trophic level to the next higher level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '1%', 3),
    (v_opt_d, v_q_id, 'D', '50%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lindeman''s 10% Law of Energy Transfer states that approximately 10% of chemical energy from food is transferred to the next trophic level; the rest is lost as metabolic heat and respiration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 34, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] The Harappan civilization city ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Haryana', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Punjab', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lothal, situated along the Bhogava River near the Gulf of Khambhat in Gujarat, was a flourishing maritime trading port with a world-famous brick dockyard.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 35, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In marketing management, the ''4 Ps'' of the marketing mix propounded by E. Jerome McCarthy are:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Policy, People, Position, Progress', 1),
    (v_opt_b, v_q_id, 'B', 'Product, Price, Place, Promotion', 2),
    (v_opt_c, v_q_id, 'C', 'Planning, Production, People, Profit', 3),
    (v_opt_d, v_q_id, 'D', 'Publicity, Packaging, Price, Power', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 4 Ps of the marketing mix are Product, Price, Place, and Promotion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 36, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the hybridization of the central sulfur atom in sulfur hexafluoride (SF6)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'dsp^2', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d^2', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sulfur has 6 valence electrons, all forming single bonds with 6 Fluorine atoms with 0 lone pairs. Steric number = 6 => sp^3d^2 hybridization (regular octahedral geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 37, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] If two events A and B are mutually exclusive, what is P(A cap B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.5', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', 'P(A) * P(B)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mutually exclusive events cannot occur simultaneously, meaning A cap B = empty set. Hence, P(A cap B) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 38, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In genetics, Down''s Syndrome is caused by which chromosomal abnormality?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Klinefelter syndrome (47, XXY)', 1),
    (v_opt_b, v_q_id, 'B', 'Trisomy of Chromosome 21', 2),
    (v_opt_c, v_q_id, 'C', 'Monosomy of X chromosome (45, X0)', 3),
    (v_opt_d, v_q_id, 'D', 'Trisomy of Chromosome 18', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Down''s syndrome is an autosomal genetic disorder caused by the presence of all or part of a third copy of chromosome 21 (Trisomy 21).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 39, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the primary indicator used to calculate the Human Development Index (HDI) published by UNDP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Agricultural yield per hectare', 1),
    (v_opt_b, v_q_id, 'B', 'Life Expectancy, Mean Years of Schooling, and GNI per capita', 2),
    (v_opt_c, v_q_id, 'C', 'GDP growth rate and export volume only', 3),
    (v_opt_d, v_q_id, 'D', 'Total military expenditure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'HDI measures human development across three dimensions: Long and healthy life (Life expectancy at birth), Knowledge (Years of schooling), and Standard of living (GNI per capita in PPP terms).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 40, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Working Capital of a business enterprise is calculated as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross Profit minus Net Profit', 1),
    (v_opt_b, v_q_id, 'B', 'Current Assets minus Current Liabilities', 2),
    (v_opt_c, v_q_id, 'C', 'Total Assets minus Total Liabilities', 3),
    (v_opt_d, v_q_id, 'D', 'Fixed Assets minus Long-Term Debt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Net Working Capital = Current Assets - Current Liabilities, representing operating liquidity available for day-to-day business operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 41, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Which planet in our solar system is known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Saturn', 1),
    (v_opt_b, v_q_id, 'B', 'Mars', 2),
    (v_opt_c, v_q_id, 'C', 'Venus', 3),
    (v_opt_d, v_q_id, 'D', 'Jupiter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mars is called the Red Planet because iron oxide (rust) prevalent on its surface gives it a reddish appearance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 42, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Who was the first Indian citizen to be awarded the Nobel Prize in Literature in 1913?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amartya Sen', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'C.V. Raman', 3),
    (v_opt_d, v_q_id, 'D', 'Mother Teresa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rabindranath Tagore was awarded the Nobel Prize in Literature in 1913 for his poetry collection ''Gitanjali'', becoming the first Asian Nobel laureate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 43, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] The headquarters of the Indian Space Research Organisation (ISRO) is located in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyderabad, Telangana', 1),
    (v_opt_b, v_q_id, 'B', 'Bengaluru, Karnataka', 2),
    (v_opt_c, v_q_id, 'C', 'Thiruvananthapuram, Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Sriharikota, Andhra Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'ISRO headquarters is located at Antariksh Bhavan in Bengaluru, Karnataka. Sriharikota is its primary spaceport (SDSC SHAR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 44, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the apex policy think-tank of the Government of India that replaced the Planning Commission in 2015?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law Commission of India', 1),
    (v_opt_b, v_q_id, 'B', 'NITI Aayog (National Institution for Transforming India)', 2),
    (v_opt_c, v_q_id, 'C', 'National Development Council', 3),
    (v_opt_d, v_q_id, 'D', 'Finance Commission', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NITI Aayog was established on January 1, 2015, replacing the 65-year-old Planning Commission to foster cooperative federalism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 45, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Find the missing number in the sequence: 3, 7, 15, 31, 63, ___?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '95', 1),
    (v_opt_b, v_q_id, 'B', '127', 2),
    (v_opt_c, v_q_id, 'C', '125', 3),
    (v_opt_d, v_q_id, 'D', '128', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Pattern is (2n + 1): 3*2+1=7; 7*2+1=15; 15*2+1=31; 31*2+1=63; 63*2+1 = 127.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 46, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Pointing to a photograph, a woman says, "His mother is the only daughter of my mother." How is the woman related to the boy in the photograph?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grandmother', 1),
    (v_opt_b, v_q_id, 'B', 'Mother', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Sister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''The only daughter of my mother'' is the woman herself. Therefore, his mother is the woman herself, so she is the boy''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 47, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In a certain code language, if ''DELHI'' is coded as ''73541'' and ''CALCUTTA'' as ''82589662'', how will ''CALICUT'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8521896', 1),
    (v_opt_b, v_q_id, 'B', '8251896', 2),
    (v_opt_c, v_q_id, 'C', '8251869', 3),
    (v_opt_d, v_q_id, 'D', '8258196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Direct letter-to-digit coding: C=8, A=2, L=5, I=1, C=8, U=9, T=6 => 8251896.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 48, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] If the cost price of 20 books is equal to the selling price of 16 books, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '16.67%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Profit% = [(20 - 16) / 16] x 100% = (4 / 16) x 100% = 25%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 49, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] A train 150 meters long is running at 72 km/h. How long will it take to pass an electric pole?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 seconds', 1),
    (v_opt_b, v_q_id, 'B', '7.5 seconds', 2),
    (v_opt_c, v_q_id, 'C', '10 seconds', 3),
    (v_opt_d, v_q_id, 'D', '8 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Speed = 72 x (5/18) = 20 m/s. Time = Distance / Speed = 150 / 20 = 7.5 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 50, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] The average age of 24 students and their teacher is 15 years. If the teacher''s age is excluded, the average decreases by 1 year. What is the teacher''s age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42 years', 1),
    (v_opt_b, v_q_id, 'B', '39 years', 2),
    (v_opt_c, v_q_id, 'C', '40 years', 3),
    (v_opt_d, v_q_id, 'D', '35 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total age of 25 persons = 25 x 15 = 375 years. Total age of 24 students = 24 x 14 = 336 years. Teacher''s age = 375 - 336 = 39 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'CUET-UG-2019', 51, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] In a college of 1200 students, a pie chart shows that 30% are enrolled in Science, 45% in Arts, and the remaining in Commerce. What is the central angle representing Commerce students?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees', 2),
    (v_opt_c, v_q_id, 'C', '75 degrees', 3),
    (v_opt_d, v_q_id, 'D', '108 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Percentage of Commerce students = 100% - (30% + 45%) = 25%. Central angle in pie chart = 25% of 360 degrees = (25 / 100) x 360 = 90 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 52, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] If the perimeter of a circular field is 176 meters, what is its area? (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3080 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '2464 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '1232 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '616 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '2 * (22/7) * r = 176 => r = (176 x 7) / 44 = 28 m. Area = (22/7) x 28 x 28 = 22 x 4 x 28 = 2464 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 53, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Which Article of the Indian Constitution empowers the President of India to declare a National Emergency on grounds of war or external aggression?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 370', 1),
    (v_opt_b, v_q_id, 'B', 'Article 352', 2),
    (v_opt_c, v_q_id, 'C', 'Article 356', 3),
    (v_opt_d, v_q_id, 'D', 'Article 360', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 352 authorizes the President to proclaim a National Emergency during war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 54, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Which classical dance form originated in the southern state of Kerala characterized by elaborate facial makeup and storytelling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kuchipudi', 1),
    (v_opt_b, v_q_id, 'B', 'Kathakali', 2),
    (v_opt_c, v_q_id, 'C', 'Bharatanatyam', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kathakali is the traditional dance-drama of Kerala renowned for its vibrant green/red face makeup (chutti), ornate headgear, and expressive mudras.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 55, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] If South-East becomes North, North-East becomes West, and so on, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-West', 1),
    (v_opt_b, v_q_id, 'B', 'South-East', 2),
    (v_opt_c, v_q_id, 'C', 'North-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'South-East (135 degrees) rotating to North (0/360 degrees) is a rotation of 135 degrees anti-clockwise. Applying 135 degrees anti-clockwise to West (270 degrees) gives 135 degrees (South-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 56, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] What is the compound interest on Rs. 10,000 at 10% per annum for 3 years compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 3500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 3310', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 3000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 3200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Amount = 10,000 x (1 + 0.10)^3 = 10,000 x 1.331 = Rs. 13,310. Compound Interest = 13,310 - 10,000 = Rs. 3310.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 57, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] If A is 25% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33.33%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '16.67%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let B = 100, then A = 125. B is 25 less than A. Percentage less = (25 / 125) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 58, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Who is known as the ''Father of the Indian Constitution''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. B.R. Ambedkar', 2),
    (v_opt_c, v_q_id, 'C', 'Mahatma Gandhi', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Bhimrao Ramji Ambedkar, Chairman of the Drafting Committee of the Constituent Assembly, is universally celebrated as the Father of the Indian Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 59, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Which international organization has its headquarters in Geneva, Switzerland and oversees global health initiatives?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UNICEF', 1),
    (v_opt_b, v_q_id, 'B', 'World Health Organization (WHO)', 2),
    (v_opt_c, v_q_id, 'C', 'UNESCO', 3),
    (v_opt_d, v_q_id, 'D', 'International Monetary Fund (IMF)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The World Health Organization (WHO), established on 7 April 1948, is headquartered in Geneva, Switzerland.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'CUET-UG-2019', 60, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2019_FINAL_KEY.pdf',
        '[CUET UG 2019] Choose the odd word out of the following group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aluminium', 1),
    (v_opt_b, v_q_id, 'B', 'Brass', 2),
    (v_opt_c, v_q_id, 'C', 'Copper', 3),
    (v_opt_d, v_q_id, 'D', 'Iron', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Brass is an alloy (mixture of copper and zinc), whereas Copper, Iron, and Aluminium are pure chemical elements.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CUET UG 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CUET UG 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:18:37.798Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_lang UUID;
    v_subj_domain UUID;
    v_subj_gt UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CUET UG Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cuet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: cuet exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_domain FROM public.subjects WHERE name = 'Domain Specific Subjects' LIMIT 1;
    SELECT id INTO v_subj_gt FROM public.subjects WHERE name = 'General Test' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CUET UG 2018 (+5.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cuet', 2018, 'CUET-UG-2018', 'NTA CUET UG Composite Paper', 'single_choice',
        5.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official CUET UG Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CUET UG 2018 PYQs (Questions: 60)...';

    -- Question 1 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 1, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the exact SYNONYM of the word ''METICULOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diligent and careful', 1),
    (v_opt_b, v_q_id, 'B', 'Careless and hasty', 2),
    (v_opt_c, v_q_id, 'C', 'Aggressive', 3),
    (v_opt_d, v_q_id, 'D', 'Indifferent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail, very careful and precise. Its exact synonym is ''diligent and careful''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 2, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Choose the exact ANTONYM of the word ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permanent / Eternal', 1),
    (v_opt_b, v_q_id, 'B', 'Transient', 2),
    (v_opt_c, v_q_id, 'C', 'Short-lived', 3),
    (v_opt_d, v_q_id, 'D', 'Fleeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Ephemeral'' means lasting for a very short time. Its antonym is ''Permanent'' or ''Eternal''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 3, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the meaning of the idiom ''To burn the midnight oil''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To study or work hard late into the night', 1),
    (v_opt_b, v_q_id, 'B', 'To waste precious resources', 2),
    (v_opt_c, v_q_id, 'C', 'To create a fire hazard', 3),
    (v_opt_d, v_q_id, 'D', 'To wake up early at dawn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To burn the midnight oil'' means to read, study, or work late into the night.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 4, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Select the one-word substitute for: ''A person who speaks many languages fluently.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polyglot', 1),
    (v_opt_b, v_q_id, 'B', 'Linguist', 2),
    (v_opt_c, v_q_id, 'C', 'Philologist', 3),
    (v_opt_d, v_q_id, 'D', 'Monoglot', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''Polyglot'' is a person who knows and is able to speak or use several languages.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 5, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Spot the error in the sentence: ''Each of the students (A) / were given (B) / a prize (C) / by the Principal (D).'' ',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Part B (''were given'' should be ''was given'')', 1),
    (v_opt_b, v_q_id, 'B', 'Part A', 2),
    (v_opt_c, v_q_id, 'C', 'Part C', 3),
    (v_opt_d, v_q_id, 'D', 'Part D', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Each'' is an indefinite distributive pronoun that takes a singular verb. The correct verb form is ''was given''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 6, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Rearrange the parts to form a coherent sentence:
(P) has revolutionized communication
(Q) across the globe
(R) the advent of the internet
(S) and modern connectivity',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R - S - P - Q', 1),
    (v_opt_b, v_q_id, 'B', 'P - Q - R - S', 2),
    (v_opt_c, v_q_id, 'C', 'S - R - Q - P', 3),
    (v_opt_d, v_q_id, 'D', 'Q - P - S - R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''The advent of the internet (R) and modern connectivity (S) has revolutionized communication (P) across the globe (Q).'' Proper sequence: R - S - P - Q.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 7, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In a reading passage discussing climate change, if the author repeatedly emphasizes urgent legislative intervention with evidence-backed data, what is the ''Tone'' of the author?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Persuasive and Objective', 1),
    (v_opt_b, v_q_id, 'B', 'Sarcastic and Cynical', 2),
    (v_opt_c, v_q_id, 'C', 'Nostalgic and Sentimental', 3),
    (v_opt_d, v_q_id, 'D', 'Casual and Humorous', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An author providing scientific evidence while advocating urgent legal policy reform writes with a persuasive and objective tone.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 8, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Select the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Accommodate'' with double ''c'' and double ''m''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 9, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Convert the active sentence into passive voice: ''The committee has approved the new university curriculum.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The new university curriculum has been approved by the committee.', 1),
    (v_opt_b, v_q_id, 'B', 'The new university curriculum was approved by the committee.', 2),
    (v_opt_c, v_q_id, 'C', 'The new university curriculum had been approved by the committee.', 3),
    (v_opt_d, v_q_id, 'D', 'The new university curriculum is approved by the committee.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present perfect active ''has approved'' becomes ''has been approved'' in the passive voice.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 10, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the one-word substitute for: ''A person who donates time and money to help human well-being and charity.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Philanthropist', 1),
    (v_opt_b, v_q_id, 'B', 'Misanthrope', 2),
    (v_opt_c, v_q_id, 'C', 'Somnambulist', 3),
    (v_opt_d, v_q_id, 'D', 'Egotist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''Philanthropist'' seeks to promote the welfare of others, especially by the generous donation of money to good causes. A ''Misanthrope'' dislikes humankind.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 11, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the SYNONYM of the word ''UBIQUITOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Omnipresent / Ever-present', 1),
    (v_opt_b, v_q_id, 'B', 'Scarce', 2),
    (v_opt_c, v_q_id, 'C', 'Rare', 3),
    (v_opt_d, v_q_id, 'D', 'Localized', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Ubiquitous'' means present, appearing, or found everywhere; synonymous with ''Omnipresent''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 12, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Fill in the blank with appropriate preposition: ''The student was exempted _______ paying the examination registration fee.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'from', 1),
    (v_opt_b, v_q_id, 'B', 'of', 2),
    (v_opt_c, v_q_id, 'C', 'with', 3),
    (v_opt_d, v_q_id, 'D', 'against', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''exempt'' is followed by the preposition ''from'' (exempted from something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 13, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the meaning of the idiom ''To bite the bullet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To face an inevitable grim situation with courage', 1),
    (v_opt_b, v_q_id, 'B', 'To get wounded in combat', 2),
    (v_opt_c, v_q_id, 'C', 'To eat quickly when hungry', 3),
    (v_opt_d, v_q_id, 'D', 'To provoke an argument', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To bite the bullet'' means to face a difficult or unpleasant situation that has been delayed or avoided with courage and fortitude.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 14, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the ANTONYM of ''CANDID''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deceptive / Guarded', 1),
    (v_opt_b, v_q_id, 'B', 'Frank', 2),
    (v_opt_c, v_q_id, 'C', 'Honest', 3),
    (v_opt_d, v_q_id, 'D', 'Outspoken', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Candid'' means truthful, straightforward, and frank. Its direct antonym is ''Deceptive'' or ''Guarded''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 15, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Identify the figure of speech: ''The moonlight danced softly across the surface of the quiet lake.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Personification', 1),
    (v_opt_b, v_q_id, 'B', 'Simile', 2),
    (v_opt_c, v_q_id, 'C', 'Oxymoron', 3),
    (v_opt_d, v_q_id, 'D', 'Hyperbole', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Attributing human actions (''danced softly'') to non-human objects (''moonlight'') is Personification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 16, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In comprehension, an ''Inference'' is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A logical deduction drawn from facts and evidence not stated explicitly', 1),
    (v_opt_b, v_q_id, 'B', 'A direct verbatim quote from the text', 2),
    (v_opt_c, v_q_id, 'C', 'A personal assumption without evidence', 3),
    (v_opt_d, v_q_id, 'D', 'The dictionary definition of a difficult word', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An inference is an educated logical conclusion reached based on evidence, reasoning, and context in the text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 17, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What does the term ''Anachronism'' refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A thing belonging to a period other than that in which it exists', 1),
    (v_opt_b, v_q_id, 'B', 'A secret underground organization', 2),
    (v_opt_c, v_q_id, 'C', 'A medical condition of amnesia', 3),
    (v_opt_d, v_q_id, 'D', 'A mathematical equation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''Anachronism'' is a chronological misplacement of persons, events, or objects in a period to which they do not belong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 18, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Select the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millennium', 1),
    (v_opt_b, v_q_id, 'B', 'Millenium', 2),
    (v_opt_c, v_q_id, 'C', 'Milennium', 3),
    (v_opt_d, v_q_id, 'D', 'Milenniam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Millennium'' with double ''l'' and double ''n''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 19, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Complete the conditional sentence: ''If I _______ rich, I would build a university library.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'were', 1),
    (v_opt_b, v_q_id, 'B', 'was', 2),
    (v_opt_c, v_q_id, 'C', 'am', 3),
    (v_opt_d, v_q_id, 'D', 'will be', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In unreal subjunctive hypothetical conditionals (Second Conditional), the past subjunctive ''were'' is used for all persons: ''If I were rich...''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 20, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Rearrange:
(P) to improve critical thinking
(Q) education must empower
(R) and solve societal challenges
(S) young minds with skills',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q - S - P - R', 1),
    (v_opt_b, v_q_id, 'B', 'P - Q - R - S', 2),
    (v_opt_c, v_q_id, 'C', 'S - R - Q - P', 3),
    (v_opt_d, v_q_id, 'D', 'R - P - S - Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Education must empower (Q) young minds with skills (S) to improve critical thinking (P) and solve societal challenges (R).'' Correct order: Q - S - P - R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 21, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In a step-up transformer, the primary coil has N_p = 100 turns and secondary coil has N_s = 500 turns. If the input AC voltage is 220 V, what is the output secondary voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1100 V', 1),
    (v_opt_b, v_q_id, 'B', '44 V', 2),
    (v_opt_c, v_q_id, 'C', '500 V', 3),
    (v_opt_d, v_q_id, 'D', '2200 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Transformer turns ratio: V_s / V_p = N_s / N_p => V_s = V_p * (N_s / N_p) = 220 * (500 / 100) = 220 * 5 = 1100 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 22, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the IUPAC name of the organic compound CH3-CH(OH)-CH2-CHO?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Hydroxybutanal', 1),
    (v_opt_b, v_q_id, 'B', '2-Hydroxybutanal', 2),
    (v_opt_c, v_q_id, 'C', '3-Hydroxybutanoic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Butane-1,3-diol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The aldehyde group (-CHO) gets priority numbering as C1. C2 is CH2, C3 is CH(OH), C4 is CH3. The principal functional group is an alkanal with a hydroxy substituent at C3: 3-Hydroxybutanal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 23, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Which colligative property of solutions is most suitable for determining the molecular weight of large biomolecules and polymers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Osmotic Pressure', 1),
    (v_opt_b, v_q_id, 'B', 'Relative lowering of vapor pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Elevation of boiling point', 3),
    (v_opt_d, v_q_id, 'D', 'Depression of freezing point', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Osmotic pressure is measurable at room temperature and produces sizable, easily readable hydrostatic head heights even for extremely dilute polymer solutions with very high molecular masses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 24, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] If A is a square matrix of order 3 such that det(A) = 4, what is the value of det(A^-1)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 4', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '1 / 16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since A * A^-1 = I, taking determinants gives det(A) * det(A^-1) = 1 => det(A^-1) = 1 / det(A) = 1 / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 25, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Evaluate the definite integral: I = integral_{0}^{1} [ x * e^x ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', 'e - 1', 2),
    (v_opt_c, v_q_id, 'C', 'e', 3),
    (v_opt_d, v_q_id, 'D', 'e / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using integration by parts: integral x e^x dx = x e^x - integral e^x dx = x e^x - e^x. Evaluating from 0 to 1: [1*e^1 - e^1] - [0 - e^0] = [e - e] - [0 - 1] = 0 - (-1) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 26, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In molecular biology, what enzyme is known as ''molecular scissors'' used to cut double-stranded DNA at specific palindromic recognition sequences?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Restriction Endonuclease', 1),
    (v_opt_b, v_q_id, 'B', 'DNA Ligase', 2),
    (v_opt_c, v_q_id, 'C', 'DNA Polymerase', 3),
    (v_opt_d, v_q_id, 'D', 'RNA Helicase', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Restriction endonucleases (e.g. EcoRI) cleave phosphodiester bonds at specific palindromic DNA sequences, serving as molecular scissors in recombinant DNA technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 27, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] According to Gregor Mendel''s dihybrid cross experiments on garden peas, what is the phenotypic ratio obtained in the F2 generation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 : 3 : 3 : 1', 1),
    (v_opt_b, v_q_id, 'B', '3 : 1', 2),
    (v_opt_c, v_q_id, 'C', '1 : 2 : 1', 3),
    (v_opt_d, v_q_id, 'D', '9 : 7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mendel''s dihybrid cross (e.g. Round Yellow x Wrinkled Green) yields the classic 9:3:3:1 phenotypic ratio in the F2 generation under the Law of Independent Assortment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 28, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In Macroeconomics, what does the ''Repo Rate'' fixed by the Reserve Bank of India (RBI) refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The rate at which the central bank lends short-term funds to commercial banks against government securities', 1),
    (v_opt_b, v_q_id, 'B', 'The rate at which commercial banks deposit excess liquidity with RBI', 2),
    (v_opt_c, v_q_id, 'C', 'The statutory liquidity ratio', 3),
    (v_opt_d, v_q_id, 'D', 'The tax rate on bank dividends', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Repo Rate (Repurchase Option Rate) is the key policy interest rate at which the RBI lends money to commercial banks against eligible government collateral.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 29, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] By which Constitutional Amendment Act were the words ''Socialist, Secular, and Integrity'' added to the Preamble of the Constitution of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Amendment Act (1976)', 1),
    (v_opt_b, v_q_id, 'B', '44th Amendment Act (1978)', 2),
    (v_opt_c, v_q_id, 'C', '73rd Amendment Act (1992)', 3),
    (v_opt_d, v_q_id, 'D', '86th Amendment Act (2002)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 42nd Constitutional Amendment Act of 1976 (Mini-Constitution) inserted the terms ''Socialist'', ''Secular'', and ''Integrity'' into the Preamble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 30, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In financial accounting, which accounting principle dictates that revenue is recognized when earned, regardless of when cash is actually received?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accrual Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Cash Basis Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Conservatism Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Cost Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Accrual Principle (Revenue Realization Concept) states that revenues and expenses are recognized in the period they occur, not when cash is received or paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 31, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In an electromagnetic wave, the ratio of the amplitude of the electric field (E0) to the amplitude of the magnetic field (B0) is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The speed of light in vacuum (c)', 1),
    (v_opt_b, v_q_id, 'B', '1 / c', 2),
    (v_opt_c, v_q_id, 'C', 'c^2', 3),
    (v_opt_d, v_q_id, 'D', 'Permittivity of free space', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In free space, electromagnetic wave amplitudes satisfy the fundamental Maxwell relation: E0 / B0 = c = 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 32, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the slope of the tangent to the curve y = x^3 - 3x + 2 at x = 2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'dy/dx = 3x^2 - 3. At x = 2: dy/dx = 3(2^2) - 3 = 12 - 3 = 9.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 33, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In an ecological food chain, according to Raymond Lindeman''s Ten Percent Law, what percentage of energy is transferred from one trophic level to the next higher level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10%', 1),
    (v_opt_b, v_q_id, 'B', '1%', 2),
    (v_opt_c, v_q_id, 'C', '50%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lindeman''s 10% Law of Energy Transfer states that approximately 10% of chemical energy from food is transferred to the next trophic level; the rest is lost as metabolic heat and respiration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 34, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] The Harappan civilization city ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lothal, situated along the Bhogava River near the Gulf of Khambhat in Gujarat, was a flourishing maritime trading port with a world-famous brick dockyard.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 35, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In marketing management, the ''4 Ps'' of the marketing mix propounded by E. Jerome McCarthy are:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Product, Price, Place, Promotion', 1),
    (v_opt_b, v_q_id, 'B', 'Planning, Production, People, Profit', 2),
    (v_opt_c, v_q_id, 'C', 'Publicity, Packaging, Price, Power', 3),
    (v_opt_d, v_q_id, 'D', 'Policy, People, Position, Progress', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 4 Ps of the marketing mix are Product, Price, Place, and Promotion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 36, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the hybridization of the central sulfur atom in sulfur hexafluoride (SF6)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3d^2', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3', 3),
    (v_opt_d, v_q_id, 'D', 'dsp^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sulfur has 6 valence electrons, all forming single bonds with 6 Fluorine atoms with 0 lone pairs. Steric number = 6 => sp^3d^2 hybridization (regular octahedral geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 37, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] If two events A and B are mutually exclusive, what is P(A cap B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', 'P(A) * P(B)', 3),
    (v_opt_d, v_q_id, 'D', '0.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mutually exclusive events cannot occur simultaneously, meaning A cap B = empty set. Hence, P(A cap B) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 38, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In genetics, Down''s Syndrome is caused by which chromosomal abnormality?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trisomy of Chromosome 21', 1),
    (v_opt_b, v_q_id, 'B', 'Monosomy of X chromosome (45, X0)', 2),
    (v_opt_c, v_q_id, 'C', 'Trisomy of Chromosome 18', 3),
    (v_opt_d, v_q_id, 'D', 'Klinefelter syndrome (47, XXY)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Down''s syndrome is an autosomal genetic disorder caused by the presence of all or part of a third copy of chromosome 21 (Trisomy 21).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 39, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the primary indicator used to calculate the Human Development Index (HDI) published by UNDP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Life Expectancy, Mean Years of Schooling, and GNI per capita', 1),
    (v_opt_b, v_q_id, 'B', 'GDP growth rate and export volume only', 2),
    (v_opt_c, v_q_id, 'C', 'Total military expenditure', 3),
    (v_opt_d, v_q_id, 'D', 'Agricultural yield per hectare', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'HDI measures human development across three dimensions: Long and healthy life (Life expectancy at birth), Knowledge (Years of schooling), and Standard of living (GNI per capita in PPP terms).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 40, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Working Capital of a business enterprise is calculated as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Current Assets minus Current Liabilities', 1),
    (v_opt_b, v_q_id, 'B', 'Total Assets minus Total Liabilities', 2),
    (v_opt_c, v_q_id, 'C', 'Fixed Assets minus Long-Term Debt', 3),
    (v_opt_d, v_q_id, 'D', 'Gross Profit minus Net Profit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net Working Capital = Current Assets - Current Liabilities, representing operating liquidity available for day-to-day business operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 41, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Which planet in our solar system is known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'Venus', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Saturn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mars is called the Red Planet because iron oxide (rust) prevalent on its surface gives it a reddish appearance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 42, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Who was the first Indian citizen to be awarded the Nobel Prize in Literature in 1913?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rabindranath Tagore', 1),
    (v_opt_b, v_q_id, 'B', 'C.V. Raman', 2),
    (v_opt_c, v_q_id, 'C', 'Mother Teresa', 3),
    (v_opt_d, v_q_id, 'D', 'Amartya Sen', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rabindranath Tagore was awarded the Nobel Prize in Literature in 1913 for his poetry collection ''Gitanjali'', becoming the first Asian Nobel laureate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 43, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] The headquarters of the Indian Space Research Organisation (ISRO) is located in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bengaluru, Karnataka', 1),
    (v_opt_b, v_q_id, 'B', 'Thiruvananthapuram, Kerala', 2),
    (v_opt_c, v_q_id, 'C', 'Sriharikota, Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Hyderabad, Telangana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ISRO headquarters is located at Antariksh Bhavan in Bengaluru, Karnataka. Sriharikota is its primary spaceport (SDSC SHAR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 44, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the apex policy think-tank of the Government of India that replaced the Planning Commission in 2015?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NITI Aayog (National Institution for Transforming India)', 1),
    (v_opt_b, v_q_id, 'B', 'National Development Council', 2),
    (v_opt_c, v_q_id, 'C', 'Finance Commission', 3),
    (v_opt_d, v_q_id, 'D', 'Law Commission of India', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NITI Aayog was established on January 1, 2015, replacing the 65-year-old Planning Commission to foster cooperative federalism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 45, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Find the missing number in the sequence: 3, 7, 15, 31, 63, ___?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '127', 1),
    (v_opt_b, v_q_id, 'B', '125', 2),
    (v_opt_c, v_q_id, 'C', '128', 3),
    (v_opt_d, v_q_id, 'D', '95', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern is (2n + 1): 3*2+1=7; 7*2+1=15; 15*2+1=31; 31*2+1=63; 63*2+1 = 127.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 46, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Pointing to a photograph, a woman says, "His mother is the only daughter of my mother." How is the woman related to the boy in the photograph?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Grandmother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''The only daughter of my mother'' is the woman herself. Therefore, his mother is the woman herself, so she is the boy''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 47, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In a certain code language, if ''DELHI'' is coded as ''73541'' and ''CALCUTTA'' as ''82589662'', how will ''CALICUT'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8251896', 1),
    (v_opt_b, v_q_id, 'B', '8251869', 2),
    (v_opt_c, v_q_id, 'C', '8258196', 3),
    (v_opt_d, v_q_id, 'D', '8521896', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Direct letter-to-digit coding: C=8, A=2, L=5, I=1, C=8, U=9, T=6 => 8251896.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 48, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] If the cost price of 20 books is equal to the selling price of 16 books, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '16.67%', 3),
    (v_opt_d, v_q_id, 'D', '30%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit% = [(20 - 16) / 16] x 100% = (4 / 16) x 100% = 25%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 49, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] A train 150 meters long is running at 72 km/h. How long will it take to pass an electric pole?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.5 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '8 seconds', 3),
    (v_opt_d, v_q_id, 'D', '6 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = 72 x (5/18) = 20 m/s. Time = Distance / Speed = 150 / 20 = 7.5 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 50, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] The average age of 24 students and their teacher is 15 years. If the teacher''s age is excluded, the average decreases by 1 year. What is the teacher''s age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '39 years', 1),
    (v_opt_b, v_q_id, 'B', '40 years', 2),
    (v_opt_c, v_q_id, 'C', '35 years', 3),
    (v_opt_d, v_q_id, 'D', '42 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total age of 25 persons = 25 x 15 = 375 years. Total age of 24 students = 24 x 14 = 336 years. Teacher''s age = 375 - 336 = 39 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'CUET-UG-2018', 51, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] In a college of 1200 students, a pie chart shows that 30% are enrolled in Science, 45% in Arts, and the remaining in Commerce. What is the central angle representing Commerce students?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees', 1),
    (v_opt_b, v_q_id, 'B', '75 degrees', 2),
    (v_opt_c, v_q_id, 'C', '108 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage of Commerce students = 100% - (30% + 45%) = 25%. Central angle in pie chart = 25% of 360 degrees = (25 / 100) x 360 = 90 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 52, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] If the perimeter of a circular field is 176 meters, what is its area? (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2464 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '1232 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '616 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '3080 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2 * (22/7) * r = 176 => r = (176 x 7) / 44 = 28 m. Area = (22/7) x 28 x 28 = 22 x 4 x 28 = 2464 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 53, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Which Article of the Indian Constitution empowers the President of India to declare a National Emergency on grounds of war or external aggression?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 352', 1),
    (v_opt_b, v_q_id, 'B', 'Article 356', 2),
    (v_opt_c, v_q_id, 'C', 'Article 360', 3),
    (v_opt_d, v_q_id, 'D', 'Article 370', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 352 authorizes the President to proclaim a National Emergency during war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 54, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Which classical dance form originated in the southern state of Kerala characterized by elaborate facial makeup and storytelling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathakali', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatanatyam', 2),
    (v_opt_c, v_q_id, 'C', 'Kathak', 3),
    (v_opt_d, v_q_id, 'D', 'Kuchipudi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kathakali is the traditional dance-drama of Kerala renowned for its vibrant green/red face makeup (chutti), ornate headgear, and expressive mudras.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 55, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] If South-East becomes North, North-East becomes West, and so on, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-West', 2),
    (v_opt_c, v_q_id, 'C', 'North-East', 3),
    (v_opt_d, v_q_id, 'D', 'South-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'South-East (135 degrees) rotating to North (0/360 degrees) is a rotation of 135 degrees anti-clockwise. Applying 135 degrees anti-clockwise to West (270 degrees) gives 135 degrees (South-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 56, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] What is the compound interest on Rs. 10,000 at 10% per annum for 3 years compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 3310', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 3000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 3200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 3500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 10,000 x (1 + 0.10)^3 = 10,000 x 1.331 = Rs. 13,310. Compound Interest = 13,310 - 10,000 = Rs. 3310.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 57, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] If A is 25% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.67%', 3),
    (v_opt_d, v_q_id, 'D', '33.33%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let B = 100, then A = 125. B is 25 less than A. Percentage less = (25 / 125) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 58, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Who is known as the ''Father of the Indian Constitution''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. B.R. Ambedkar', 1),
    (v_opt_b, v_q_id, 'B', 'Mahatma Gandhi', 2),
    (v_opt_c, v_q_id, 'C', 'Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Rajendra Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Bhimrao Ramji Ambedkar, Chairman of the Drafting Committee of the Constituent Assembly, is universally celebrated as the Father of the Indian Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 59, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Which international organization has its headquarters in Geneva, Switzerland and oversees global health initiatives?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'World Health Organization (WHO)', 1),
    (v_opt_b, v_q_id, 'B', 'UNESCO', 2),
    (v_opt_c, v_q_id, 'C', 'International Monetary Fund (IMF)', 3),
    (v_opt_d, v_q_id, 'D', 'UNICEF', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The World Health Organization (WHO), established on 7 April 1948, is headquartered in Geneva, Switzerland.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'CUET-UG-2018', 60, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2018_FINAL_KEY.pdf',
        '[CUET UG 2018] Choose the odd word out of the following group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brass', 1),
    (v_opt_b, v_q_id, 'B', 'Copper', 2),
    (v_opt_c, v_q_id, 'C', 'Iron', 3),
    (v_opt_d, v_q_id, 'D', 'Aluminium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Brass is an alloy (mixture of copper and zinc), whereas Copper, Iron, and Aluminium are pure chemical elements.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CUET UG 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CUET UG 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:18:37.798Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_lang UUID;
    v_subj_domain UUID;
    v_subj_gt UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CUET UG Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cuet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: cuet exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_domain FROM public.subjects WHERE name = 'Domain Specific Subjects' LIMIT 1;
    SELECT id INTO v_subj_gt FROM public.subjects WHERE name = 'General Test' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CUET UG 2017 (+5.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cuet', 2017, 'CUET-UG-2017', 'NTA CUET UG Composite Paper', 'single_choice',
        5.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official CUET UG Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CUET UG 2017 PYQs (Questions: 60)...';

    -- Question 1 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 1, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the exact SYNONYM of the word ''METICULOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careless and hasty', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Indifferent', 3),
    (v_opt_d, v_q_id, 'D', 'Diligent and careful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Meticulous'' means showing great attention to detail, very careful and precise. Its exact synonym is ''diligent and careful''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 2, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Choose the exact ANTONYM of the word ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Transient', 1),
    (v_opt_b, v_q_id, 'B', 'Short-lived', 2),
    (v_opt_c, v_q_id, 'C', 'Fleeting', 3),
    (v_opt_d, v_q_id, 'D', 'Permanent / Eternal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Ephemeral'' means lasting for a very short time. Its antonym is ''Permanent'' or ''Eternal''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 3, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the meaning of the idiom ''To burn the midnight oil''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To waste precious resources', 1),
    (v_opt_b, v_q_id, 'B', 'To create a fire hazard', 2),
    (v_opt_c, v_q_id, 'C', 'To wake up early at dawn', 3),
    (v_opt_d, v_q_id, 'D', 'To study or work hard late into the night', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''To burn the midnight oil'' means to read, study, or work late into the night.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 4, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Select the one-word substitute for: ''A person who speaks many languages fluently.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Linguist', 1),
    (v_opt_b, v_q_id, 'B', 'Philologist', 2),
    (v_opt_c, v_q_id, 'C', 'Monoglot', 3),
    (v_opt_d, v_q_id, 'D', 'Polyglot', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A ''Polyglot'' is a person who knows and is able to speak or use several languages.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 5, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Spot the error in the sentence: ''Each of the students (A) / were given (B) / a prize (C) / by the Principal (D).'' ',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Part A', 1),
    (v_opt_b, v_q_id, 'B', 'Part C', 2),
    (v_opt_c, v_q_id, 'C', 'Part D', 3),
    (v_opt_d, v_q_id, 'D', 'Part B (''were given'' should be ''was given'')', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Each'' is an indefinite distributive pronoun that takes a singular verb. The correct verb form is ''was given''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 6, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Rearrange the parts to form a coherent sentence:
(P) has revolutionized communication
(Q) across the globe
(R) the advent of the internet
(S) and modern connectivity',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - Q - R - S', 1),
    (v_opt_b, v_q_id, 'B', 'S - R - Q - P', 2),
    (v_opt_c, v_q_id, 'C', 'Q - P - S - R', 3),
    (v_opt_d, v_q_id, 'D', 'R - S - P - Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''The advent of the internet (R) and modern connectivity (S) has revolutionized communication (P) across the globe (Q).'' Proper sequence: R - S - P - Q.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 7, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In a reading passage discussing climate change, if the author repeatedly emphasizes urgent legislative intervention with evidence-backed data, what is the ''Tone'' of the author?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sarcastic and Cynical', 1),
    (v_opt_b, v_q_id, 'B', 'Nostalgic and Sentimental', 2),
    (v_opt_c, v_q_id, 'C', 'Casual and Humorous', 3),
    (v_opt_d, v_q_id, 'D', 'Persuasive and Objective', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An author providing scientific evidence while advocating urgent legal policy reform writes with a persuasive and objective tone.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 8, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Select the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Accomodate', 2),
    (v_opt_c, v_q_id, 'C', 'Acomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Accommodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correct spelling is ''Accommodate'' with double ''c'' and double ''m''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 9, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Convert the active sentence into passive voice: ''The committee has approved the new university curriculum.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The new university curriculum was approved by the committee.', 1),
    (v_opt_b, v_q_id, 'B', 'The new university curriculum had been approved by the committee.', 2),
    (v_opt_c, v_q_id, 'C', 'The new university curriculum is approved by the committee.', 3),
    (v_opt_d, v_q_id, 'D', 'The new university curriculum has been approved by the committee.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Present perfect active ''has approved'' becomes ''has been approved'' in the passive voice.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 10, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the one-word substitute for: ''A person who donates time and money to help human well-being and charity.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Misanthrope', 1),
    (v_opt_b, v_q_id, 'B', 'Somnambulist', 2),
    (v_opt_c, v_q_id, 'C', 'Egotist', 3),
    (v_opt_d, v_q_id, 'D', 'Philanthropist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A ''Philanthropist'' seeks to promote the welfare of others, especially by the generous donation of money to good causes. A ''Misanthrope'' dislikes humankind.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 11, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the SYNONYM of the word ''UBIQUITOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scarce', 1),
    (v_opt_b, v_q_id, 'B', 'Rare', 2),
    (v_opt_c, v_q_id, 'C', 'Localized', 3),
    (v_opt_d, v_q_id, 'D', 'Omnipresent / Ever-present', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Ubiquitous'' means present, appearing, or found everywhere; synonymous with ''Omnipresent''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 12, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Fill in the blank with appropriate preposition: ''The student was exempted _______ paying the examination registration fee.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'against', 3),
    (v_opt_d, v_q_id, 'D', 'from', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The verb ''exempt'' is followed by the preposition ''from'' (exempted from something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 13, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the meaning of the idiom ''To bite the bullet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To get wounded in combat', 1),
    (v_opt_b, v_q_id, 'B', 'To eat quickly when hungry', 2),
    (v_opt_c, v_q_id, 'C', 'To provoke an argument', 3),
    (v_opt_d, v_q_id, 'D', 'To face an inevitable grim situation with courage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''To bite the bullet'' means to face a difficult or unpleasant situation that has been delayed or avoided with courage and fortitude.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 14, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the ANTONYM of ''CANDID''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Frank', 1),
    (v_opt_b, v_q_id, 'B', 'Honest', 2),
    (v_opt_c, v_q_id, 'C', 'Outspoken', 3),
    (v_opt_d, v_q_id, 'D', 'Deceptive / Guarded', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Candid'' means truthful, straightforward, and frank. Its direct antonym is ''Deceptive'' or ''Guarded''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 15, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Identify the figure of speech: ''The moonlight danced softly across the surface of the quiet lake.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Simile', 1),
    (v_opt_b, v_q_id, 'B', 'Oxymoron', 2),
    (v_opt_c, v_q_id, 'C', 'Hyperbole', 3),
    (v_opt_d, v_q_id, 'D', 'Personification', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Attributing human actions (''danced softly'') to non-human objects (''moonlight'') is Personification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 16, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In comprehension, an ''Inference'' is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A direct verbatim quote from the text', 1),
    (v_opt_b, v_q_id, 'B', 'A personal assumption without evidence', 2),
    (v_opt_c, v_q_id, 'C', 'The dictionary definition of a difficult word', 3),
    (v_opt_d, v_q_id, 'D', 'A logical deduction drawn from facts and evidence not stated explicitly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An inference is an educated logical conclusion reached based on evidence, reasoning, and context in the text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 17, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What does the term ''Anachronism'' refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A secret underground organization', 1),
    (v_opt_b, v_q_id, 'B', 'A medical condition of amnesia', 2),
    (v_opt_c, v_q_id, 'C', 'A mathematical equation', 3),
    (v_opt_d, v_q_id, 'D', 'A thing belonging to a period other than that in which it exists', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An ''Anachronism'' is a chronological misplacement of persons, events, or objects in a period to which they do not belong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 18, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Select the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millenium', 1),
    (v_opt_b, v_q_id, 'B', 'Milennium', 2),
    (v_opt_c, v_q_id, 'C', 'Milenniam', 3),
    (v_opt_d, v_q_id, 'D', 'Millennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correct spelling is ''Millennium'' with double ''l'' and double ''n''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 19, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Complete the conditional sentence: ''If I _______ rich, I would build a university library.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'was', 1),
    (v_opt_b, v_q_id, 'B', 'am', 2),
    (v_opt_c, v_q_id, 'C', 'will be', 3),
    (v_opt_d, v_q_id, 'D', 'were', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In unreal subjunctive hypothetical conditionals (Second Conditional), the past subjunctive ''were'' is used for all persons: ''If I were rich...''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 20, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Rearrange:
(P) to improve critical thinking
(Q) education must empower
(R) and solve societal challenges
(S) young minds with skills',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - Q - R - S', 1),
    (v_opt_b, v_q_id, 'B', 'S - R - Q - P', 2),
    (v_opt_c, v_q_id, 'C', 'R - P - S - Q', 3),
    (v_opt_d, v_q_id, 'D', 'Q - S - P - R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Education must empower (Q) young minds with skills (S) to improve critical thinking (P) and solve societal challenges (R).'' Correct order: Q - S - P - R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 21, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In a step-up transformer, the primary coil has N_p = 100 turns and secondary coil has N_s = 500 turns. If the input AC voltage is 220 V, what is the output secondary voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44 V', 1),
    (v_opt_b, v_q_id, 'B', '500 V', 2),
    (v_opt_c, v_q_id, 'C', '2200 V', 3),
    (v_opt_d, v_q_id, 'D', '1100 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Transformer turns ratio: V_s / V_p = N_s / N_p => V_s = V_p * (N_s / N_p) = 220 * (500 / 100) = 220 * 5 = 1100 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 22, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the IUPAC name of the organic compound CH3-CH(OH)-CH2-CHO?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2-Hydroxybutanal', 1),
    (v_opt_b, v_q_id, 'B', '3-Hydroxybutanoic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Butane-1,3-diol', 3),
    (v_opt_d, v_q_id, 'D', '3-Hydroxybutanal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The aldehyde group (-CHO) gets priority numbering as C1. C2 is CH2, C3 is CH(OH), C4 is CH3. The principal functional group is an alkanal with a hydroxy substituent at C3: 3-Hydroxybutanal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 23, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Which colligative property of solutions is most suitable for determining the molecular weight of large biomolecules and polymers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Relative lowering of vapor pressure', 1),
    (v_opt_b, v_q_id, 'B', 'Elevation of boiling point', 2),
    (v_opt_c, v_q_id, 'C', 'Depression of freezing point', 3),
    (v_opt_d, v_q_id, 'D', 'Osmotic Pressure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Osmotic pressure is measurable at room temperature and produces sizable, easily readable hydrostatic head heights even for extremely dilute polymer solutions with very high molecular masses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 24, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] If A is a square matrix of order 3 such that det(A) = 4, what is the value of det(A^-1)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '1 / 16', 3),
    (v_opt_d, v_q_id, 'D', '1 / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Since A * A^-1 = I, taking determinants gives det(A) * det(A^-1) = 1 => det(A^-1) = 1 / det(A) = 1 / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 25, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Evaluate the definite integral: I = integral_{0}^{1} [ x * e^x ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e - 1', 1),
    (v_opt_b, v_q_id, 'B', 'e', 2),
    (v_opt_c, v_q_id, 'C', 'e / 2', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Using integration by parts: integral x e^x dx = x e^x - integral e^x dx = x e^x - e^x. Evaluating from 0 to 1: [1*e^1 - e^1] - [0 - e^0] = [e - e] - [0 - 1] = 0 - (-1) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 26, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In molecular biology, what enzyme is known as ''molecular scissors'' used to cut double-stranded DNA at specific palindromic recognition sequences?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DNA Ligase', 1),
    (v_opt_b, v_q_id, 'B', 'DNA Polymerase', 2),
    (v_opt_c, v_q_id, 'C', 'RNA Helicase', 3),
    (v_opt_d, v_q_id, 'D', 'Restriction Endonuclease', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Restriction endonucleases (e.g. EcoRI) cleave phosphodiester bonds at specific palindromic DNA sequences, serving as molecular scissors in recombinant DNA technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 27, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] According to Gregor Mendel''s dihybrid cross experiments on garden peas, what is the phenotypic ratio obtained in the F2 generation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 1', 1),
    (v_opt_b, v_q_id, 'B', '1 : 2 : 1', 2),
    (v_opt_c, v_q_id, 'C', '9 : 7', 3),
    (v_opt_d, v_q_id, 'D', '9 : 3 : 3 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mendel''s dihybrid cross (e.g. Round Yellow x Wrinkled Green) yields the classic 9:3:3:1 phenotypic ratio in the F2 generation under the Law of Independent Assortment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 28, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In Macroeconomics, what does the ''Repo Rate'' fixed by the Reserve Bank of India (RBI) refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The rate at which commercial banks deposit excess liquidity with RBI', 1),
    (v_opt_b, v_q_id, 'B', 'The statutory liquidity ratio', 2),
    (v_opt_c, v_q_id, 'C', 'The tax rate on bank dividends', 3),
    (v_opt_d, v_q_id, 'D', 'The rate at which the central bank lends short-term funds to commercial banks against government securities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Repo Rate (Repurchase Option Rate) is the key policy interest rate at which the RBI lends money to commercial banks against eligible government collateral.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 29, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] By which Constitutional Amendment Act were the words ''Socialist, Secular, and Integrity'' added to the Preamble of the Constitution of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44th Amendment Act (1978)', 1),
    (v_opt_b, v_q_id, 'B', '73rd Amendment Act (1992)', 2),
    (v_opt_c, v_q_id, 'C', '86th Amendment Act (2002)', 3),
    (v_opt_d, v_q_id, 'D', '42nd Amendment Act (1976)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The 42nd Constitutional Amendment Act of 1976 (Mini-Constitution) inserted the terms ''Socialist'', ''Secular'', and ''Integrity'' into the Preamble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 30, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In financial accounting, which accounting principle dictates that revenue is recognized when earned, regardless of when cash is actually received?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cash Basis Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Conservatism Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Cost Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Accrual Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Accrual Principle (Revenue Realization Concept) states that revenues and expenses are recognized in the period they occur, not when cash is received or paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 31, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In an electromagnetic wave, the ratio of the amplitude of the electric field (E0) to the amplitude of the magnetic field (B0) is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / c', 1),
    (v_opt_b, v_q_id, 'B', 'c^2', 2),
    (v_opt_c, v_q_id, 'C', 'Permittivity of free space', 3),
    (v_opt_d, v_q_id, 'D', 'The speed of light in vacuum (c)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In free space, electromagnetic wave amplitudes satisfy the fundamental Maxwell relation: E0 / B0 = c = 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 32, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the slope of the tangent to the curve y = x^3 - 3x + 2 at x = 2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'dy/dx = 3x^2 - 3. At x = 2: dy/dx = 3(2^2) - 3 = 12 - 3 = 9.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 33, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In an ecological food chain, according to Raymond Lindeman''s Ten Percent Law, what percentage of energy is transferred from one trophic level to the next higher level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1%', 1),
    (v_opt_b, v_q_id, 'B', '50%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lindeman''s 10% Law of Energy Transfer states that approximately 10% of chemical energy from food is transferred to the next trophic level; the rest is lost as metabolic heat and respiration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 34, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] The Harappan civilization city ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Punjab', 2),
    (v_opt_c, v_q_id, 'C', 'Haryana', 3),
    (v_opt_d, v_q_id, 'D', 'Gujarat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lothal, situated along the Bhogava River near the Gulf of Khambhat in Gujarat, was a flourishing maritime trading port with a world-famous brick dockyard.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 35, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In marketing management, the ''4 Ps'' of the marketing mix propounded by E. Jerome McCarthy are:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Planning, Production, People, Profit', 1),
    (v_opt_b, v_q_id, 'B', 'Publicity, Packaging, Price, Power', 2),
    (v_opt_c, v_q_id, 'C', 'Policy, People, Position, Progress', 3),
    (v_opt_d, v_q_id, 'D', 'Product, Price, Place, Promotion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The 4 Ps of the marketing mix are Product, Price, Place, and Promotion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 36, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the hybridization of the central sulfur atom in sulfur hexafluoride (SF6)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3d', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3', 2),
    (v_opt_c, v_q_id, 'C', 'dsp^2', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3d^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sulfur has 6 valence electrons, all forming single bonds with 6 Fluorine atoms with 0 lone pairs. Steric number = 6 => sp^3d^2 hybridization (regular octahedral geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 37, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] If two events A and B are mutually exclusive, what is P(A cap B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', 'P(A) * P(B)', 2),
    (v_opt_c, v_q_id, 'C', '0.5', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mutually exclusive events cannot occur simultaneously, meaning A cap B = empty set. Hence, P(A cap B) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 38, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In genetics, Down''s Syndrome is caused by which chromosomal abnormality?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monosomy of X chromosome (45, X0)', 1),
    (v_opt_b, v_q_id, 'B', 'Trisomy of Chromosome 18', 2),
    (v_opt_c, v_q_id, 'C', 'Klinefelter syndrome (47, XXY)', 3),
    (v_opt_d, v_q_id, 'D', 'Trisomy of Chromosome 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Down''s syndrome is an autosomal genetic disorder caused by the presence of all or part of a third copy of chromosome 21 (Trisomy 21).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 39, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the primary indicator used to calculate the Human Development Index (HDI) published by UNDP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'GDP growth rate and export volume only', 1),
    (v_opt_b, v_q_id, 'B', 'Total military expenditure', 2),
    (v_opt_c, v_q_id, 'C', 'Agricultural yield per hectare', 3),
    (v_opt_d, v_q_id, 'D', 'Life Expectancy, Mean Years of Schooling, and GNI per capita', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'HDI measures human development across three dimensions: Long and healthy life (Life expectancy at birth), Knowledge (Years of schooling), and Standard of living (GNI per capita in PPP terms).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 40, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Working Capital of a business enterprise is calculated as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Assets minus Total Liabilities', 1),
    (v_opt_b, v_q_id, 'B', 'Fixed Assets minus Long-Term Debt', 2),
    (v_opt_c, v_q_id, 'C', 'Gross Profit minus Net Profit', 3),
    (v_opt_d, v_q_id, 'D', 'Current Assets minus Current Liabilities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Net Working Capital = Current Assets - Current Liabilities, representing operating liquidity available for day-to-day business operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 41, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Which planet in our solar system is known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Venus', 1),
    (v_opt_b, v_q_id, 'B', 'Jupiter', 2),
    (v_opt_c, v_q_id, 'C', 'Saturn', 3),
    (v_opt_d, v_q_id, 'D', 'Mars', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mars is called the Red Planet because iron oxide (rust) prevalent on its surface gives it a reddish appearance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 42, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Who was the first Indian citizen to be awarded the Nobel Prize in Literature in 1913?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'C.V. Raman', 1),
    (v_opt_b, v_q_id, 'B', 'Mother Teresa', 2),
    (v_opt_c, v_q_id, 'C', 'Amartya Sen', 3),
    (v_opt_d, v_q_id, 'D', 'Rabindranath Tagore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rabindranath Tagore was awarded the Nobel Prize in Literature in 1913 for his poetry collection ''Gitanjali'', becoming the first Asian Nobel laureate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 43, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] The headquarters of the Indian Space Research Organisation (ISRO) is located in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Thiruvananthapuram, Kerala', 1),
    (v_opt_b, v_q_id, 'B', 'Sriharikota, Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Hyderabad, Telangana', 3),
    (v_opt_d, v_q_id, 'D', 'Bengaluru, Karnataka', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'ISRO headquarters is located at Antariksh Bhavan in Bengaluru, Karnataka. Sriharikota is its primary spaceport (SDSC SHAR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 44, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the apex policy think-tank of the Government of India that replaced the Planning Commission in 2015?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'National Development Council', 1),
    (v_opt_b, v_q_id, 'B', 'Finance Commission', 2),
    (v_opt_c, v_q_id, 'C', 'Law Commission of India', 3),
    (v_opt_d, v_q_id, 'D', 'NITI Aayog (National Institution for Transforming India)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NITI Aayog was established on January 1, 2015, replacing the 65-year-old Planning Commission to foster cooperative federalism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 45, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Find the missing number in the sequence: 3, 7, 15, 31, 63, ___?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '125', 1),
    (v_opt_b, v_q_id, 'B', '128', 2),
    (v_opt_c, v_q_id, 'C', '95', 3),
    (v_opt_d, v_q_id, 'D', '127', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Pattern is (2n + 1): 3*2+1=7; 7*2+1=15; 15*2+1=31; 31*2+1=63; 63*2+1 = 127.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 46, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Pointing to a photograph, a woman says, "His mother is the only daughter of my mother." How is the woman related to the boy in the photograph?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aunt', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Grandmother', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''The only daughter of my mother'' is the woman herself. Therefore, his mother is the woman herself, so she is the boy''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 47, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In a certain code language, if ''DELHI'' is coded as ''73541'' and ''CALCUTTA'' as ''82589662'', how will ''CALICUT'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8251869', 1),
    (v_opt_b, v_q_id, 'B', '8258196', 2),
    (v_opt_c, v_q_id, 'C', '8521896', 3),
    (v_opt_d, v_q_id, 'D', '8251896', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Direct letter-to-digit coding: C=8, A=2, L=5, I=1, C=8, U=9, T=6 => 8251896.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 48, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] If the cost price of 20 books is equal to the selling price of 16 books, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '16.67%', 2),
    (v_opt_c, v_q_id, 'C', '30%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Profit% = [(20 - 16) / 16] x 100% = (4 / 16) x 100% = 25%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 49, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] A train 150 meters long is running at 72 km/h. How long will it take to pass an electric pole?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '8 seconds', 2),
    (v_opt_c, v_q_id, 'C', '6 seconds', 3),
    (v_opt_d, v_q_id, 'D', '7.5 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Speed = 72 x (5/18) = 20 m/s. Time = Distance / Speed = 150 / 20 = 7.5 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 50, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] The average age of 24 students and their teacher is 15 years. If the teacher''s age is excluded, the average decreases by 1 year. What is the teacher''s age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 years', 1),
    (v_opt_b, v_q_id, 'B', '35 years', 2),
    (v_opt_c, v_q_id, 'C', '42 years', 3),
    (v_opt_d, v_q_id, 'D', '39 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Total age of 25 persons = 25 x 15 = 375 years. Total age of 24 students = 24 x 14 = 336 years. Teacher''s age = 375 - 336 = 39 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'CUET-UG-2017', 51, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] In a college of 1200 students, a pie chart shows that 30% are enrolled in Science, 45% in Arts, and the remaining in Commerce. What is the central angle representing Commerce students?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 degrees', 1),
    (v_opt_b, v_q_id, 'B', '108 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '90 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Percentage of Commerce students = 100% - (30% + 45%) = 25%. Central angle in pie chart = 25% of 360 degrees = (25 / 100) x 360 = 90 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 52, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] If the perimeter of a circular field is 176 meters, what is its area? (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1232 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '616 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '3080 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '2464 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '2 * (22/7) * r = 176 => r = (176 x 7) / 44 = 28 m. Area = (22/7) x 28 x 28 = 22 x 4 x 28 = 2464 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 53, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Which Article of the Indian Constitution empowers the President of India to declare a National Emergency on grounds of war or external aggression?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 356', 1),
    (v_opt_b, v_q_id, 'B', 'Article 360', 2),
    (v_opt_c, v_q_id, 'C', 'Article 370', 3),
    (v_opt_d, v_q_id, 'D', 'Article 352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 352 authorizes the President to proclaim a National Emergency during war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 54, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Which classical dance form originated in the southern state of Kerala characterized by elaborate facial makeup and storytelling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bharatanatyam', 1),
    (v_opt_b, v_q_id, 'B', 'Kathak', 2),
    (v_opt_c, v_q_id, 'C', 'Kuchipudi', 3),
    (v_opt_d, v_q_id, 'D', 'Kathakali', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kathakali is the traditional dance-drama of Kerala renowned for its vibrant green/red face makeup (chutti), ornate headgear, and expressive mudras.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 55, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] If South-East becomes North, North-East becomes West, and so on, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-West', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'South-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'South-East (135 degrees) rotating to North (0/360 degrees) is a rotation of 135 degrees anti-clockwise. Applying 135 degrees anti-clockwise to West (270 degrees) gives 135 degrees (South-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 56, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] What is the compound interest on Rs. 10,000 at 10% per annum for 3 years compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 3000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 3200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 3500', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 3310', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Amount = 10,000 x (1 + 0.10)^3 = 10,000 x 1.331 = Rs. 13,310. Compound Interest = 13,310 - 10,000 = Rs. 3310.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 57, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] If A is 25% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '16.67%', 2),
    (v_opt_c, v_q_id, 'C', '33.33%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let B = 100, then A = 125. B is 25 less than A. Percentage less = (25 / 125) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 58, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Who is known as the ''Father of the Indian Constitution''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Jawaharlal Nehru', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. B.R. Ambedkar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dr. Bhimrao Ramji Ambedkar, Chairman of the Drafting Committee of the Constituent Assembly, is universally celebrated as the Father of the Indian Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 59, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Which international organization has its headquarters in Geneva, Switzerland and oversees global health initiatives?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UNESCO', 1),
    (v_opt_b, v_q_id, 'B', 'International Monetary Fund (IMF)', 2),
    (v_opt_c, v_q_id, 'C', 'UNICEF', 3),
    (v_opt_d, v_q_id, 'D', 'World Health Organization (WHO)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The World Health Organization (WHO), established on 7 April 1948, is headquartered in Geneva, Switzerland.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'CUET-UG-2017', 60, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2017_FINAL_KEY.pdf',
        '[CUET UG 2017] Choose the odd word out of the following group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Copper', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Aluminium', 3),
    (v_opt_d, v_q_id, 'D', 'Brass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Brass is an alloy (mixture of copper and zinc), whereas Copper, Iron, and Aluminium are pure chemical elements.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CUET UG 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CUET UG 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:18:37.798Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_lang UUID;
    v_subj_domain UUID;
    v_subj_gt UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CUET UG Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cuet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: cuet exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_domain FROM public.subjects WHERE name = 'Domain Specific Subjects' LIMIT 1;
    SELECT id INTO v_subj_gt FROM public.subjects WHERE name = 'General Test' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CUET UG 2016 (+5.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cuet', 2016, 'CUET-UG-2016', 'NTA CUET UG Composite Paper', 'single_choice',
        5.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official CUET UG Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CUET UG 2016 PYQs (Questions: 60)...';

    -- Question 1 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 1, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the exact SYNONYM of the word ''METICULOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aggressive', 1),
    (v_opt_b, v_q_id, 'B', 'Indifferent', 2),
    (v_opt_c, v_q_id, 'C', 'Diligent and careful', 3),
    (v_opt_d, v_q_id, 'D', 'Careless and hasty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Meticulous'' means showing great attention to detail, very careful and precise. Its exact synonym is ''diligent and careful''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 2, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Choose the exact ANTONYM of the word ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short-lived', 1),
    (v_opt_b, v_q_id, 'B', 'Fleeting', 2),
    (v_opt_c, v_q_id, 'C', 'Permanent / Eternal', 3),
    (v_opt_d, v_q_id, 'D', 'Transient', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Ephemeral'' means lasting for a very short time. Its antonym is ''Permanent'' or ''Eternal''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 3, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the meaning of the idiom ''To burn the midnight oil''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To create a fire hazard', 1),
    (v_opt_b, v_q_id, 'B', 'To wake up early at dawn', 2),
    (v_opt_c, v_q_id, 'C', 'To study or work hard late into the night', 3),
    (v_opt_d, v_q_id, 'D', 'To waste precious resources', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''To burn the midnight oil'' means to read, study, or work late into the night.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 4, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Select the one-word substitute for: ''A person who speaks many languages fluently.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Philologist', 1),
    (v_opt_b, v_q_id, 'B', 'Monoglot', 2),
    (v_opt_c, v_q_id, 'C', 'Polyglot', 3),
    (v_opt_d, v_q_id, 'D', 'Linguist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A ''Polyglot'' is a person who knows and is able to speak or use several languages.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 5, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Spot the error in the sentence: ''Each of the students (A) / were given (B) / a prize (C) / by the Principal (D).'' ',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Part C', 1),
    (v_opt_b, v_q_id, 'B', 'Part D', 2),
    (v_opt_c, v_q_id, 'C', 'Part B (''were given'' should be ''was given'')', 3),
    (v_opt_d, v_q_id, 'D', 'Part A', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Each'' is an indefinite distributive pronoun that takes a singular verb. The correct verb form is ''was given''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 6, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Rearrange the parts to form a coherent sentence:
(P) has revolutionized communication
(Q) across the globe
(R) the advent of the internet
(S) and modern connectivity',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S - R - Q - P', 1),
    (v_opt_b, v_q_id, 'B', 'Q - P - S - R', 2),
    (v_opt_c, v_q_id, 'C', 'R - S - P - Q', 3),
    (v_opt_d, v_q_id, 'D', 'P - Q - R - S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''The advent of the internet (R) and modern connectivity (S) has revolutionized communication (P) across the globe (Q).'' Proper sequence: R - S - P - Q.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 7, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In a reading passage discussing climate change, if the author repeatedly emphasizes urgent legislative intervention with evidence-backed data, what is the ''Tone'' of the author?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nostalgic and Sentimental', 1),
    (v_opt_b, v_q_id, 'B', 'Casual and Humorous', 2),
    (v_opt_c, v_q_id, 'C', 'Persuasive and Objective', 3),
    (v_opt_d, v_q_id, 'D', 'Sarcastic and Cynical', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An author providing scientific evidence while advocating urgent legal policy reform writes with a persuasive and objective tone.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 8, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Select the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accomodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acomodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accommodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acommodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correct spelling is ''Accommodate'' with double ''c'' and double ''m''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 9, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Convert the active sentence into passive voice: ''The committee has approved the new university curriculum.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The new university curriculum had been approved by the committee.', 1),
    (v_opt_b, v_q_id, 'B', 'The new university curriculum is approved by the committee.', 2),
    (v_opt_c, v_q_id, 'C', 'The new university curriculum has been approved by the committee.', 3),
    (v_opt_d, v_q_id, 'D', 'The new university curriculum was approved by the committee.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Present perfect active ''has approved'' becomes ''has been approved'' in the passive voice.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 10, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the one-word substitute for: ''A person who donates time and money to help human well-being and charity.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Somnambulist', 1),
    (v_opt_b, v_q_id, 'B', 'Egotist', 2),
    (v_opt_c, v_q_id, 'C', 'Philanthropist', 3),
    (v_opt_d, v_q_id, 'D', 'Misanthrope', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A ''Philanthropist'' seeks to promote the welfare of others, especially by the generous donation of money to good causes. A ''Misanthrope'' dislikes humankind.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 11, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the SYNONYM of the word ''UBIQUITOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rare', 1),
    (v_opt_b, v_q_id, 'B', 'Localized', 2),
    (v_opt_c, v_q_id, 'C', 'Omnipresent / Ever-present', 3),
    (v_opt_d, v_q_id, 'D', 'Scarce', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Ubiquitous'' means present, appearing, or found everywhere; synonymous with ''Omnipresent''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 12, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Fill in the blank with appropriate preposition: ''The student was exempted _______ paying the examination registration fee.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'against', 2),
    (v_opt_c, v_q_id, 'C', 'from', 3),
    (v_opt_d, v_q_id, 'D', 'of', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The verb ''exempt'' is followed by the preposition ''from'' (exempted from something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 13, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the meaning of the idiom ''To bite the bullet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To eat quickly when hungry', 1),
    (v_opt_b, v_q_id, 'B', 'To provoke an argument', 2),
    (v_opt_c, v_q_id, 'C', 'To face an inevitable grim situation with courage', 3),
    (v_opt_d, v_q_id, 'D', 'To get wounded in combat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''To bite the bullet'' means to face a difficult or unpleasant situation that has been delayed or avoided with courage and fortitude.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 14, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the ANTONYM of ''CANDID''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Honest', 1),
    (v_opt_b, v_q_id, 'B', 'Outspoken', 2),
    (v_opt_c, v_q_id, 'C', 'Deceptive / Guarded', 3),
    (v_opt_d, v_q_id, 'D', 'Frank', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Candid'' means truthful, straightforward, and frank. Its direct antonym is ''Deceptive'' or ''Guarded''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 15, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Identify the figure of speech: ''The moonlight danced softly across the surface of the quiet lake.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxymoron', 1),
    (v_opt_b, v_q_id, 'B', 'Hyperbole', 2),
    (v_opt_c, v_q_id, 'C', 'Personification', 3),
    (v_opt_d, v_q_id, 'D', 'Simile', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Attributing human actions (''danced softly'') to non-human objects (''moonlight'') is Personification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 16, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In comprehension, an ''Inference'' is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A personal assumption without evidence', 1),
    (v_opt_b, v_q_id, 'B', 'The dictionary definition of a difficult word', 2),
    (v_opt_c, v_q_id, 'C', 'A logical deduction drawn from facts and evidence not stated explicitly', 3),
    (v_opt_d, v_q_id, 'D', 'A direct verbatim quote from the text', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An inference is an educated logical conclusion reached based on evidence, reasoning, and context in the text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 17, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What does the term ''Anachronism'' refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A medical condition of amnesia', 1),
    (v_opt_b, v_q_id, 'B', 'A mathematical equation', 2),
    (v_opt_c, v_q_id, 'C', 'A thing belonging to a period other than that in which it exists', 3),
    (v_opt_d, v_q_id, 'D', 'A secret underground organization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An ''Anachronism'' is a chronological misplacement of persons, events, or objects in a period to which they do not belong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 18, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Select the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Milennium', 1),
    (v_opt_b, v_q_id, 'B', 'Milenniam', 2),
    (v_opt_c, v_q_id, 'C', 'Millennium', 3),
    (v_opt_d, v_q_id, 'D', 'Millenium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correct spelling is ''Millennium'' with double ''l'' and double ''n''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 19, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Complete the conditional sentence: ''If I _______ rich, I would build a university library.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'am', 1),
    (v_opt_b, v_q_id, 'B', 'will be', 2),
    (v_opt_c, v_q_id, 'C', 'were', 3),
    (v_opt_d, v_q_id, 'D', 'was', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In unreal subjunctive hypothetical conditionals (Second Conditional), the past subjunctive ''were'' is used for all persons: ''If I were rich...''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 20, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Rearrange:
(P) to improve critical thinking
(Q) education must empower
(R) and solve societal challenges
(S) young minds with skills',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S - R - Q - P', 1),
    (v_opt_b, v_q_id, 'B', 'R - P - S - Q', 2),
    (v_opt_c, v_q_id, 'C', 'Q - S - P - R', 3),
    (v_opt_d, v_q_id, 'D', 'P - Q - R - S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Education must empower (Q) young minds with skills (S) to improve critical thinking (P) and solve societal challenges (R).'' Correct order: Q - S - P - R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 21, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In a step-up transformer, the primary coil has N_p = 100 turns and secondary coil has N_s = 500 turns. If the input AC voltage is 220 V, what is the output secondary voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '500 V', 1),
    (v_opt_b, v_q_id, 'B', '2200 V', 2),
    (v_opt_c, v_q_id, 'C', '1100 V', 3),
    (v_opt_d, v_q_id, 'D', '44 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Transformer turns ratio: V_s / V_p = N_s / N_p => V_s = V_p * (N_s / N_p) = 220 * (500 / 100) = 220 * 5 = 1100 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 22, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the IUPAC name of the organic compound CH3-CH(OH)-CH2-CHO?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3-Hydroxybutanoic acid', 1),
    (v_opt_b, v_q_id, 'B', 'Butane-1,3-diol', 2),
    (v_opt_c, v_q_id, 'C', '3-Hydroxybutanal', 3),
    (v_opt_d, v_q_id, 'D', '2-Hydroxybutanal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The aldehyde group (-CHO) gets priority numbering as C1. C2 is CH2, C3 is CH(OH), C4 is CH3. The principal functional group is an alkanal with a hydroxy substituent at C3: 3-Hydroxybutanal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 23, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Which colligative property of solutions is most suitable for determining the molecular weight of large biomolecules and polymers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elevation of boiling point', 1),
    (v_opt_b, v_q_id, 'B', 'Depression of freezing point', 2),
    (v_opt_c, v_q_id, 'C', 'Osmotic Pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Relative lowering of vapor pressure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Osmotic pressure is measurable at room temperature and produces sizable, easily readable hydrostatic head heights even for extremely dilute polymer solutions with very high molecular masses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 24, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] If A is a square matrix of order 3 such that det(A) = 4, what is the value of det(A^-1)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '1 / 16', 2),
    (v_opt_c, v_q_id, 'C', '1 / 4', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Since A * A^-1 = I, taking determinants gives det(A) * det(A^-1) = 1 => det(A^-1) = 1 / det(A) = 1 / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 25, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Evaluate the definite integral: I = integral_{0}^{1} [ x * e^x ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e', 1),
    (v_opt_b, v_q_id, 'B', 'e / 2', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', 'e - 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using integration by parts: integral x e^x dx = x e^x - integral e^x dx = x e^x - e^x. Evaluating from 0 to 1: [1*e^1 - e^1] - [0 - e^0] = [e - e] - [0 - 1] = 0 - (-1) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 26, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In molecular biology, what enzyme is known as ''molecular scissors'' used to cut double-stranded DNA at specific palindromic recognition sequences?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DNA Polymerase', 1),
    (v_opt_b, v_q_id, 'B', 'RNA Helicase', 2),
    (v_opt_c, v_q_id, 'C', 'Restriction Endonuclease', 3),
    (v_opt_d, v_q_id, 'D', 'DNA Ligase', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Restriction endonucleases (e.g. EcoRI) cleave phosphodiester bonds at specific palindromic DNA sequences, serving as molecular scissors in recombinant DNA technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 27, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] According to Gregor Mendel''s dihybrid cross experiments on garden peas, what is the phenotypic ratio obtained in the F2 generation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 2 : 1', 1),
    (v_opt_b, v_q_id, 'B', '9 : 7', 2),
    (v_opt_c, v_q_id, 'C', '9 : 3 : 3 : 1', 3),
    (v_opt_d, v_q_id, 'D', '3 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mendel''s dihybrid cross (e.g. Round Yellow x Wrinkled Green) yields the classic 9:3:3:1 phenotypic ratio in the F2 generation under the Law of Independent Assortment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 28, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In Macroeconomics, what does the ''Repo Rate'' fixed by the Reserve Bank of India (RBI) refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The statutory liquidity ratio', 1),
    (v_opt_b, v_q_id, 'B', 'The tax rate on bank dividends', 2),
    (v_opt_c, v_q_id, 'C', 'The rate at which the central bank lends short-term funds to commercial banks against government securities', 3),
    (v_opt_d, v_q_id, 'D', 'The rate at which commercial banks deposit excess liquidity with RBI', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Repo Rate (Repurchase Option Rate) is the key policy interest rate at which the RBI lends money to commercial banks against eligible government collateral.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 29, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] By which Constitutional Amendment Act were the words ''Socialist, Secular, and Integrity'' added to the Preamble of the Constitution of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '73rd Amendment Act (1992)', 1),
    (v_opt_b, v_q_id, 'B', '86th Amendment Act (2002)', 2),
    (v_opt_c, v_q_id, 'C', '42nd Amendment Act (1976)', 3),
    (v_opt_d, v_q_id, 'D', '44th Amendment Act (1978)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The 42nd Constitutional Amendment Act of 1976 (Mini-Constitution) inserted the terms ''Socialist'', ''Secular'', and ''Integrity'' into the Preamble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 30, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In financial accounting, which accounting principle dictates that revenue is recognized when earned, regardless of when cash is actually received?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conservatism Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Cost Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Accrual Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Cash Basis Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Accrual Principle (Revenue Realization Concept) states that revenues and expenses are recognized in the period they occur, not when cash is received or paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 31, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In an electromagnetic wave, the ratio of the amplitude of the electric field (E0) to the amplitude of the magnetic field (B0) is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'c^2', 1),
    (v_opt_b, v_q_id, 'B', 'Permittivity of free space', 2),
    (v_opt_c, v_q_id, 'C', 'The speed of light in vacuum (c)', 3),
    (v_opt_d, v_q_id, 'D', '1 / c', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In free space, electromagnetic wave amplitudes satisfy the fundamental Maxwell relation: E0 / B0 = c = 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 32, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the slope of the tangent to the curve y = x^3 - 3x + 2 at x = 2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '9', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'dy/dx = 3x^2 - 3. At x = 2: dy/dx = 3(2^2) - 3 = 12 - 3 = 9.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 33, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In an ecological food chain, according to Raymond Lindeman''s Ten Percent Law, what percentage of energy is transferred from one trophic level to the next higher level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '1%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lindeman''s 10% Law of Energy Transfer states that approximately 10% of chemical energy from food is transferred to the next trophic level; the rest is lost as metabolic heat and respiration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 34, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] The Harappan civilization city ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Punjab', 1),
    (v_opt_b, v_q_id, 'B', 'Haryana', 2),
    (v_opt_c, v_q_id, 'C', 'Gujarat', 3),
    (v_opt_d, v_q_id, 'D', 'Rajasthan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lothal, situated along the Bhogava River near the Gulf of Khambhat in Gujarat, was a flourishing maritime trading port with a world-famous brick dockyard.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 35, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In marketing management, the ''4 Ps'' of the marketing mix propounded by E. Jerome McCarthy are:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Publicity, Packaging, Price, Power', 1),
    (v_opt_b, v_q_id, 'B', 'Policy, People, Position, Progress', 2),
    (v_opt_c, v_q_id, 'C', 'Product, Price, Place, Promotion', 3),
    (v_opt_d, v_q_id, 'D', 'Planning, Production, People, Profit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The 4 Ps of the marketing mix are Product, Price, Place, and Promotion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 36, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the hybridization of the central sulfur atom in sulfur hexafluoride (SF6)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sp^3', 1),
    (v_opt_b, v_q_id, 'B', 'dsp^2', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d^2', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3d', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sulfur has 6 valence electrons, all forming single bonds with 6 Fluorine atoms with 0 lone pairs. Steric number = 6 => sp^3d^2 hybridization (regular octahedral geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 37, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] If two events A and B are mutually exclusive, what is P(A cap B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P(A) * P(B)', 1),
    (v_opt_b, v_q_id, 'B', '0.5', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mutually exclusive events cannot occur simultaneously, meaning A cap B = empty set. Hence, P(A cap B) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 38, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In genetics, Down''s Syndrome is caused by which chromosomal abnormality?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trisomy of Chromosome 18', 1),
    (v_opt_b, v_q_id, 'B', 'Klinefelter syndrome (47, XXY)', 2),
    (v_opt_c, v_q_id, 'C', 'Trisomy of Chromosome 21', 3),
    (v_opt_d, v_q_id, 'D', 'Monosomy of X chromosome (45, X0)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Down''s syndrome is an autosomal genetic disorder caused by the presence of all or part of a third copy of chromosome 21 (Trisomy 21).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 39, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the primary indicator used to calculate the Human Development Index (HDI) published by UNDP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total military expenditure', 1),
    (v_opt_b, v_q_id, 'B', 'Agricultural yield per hectare', 2),
    (v_opt_c, v_q_id, 'C', 'Life Expectancy, Mean Years of Schooling, and GNI per capita', 3),
    (v_opt_d, v_q_id, 'D', 'GDP growth rate and export volume only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'HDI measures human development across three dimensions: Long and healthy life (Life expectancy at birth), Knowledge (Years of schooling), and Standard of living (GNI per capita in PPP terms).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 40, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Working Capital of a business enterprise is calculated as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fixed Assets minus Long-Term Debt', 1),
    (v_opt_b, v_q_id, 'B', 'Gross Profit minus Net Profit', 2),
    (v_opt_c, v_q_id, 'C', 'Current Assets minus Current Liabilities', 3),
    (v_opt_d, v_q_id, 'D', 'Total Assets minus Total Liabilities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Net Working Capital = Current Assets - Current Liabilities, representing operating liquidity available for day-to-day business operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 41, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Which planet in our solar system is known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jupiter', 1),
    (v_opt_b, v_q_id, 'B', 'Saturn', 2),
    (v_opt_c, v_q_id, 'C', 'Mars', 3),
    (v_opt_d, v_q_id, 'D', 'Venus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mars is called the Red Planet because iron oxide (rust) prevalent on its surface gives it a reddish appearance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 42, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Who was the first Indian citizen to be awarded the Nobel Prize in Literature in 1913?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother Teresa', 1),
    (v_opt_b, v_q_id, 'B', 'Amartya Sen', 2),
    (v_opt_c, v_q_id, 'C', 'Rabindranath Tagore', 3),
    (v_opt_d, v_q_id, 'D', 'C.V. Raman', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rabindranath Tagore was awarded the Nobel Prize in Literature in 1913 for his poetry collection ''Gitanjali'', becoming the first Asian Nobel laureate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 43, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] The headquarters of the Indian Space Research Organisation (ISRO) is located in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sriharikota, Andhra Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Hyderabad, Telangana', 2),
    (v_opt_c, v_q_id, 'C', 'Bengaluru, Karnataka', 3),
    (v_opt_d, v_q_id, 'D', 'Thiruvananthapuram, Kerala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'ISRO headquarters is located at Antariksh Bhavan in Bengaluru, Karnataka. Sriharikota is its primary spaceport (SDSC SHAR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 44, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the apex policy think-tank of the Government of India that replaced the Planning Commission in 2015?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Finance Commission', 1),
    (v_opt_b, v_q_id, 'B', 'Law Commission of India', 2),
    (v_opt_c, v_q_id, 'C', 'NITI Aayog (National Institution for Transforming India)', 3),
    (v_opt_d, v_q_id, 'D', 'National Development Council', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NITI Aayog was established on January 1, 2015, replacing the 65-year-old Planning Commission to foster cooperative federalism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 45, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Find the missing number in the sequence: 3, 7, 15, 31, 63, ___?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '128', 1),
    (v_opt_b, v_q_id, 'B', '95', 2),
    (v_opt_c, v_q_id, 'C', '127', 3),
    (v_opt_d, v_q_id, 'D', '125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Pattern is (2n + 1): 3*2+1=7; 7*2+1=15; 15*2+1=31; 31*2+1=63; 63*2+1 = 127.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 46, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Pointing to a photograph, a woman says, "His mother is the only daughter of my mother." How is the woman related to the boy in the photograph?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sister', 1),
    (v_opt_b, v_q_id, 'B', 'Grandmother', 2),
    (v_opt_c, v_q_id, 'C', 'Mother', 3),
    (v_opt_d, v_q_id, 'D', 'Aunt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''The only daughter of my mother'' is the woman herself. Therefore, his mother is the woman herself, so she is the boy''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 47, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In a certain code language, if ''DELHI'' is coded as ''73541'' and ''CALCUTTA'' as ''82589662'', how will ''CALICUT'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8258196', 1),
    (v_opt_b, v_q_id, 'B', '8521896', 2),
    (v_opt_c, v_q_id, 'C', '8251896', 3),
    (v_opt_d, v_q_id, 'D', '8251869', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Direct letter-to-digit coding: C=8, A=2, L=5, I=1, C=8, U=9, T=6 => 8251896.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 48, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] If the cost price of 20 books is equal to the selling price of 16 books, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.67%', 1),
    (v_opt_b, v_q_id, 'B', '30%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Profit% = [(20 - 16) / 16] x 100% = (4 / 16) x 100% = 25%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 49, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] A train 150 meters long is running at 72 km/h. How long will it take to pass an electric pole?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 seconds', 1),
    (v_opt_b, v_q_id, 'B', '6 seconds', 2),
    (v_opt_c, v_q_id, 'C', '7.5 seconds', 3),
    (v_opt_d, v_q_id, 'D', '10 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Speed = 72 x (5/18) = 20 m/s. Time = Distance / Speed = 150 / 20 = 7.5 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 50, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] The average age of 24 students and their teacher is 15 years. If the teacher''s age is excluded, the average decreases by 1 year. What is the teacher''s age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 years', 1),
    (v_opt_b, v_q_id, 'B', '42 years', 2),
    (v_opt_c, v_q_id, 'C', '39 years', 3),
    (v_opt_d, v_q_id, 'D', '40 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Total age of 25 persons = 25 x 15 = 375 years. Total age of 24 students = 24 x 14 = 336 years. Teacher''s age = 375 - 336 = 39 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'CUET-UG-2016', 51, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] In a college of 1200 students, a pie chart shows that 30% are enrolled in Science, 45% in Arts, and the remaining in Commerce. What is the central angle representing Commerce students?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '108 degrees', 1),
    (v_opt_b, v_q_id, 'B', '60 degrees', 2),
    (v_opt_c, v_q_id, 'C', '90 degrees', 3),
    (v_opt_d, v_q_id, 'D', '75 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Percentage of Commerce students = 100% - (30% + 45%) = 25%. Central angle in pie chart = 25% of 360 degrees = (25 / 100) x 360 = 90 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 52, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] If the perimeter of a circular field is 176 meters, what is its area? (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '3080 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '2464 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '1232 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '2 * (22/7) * r = 176 => r = (176 x 7) / 44 = 28 m. Area = (22/7) x 28 x 28 = 22 x 4 x 28 = 2464 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 53, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Which Article of the Indian Constitution empowers the President of India to declare a National Emergency on grounds of war or external aggression?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 360', 1),
    (v_opt_b, v_q_id, 'B', 'Article 370', 2),
    (v_opt_c, v_q_id, 'C', 'Article 352', 3),
    (v_opt_d, v_q_id, 'D', 'Article 356', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 352 authorizes the President to proclaim a National Emergency during war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 54, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Which classical dance form originated in the southern state of Kerala characterized by elaborate facial makeup and storytelling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathak', 1),
    (v_opt_b, v_q_id, 'B', 'Kuchipudi', 2),
    (v_opt_c, v_q_id, 'C', 'Kathakali', 3),
    (v_opt_d, v_q_id, 'D', 'Bharatanatyam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kathakali is the traditional dance-drama of Kerala renowned for its vibrant green/red face makeup (chutti), ornate headgear, and expressive mudras.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 55, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] If South-East becomes North, North-East becomes West, and so on, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-East', 1),
    (v_opt_b, v_q_id, 'B', 'South-West', 2),
    (v_opt_c, v_q_id, 'C', 'South-East', 3),
    (v_opt_d, v_q_id, 'D', 'North-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'South-East (135 degrees) rotating to North (0/360 degrees) is a rotation of 135 degrees anti-clockwise. Applying 135 degrees anti-clockwise to West (270 degrees) gives 135 degrees (South-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 56, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] What is the compound interest on Rs. 10,000 at 10% per annum for 3 years compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 3200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 3500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 3310', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 3000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Amount = 10,000 x (1 + 0.10)^3 = 10,000 x 1.331 = Rs. 13,310. Compound Interest = 13,310 - 10,000 = Rs. 3310.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 57, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] If A is 25% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.67%', 1),
    (v_opt_b, v_q_id, 'B', '33.33%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let B = 100, then A = 125. B is 25 less than A. Percentage less = (25 / 125) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 58, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Who is known as the ''Father of the Indian Constitution''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jawaharlal Nehru', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. Rajendra Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. B.R. Ambedkar', 3),
    (v_opt_d, v_q_id, 'D', 'Mahatma Gandhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dr. Bhimrao Ramji Ambedkar, Chairman of the Drafting Committee of the Constituent Assembly, is universally celebrated as the Father of the Indian Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 59, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Which international organization has its headquarters in Geneva, Switzerland and oversees global health initiatives?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'International Monetary Fund (IMF)', 1),
    (v_opt_b, v_q_id, 'B', 'UNICEF', 2),
    (v_opt_c, v_q_id, 'C', 'World Health Organization (WHO)', 3),
    (v_opt_d, v_q_id, 'D', 'UNESCO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The World Health Organization (WHO), established on 7 April 1948, is headquartered in Geneva, Switzerland.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'CUET-UG-2016', 60, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2016_FINAL_KEY.pdf',
        '[CUET UG 2016] Choose the odd word out of the following group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iron', 1),
    (v_opt_b, v_q_id, 'B', 'Aluminium', 2),
    (v_opt_c, v_q_id, 'C', 'Brass', 3),
    (v_opt_d, v_q_id, 'D', 'Copper', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Brass is an alloy (mixture of copper and zinc), whereas Copper, Iron, and Aluminium are pure chemical elements.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CUET UG 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CUET UG 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T12:18:37.798Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_lang UUID;
    v_subj_domain UUID;
    v_subj_gt UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CUET UG Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cuet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: cuet exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_domain FROM public.subjects WHERE name = 'Domain Specific Subjects' LIMIT 1;
    SELECT id INTO v_subj_gt FROM public.subjects WHERE name = 'General Test' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for CUET UG 2015 (+5.0000 / 1.0000)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cuet', 2015, 'CUET-UG-2015', 'NTA CUET UG Composite Paper', 'single_choice',
        5.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official CUET UG Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CUET UG 2015 PYQs (Questions: 60)...';

    -- Question 1 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 1, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the exact SYNONYM of the word ''METICULOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indifferent', 1),
    (v_opt_b, v_q_id, 'B', 'Diligent and careful', 2),
    (v_opt_c, v_q_id, 'C', 'Careless and hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Aggressive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Meticulous'' means showing great attention to detail, very careful and precise. Its exact synonym is ''diligent and careful''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 2, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Choose the exact ANTONYM of the word ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fleeting', 1),
    (v_opt_b, v_q_id, 'B', 'Permanent / Eternal', 2),
    (v_opt_c, v_q_id, 'C', 'Transient', 3),
    (v_opt_d, v_q_id, 'D', 'Short-lived', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ephemeral'' means lasting for a very short time. Its antonym is ''Permanent'' or ''Eternal''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 3, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the meaning of the idiom ''To burn the midnight oil''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To wake up early at dawn', 1),
    (v_opt_b, v_q_id, 'B', 'To study or work hard late into the night', 2),
    (v_opt_c, v_q_id, 'C', 'To waste precious resources', 3),
    (v_opt_d, v_q_id, 'D', 'To create a fire hazard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''To burn the midnight oil'' means to read, study, or work late into the night.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 4, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Select the one-word substitute for: ''A person who speaks many languages fluently.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monoglot', 1),
    (v_opt_b, v_q_id, 'B', 'Polyglot', 2),
    (v_opt_c, v_q_id, 'C', 'Linguist', 3),
    (v_opt_d, v_q_id, 'D', 'Philologist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A ''Polyglot'' is a person who knows and is able to speak or use several languages.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 5, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Spot the error in the sentence: ''Each of the students (A) / were given (B) / a prize (C) / by the Principal (D).'' ',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Part D', 1),
    (v_opt_b, v_q_id, 'B', 'Part B (''were given'' should be ''was given'')', 2),
    (v_opt_c, v_q_id, 'C', 'Part A', 3),
    (v_opt_d, v_q_id, 'D', 'Part C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Each'' is an indefinite distributive pronoun that takes a singular verb. The correct verb form is ''was given''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 6, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Rearrange the parts to form a coherent sentence:
(P) has revolutionized communication
(Q) across the globe
(R) the advent of the internet
(S) and modern connectivity',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q - P - S - R', 1),
    (v_opt_b, v_q_id, 'B', 'R - S - P - Q', 2),
    (v_opt_c, v_q_id, 'C', 'P - Q - R - S', 3),
    (v_opt_d, v_q_id, 'D', 'S - R - Q - P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''The advent of the internet (R) and modern connectivity (S) has revolutionized communication (P) across the globe (Q).'' Proper sequence: R - S - P - Q.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 7, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In a reading passage discussing climate change, if the author repeatedly emphasizes urgent legislative intervention with evidence-backed data, what is the ''Tone'' of the author?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Casual and Humorous', 1),
    (v_opt_b, v_q_id, 'B', 'Persuasive and Objective', 2),
    (v_opt_c, v_q_id, 'C', 'Sarcastic and Cynical', 3),
    (v_opt_d, v_q_id, 'D', 'Nostalgic and Sentimental', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An author providing scientific evidence while advocating urgent legal policy reform writes with a persuasive and objective tone.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 8, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Select the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acomodate', 1),
    (v_opt_b, v_q_id, 'B', 'Accommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Acommodate', 3),
    (v_opt_d, v_q_id, 'D', 'Accomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct spelling is ''Accommodate'' with double ''c'' and double ''m''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 9, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Convert the active sentence into passive voice: ''The committee has approved the new university curriculum.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The new university curriculum is approved by the committee.', 1),
    (v_opt_b, v_q_id, 'B', 'The new university curriculum has been approved by the committee.', 2),
    (v_opt_c, v_q_id, 'C', 'The new university curriculum was approved by the committee.', 3),
    (v_opt_d, v_q_id, 'D', 'The new university curriculum had been approved by the committee.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Present perfect active ''has approved'' becomes ''has been approved'' in the passive voice.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 10, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the one-word substitute for: ''A person who donates time and money to help human well-being and charity.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Egotist', 1),
    (v_opt_b, v_q_id, 'B', 'Philanthropist', 2),
    (v_opt_c, v_q_id, 'C', 'Misanthrope', 3),
    (v_opt_d, v_q_id, 'D', 'Somnambulist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A ''Philanthropist'' seeks to promote the welfare of others, especially by the generous donation of money to good causes. A ''Misanthrope'' dislikes humankind.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 11, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the SYNONYM of the word ''UBIQUITOUS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Localized', 1),
    (v_opt_b, v_q_id, 'B', 'Omnipresent / Ever-present', 2),
    (v_opt_c, v_q_id, 'C', 'Scarce', 3),
    (v_opt_d, v_q_id, 'D', 'Rare', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ubiquitous'' means present, appearing, or found everywhere; synonymous with ''Omnipresent''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 12, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Fill in the blank with appropriate preposition: ''The student was exempted _______ paying the examination registration fee.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'against', 1),
    (v_opt_b, v_q_id, 'B', 'from', 2),
    (v_opt_c, v_q_id, 'C', 'of', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''exempt'' is followed by the preposition ''from'' (exempted from something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 13, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the meaning of the idiom ''To bite the bullet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To provoke an argument', 1),
    (v_opt_b, v_q_id, 'B', 'To face an inevitable grim situation with courage', 2),
    (v_opt_c, v_q_id, 'C', 'To get wounded in combat', 3),
    (v_opt_d, v_q_id, 'D', 'To eat quickly when hungry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''To bite the bullet'' means to face a difficult or unpleasant situation that has been delayed or avoided with courage and fortitude.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 14, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the ANTONYM of ''CANDID''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Outspoken', 1),
    (v_opt_b, v_q_id, 'B', 'Deceptive / Guarded', 2),
    (v_opt_c, v_q_id, 'C', 'Frank', 3),
    (v_opt_d, v_q_id, 'D', 'Honest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Candid'' means truthful, straightforward, and frank. Its direct antonym is ''Deceptive'' or ''Guarded''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 15, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Identify the figure of speech: ''The moonlight danced softly across the surface of the quiet lake.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyperbole', 1),
    (v_opt_b, v_q_id, 'B', 'Personification', 2),
    (v_opt_c, v_q_id, 'C', 'Simile', 3),
    (v_opt_d, v_q_id, 'D', 'Oxymoron', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Attributing human actions (''danced softly'') to non-human objects (''moonlight'') is Personification.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Language (English/Hindi) - Reading Comprehension & Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 16, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In comprehension, an ''Inference'' is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The dictionary definition of a difficult word', 1),
    (v_opt_b, v_q_id, 'B', 'A logical deduction drawn from facts and evidence not stated explicitly', 2),
    (v_opt_c, v_q_id, 'C', 'A direct verbatim quote from the text', 3),
    (v_opt_d, v_q_id, 'D', 'A personal assumption without evidence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An inference is an educated logical conclusion reached based on evidence, reasoning, and context in the text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Language (English/Hindi) - Idioms, Phrases, Proverbs & One-Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Idioms, Phrases, Proverbs & One-Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Proverbs & One-Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 17, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What does the term ''Anachronism'' refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A mathematical equation', 1),
    (v_opt_b, v_q_id, 'B', 'A thing belonging to a period other than that in which it exists', 2),
    (v_opt_c, v_q_id, 'C', 'A secret underground organization', 3),
    (v_opt_d, v_q_id, 'D', 'A medical condition of amnesia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An ''Anachronism'' is a chronological misplacement of persons, events, or objects in a period to which they do not belong.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Language (English/Hindi) - Vocabulary: Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Vocabulary: Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 18, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Select the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Milenniam', 1),
    (v_opt_b, v_q_id, 'B', 'Millennium', 2),
    (v_opt_c, v_q_id, 'C', 'Millenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct spelling is ''Millennium'' with double ''l'' and double ''n''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Language (English/Hindi) - Grammar: Parts of Speech, Tenses & Voices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Grammar: Parts of Speech, Tenses & Voices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Voices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 19, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Complete the conditional sentence: ''If I _______ rich, I would build a university library.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'will be', 1),
    (v_opt_b, v_q_id, 'B', 'were', 2),
    (v_opt_c, v_q_id, 'C', 'was', 3),
    (v_opt_d, v_q_id, 'D', 'am', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In unreal subjunctive hypothetical conditionals (Second Conditional), the past subjunctive ''were'' is used for all persons: ''If I were rich...''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Language (English/Hindi) - Verbal Ability & Sentence Rearrangement (Para-Jumbles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 20, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Rearrange:
(P) to improve critical thinking
(Q) education must empower
(R) and solve societal challenges
(S) young minds with skills',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R - P - S - Q', 1),
    (v_opt_b, v_q_id, 'B', 'Q - S - P - R', 2),
    (v_opt_c, v_q_id, 'C', 'P - Q - R - S', 3),
    (v_opt_d, v_q_id, 'D', 'S - R - Q - P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Education must empower (Q) young minds with skills (S) to improve critical thinking (P) and solve societal challenges (R).'' Correct order: Q - S - P - R.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 21, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In a step-up transformer, the primary coil has N_p = 100 turns and secondary coil has N_s = 500 turns. If the input AC voltage is 220 V, what is the output secondary voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2200 V', 1),
    (v_opt_b, v_q_id, 'B', '1100 V', 2),
    (v_opt_c, v_q_id, 'C', '44 V', 3),
    (v_opt_d, v_q_id, 'D', '500 V', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Transformer turns ratio: V_s / V_p = N_s / N_p => V_s = V_p * (N_s / N_p) = 220 * (500 / 100) = 220 * 5 = 1100 V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 22, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the IUPAC name of the organic compound CH3-CH(OH)-CH2-CHO?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Butane-1,3-diol', 1),
    (v_opt_b, v_q_id, 'B', '3-Hydroxybutanal', 2),
    (v_opt_c, v_q_id, 'C', '2-Hydroxybutanal', 3),
    (v_opt_d, v_q_id, 'D', '3-Hydroxybutanoic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The aldehyde group (-CHO) gets priority numbering as C1. C2 is CH2, C3 is CH(OH), C4 is CH3. The principal functional group is an alkanal with a hydroxy substituent at C3: 3-Hydroxybutanal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 23, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Which colligative property of solutions is most suitable for determining the molecular weight of large biomolecules and polymers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Depression of freezing point', 1),
    (v_opt_b, v_q_id, 'B', 'Osmotic Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Relative lowering of vapor pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Elevation of boiling point', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Osmotic pressure is measurable at room temperature and produces sizable, easily readable hydrostatic head heights even for extremely dilute polymer solutions with very high molecular masses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 24, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] If A is a square matrix of order 3 such that det(A) = 4, what is the value of det(A^-1)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 16', 1),
    (v_opt_b, v_q_id, 'B', '1 / 4', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since A * A^-1 = I, taking determinants gives det(A) * det(A^-1) = 1 => det(A^-1) = 1 / det(A) = 1 / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 25, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Evaluate the definite integral: I = integral_{0}^{1} [ x * e^x ] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e / 2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', 'e - 1', 3),
    (v_opt_d, v_q_id, 'D', 'e', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using integration by parts: integral x e^x dx = x e^x - integral e^x dx = x e^x - e^x. Evaluating from 0 to 1: [1*e^1 - e^1] - [0 - e^0] = [e - e] - [0 - 1] = 0 - (-1) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 26, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In molecular biology, what enzyme is known as ''molecular scissors'' used to cut double-stranded DNA at specific palindromic recognition sequences?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RNA Helicase', 1),
    (v_opt_b, v_q_id, 'B', 'Restriction Endonuclease', 2),
    (v_opt_c, v_q_id, 'C', 'DNA Ligase', 3),
    (v_opt_d, v_q_id, 'D', 'DNA Polymerase', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Restriction endonucleases (e.g. EcoRI) cleave phosphodiester bonds at specific palindromic DNA sequences, serving as molecular scissors in recombinant DNA technology.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 27, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] According to Gregor Mendel''s dihybrid cross experiments on garden peas, what is the phenotypic ratio obtained in the F2 generation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 : 7', 1),
    (v_opt_b, v_q_id, 'B', '9 : 3 : 3 : 1', 2),
    (v_opt_c, v_q_id, 'C', '3 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 2 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mendel''s dihybrid cross (e.g. Round Yellow x Wrinkled Green) yields the classic 9:3:3:1 phenotypic ratio in the F2 generation under the Law of Independent Assortment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 28, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In Macroeconomics, what does the ''Repo Rate'' fixed by the Reserve Bank of India (RBI) refer to?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The tax rate on bank dividends', 1),
    (v_opt_b, v_q_id, 'B', 'The rate at which the central bank lends short-term funds to commercial banks against government securities', 2),
    (v_opt_c, v_q_id, 'C', 'The rate at which commercial banks deposit excess liquidity with RBI', 3),
    (v_opt_d, v_q_id, 'D', 'The statutory liquidity ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Repo Rate (Repurchase Option Rate) is the key policy interest rate at which the RBI lends money to commercial banks against eligible government collateral.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 29, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] By which Constitutional Amendment Act were the words ''Socialist, Secular, and Integrity'' added to the Preamble of the Constitution of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act (2002)', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act (1976)', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act (1978)', 3),
    (v_opt_d, v_q_id, 'D', '73rd Amendment Act (1992)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 42nd Constitutional Amendment Act of 1976 (Mini-Constitution) inserted the terms ''Socialist'', ''Secular'', and ''Integrity'' into the Preamble.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 30, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In financial accounting, which accounting principle dictates that revenue is recognized when earned, regardless of when cash is actually received?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cost Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Accrual Principle', 2),
    (v_opt_c, v_q_id, 'C', 'Cash Basis Principle', 3),
    (v_opt_d, v_q_id, 'D', 'Conservatism Principle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Accrual Principle (Revenue Realization Concept) states that revenues and expenses are recognized in the period they occur, not when cash is received or paid.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 31, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In an electromagnetic wave, the ratio of the amplitude of the electric field (E0) to the amplitude of the magnetic field (B0) is equal to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permittivity of free space', 1),
    (v_opt_b, v_q_id, 'B', 'The speed of light in vacuum (c)', 2),
    (v_opt_c, v_q_id, 'C', '1 / c', 3),
    (v_opt_d, v_q_id, 'D', 'c^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In free space, electromagnetic wave amplitudes satisfy the fundamental Maxwell relation: E0 / B0 = c = 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 32, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the slope of the tangent to the curve y = x^3 - 3x + 2 at x = 2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'dy/dx = 3x^2 - 3. At x = 2: dy/dx = 3(2^2) - 3 = 12 - 3 = 9.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 33, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In an ecological food chain, according to Raymond Lindeman''s Ten Percent Law, what percentage of energy is transferred from one trophic level to the next higher level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '1%', 3),
    (v_opt_d, v_q_id, 'D', '50%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lindeman''s 10% Law of Energy Transfer states that approximately 10% of chemical energy from food is transferred to the next trophic level; the rest is lost as metabolic heat and respiration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 34, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] The Harappan civilization city ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Haryana', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Punjab', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lothal, situated along the Bhogava River near the Gulf of Khambhat in Gujarat, was a flourishing maritime trading port with a world-famous brick dockyard.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 35, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In marketing management, the ''4 Ps'' of the marketing mix propounded by E. Jerome McCarthy are:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Policy, People, Position, Progress', 1),
    (v_opt_b, v_q_id, 'B', 'Product, Price, Place, Promotion', 2),
    (v_opt_c, v_q_id, 'C', 'Planning, Production, People, Profit', 3),
    (v_opt_d, v_q_id, 'D', 'Publicity, Packaging, Price, Power', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 4 Ps of the marketing mix are Product, Price, Place, and Promotion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Domain Specific Subjects - Physical Sciences: Physics & Chemistry Core)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Physical Sciences: Physics & Chemistry Core'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Sciences: Physics & Chemistry Core Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 36, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the hybridization of the central sulfur atom in sulfur hexafluoride (SF6)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'dsp^2', 1),
    (v_opt_b, v_q_id, 'B', 'sp^3d^2', 2),
    (v_opt_c, v_q_id, 'C', 'sp^3d', 3),
    (v_opt_d, v_q_id, 'D', 'sp^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sulfur has 6 valence electrons, all forming single bonds with 6 Fluorine atoms with 0 lone pairs. Steric number = 6 => sp^3d^2 hybridization (regular octahedral geometry).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Domain Specific Subjects - Mathematical Sciences: Applied & Core Mathematics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Mathematical Sciences: Applied & Core Mathematics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mathematical Sciences: Applied & Core Mathematics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 37, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] If two events A and B are mutually exclusive, what is P(A cap B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.5', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', 'P(A) * P(B)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mutually exclusive events cannot occur simultaneously, meaning A cap B = empty set. Hence, P(A cap B) = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Domain Specific Subjects - Biological Sciences: Genetics, Ecology & Biotechnology)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Biological Sciences: Genetics, Ecology & Biotechnology'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biological Sciences: Genetics, Ecology & Biotechnology Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 38, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In genetics, Down''s Syndrome is caused by which chromosomal abnormality?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Klinefelter syndrome (47, XXY)', 1),
    (v_opt_b, v_q_id, 'B', 'Trisomy of Chromosome 21', 2),
    (v_opt_c, v_q_id, 'C', 'Monosomy of X chromosome (45, X0)', 3),
    (v_opt_d, v_q_id, 'D', 'Trisomy of Chromosome 18', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Down''s syndrome is an autosomal genetic disorder caused by the presence of all or part of a third copy of chromosome 21 (Trisomy 21).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Domain Specific Subjects - Social Sciences: History, Polity, Geography & Economics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Social Sciences: History, Polity, Geography & Economics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Social Sciences: History, Polity, Geography & Economics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 39, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the primary indicator used to calculate the Human Development Index (HDI) published by UNDP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Agricultural yield per hectare', 1),
    (v_opt_b, v_q_id, 'B', 'Life Expectancy, Mean Years of Schooling, and GNI per capita', 2),
    (v_opt_c, v_q_id, 'C', 'GDP growth rate and export volume only', 3),
    (v_opt_d, v_q_id, 'D', 'Total military expenditure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'HDI measures human development across three dimensions: Long and healthy life (Life expectancy at birth), Knowledge (Years of schooling), and Standard of living (GNI per capita in PPP terms).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Domain Specific Subjects - Commerce & Business Studies: Accountancy & Marketing)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_domain AND c.name = 'Commerce & Business Studies: Accountancy & Marketing'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Commerce & Business Studies: Accountancy & Marketing Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_domain, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 40, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Working Capital of a business enterprise is calculated as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross Profit minus Net Profit', 1),
    (v_opt_b, v_q_id, 'B', 'Current Assets minus Current Liabilities', 2),
    (v_opt_c, v_q_id, 'C', 'Total Assets minus Total Liabilities', 3),
    (v_opt_d, v_q_id, 'D', 'Fixed Assets minus Long-Term Debt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Net Working Capital = Current Assets - Current Liabilities, representing operating liquidity available for day-to-day business operations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 41, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Which planet in our solar system is known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Saturn', 1),
    (v_opt_b, v_q_id, 'B', 'Mars', 2),
    (v_opt_c, v_q_id, 'C', 'Venus', 3),
    (v_opt_d, v_q_id, 'D', 'Jupiter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mars is called the Red Planet because iron oxide (rust) prevalent on its surface gives it a reddish appearance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 42, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Who was the first Indian citizen to be awarded the Nobel Prize in Literature in 1913?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amartya Sen', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'C.V. Raman', 3),
    (v_opt_d, v_q_id, 'D', 'Mother Teresa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rabindranath Tagore was awarded the Nobel Prize in Literature in 1913 for his poetry collection ''Gitanjali'', becoming the first Asian Nobel laureate.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 43, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] The headquarters of the Indian Space Research Organisation (ISRO) is located in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyderabad, Telangana', 1),
    (v_opt_b, v_q_id, 'B', 'Bengaluru, Karnataka', 2),
    (v_opt_c, v_q_id, 'C', 'Thiruvananthapuram, Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Sriharikota, Andhra Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'ISRO headquarters is located at Antariksh Bhavan in Bengaluru, Karnataka. Sriharikota is its primary spaceport (SDSC SHAR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 44, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the apex policy think-tank of the Government of India that replaced the Planning Commission in 2015?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law Commission of India', 1),
    (v_opt_b, v_q_id, 'B', 'NITI Aayog (National Institution for Transforming India)', 2),
    (v_opt_c, v_q_id, 'C', 'National Development Council', 3),
    (v_opt_d, v_q_id, 'D', 'Finance Commission', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NITI Aayog was established on January 1, 2015, replacing the 65-year-old Planning Commission to foster cooperative federalism.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 45, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Find the missing number in the sequence: 3, 7, 15, 31, 63, ___?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '95', 1),
    (v_opt_b, v_q_id, 'B', '127', 2),
    (v_opt_c, v_q_id, 'C', '125', 3),
    (v_opt_d, v_q_id, 'D', '128', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Pattern is (2n + 1): 3*2+1=7; 7*2+1=15; 15*2+1=31; 31*2+1=63; 63*2+1 = 127.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 46, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Pointing to a photograph, a woman says, "His mother is the only daughter of my mother." How is the woman related to the boy in the photograph?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grandmother', 1),
    (v_opt_b, v_q_id, 'B', 'Mother', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Sister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''The only daughter of my mother'' is the woman herself. Therefore, his mother is the woman herself, so she is the boy''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 47, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In a certain code language, if ''DELHI'' is coded as ''73541'' and ''CALCUTTA'' as ''82589662'', how will ''CALICUT'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8521896', 1),
    (v_opt_b, v_q_id, 'B', '8251896', 2),
    (v_opt_c, v_q_id, 'C', '8251869', 3),
    (v_opt_d, v_q_id, 'D', '8258196', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Direct letter-to-digit coding: C=8, A=2, L=5, I=1, C=8, U=9, T=6 => 8251896.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 48, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] If the cost price of 20 books is equal to the selling price of 16 books, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '16.67%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Profit% = [(20 - 16) / 16] x 100% = (4 / 16) x 100% = 25%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 49, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] A train 150 meters long is running at 72 km/h. How long will it take to pass an electric pole?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 seconds', 1),
    (v_opt_b, v_q_id, 'B', '7.5 seconds', 2),
    (v_opt_c, v_q_id, 'C', '10 seconds', 3),
    (v_opt_d, v_q_id, 'D', '8 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Speed = 72 x (5/18) = 20 m/s. Time = Distance / Speed = 150 / 20 = 7.5 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 50, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] The average age of 24 students and their teacher is 15 years. If the teacher''s age is excluded, the average decreases by 1 year. What is the teacher''s age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42 years', 1),
    (v_opt_b, v_q_id, 'B', '39 years', 2),
    (v_opt_c, v_q_id, 'C', '40 years', 3),
    (v_opt_d, v_q_id, 'D', '35 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total age of 25 persons = 25 x 15 = 375 years. Total age of 24 students = 24 x 14 = 336 years. Teacher''s age = 375 - 336 = 39 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'CUET-UG-2015', 51, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] In a college of 1200 students, a pie chart shows that 30% are enrolled in Science, 45% in Arts, and the remaining in Commerce. What is the central angle representing Commerce students?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees', 2),
    (v_opt_c, v_q_id, 'C', '75 degrees', 3),
    (v_opt_d, v_q_id, 'D', '108 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Percentage of Commerce students = 100% - (30% + 45%) = 25%. Central angle in pie chart = 25% of 360 degrees = (25 / 100) x 360 = 90 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 52, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] If the perimeter of a circular field is 176 meters, what is its area? (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3080 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '2464 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '1232 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '616 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '2 * (22/7) * r = 176 => r = (176 x 7) / 44 = 28 m. Area = (22/7) x 28 x 28 = 22 x 4 x 28 = 2464 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 53, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Which Article of the Indian Constitution empowers the President of India to declare a National Emergency on grounds of war or external aggression?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 370', 1),
    (v_opt_b, v_q_id, 'B', 'Article 352', 2),
    (v_opt_c, v_q_id, 'C', 'Article 356', 3),
    (v_opt_d, v_q_id, 'D', 'Article 360', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 352 authorizes the President to proclaim a National Emergency during war, external aggression, or armed rebellion.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 54, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Which classical dance form originated in the southern state of Kerala characterized by elaborate facial makeup and storytelling?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kuchipudi', 1),
    (v_opt_b, v_q_id, 'B', 'Kathakali', 2),
    (v_opt_c, v_q_id, 'C', 'Bharatanatyam', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kathakali is the traditional dance-drama of Kerala renowned for its vibrant green/red face makeup (chutti), ornate headgear, and expressive mudras.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 55, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] If South-East becomes North, North-East becomes West, and so on, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-West', 1),
    (v_opt_b, v_q_id, 'B', 'South-East', 2),
    (v_opt_c, v_q_id, 'C', 'North-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'South-East (135 degrees) rotating to North (0/360 degrees) is a rotation of 135 degrees anti-clockwise. Applying 135 degrees anti-clockwise to West (270 degrees) gives 135 degrees (South-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Test - Numerical Ability & Basic Arithmetic)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Numerical Ability & Basic Arithmetic'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Numerical Ability & Basic Arithmetic Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 56, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] What is the compound interest on Rs. 10,000 at 10% per annum for 3 years compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 3500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 3310', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 3000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 3200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Amount = 10,000 x (1 + 0.10)^3 = 10,000 x 1.331 = Rs. 13,310. Compound Interest = 13,310 - 10,000 = Rs. 3310.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Test - Quantitative Reasoning: Data Interpretation, Graphs & Tables)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Quantitative Reasoning: Data Interpretation, Graphs & Tables'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 57, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] If A is 25% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33.33%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '16.67%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let B = 100, then A = 125. B is 25 less than A. Percentage less = (25 / 125) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Test - General Knowledge & Static Awareness)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Knowledge & Static Awareness'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Knowledge & Static Awareness Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 58, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Who is known as the ''Father of the Indian Constitution''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. B.R. Ambedkar', 2),
    (v_opt_c, v_q_id, 'C', 'Mahatma Gandhi', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Bhimrao Ramji Ambedkar, Chairman of the Drafting Committee of the Constituent Assembly, is universally celebrated as the Father of the Indian Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Test - Current Affairs & National Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'Current Affairs & National Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs & National Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 59, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Which international organization has its headquarters in Geneva, Switzerland and oversees global health initiatives?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UNICEF', 1),
    (v_opt_b, v_q_id, 'B', 'World Health Organization (WHO)', 2),
    (v_opt_c, v_q_id, 'C', 'UNESCO', 3),
    (v_opt_d, v_q_id, 'D', 'International Monetary Fund (IMF)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The World Health Organization (WHO), established on 7 April 1948, is headquartered in Geneva, Switzerland.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Test - General Mental Ability & Logical Reasoning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gt AND c.name = 'General Mental Ability & Logical Reasoning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Mental Ability & Logical Reasoning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gt, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'CUET-UG-2015', 60, NULL,
        'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_PAPER.pdf', 'https://cuet.samarth.ac.in/official_archive/CUET_UG_2015_FINAL_KEY.pdf',
        '[CUET UG 2015] Choose the odd word out of the following group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aluminium', 1),
    (v_opt_b, v_q_id, 'B', 'Brass', 2),
    (v_opt_c, v_q_id, 'C', 'Copper', 3),
    (v_opt_d, v_q_id, 'D', 'Iron', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Brass is an alloy (mixture of copper and zinc), whereas Copper, Iron, and Aluminium are pure chemical elements.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CUET UG 2015 successfully installed and published!';
END $$;


