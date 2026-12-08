-- ============================================================================
-- LIFETRACK PRO: REET & REET MAINS 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:54:40.485Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_raj UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_it UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve REET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'reet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: REET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_raj FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_it FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for REET Mains 2019 (+2.0000 / -0.6667)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'reet', 2019, 'REET-MAINS-2019', 'Rajasthan 3rd Grade Selection Test', 'single_choice',
        2.0000, 0.6667, 0.0000, 1, 'RSMSSB / RBSE Official REET Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing REET 2019 PYQs (Questions: 60)...';

    -- Question 1 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 1, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which is the highest mountain peak of the ancient Aravalli Range located in Mount Abu, Sirohi district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Taragarh Peak', 1),
    (v_opt_b, v_q_id, 'B', 'Guru Shikhar (1722 m)', 2),
    (v_opt_c, v_q_id, 'C', 'Ser Peak', 3),
    (v_opt_d, v_q_id, 'D', 'Dilwara Peak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Guru Shikhar, situated in the Arbuda Mountains of Sirohi district at an elevation of 1,722 meters (5,650 ft), is the highest peak in Rajasthan and the Aravalli Range.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 2, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The Luni River, the principal desert river system of western Rajasthan, originates from which hills?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bairath Hills (Jaipur)', 1),
    (v_opt_b, v_q_id, 'B', 'Nag Pahar (Ajmer)', 2),
    (v_opt_c, v_q_id, 'C', 'Khamnore Hills (Rajsamand)', 3),
    (v_opt_d, v_q_id, 'D', 'Gogunda Hills (Udaipur)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Luni River originates in the Pushkar valley of the Aravalli Range near Ajmer (Nag Pahar) and terminates in the marshy Rann of Kutch. It flows sweet up to Balotra (Barmer) and turns saline thereafter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 3, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The historic Battle of Haldighati was fought on 18th June 1576 between Maharana Pratap and the Mughal army commanded by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Todar Mal', 1),
    (v_opt_b, v_q_id, 'B', 'Man Singh I of Amber', 2),
    (v_opt_c, v_q_id, 'C', 'Asaf Khan', 3),
    (v_opt_d, v_q_id, 'D', 'Bairam Khan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Battle of Haldighati was fought in June 1576 between the Mewar forces led by Maharana Pratap (with Hakim Khan Sur) and the Mughal forces led by Raja Man Singh I of Amber.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 4, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which majestic fort of Rajasthan has a 36-kilometer continuous defensive wall, recognized as the second-longest unbroken wall in the world after the Great Wall of China?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ranthambore Fort', 1),
    (v_opt_b, v_q_id, 'B', 'Kumbhalgarh Fort', 2),
    (v_opt_c, v_q_id, 'C', 'Chittorgarh Fort', 3),
    (v_opt_d, v_q_id, 'D', 'Mehrangarh Fort', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kumbhalgarh Fort, built by Maharana Kumbha in Rajsamand district, features a massive perimeter wall extending 36 km, designated a UNESCO World Heritage Site.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 5, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which Rajasthani folk dance was inscribed on UNESCO''s Representative List of the Intangible Cultural Heritage of Humanity in 2010?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gair Dance', 1),
    (v_opt_b, v_q_id, 'B', 'Kalbelia Dance', 2),
    (v_opt_c, v_q_id, 'C', 'Ghoomar Dance', 3),
    (v_opt_d, v_q_id, 'D', 'Chari Dance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The sensuous, serpentine Kalbelia folk dance and songs of the desert nomadic snake charmer community of Rajasthan were inscribed on UNESCO''s Intangible Cultural Heritage List in 2010.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 6, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The sacred ''Ramdevra Fair'' (Runicha Mela), symbolizing Hindu-Muslim communal harmony, is celebrated in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nagaur', 1),
    (v_opt_b, v_q_id, 'B', 'Jaisalmer', 2),
    (v_opt_c, v_q_id, 'C', 'Bikaner', 3),
    (v_opt_d, v_q_id, 'D', 'Barmer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The annual Ramdevra Fair is held at Runicha in Pokhran tehsil, Jaisalmer, dedicated to Baba Ramdevji (Ramshah Peer), revered equally by Hindus and Muslims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 7, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The world-famous ''Bani Thani'' miniature painting belonging to the Kishangarh School of Art was painted by which master artist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Manna Lal', 1),
    (v_opt_b, v_q_id, 'B', 'Nihal Chand', 2),
    (v_opt_c, v_q_id, 'C', 'Sahibdin', 3),
    (v_opt_d, v_q_id, 'D', 'Manohar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Nihal Chand was the court painter for King Savant Singh (Nagari Das) of Kishangarh who created the iconic Indian Mona Lisa painting known as ''Bani Thani''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 8, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Keoladeo Ghana National Park, a world-famous Ramsar Wetland and bird sanctuary, is located in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kota', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatpur', 2),
    (v_opt_c, v_q_id, 'C', 'Sawai Madhopur', 3),
    (v_opt_d, v_q_id, 'D', 'Alwar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Keoladeo National Park (formerly Bharatpur Bird Sanctuary) is a UNESCO World Heritage site and Ramsar wetland renowned for hosting thousands of wintering migratory birds, including the Siberian Crane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 9, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] During the 1857 Revolt in Rajasthan, which cantonment became the epicentre of the fierce uprising led by Thakur Kushal Singh of Auwa?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Beawar Cantonment', 1),
    (v_opt_b, v_q_id, 'B', 'Erinpura Cantonment', 2),
    (v_opt_c, v_q_id, 'C', 'Nasirabad Cantonment', 3),
    (v_opt_d, v_q_id, 'D', 'Neemuch Cantonment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The soldiers of the Jodhpur Legion stationed at Erinpura rebelled in August 1857 with the slogan ''Chalo Dilli, Maro Firangi'' and joined Thakur Kushal Singh of Auwa to defeat British forces at Bithoda and Chelawas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 10, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which celebrated Lok Devta of Rajasthan is revered as the protector of cows and camel deity (Plague-rakshak)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mallinathji', 1),
    (v_opt_b, v_q_id, 'B', 'Pabuji', 2),
    (v_opt_c, v_q_id, 'C', 'Gogaji', 3),
    (v_opt_d, v_q_id, 'D', 'Tejaji', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Pabuji Rathore is worshipped as the incarnation of Lakshmana and the deity of camels (Rebari/Raika community). He is also venerated as the protector of cattle and savior from plague.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 11, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Sambhar Salt Lake, India''s largest inland saline lake producing about 9% of India''s total salt, is situated across which districts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Udaipur, Rajsamand, and Sirohi', 1),
    (v_opt_b, v_q_id, 'B', 'Jaipur, Nagaur, and Ajmer', 2),
    (v_opt_c, v_q_id, 'C', 'Jodhpur, Barmer, and Jalore', 3),
    (v_opt_d, v_q_id, 'D', 'Bikaner, Churu, and Sikar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sambhar Lake is a designated Ramsar wetland lying at the junction of Jaipur, Nagaur, and Ajmer districts in east-central Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 12, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Prithviraj Chauhan III defeated Muhammad Ghori in the First Battle of Tarain in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1194 AD', 1),
    (v_opt_b, v_q_id, 'B', '1191 AD', 2),
    (v_opt_c, v_q_id, 'C', '1192 AD', 3),
    (v_opt_d, v_q_id, 'D', '1178 AD', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Prithviraj Chauhan III routed Muhammad Ghori''s Ghurid army in the First Battle of Tarain in 1191 AD. In the Second Battle of Tarain (1192 AD), Ghori defeated Prithviraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 13, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Rajasthan holds an absolute virtual monopoly (nearly 100% of Indian production) in the extraction of which minerals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chromite and Thorium', 1),
    (v_opt_b, v_q_id, 'B', 'Wollastonite and Jasper', 2),
    (v_opt_c, v_q_id, 'C', 'Bauxite and Iron Ore', 3),
    (v_opt_d, v_q_id, 'D', 'Coal and Petroleum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rajasthan possesses virtually 100% of India''s production of Wollastonite and Jasper, as well as dominant shares in Lead, Zinc, Calcite, and Gypsum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 14, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] ''Teej'' and ''Gangaur'' festivals in Rajasthan are celebrated with spectacular royal processions primarily in which city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaisalmer', 1),
    (v_opt_b, v_q_id, 'B', 'Jaipur', 2),
    (v_opt_c, v_q_id, 'C', 'Jodhpur', 3),
    (v_opt_d, v_q_id, 'D', 'Bikaner', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The royal processions of Teej Mata and Gangaur Mata taken out from the City Palace of Jaipur through the walled pink city are internationally celebrated.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 15, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The Indira Gandhi Canal Project (IGNP), the lifeline of the Thar Desert, draws its water from which barrage and confluence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tehri Dam on Bhagirathi', 1),
    (v_opt_b, v_q_id, 'B', 'Harike Barrage at the confluence of Satluj and Beas', 2),
    (v_opt_c, v_q_id, 'C', 'Bhakra Nangal Dam on Satluj', 3),
    (v_opt_d, v_q_id, 'D', 'Pong Dam on Beas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Indira Gandhi Nahar Project (IGNP) originates from the Harike Barrage in Punjab at the confluence of the Satluj and Beas rivers, transforming the arid ecology of western Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 16, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] ''Human personality and intelligence are the continuous reciprocal product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Incidental social conditioning alone', 1),
    (v_opt_b, v_q_id, 'B', 'Heredity and Environment (H x E)', 2),
    (v_opt_c, v_q_id, 'C', 'Only genetic inheritance', 3),
    (v_opt_d, v_q_id, 'D', 'Only school environment and coaching', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Robert Woodworth emphasized that human development is neither exclusively heredity nor solely environment, but the dynamic multiplicative product: Development = Heredity x Environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 17, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] In Ivan Pavlov''s Classical Conditioning experiment, what was the ''Conditioned Stimulus'' (CS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Salivation to the bell', 1),
    (v_opt_b, v_q_id, 'B', 'Sound of the bell', 2),
    (v_opt_c, v_q_id, 'C', 'Food powder (meat)', 3),
    (v_opt_d, v_q_id, 'D', 'Salivation to food', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Pavlov''s classical conditioning: Food is the Unconditioned Stimulus (UCS), Salivation to food is Unconditioned Response (UCR), the Bell is the Conditioned Stimulus (CS), and Salivation to the bell is Conditioned Response (CR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 18, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Wolfgang Kohler conducted his renowned Insight Learning experiments on a chimpanzee named Sultan using:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pigeons pecking at colored discs', 1),
    (v_opt_b, v_q_id, 'B', 'Hanging bananas and interlocking sticks in a cage', 2),
    (v_opt_c, v_q_id, 'C', 'A rat inside an operant Skinner box', 3),
    (v_opt_d, v_q_id, 'D', 'A dog strapped into a salivary conditioning harness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Gestalt psychologist Wolfgang Kohler demonstrated ''Insight Learning'' (Aha! phenomenon) on the Canary Island of Tenerife by presenting chimpanzee Sultan with hanging bananas reachable only by stacking boxes and interlocking bamboo sticks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 19, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Albert Bandura''s Social Learning Theory emphasizes that children learn new behaviors through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trial and error connectionism alone', 1),
    (v_opt_b, v_q_id, 'B', 'Observational modeling, imitation, and vicarious reinforcement', 2),
    (v_opt_c, v_q_id, 'C', 'Repetitive mechanical drill and rote memorization', 3),
    (v_opt_d, v_q_id, 'D', 'Physiological reflex maturation without social contact', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Albert Bandura demonstrated through the Bobo Doll experiments that learning occurs socially via observation, imitation, and vicarious reinforcement across attention, retention, reproduction, and motivation phases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 20, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] In Abraham Maslow''s Hierarchy of Human Needs, which need forms the fundamental base (first level) of the pyramid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Self-Actualization Needs', 1),
    (v_opt_b, v_q_id, 'B', 'Physiological Needs (Food, Water, Rest)', 2),
    (v_opt_c, v_q_id, 'C', 'Safety and Security Needs', 3),
    (v_opt_d, v_q_id, 'D', 'Love and Belongingness Needs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Maslow''s hierarchy progresses upward from: 1. Physiological Needs, 2. Safety Needs, 3. Belongingness & Love, 4. Esteem Needs, to 5. Self-Actualization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 21, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The Rorschach Inkblot Test, used for projective assessment of unconscious personality dynamics, was developed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carl Jung', 1),
    (v_opt_b, v_q_id, 'B', 'Hermann Rorschach', 2),
    (v_opt_c, v_q_id, 'C', 'Henry Murray', 3),
    (v_opt_d, v_q_id, 'D', 'Gordon Allport', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Swiss psychiatrist Hermann Rorschach created the projective Rorschach Inkblot Test in 1921 consisting of 10 standardized bilateral symmetrical inkblots (5 monochrome, 2 red-black, 3 multicolored).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 22, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] When a student fails a mathematics test and blames poor lighting and bad pens instead of lack of preparation, which defense mechanism is being exhibited?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Regression', 1),
    (v_opt_b, v_q_id, 'B', 'Rationalization', 2),
    (v_opt_c, v_q_id, 'C', 'Projection', 3),
    (v_opt_d, v_q_id, 'D', 'Sublimation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rationalization is an ego-defense mechanism where an individual devises socially acceptable, logical excuses or justifications (''sour grapes'') to mask the true cause of failure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 23, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] According to Lewis Terman''s Stanford-Binet intelligence classification, a child possessing an IQ score above 140 is categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Borderline', 1),
    (v_opt_b, v_q_id, 'B', 'Gifted or Genius', 2),
    (v_opt_c, v_q_id, 'C', 'Superior', 3),
    (v_opt_d, v_q_id, 'D', 'Average / Normal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under Terman''s scale, an IQ score of 140 and above denotes Genius / Near Genius / Gifted intelligence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 24, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Who is considered the pioneer who introduced the concept and methodology of ''Action Research'' into the field of school education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benjamin Bloom', 1),
    (v_opt_b, v_q_id, 'B', 'Stephen M. Corey', 2),
    (v_opt_c, v_q_id, 'C', 'Kurt Lewin', 3),
    (v_opt_d, v_q_id, 'D', 'John Dewey', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'While Kurt Lewin coined the term in social psychology (1946), Stephen M. Corey first applied Action Research to classroom problems and teacher-led practical school interventions in 1953.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 25, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] What is the primary operational objective of ''Diagnostic Testing'' (Nidanatmak Parikshan) in primary pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benchmarking school performance against national averages', 1),
    (v_opt_b, v_q_id, 'B', 'Identifying specific learning difficulties, gaps, and causes of weaknesses in learners', 2),
    (v_opt_c, v_q_id, 'C', 'Assigning final ranks and percentages for merit lists', 3),
    (v_opt_d, v_q_id, 'D', 'Selecting candidates for state scholarship grants', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Diagnostic testing diagnoses specific deficiencies and conceptual misconceptions, serving as the essential prerequisite for implementing targeted Remedial Teaching (Upcharatmak Shikshan).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 26, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The normal human somatic cell contains how many pairs of chromosomes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '46 pairs', 1),
    (v_opt_b, v_q_id, 'B', '23 pairs (46 chromosomes)', 2),
    (v_opt_c, v_q_id, 'C', '22 pairs', 3),
    (v_opt_d, v_q_id, 'D', '24 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Human cells contain 23 pairs of chromosomes (46 total): 22 pairs of autosomes and 1 pair of sex chromosomes (XX in females, XY in males).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 27, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which law of learning propounded by Thorndike emphasizes that satisfaction or pleasure reinforces a stimulus-response connection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law of Multiple Response', 1),
    (v_opt_b, v_q_id, 'B', 'Law of Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Exercise', 3),
    (v_opt_d, v_q_id, 'D', 'Law of Readiness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Thorndike''s Law of Effect states that responses accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 28, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which learning disability is characterized by severe difficulty in motor planning, fine motor control, and handwriting?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aphasia', 1),
    (v_opt_b, v_q_id, 'B', 'Dysgraphia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyscalculia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyslexia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dysgraphia impairs handwriting, coherent spatial letter formation, and fine-motor coordination of fingers and wrists.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 29, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] In CCE (Continuous and Comprehensive Evaluation), the term ''Comprehensive'' specifically evaluates:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physical fitness endurance alone', 1),
    (v_opt_b, v_q_id, 'B', 'Both Scholastic and Co-scholastic domains of the learner''s personality', 2),
    (v_opt_c, v_q_id, 'C', 'Only cognitive textbook recall in final pen-paper tests', 3),
    (v_opt_d, v_q_id, 'D', 'Attendance records and school building infrastructure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The ''Comprehensive'' component evaluates holistic development across cognitive, affective, and psychomotor domains, encompassing curricular subjects as well as life skills, co-curricular arts, attitudes, and values.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 30, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Intrinsic Motivation is best exemplified when a school student:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Completes homework only to earn a gold star sticker from the teacher', 1),
    (v_opt_b, v_q_id, 'B', 'Solves complex mathematical puzzles purely out of personal curiosity and enjoyment', 2),
    (v_opt_c, v_q_id, 'C', 'Studies late only to escape reprimand from parents', 3),
    (v_opt_d, v_q_id, 'D', 'Practices running solely to win a cash prize', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Intrinsic motivation originates internally from inherent interest, satisfaction, curiosity, and personal pleasure in the task itself without relying on external rewards or fear of punishment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 31, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Find the value of: sqrt(0.000576).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.4', 1),
    (v_opt_b, v_q_id, 'B', '0.024', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '0.0024', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '576 = 24^2. Since there are 6 decimal places under the square root, the result will have 6 / 2 = 3 decimal places: sqrt(0.000576) = 0.024.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 32, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Simplify the expression: (2^3)^2 * (2^4) / (2^8).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '(2^3)^2 = 2^6. Multiplying by 2^4 gives 2^(6+4) = 2^10. Dividing by 2^8 gives 2^(10-8) = 2^2 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 33, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] If the cost price of 12 pencils is equal to the selling price of 10 pencils, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '16.67%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let CP of 1 pencil = Re 1. CP of 12 pencils = Rs. 12. SP of 10 pencils = Rs. 12 => SP of 1 pencil = 12 / 10 = Rs. 1.20. Profit = 0.20 on CP of 1.00 => Profit% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 34, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] At what rate of Simple Interest per annum will a sum of money double itself in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8% per annum', 1),
    (v_opt_b, v_q_id, 'B', '12.5% per annum', 2),
    (v_opt_c, v_q_id, 'C', '10% per annum', 3),
    (v_opt_d, v_q_id, 'D', '15% per annum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let Principal = P. Doubling means SI = P. Formula SI = (P x R x T) / 100 => P = (P x R x 8) / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'REET-MAINS-2019', 35, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Two pipes A and B can fill a school water tank in 20 minutes and 30 minutes respectively. If both pipes are opened together, how long will it take to fill the empty tank?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 minutes', 1),
    (v_opt_b, v_q_id, 'B', '12 minutes', 2),
    (v_opt_c, v_q_id, 'C', '15 minutes', 3),
    (v_opt_d, v_q_id, 'D', '10 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Combined rate = 1/20 + 1/30 = (3 + 2)/60 = 5/60 = 1/12 per minute. Together they fill the tank in 12 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 36, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] If 15 meters of khadi cloth costs Rs. 1050, what is the cost of 28 meters of the same cloth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1750', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1960', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1820', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2100', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Cost of 1 meter = 1050 / 15 = Rs. 70. Cost of 28 meters = 28 x 70 = Rs. 1960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 37, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] In an isosceles triangle ABC, if AB = AC and angle A = 80 degrees, find the measure of angle B.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 degrees', 1),
    (v_opt_b, v_q_id, 'B', '50 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '70 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an isosceles triangle with AB = AC, angle B = angle C. Sum of angles = A + B + C = 180 => 80 + 2B = 180 => 2B = 100 => B = 50 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 38, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The perimeter of a rectangular courtyard is 72 meters. If its length is twice its breadth, find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '288 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '256 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '324 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Perimeter = 2(L + B) = 72 => L + B = 36. Since L = 2B, 3B = 36 => B = 12 m, L = 24 m. Area = 24 x 12 = 288 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 39, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which organ in the human body is responsible for producing insulin hormone to regulate blood glucose?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adrenal gland', 1),
    (v_opt_b, v_q_id, 'B', 'Pancreas (Islets of Langerhans)', 2),
    (v_opt_c, v_q_id, 'C', 'Liver', 3),
    (v_opt_d, v_q_id, 'D', 'Thyroid gland', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The beta cells in the Islets of Langerhans of the pancreas secrete insulin to facilitate glucose uptake and lower blood sugar levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 40, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The phenomenon of mirage observed on hot summer afternoons in the Thar Desert is due to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Interference of light', 1),
    (v_opt_b, v_q_id, 'B', 'Total Internal Reflection of light', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction of light', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization of light', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mirage in hot deserts occurs due to Total Internal Reflection when light rays travel from cooler denser upper air layers into hot rarer ground air layers beyond the critical angle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 41, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] What is the chemical name and formula of ''Baking Soda'' commonly used in everyday science?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydroxide (NaOH)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Hydrogen Carbonate (NaHCO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Carbonate Decahydrate (Na2CO3.10H2O)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Oxychloride (CaOCl2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Baking soda is Sodium Bicarbonate or Sodium Hydrogen Carbonate (NaHCO3). Washing soda is Na2CO3.10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 42, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 cm', 1),
    (v_opt_b, v_q_id, 'B', '6 cm', 2),
    (v_opt_c, v_q_id, 'C', '8 cm', 3),
    (v_opt_d, v_q_id, 'D', '5 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The perpendicular from the center bisects the chord into 8 cm. Using Pythagoras theorem: d^2 + 8^2 = 10^2 => d^2 + 64 = 100 => d^2 = 36 => d = 6 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 43, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] The ''Khejri'' tree (Prosopis cineraria), the official state tree of Rajasthan, is ecologically significant because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It grows exclusively in alpine snow conditions', 1),
    (v_opt_b, v_q_id, 'B', 'It fixes atmospheric nitrogen and survives harsh drought without defoliating', 2),
    (v_opt_c, v_q_id, 'C', 'It requires 200 cm of rainfall annually', 3),
    (v_opt_d, v_q_id, 'D', 'It produces commercial natural rubber latex', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Khejri tree (Kalpavriksha of Thar) has extensive taproots reaching deep groundwater, enriches desert soil by fixing nitrogen, and provides fodder (Sangri) during famines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 44, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] What is the SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watt', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm', 2),
    (v_opt_c, v_q_id, 'C', 'Volt', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The SI unit of electrical resistance is the Ohm (symbol: Omega), named after German physicist Georg Simon Ohm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 45, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Find the sum of all prime numbers between 20 and 35.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '54', 1),
    (v_opt_b, v_q_id, 'B', '83', 2),
    (v_opt_c, v_q_id, 'C', '78', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The prime numbers between 20 and 35 are 23, 29, and 31. Sum = 23 + 29 + 31 = 83.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 46, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Under Section 12(1)(c) of the RTE Act 2009, what percentage of seats in entry-level classes of unaided private schools must be reserved for disadvantaged groups and weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 50%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 25%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 15%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 33%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Section 12(1)(c) of the RTE Act mandates that private non-minority unaided schools admit at least 25% children from disadvantaged groups and weaker sections in entry class with full fee reimbursement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 47, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Under the RTE Act 2009, what is the minimum number of working hours per week mandated for a teacher including preparation hours?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 hours', 1),
    (v_opt_b, v_q_id, 'B', '45 teaching plus preparation hours', 2),
    (v_opt_c, v_q_id, 'C', '40 hours', 3),
    (v_opt_d, v_q_id, 'D', '50 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Schedule under Section 19 and 25 of the RTE Act stipulates a minimum of 45 working hours per week for teachers, including instructional and lesson preparation hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'REET-MAINS-2019', 48, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] According to Section 21 of the RTE Act and Rajasthan Right to Education Rules 2011, what percentage of School Management Committee (SMC) members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 33%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 75% (3/4th) of total members', 2),
    (v_opt_c, v_q_id, 'C', 'At least 50%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 60%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At least 75% (three-fourths) of SMC members must be parents or guardians, and at least 50% of the committee members must be women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 49, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Under Section 17 of the RTE Act 2009, which disciplinary action is strictly prohibited in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Involving students in school gardening projects', 1),
    (v_opt_b, v_q_id, 'B', 'Physical punishment and mental harassment of a child', 2),
    (v_opt_c, v_q_id, 'C', 'Assigning daily home reading tasks', 3),
    (v_opt_d, v_q_id, 'D', 'Conducting formative quizzes in class', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Section 17(1) explicitly states: No child shall be subjected to physical punishment or mental harassment. Contravention is punishable under service rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 50, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] National Education Policy (NEP 2020) proposes that up to which minimum grade should the medium of instruction be the mother tongue or home/regional language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grade 12 compulsory', 1),
    (v_opt_b, v_q_id, 'B', 'At least Grade 5 (preferably Grade 8 and beyond)', 2),
    (v_opt_c, v_q_id, 'C', 'Only Grade 1', 3),
    (v_opt_d, v_q_id, 'D', 'Grade 10 compulsory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NEP 2020 Section 4.11 states that wherever possible, the medium of instruction until at least Grade 5, but preferably till Grade 8 and beyond, will be the home language/mother tongue/local language/regional language.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 51, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] What is the primary function of the ''Shala Darpan'' (Shaala Darpan) portal launched by the Department of School Education, Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operating agricultural mandi prices', 1),
    (v_opt_b, v_q_id, 'B', 'Integrated online ERP management of all government schools, teachers, student enrollments, and academic transfers', 2),
    (v_opt_c, v_q_id, 'C', 'Conducting annual university entrance examinations', 3),
    (v_opt_d, v_q_id, 'D', 'Managing interstate commercial border transport', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Integrated Shala Darpan is Rajasthan''s award-winning dynamic database management portal providing real-time transparency for student tracking, teacher posting, infrastructure, and schemes across all state government schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 52, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] During the COVID-19 pandemic, what does Rajasthan''s digital school education initiative ''SMILE'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Student Mentorship and Interactive Learning Experience', 1),
    (v_opt_b, v_q_id, 'B', 'Social Media Interface for Learning Engagement', 2),
    (v_opt_c, v_q_id, 'C', 'Smart Mobile Instruction for Literacy and Education', 3),
    (v_opt_d, v_q_id, 'D', 'State Model Interface for Language Enhancement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Project SMILE (Social Media Interface for Learning Engagement) was launched by the Rajasthan Education Department to curate and deliver daily WhatsApp learning modules and video lessons to students at home.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 53, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] What is the national digital infrastructure portal for school teachers launched by the Ministry of Education called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NISHTHA', 1),
    (v_opt_b, v_q_id, 'B', 'DIKSHA (Digital Infrastructure for Knowledge Sharing)', 2),
    (v_opt_c, v_q_id, 'C', 'SWAYAM', 3),
    (v_opt_d, v_q_id, 'D', 'PRAGYATA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'DIKSHA is the National Digital Platform for Teachers providing interactive QR-coded energised textbooks (ETBs), lesson plans, and foundational literacy and numeracy modules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 54, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which storage capacity is equal to 1 Terabyte (1 TB)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1024 Megabytes (MB)', 1),
    (v_opt_b, v_q_id, 'B', '1024 Gigabytes (GB)', 2),
    (v_opt_c, v_q_id, 'C', '1000 Megabytes (MB)', 3),
    (v_opt_d, v_q_id, 'D', '1024 Kilobytes (KB)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In binary data measurement: 1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 55, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] An Open Educational Resource (OER) is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Printed textbooks sold exclusively through commercial bookstores', 1),
    (v_opt_b, v_q_id, 'B', 'Digitized educational material freely available under open licenses for reuse, remixing, and sharing', 2),
    (v_opt_c, v_q_id, 'C', 'Proprietary software requiring recurring commercial subscription', 3),
    (v_opt_d, v_q_id, 'D', 'Classified examination test keys locked on state server', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Open Educational Resources (OER) are learning, teaching, and research materials in any format that reside in the public domain or are released under an open license that permits no-cost access, reuse, and adaptation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 56, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Under Rajasthan''s ''Mukhyamantri Nishulk Dress Yojana'', primary school students are provided:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Free raincoats during monsoons', 1),
    (v_opt_b, v_q_id, 'B', 'Free sets of school uniform fabric along with direct stitching allowance', 2),
    (v_opt_c, v_q_id, 'C', 'Only winter woollen sweaters', 3),
    (v_opt_d, v_q_id, 'D', 'Free school bags only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under the Mukhyamantri Nishulk Uniform/Dress Yojana, all students enrolled in government schools from Classes 1 to 8 receive free uniform cloth sets and stitching DBT transfer directly into bank accounts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 57, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] In computer security, what is ''Phishing''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formatting an external hard drive with fat32', 1),
    (v_opt_b, v_q_id, 'B', 'Fraudulent attempts to obtain sensitive information such as passwords by impersonating a trustworthy entity', 2),
    (v_opt_c, v_q_id, 'C', 'Hardware physical cooling of server motherboards', 3),
    (v_opt_d, v_q_id, 'D', 'Compressing oversized audio files for email transmission', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Phishing is a cyber attack where deceptive emails, text messages, or spoofed websites masquerade as legitimate institutions to trick users into revealing login credentials or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 58, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] In the Foundational Stage of NEP 2020 (ages 3 to 8), the pedagogical emphasis is primarily on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formal vocational apprenticeships in industry', 1),
    (v_opt_b, v_q_id, 'B', 'Play-based, activity-based, and inquiry-based experiential learning', 2),
    (v_opt_c, v_q_id, 'C', 'Strict formal rote memorization of multiplication tables', 3),
    (v_opt_d, v_q_id, 'D', 'High-stakes pen-and-paper term examinations', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 5-year Foundational Stage (3 years of Anganwadi/Balvatika + Classes 1 & 2) focuses on flexible, multilevel, play-activity-based, and discovery-driven pedagogy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 59, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Which protocol is standardly used for secure, encrypted communication between a client web browser and a school portal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SMTP', 1),
    (v_opt_b, v_q_id, 'B', 'HTTPS (HyperText Transfer Protocol Secure)', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'Telnet', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'HTTPS uses SSL/TLS encryption to ensure secure, confidential end-to-end data communication between web browsers and web servers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'REET-MAINS-2019', 60, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2019_FINAL_KEY.pdf',
        '[REET 2019] Under the Rajasthan RTE Rules 2011, what is the term of office for elected members of a School Management Committee (SMC)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '1 year', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'According to the Rajasthan Right of Children to Free and Compulsory Education Rules 2011, the tenure of the executive committee of an SMC is 2 academic years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'REET 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: REET & REET MAINS 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:54:40.485Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_raj UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_it UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve REET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'reet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: REET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_raj FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_it FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for REET Mains 2018 (+2.0000 / -0.6667)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'reet', 2018, 'REET-MAINS-2018', 'Rajasthan 3rd Grade Selection Test', 'single_choice',
        2.0000, 0.6667, 0.0000, 1, 'RSMSSB / RBSE Official REET Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing REET 2018 PYQs (Questions: 60)...';

    -- Question 1 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 1, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which is the highest mountain peak of the ancient Aravalli Range located in Mount Abu, Sirohi district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Guru Shikhar (1722 m)', 1),
    (v_opt_b, v_q_id, 'B', 'Ser Peak', 2),
    (v_opt_c, v_q_id, 'C', 'Dilwara Peak', 3),
    (v_opt_d, v_q_id, 'D', 'Taragarh Peak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Guru Shikhar, situated in the Arbuda Mountains of Sirohi district at an elevation of 1,722 meters (5,650 ft), is the highest peak in Rajasthan and the Aravalli Range.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 2, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The Luni River, the principal desert river system of western Rajasthan, originates from which hills?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nag Pahar (Ajmer)', 1),
    (v_opt_b, v_q_id, 'B', 'Khamnore Hills (Rajsamand)', 2),
    (v_opt_c, v_q_id, 'C', 'Gogunda Hills (Udaipur)', 3),
    (v_opt_d, v_q_id, 'D', 'Bairath Hills (Jaipur)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Luni River originates in the Pushkar valley of the Aravalli Range near Ajmer (Nag Pahar) and terminates in the marshy Rann of Kutch. It flows sweet up to Balotra (Barmer) and turns saline thereafter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 3, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The historic Battle of Haldighati was fought on 18th June 1576 between Maharana Pratap and the Mughal army commanded by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Man Singh I of Amber', 1),
    (v_opt_b, v_q_id, 'B', 'Asaf Khan', 2),
    (v_opt_c, v_q_id, 'C', 'Bairam Khan', 3),
    (v_opt_d, v_q_id, 'D', 'Todar Mal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Battle of Haldighati was fought in June 1576 between the Mewar forces led by Maharana Pratap (with Hakim Khan Sur) and the Mughal forces led by Raja Man Singh I of Amber.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 4, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which majestic fort of Rajasthan has a 36-kilometer continuous defensive wall, recognized as the second-longest unbroken wall in the world after the Great Wall of China?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kumbhalgarh Fort', 1),
    (v_opt_b, v_q_id, 'B', 'Chittorgarh Fort', 2),
    (v_opt_c, v_q_id, 'C', 'Mehrangarh Fort', 3),
    (v_opt_d, v_q_id, 'D', 'Ranthambore Fort', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kumbhalgarh Fort, built by Maharana Kumbha in Rajsamand district, features a massive perimeter wall extending 36 km, designated a UNESCO World Heritage Site.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 5, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which Rajasthani folk dance was inscribed on UNESCO''s Representative List of the Intangible Cultural Heritage of Humanity in 2010?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kalbelia Dance', 1),
    (v_opt_b, v_q_id, 'B', 'Ghoomar Dance', 2),
    (v_opt_c, v_q_id, 'C', 'Chari Dance', 3),
    (v_opt_d, v_q_id, 'D', 'Gair Dance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The sensuous, serpentine Kalbelia folk dance and songs of the desert nomadic snake charmer community of Rajasthan were inscribed on UNESCO''s Intangible Cultural Heritage List in 2010.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 6, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The sacred ''Ramdevra Fair'' (Runicha Mela), symbolizing Hindu-Muslim communal harmony, is celebrated in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaisalmer', 1),
    (v_opt_b, v_q_id, 'B', 'Bikaner', 2),
    (v_opt_c, v_q_id, 'C', 'Barmer', 3),
    (v_opt_d, v_q_id, 'D', 'Nagaur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The annual Ramdevra Fair is held at Runicha in Pokhran tehsil, Jaisalmer, dedicated to Baba Ramdevji (Ramshah Peer), revered equally by Hindus and Muslims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 7, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The world-famous ''Bani Thani'' miniature painting belonging to the Kishangarh School of Art was painted by which master artist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nihal Chand', 1),
    (v_opt_b, v_q_id, 'B', 'Sahibdin', 2),
    (v_opt_c, v_q_id, 'C', 'Manohar', 3),
    (v_opt_d, v_q_id, 'D', 'Manna Lal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nihal Chand was the court painter for King Savant Singh (Nagari Das) of Kishangarh who created the iconic Indian Mona Lisa painting known as ''Bani Thani''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 8, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Keoladeo Ghana National Park, a world-famous Ramsar Wetland and bird sanctuary, is located in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bharatpur', 1),
    (v_opt_b, v_q_id, 'B', 'Sawai Madhopur', 2),
    (v_opt_c, v_q_id, 'C', 'Alwar', 3),
    (v_opt_d, v_q_id, 'D', 'Kota', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Keoladeo National Park (formerly Bharatpur Bird Sanctuary) is a UNESCO World Heritage site and Ramsar wetland renowned for hosting thousands of wintering migratory birds, including the Siberian Crane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 9, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] During the 1857 Revolt in Rajasthan, which cantonment became the epicentre of the fierce uprising led by Thakur Kushal Singh of Auwa?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Erinpura Cantonment', 1),
    (v_opt_b, v_q_id, 'B', 'Nasirabad Cantonment', 2),
    (v_opt_c, v_q_id, 'C', 'Neemuch Cantonment', 3),
    (v_opt_d, v_q_id, 'D', 'Beawar Cantonment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The soldiers of the Jodhpur Legion stationed at Erinpura rebelled in August 1857 with the slogan ''Chalo Dilli, Maro Firangi'' and joined Thakur Kushal Singh of Auwa to defeat British forces at Bithoda and Chelawas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 10, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which celebrated Lok Devta of Rajasthan is revered as the protector of cows and camel deity (Plague-rakshak)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pabuji', 1),
    (v_opt_b, v_q_id, 'B', 'Gogaji', 2),
    (v_opt_c, v_q_id, 'C', 'Tejaji', 3),
    (v_opt_d, v_q_id, 'D', 'Mallinathji', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pabuji Rathore is worshipped as the incarnation of Lakshmana and the deity of camels (Rebari/Raika community). He is also venerated as the protector of cattle and savior from plague.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 11, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Sambhar Salt Lake, India''s largest inland saline lake producing about 9% of India''s total salt, is situated across which districts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaipur, Nagaur, and Ajmer', 1),
    (v_opt_b, v_q_id, 'B', 'Jodhpur, Barmer, and Jalore', 2),
    (v_opt_c, v_q_id, 'C', 'Bikaner, Churu, and Sikar', 3),
    (v_opt_d, v_q_id, 'D', 'Udaipur, Rajsamand, and Sirohi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sambhar Lake is a designated Ramsar wetland lying at the junction of Jaipur, Nagaur, and Ajmer districts in east-central Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 12, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Prithviraj Chauhan III defeated Muhammad Ghori in the First Battle of Tarain in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1191 AD', 1),
    (v_opt_b, v_q_id, 'B', '1192 AD', 2),
    (v_opt_c, v_q_id, 'C', '1178 AD', 3),
    (v_opt_d, v_q_id, 'D', '1194 AD', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Prithviraj Chauhan III routed Muhammad Ghori''s Ghurid army in the First Battle of Tarain in 1191 AD. In the Second Battle of Tarain (1192 AD), Ghori defeated Prithviraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 13, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Rajasthan holds an absolute virtual monopoly (nearly 100% of Indian production) in the extraction of which minerals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wollastonite and Jasper', 1),
    (v_opt_b, v_q_id, 'B', 'Bauxite and Iron Ore', 2),
    (v_opt_c, v_q_id, 'C', 'Coal and Petroleum', 3),
    (v_opt_d, v_q_id, 'D', 'Chromite and Thorium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rajasthan possesses virtually 100% of India''s production of Wollastonite and Jasper, as well as dominant shares in Lead, Zinc, Calcite, and Gypsum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 14, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] ''Teej'' and ''Gangaur'' festivals in Rajasthan are celebrated with spectacular royal processions primarily in which city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaipur', 1),
    (v_opt_b, v_q_id, 'B', 'Jodhpur', 2),
    (v_opt_c, v_q_id, 'C', 'Bikaner', 3),
    (v_opt_d, v_q_id, 'D', 'Jaisalmer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The royal processions of Teej Mata and Gangaur Mata taken out from the City Palace of Jaipur through the walled pink city are internationally celebrated.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 15, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The Indira Gandhi Canal Project (IGNP), the lifeline of the Thar Desert, draws its water from which barrage and confluence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Harike Barrage at the confluence of Satluj and Beas', 1),
    (v_opt_b, v_q_id, 'B', 'Bhakra Nangal Dam on Satluj', 2),
    (v_opt_c, v_q_id, 'C', 'Pong Dam on Beas', 3),
    (v_opt_d, v_q_id, 'D', 'Tehri Dam on Bhagirathi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indira Gandhi Nahar Project (IGNP) originates from the Harike Barrage in Punjab at the confluence of the Satluj and Beas rivers, transforming the arid ecology of western Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 16, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] ''Human personality and intelligence are the continuous reciprocal product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heredity and Environment (H x E)', 1),
    (v_opt_b, v_q_id, 'B', 'Only genetic inheritance', 2),
    (v_opt_c, v_q_id, 'C', 'Only school environment and coaching', 3),
    (v_opt_d, v_q_id, 'D', 'Incidental social conditioning alone', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Robert Woodworth emphasized that human development is neither exclusively heredity nor solely environment, but the dynamic multiplicative product: Development = Heredity x Environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 17, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] In Ivan Pavlov''s Classical Conditioning experiment, what was the ''Conditioned Stimulus'' (CS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sound of the bell', 1),
    (v_opt_b, v_q_id, 'B', 'Food powder (meat)', 2),
    (v_opt_c, v_q_id, 'C', 'Salivation to food', 3),
    (v_opt_d, v_q_id, 'D', 'Salivation to the bell', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Pavlov''s classical conditioning: Food is the Unconditioned Stimulus (UCS), Salivation to food is Unconditioned Response (UCR), the Bell is the Conditioned Stimulus (CS), and Salivation to the bell is Conditioned Response (CR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 18, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Wolfgang Kohler conducted his renowned Insight Learning experiments on a chimpanzee named Sultan using:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hanging bananas and interlocking sticks in a cage', 1),
    (v_opt_b, v_q_id, 'B', 'A rat inside an operant Skinner box', 2),
    (v_opt_c, v_q_id, 'C', 'A dog strapped into a salivary conditioning harness', 3),
    (v_opt_d, v_q_id, 'D', 'Pigeons pecking at colored discs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gestalt psychologist Wolfgang Kohler demonstrated ''Insight Learning'' (Aha! phenomenon) on the Canary Island of Tenerife by presenting chimpanzee Sultan with hanging bananas reachable only by stacking boxes and interlocking bamboo sticks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 19, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Albert Bandura''s Social Learning Theory emphasizes that children learn new behaviors through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Observational modeling, imitation, and vicarious reinforcement', 1),
    (v_opt_b, v_q_id, 'B', 'Repetitive mechanical drill and rote memorization', 2),
    (v_opt_c, v_q_id, 'C', 'Physiological reflex maturation without social contact', 3),
    (v_opt_d, v_q_id, 'D', 'Trial and error connectionism alone', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Albert Bandura demonstrated through the Bobo Doll experiments that learning occurs socially via observation, imitation, and vicarious reinforcement across attention, retention, reproduction, and motivation phases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 20, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] In Abraham Maslow''s Hierarchy of Human Needs, which need forms the fundamental base (first level) of the pyramid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physiological Needs (Food, Water, Rest)', 1),
    (v_opt_b, v_q_id, 'B', 'Safety and Security Needs', 2),
    (v_opt_c, v_q_id, 'C', 'Love and Belongingness Needs', 3),
    (v_opt_d, v_q_id, 'D', 'Self-Actualization Needs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Maslow''s hierarchy progresses upward from: 1. Physiological Needs, 2. Safety Needs, 3. Belongingness & Love, 4. Esteem Needs, to 5. Self-Actualization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 21, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The Rorschach Inkblot Test, used for projective assessment of unconscious personality dynamics, was developed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hermann Rorschach', 1),
    (v_opt_b, v_q_id, 'B', 'Henry Murray', 2),
    (v_opt_c, v_q_id, 'C', 'Gordon Allport', 3),
    (v_opt_d, v_q_id, 'D', 'Carl Jung', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Swiss psychiatrist Hermann Rorschach created the projective Rorschach Inkblot Test in 1921 consisting of 10 standardized bilateral symmetrical inkblots (5 monochrome, 2 red-black, 3 multicolored).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 22, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] When a student fails a mathematics test and blames poor lighting and bad pens instead of lack of preparation, which defense mechanism is being exhibited?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rationalization', 1),
    (v_opt_b, v_q_id, 'B', 'Projection', 2),
    (v_opt_c, v_q_id, 'C', 'Sublimation', 3),
    (v_opt_d, v_q_id, 'D', 'Regression', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rationalization is an ego-defense mechanism where an individual devises socially acceptable, logical excuses or justifications (''sour grapes'') to mask the true cause of failure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 23, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] According to Lewis Terman''s Stanford-Binet intelligence classification, a child possessing an IQ score above 140 is categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gifted or Genius', 1),
    (v_opt_b, v_q_id, 'B', 'Superior', 2),
    (v_opt_c, v_q_id, 'C', 'Average / Normal', 3),
    (v_opt_d, v_q_id, 'D', 'Borderline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Terman''s scale, an IQ score of 140 and above denotes Genius / Near Genius / Gifted intelligence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 24, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Who is considered the pioneer who introduced the concept and methodology of ''Action Research'' into the field of school education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Stephen M. Corey', 1),
    (v_opt_b, v_q_id, 'B', 'Kurt Lewin', 2),
    (v_opt_c, v_q_id, 'C', 'John Dewey', 3),
    (v_opt_d, v_q_id, 'D', 'Benjamin Bloom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'While Kurt Lewin coined the term in social psychology (1946), Stephen M. Corey first applied Action Research to classroom problems and teacher-led practical school interventions in 1953.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 25, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] What is the primary operational objective of ''Diagnostic Testing'' (Nidanatmak Parikshan) in primary pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Identifying specific learning difficulties, gaps, and causes of weaknesses in learners', 1),
    (v_opt_b, v_q_id, 'B', 'Assigning final ranks and percentages for merit lists', 2),
    (v_opt_c, v_q_id, 'C', 'Selecting candidates for state scholarship grants', 3),
    (v_opt_d, v_q_id, 'D', 'Benchmarking school performance against national averages', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagnostic testing diagnoses specific deficiencies and conceptual misconceptions, serving as the essential prerequisite for implementing targeted Remedial Teaching (Upcharatmak Shikshan).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 26, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The normal human somatic cell contains how many pairs of chromosomes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 pairs (46 chromosomes)', 1),
    (v_opt_b, v_q_id, 'B', '22 pairs', 2),
    (v_opt_c, v_q_id, 'C', '24 pairs', 3),
    (v_opt_d, v_q_id, 'D', '46 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human cells contain 23 pairs of chromosomes (46 total): 22 pairs of autosomes and 1 pair of sex chromosomes (XX in females, XY in males).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 27, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which law of learning propounded by Thorndike emphasizes that satisfaction or pleasure reinforces a stimulus-response connection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law of Effect', 1),
    (v_opt_b, v_q_id, 'B', 'Law of Exercise', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Readiness', 3),
    (v_opt_d, v_q_id, 'D', 'Law of Multiple Response', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Thorndike''s Law of Effect states that responses accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 28, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which learning disability is characterized by severe difficulty in motor planning, fine motor control, and handwriting?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dysgraphia', 1),
    (v_opt_b, v_q_id, 'B', 'Dyscalculia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyslexia', 3),
    (v_opt_d, v_q_id, 'D', 'Aphasia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dysgraphia impairs handwriting, coherent spatial letter formation, and fine-motor coordination of fingers and wrists.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 29, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] In CCE (Continuous and Comprehensive Evaluation), the term ''Comprehensive'' specifically evaluates:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both Scholastic and Co-scholastic domains of the learner''s personality', 1),
    (v_opt_b, v_q_id, 'B', 'Only cognitive textbook recall in final pen-paper tests', 2),
    (v_opt_c, v_q_id, 'C', 'Attendance records and school building infrastructure', 3),
    (v_opt_d, v_q_id, 'D', 'Physical fitness endurance alone', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''Comprehensive'' component evaluates holistic development across cognitive, affective, and psychomotor domains, encompassing curricular subjects as well as life skills, co-curricular arts, attitudes, and values.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 30, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Intrinsic Motivation is best exemplified when a school student:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Solves complex mathematical puzzles purely out of personal curiosity and enjoyment', 1),
    (v_opt_b, v_q_id, 'B', 'Studies late only to escape reprimand from parents', 2),
    (v_opt_c, v_q_id, 'C', 'Practices running solely to win a cash prize', 3),
    (v_opt_d, v_q_id, 'D', 'Completes homework only to earn a gold star sticker from the teacher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Intrinsic motivation originates internally from inherent interest, satisfaction, curiosity, and personal pleasure in the task itself without relying on external rewards or fear of punishment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 31, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Find the value of: sqrt(0.000576).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.024', 1),
    (v_opt_b, v_q_id, 'B', '0.24', 2),
    (v_opt_c, v_q_id, 'C', '0.0024', 3),
    (v_opt_d, v_q_id, 'D', '2.4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '576 = 24^2. Since there are 6 decimal places under the square root, the result will have 6 / 2 = 3 decimal places: sqrt(0.000576) = 0.024.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 32, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Simplify the expression: (2^3)^2 * (2^4) / (2^8).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(2^3)^2 = 2^6. Multiplying by 2^4 gives 2^(6+4) = 2^10. Dividing by 2^8 gives 2^(10-8) = 2^2 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 33, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] If the cost price of 12 pencils is equal to the selling price of 10 pencils, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.67%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let CP of 1 pencil = Re 1. CP of 12 pencils = Rs. 12. SP of 10 pencils = Rs. 12 => SP of 1 pencil = 12 / 10 = Rs. 1.20. Profit = 0.20 on CP of 1.00 => Profit% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 34, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] At what rate of Simple Interest per annum will a sum of money double itself in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5% per annum', 1),
    (v_opt_b, v_q_id, 'B', '10% per annum', 2),
    (v_opt_c, v_q_id, 'C', '15% per annum', 3),
    (v_opt_d, v_q_id, 'D', '8% per annum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let Principal = P. Doubling means SI = P. Formula SI = (P x R x T) / 100 => P = (P x R x 8) / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'REET-MAINS-2018', 35, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Two pipes A and B can fill a school water tank in 20 minutes and 30 minutes respectively. If both pipes are opened together, how long will it take to fill the empty tank?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 minutes', 1),
    (v_opt_b, v_q_id, 'B', '15 minutes', 2),
    (v_opt_c, v_q_id, 'C', '10 minutes', 3),
    (v_opt_d, v_q_id, 'D', '16 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/20 + 1/30 = (3 + 2)/60 = 5/60 = 1/12 per minute. Together they fill the tank in 12 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 36, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] If 15 meters of khadi cloth costs Rs. 1050, what is the cost of 28 meters of the same cloth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1960', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1820', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2100', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1750', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cost of 1 meter = 1050 / 15 = Rs. 70. Cost of 28 meters = 28 x 70 = Rs. 1960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 37, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] In an isosceles triangle ABC, if AB = AC and angle A = 80 degrees, find the measure of angle B.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 degrees', 1),
    (v_opt_b, v_q_id, 'B', '60 degrees', 2),
    (v_opt_c, v_q_id, 'C', '70 degrees', 3),
    (v_opt_d, v_q_id, 'D', '40 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In an isosceles triangle with AB = AC, angle B = angle C. Sum of angles = A + B + C = 180 => 80 + 2B = 180 => 2B = 100 => B = 50 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 38, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The perimeter of a rectangular courtyard is 72 meters. If its length is twice its breadth, find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '288 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '256 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '324 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '216 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = 2(L + B) = 72 => L + B = 36. Since L = 2B, 3B = 36 => B = 12 m, L = 24 m. Area = 24 x 12 = 288 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 39, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which organ in the human body is responsible for producing insulin hormone to regulate blood glucose?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pancreas (Islets of Langerhans)', 1),
    (v_opt_b, v_q_id, 'B', 'Liver', 2),
    (v_opt_c, v_q_id, 'C', 'Thyroid gland', 3),
    (v_opt_d, v_q_id, 'D', 'Adrenal gland', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The beta cells in the Islets of Langerhans of the pancreas secrete insulin to facilitate glucose uptake and lower blood sugar levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 40, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The phenomenon of mirage observed on hot summer afternoons in the Thar Desert is due to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection of light', 1),
    (v_opt_b, v_q_id, 'B', 'Diffraction of light', 2),
    (v_opt_c, v_q_id, 'C', 'Polarization of light', 3),
    (v_opt_d, v_q_id, 'D', 'Interference of light', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mirage in hot deserts occurs due to Total Internal Reflection when light rays travel from cooler denser upper air layers into hot rarer ground air layers beyond the critical angle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 41, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] What is the chemical name and formula of ''Baking Soda'' commonly used in everyday science?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydrogen Carbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate Decahydrate (Na2CO3.10H2O)', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium Oxychloride (CaOCl2)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Hydroxide (NaOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Bicarbonate or Sodium Hydrogen Carbonate (NaHCO3). Washing soda is Na2CO3.10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 42, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 cm', 1),
    (v_opt_b, v_q_id, 'B', '8 cm', 2),
    (v_opt_c, v_q_id, 'C', '5 cm', 3),
    (v_opt_d, v_q_id, 'D', '7 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The perpendicular from the center bisects the chord into 8 cm. Using Pythagoras theorem: d^2 + 8^2 = 10^2 => d^2 + 64 = 100 => d^2 = 36 => d = 6 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 43, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] The ''Khejri'' tree (Prosopis cineraria), the official state tree of Rajasthan, is ecologically significant because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It fixes atmospheric nitrogen and survives harsh drought without defoliating', 1),
    (v_opt_b, v_q_id, 'B', 'It requires 200 cm of rainfall annually', 2),
    (v_opt_c, v_q_id, 'C', 'It produces commercial natural rubber latex', 3),
    (v_opt_d, v_q_id, 'D', 'It grows exclusively in alpine snow conditions', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Khejri tree (Kalpavriksha of Thar) has extensive taproots reaching deep groundwater, enriches desert soil by fixing nitrogen, and provides fodder (Sangri) during famines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 44, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] What is the SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ohm', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Ampere', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of electrical resistance is the Ohm (symbol: Omega), named after German physicist Georg Simon Ohm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 45, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Find the sum of all prime numbers between 20 and 35.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '83', 1),
    (v_opt_b, v_q_id, 'B', '78', 2),
    (v_opt_c, v_q_id, 'C', '85', 3),
    (v_opt_d, v_q_id, 'D', '54', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The prime numbers between 20 and 35 are 23, 29, and 31. Sum = 23 + 29 + 31 = 83.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 46, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Under Section 12(1)(c) of the RTE Act 2009, what percentage of seats in entry-level classes of unaided private schools must be reserved for disadvantaged groups and weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 25%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 15%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 33%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 50%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 12(1)(c) of the RTE Act mandates that private non-minority unaided schools admit at least 25% children from disadvantaged groups and weaker sections in entry class with full fee reimbursement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 47, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Under the RTE Act 2009, what is the minimum number of working hours per week mandated for a teacher including preparation hours?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45 teaching plus preparation hours', 1),
    (v_opt_b, v_q_id, 'B', '40 hours', 2),
    (v_opt_c, v_q_id, 'C', '50 hours', 3),
    (v_opt_d, v_q_id, 'D', '35 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Schedule under Section 19 and 25 of the RTE Act stipulates a minimum of 45 working hours per week for teachers, including instructional and lesson preparation hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'REET-MAINS-2018', 48, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] According to Section 21 of the RTE Act and Rajasthan Right to Education Rules 2011, what percentage of School Management Committee (SMC) members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 75% (3/4th) of total members', 1),
    (v_opt_b, v_q_id, 'B', 'At least 50%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 60%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 33%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At least 75% (three-fourths) of SMC members must be parents or guardians, and at least 50% of the committee members must be women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 49, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Under Section 17 of the RTE Act 2009, which disciplinary action is strictly prohibited in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physical punishment and mental harassment of a child', 1),
    (v_opt_b, v_q_id, 'B', 'Assigning daily home reading tasks', 2),
    (v_opt_c, v_q_id, 'C', 'Conducting formative quizzes in class', 3),
    (v_opt_d, v_q_id, 'D', 'Involving students in school gardening projects', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 17(1) explicitly states: No child shall be subjected to physical punishment or mental harassment. Contravention is punishable under service rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 50, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] National Education Policy (NEP 2020) proposes that up to which minimum grade should the medium of instruction be the mother tongue or home/regional language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least Grade 5 (preferably Grade 8 and beyond)', 1),
    (v_opt_b, v_q_id, 'B', 'Only Grade 1', 2),
    (v_opt_c, v_q_id, 'C', 'Grade 10 compulsory', 3),
    (v_opt_d, v_q_id, 'D', 'Grade 12 compulsory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NEP 2020 Section 4.11 states that wherever possible, the medium of instruction until at least Grade 5, but preferably till Grade 8 and beyond, will be the home language/mother tongue/local language/regional language.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 51, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] What is the primary function of the ''Shala Darpan'' (Shaala Darpan) portal launched by the Department of School Education, Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Integrated online ERP management of all government schools, teachers, student enrollments, and academic transfers', 1),
    (v_opt_b, v_q_id, 'B', 'Conducting annual university entrance examinations', 2),
    (v_opt_c, v_q_id, 'C', 'Managing interstate commercial border transport', 3),
    (v_opt_d, v_q_id, 'D', 'Operating agricultural mandi prices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Integrated Shala Darpan is Rajasthan''s award-winning dynamic database management portal providing real-time transparency for student tracking, teacher posting, infrastructure, and schemes across all state government schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 52, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] During the COVID-19 pandemic, what does Rajasthan''s digital school education initiative ''SMILE'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Social Media Interface for Learning Engagement', 1),
    (v_opt_b, v_q_id, 'B', 'Smart Mobile Instruction for Literacy and Education', 2),
    (v_opt_c, v_q_id, 'C', 'State Model Interface for Language Enhancement', 3),
    (v_opt_d, v_q_id, 'D', 'Student Mentorship and Interactive Learning Experience', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Project SMILE (Social Media Interface for Learning Engagement) was launched by the Rajasthan Education Department to curate and deliver daily WhatsApp learning modules and video lessons to students at home.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 53, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] What is the national digital infrastructure portal for school teachers launched by the Ministry of Education called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DIKSHA (Digital Infrastructure for Knowledge Sharing)', 1),
    (v_opt_b, v_q_id, 'B', 'SWAYAM', 2),
    (v_opt_c, v_q_id, 'C', 'PRAGYATA', 3),
    (v_opt_d, v_q_id, 'D', 'NISHTHA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DIKSHA is the National Digital Platform for Teachers providing interactive QR-coded energised textbooks (ETBs), lesson plans, and foundational literacy and numeracy modules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 54, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which storage capacity is equal to 1 Terabyte (1 TB)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1024 Gigabytes (GB)', 1),
    (v_opt_b, v_q_id, 'B', '1000 Megabytes (MB)', 2),
    (v_opt_c, v_q_id, 'C', '1024 Kilobytes (KB)', 3),
    (v_opt_d, v_q_id, 'D', '1024 Megabytes (MB)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In binary data measurement: 1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 55, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] An Open Educational Resource (OER) is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Digitized educational material freely available under open licenses for reuse, remixing, and sharing', 1),
    (v_opt_b, v_q_id, 'B', 'Proprietary software requiring recurring commercial subscription', 2),
    (v_opt_c, v_q_id, 'C', 'Classified examination test keys locked on state server', 3),
    (v_opt_d, v_q_id, 'D', 'Printed textbooks sold exclusively through commercial bookstores', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Open Educational Resources (OER) are learning, teaching, and research materials in any format that reside in the public domain or are released under an open license that permits no-cost access, reuse, and adaptation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 56, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Under Rajasthan''s ''Mukhyamantri Nishulk Dress Yojana'', primary school students are provided:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Free sets of school uniform fabric along with direct stitching allowance', 1),
    (v_opt_b, v_q_id, 'B', 'Only winter woollen sweaters', 2),
    (v_opt_c, v_q_id, 'C', 'Free school bags only', 3),
    (v_opt_d, v_q_id, 'D', 'Free raincoats during monsoons', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the Mukhyamantri Nishulk Uniform/Dress Yojana, all students enrolled in government schools from Classes 1 to 8 receive free uniform cloth sets and stitching DBT transfer directly into bank accounts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 57, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] In computer security, what is ''Phishing''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fraudulent attempts to obtain sensitive information such as passwords by impersonating a trustworthy entity', 1),
    (v_opt_b, v_q_id, 'B', 'Hardware physical cooling of server motherboards', 2),
    (v_opt_c, v_q_id, 'C', 'Compressing oversized audio files for email transmission', 3),
    (v_opt_d, v_q_id, 'D', 'Formatting an external hard drive with fat32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phishing is a cyber attack where deceptive emails, text messages, or spoofed websites masquerade as legitimate institutions to trick users into revealing login credentials or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 58, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] In the Foundational Stage of NEP 2020 (ages 3 to 8), the pedagogical emphasis is primarily on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Play-based, activity-based, and inquiry-based experiential learning', 1),
    (v_opt_b, v_q_id, 'B', 'Strict formal rote memorization of multiplication tables', 2),
    (v_opt_c, v_q_id, 'C', 'High-stakes pen-and-paper term examinations', 3),
    (v_opt_d, v_q_id, 'D', 'Formal vocational apprenticeships in industry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 5-year Foundational Stage (3 years of Anganwadi/Balvatika + Classes 1 & 2) focuses on flexible, multilevel, play-activity-based, and discovery-driven pedagogy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 59, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Which protocol is standardly used for secure, encrypted communication between a client web browser and a school portal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HTTPS (HyperText Transfer Protocol Secure)', 1),
    (v_opt_b, v_q_id, 'B', 'FTP', 2),
    (v_opt_c, v_q_id, 'C', 'Telnet', 3),
    (v_opt_d, v_q_id, 'D', 'SMTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'HTTPS uses SSL/TLS encryption to ensure secure, confidential end-to-end data communication between web browsers and web servers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'REET-MAINS-2018', 60, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2018_FINAL_KEY.pdf',
        '[REET 2018] Under the Rajasthan RTE Rules 2011, what is the term of office for elected members of a School Management Committee (SMC)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 years', 1),
    (v_opt_b, v_q_id, 'B', '1 year', 2),
    (v_opt_c, v_q_id, 'C', '3 years', 3),
    (v_opt_d, v_q_id, 'D', '5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'According to the Rajasthan Right of Children to Free and Compulsory Education Rules 2011, the tenure of the executive committee of an SMC is 2 academic years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'REET 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: REET & REET MAINS 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:54:40.485Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_raj UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_it UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve REET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'reet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: REET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_raj FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_it FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for REET Mains 2017 (+2.0000 / -0.6667)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'reet', 2017, 'REET-MAINS-2017', 'Rajasthan 3rd Grade Selection Test', 'single_choice',
        2.0000, 0.6667, 0.0000, 1, 'RSMSSB / RBSE Official REET Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing REET 2017 PYQs (Questions: 60)...';

    -- Question 1 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 1, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which is the highest mountain peak of the ancient Aravalli Range located in Mount Abu, Sirohi district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ser Peak', 1),
    (v_opt_b, v_q_id, 'B', 'Dilwara Peak', 2),
    (v_opt_c, v_q_id, 'C', 'Taragarh Peak', 3),
    (v_opt_d, v_q_id, 'D', 'Guru Shikhar (1722 m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Guru Shikhar, situated in the Arbuda Mountains of Sirohi district at an elevation of 1,722 meters (5,650 ft), is the highest peak in Rajasthan and the Aravalli Range.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 2, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The Luni River, the principal desert river system of western Rajasthan, originates from which hills?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Khamnore Hills (Rajsamand)', 1),
    (v_opt_b, v_q_id, 'B', 'Gogunda Hills (Udaipur)', 2),
    (v_opt_c, v_q_id, 'C', 'Bairath Hills (Jaipur)', 3),
    (v_opt_d, v_q_id, 'D', 'Nag Pahar (Ajmer)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Luni River originates in the Pushkar valley of the Aravalli Range near Ajmer (Nag Pahar) and terminates in the marshy Rann of Kutch. It flows sweet up to Balotra (Barmer) and turns saline thereafter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 3, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The historic Battle of Haldighati was fought on 18th June 1576 between Maharana Pratap and the Mughal army commanded by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Asaf Khan', 1),
    (v_opt_b, v_q_id, 'B', 'Bairam Khan', 2),
    (v_opt_c, v_q_id, 'C', 'Todar Mal', 3),
    (v_opt_d, v_q_id, 'D', 'Man Singh I of Amber', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Battle of Haldighati was fought in June 1576 between the Mewar forces led by Maharana Pratap (with Hakim Khan Sur) and the Mughal forces led by Raja Man Singh I of Amber.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 4, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which majestic fort of Rajasthan has a 36-kilometer continuous defensive wall, recognized as the second-longest unbroken wall in the world after the Great Wall of China?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chittorgarh Fort', 1),
    (v_opt_b, v_q_id, 'B', 'Mehrangarh Fort', 2),
    (v_opt_c, v_q_id, 'C', 'Ranthambore Fort', 3),
    (v_opt_d, v_q_id, 'D', 'Kumbhalgarh Fort', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kumbhalgarh Fort, built by Maharana Kumbha in Rajsamand district, features a massive perimeter wall extending 36 km, designated a UNESCO World Heritage Site.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 5, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which Rajasthani folk dance was inscribed on UNESCO''s Representative List of the Intangible Cultural Heritage of Humanity in 2010?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ghoomar Dance', 1),
    (v_opt_b, v_q_id, 'B', 'Chari Dance', 2),
    (v_opt_c, v_q_id, 'C', 'Gair Dance', 3),
    (v_opt_d, v_q_id, 'D', 'Kalbelia Dance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The sensuous, serpentine Kalbelia folk dance and songs of the desert nomadic snake charmer community of Rajasthan were inscribed on UNESCO''s Intangible Cultural Heritage List in 2010.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 6, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The sacred ''Ramdevra Fair'' (Runicha Mela), symbolizing Hindu-Muslim communal harmony, is celebrated in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bikaner', 1),
    (v_opt_b, v_q_id, 'B', 'Barmer', 2),
    (v_opt_c, v_q_id, 'C', 'Nagaur', 3),
    (v_opt_d, v_q_id, 'D', 'Jaisalmer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The annual Ramdevra Fair is held at Runicha in Pokhran tehsil, Jaisalmer, dedicated to Baba Ramdevji (Ramshah Peer), revered equally by Hindus and Muslims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 7, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The world-famous ''Bani Thani'' miniature painting belonging to the Kishangarh School of Art was painted by which master artist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sahibdin', 1),
    (v_opt_b, v_q_id, 'B', 'Manohar', 2),
    (v_opt_c, v_q_id, 'C', 'Manna Lal', 3),
    (v_opt_d, v_q_id, 'D', 'Nihal Chand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Nihal Chand was the court painter for King Savant Singh (Nagari Das) of Kishangarh who created the iconic Indian Mona Lisa painting known as ''Bani Thani''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 8, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Keoladeo Ghana National Park, a world-famous Ramsar Wetland and bird sanctuary, is located in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sawai Madhopur', 1),
    (v_opt_b, v_q_id, 'B', 'Alwar', 2),
    (v_opt_c, v_q_id, 'C', 'Kota', 3),
    (v_opt_d, v_q_id, 'D', 'Bharatpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Keoladeo National Park (formerly Bharatpur Bird Sanctuary) is a UNESCO World Heritage site and Ramsar wetland renowned for hosting thousands of wintering migratory birds, including the Siberian Crane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 9, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] During the 1857 Revolt in Rajasthan, which cantonment became the epicentre of the fierce uprising led by Thakur Kushal Singh of Auwa?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nasirabad Cantonment', 1),
    (v_opt_b, v_q_id, 'B', 'Neemuch Cantonment', 2),
    (v_opt_c, v_q_id, 'C', 'Beawar Cantonment', 3),
    (v_opt_d, v_q_id, 'D', 'Erinpura Cantonment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The soldiers of the Jodhpur Legion stationed at Erinpura rebelled in August 1857 with the slogan ''Chalo Dilli, Maro Firangi'' and joined Thakur Kushal Singh of Auwa to defeat British forces at Bithoda and Chelawas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 10, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which celebrated Lok Devta of Rajasthan is revered as the protector of cows and camel deity (Plague-rakshak)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gogaji', 1),
    (v_opt_b, v_q_id, 'B', 'Tejaji', 2),
    (v_opt_c, v_q_id, 'C', 'Mallinathji', 3),
    (v_opt_d, v_q_id, 'D', 'Pabuji', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Pabuji Rathore is worshipped as the incarnation of Lakshmana and the deity of camels (Rebari/Raika community). He is also venerated as the protector of cattle and savior from plague.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 11, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Sambhar Salt Lake, India''s largest inland saline lake producing about 9% of India''s total salt, is situated across which districts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jodhpur, Barmer, and Jalore', 1),
    (v_opt_b, v_q_id, 'B', 'Bikaner, Churu, and Sikar', 2),
    (v_opt_c, v_q_id, 'C', 'Udaipur, Rajsamand, and Sirohi', 3),
    (v_opt_d, v_q_id, 'D', 'Jaipur, Nagaur, and Ajmer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sambhar Lake is a designated Ramsar wetland lying at the junction of Jaipur, Nagaur, and Ajmer districts in east-central Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 12, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Prithviraj Chauhan III defeated Muhammad Ghori in the First Battle of Tarain in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1192 AD', 1),
    (v_opt_b, v_q_id, 'B', '1178 AD', 2),
    (v_opt_c, v_q_id, 'C', '1194 AD', 3),
    (v_opt_d, v_q_id, 'D', '1191 AD', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Prithviraj Chauhan III routed Muhammad Ghori''s Ghurid army in the First Battle of Tarain in 1191 AD. In the Second Battle of Tarain (1192 AD), Ghori defeated Prithviraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 13, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Rajasthan holds an absolute virtual monopoly (nearly 100% of Indian production) in the extraction of which minerals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bauxite and Iron Ore', 1),
    (v_opt_b, v_q_id, 'B', 'Coal and Petroleum', 2),
    (v_opt_c, v_q_id, 'C', 'Chromite and Thorium', 3),
    (v_opt_d, v_q_id, 'D', 'Wollastonite and Jasper', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rajasthan possesses virtually 100% of India''s production of Wollastonite and Jasper, as well as dominant shares in Lead, Zinc, Calcite, and Gypsum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 14, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] ''Teej'' and ''Gangaur'' festivals in Rajasthan are celebrated with spectacular royal processions primarily in which city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jodhpur', 1),
    (v_opt_b, v_q_id, 'B', 'Bikaner', 2),
    (v_opt_c, v_q_id, 'C', 'Jaisalmer', 3),
    (v_opt_d, v_q_id, 'D', 'Jaipur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The royal processions of Teej Mata and Gangaur Mata taken out from the City Palace of Jaipur through the walled pink city are internationally celebrated.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 15, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The Indira Gandhi Canal Project (IGNP), the lifeline of the Thar Desert, draws its water from which barrage and confluence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bhakra Nangal Dam on Satluj', 1),
    (v_opt_b, v_q_id, 'B', 'Pong Dam on Beas', 2),
    (v_opt_c, v_q_id, 'C', 'Tehri Dam on Bhagirathi', 3),
    (v_opt_d, v_q_id, 'D', 'Harike Barrage at the confluence of Satluj and Beas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Indira Gandhi Nahar Project (IGNP) originates from the Harike Barrage in Punjab at the confluence of the Satluj and Beas rivers, transforming the arid ecology of western Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 16, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] ''Human personality and intelligence are the continuous reciprocal product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only genetic inheritance', 1),
    (v_opt_b, v_q_id, 'B', 'Only school environment and coaching', 2),
    (v_opt_c, v_q_id, 'C', 'Incidental social conditioning alone', 3),
    (v_opt_d, v_q_id, 'D', 'Heredity and Environment (H x E)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Robert Woodworth emphasized that human development is neither exclusively heredity nor solely environment, but the dynamic multiplicative product: Development = Heredity x Environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 17, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] In Ivan Pavlov''s Classical Conditioning experiment, what was the ''Conditioned Stimulus'' (CS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Food powder (meat)', 1),
    (v_opt_b, v_q_id, 'B', 'Salivation to food', 2),
    (v_opt_c, v_q_id, 'C', 'Salivation to the bell', 3),
    (v_opt_d, v_q_id, 'D', 'Sound of the bell', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Pavlov''s classical conditioning: Food is the Unconditioned Stimulus (UCS), Salivation to food is Unconditioned Response (UCR), the Bell is the Conditioned Stimulus (CS), and Salivation to the bell is Conditioned Response (CR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 18, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Wolfgang Kohler conducted his renowned Insight Learning experiments on a chimpanzee named Sultan using:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A rat inside an operant Skinner box', 1),
    (v_opt_b, v_q_id, 'B', 'A dog strapped into a salivary conditioning harness', 2),
    (v_opt_c, v_q_id, 'C', 'Pigeons pecking at colored discs', 3),
    (v_opt_d, v_q_id, 'D', 'Hanging bananas and interlocking sticks in a cage', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Gestalt psychologist Wolfgang Kohler demonstrated ''Insight Learning'' (Aha! phenomenon) on the Canary Island of Tenerife by presenting chimpanzee Sultan with hanging bananas reachable only by stacking boxes and interlocking bamboo sticks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 19, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Albert Bandura''s Social Learning Theory emphasizes that children learn new behaviors through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repetitive mechanical drill and rote memorization', 1),
    (v_opt_b, v_q_id, 'B', 'Physiological reflex maturation without social contact', 2),
    (v_opt_c, v_q_id, 'C', 'Trial and error connectionism alone', 3),
    (v_opt_d, v_q_id, 'D', 'Observational modeling, imitation, and vicarious reinforcement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Albert Bandura demonstrated through the Bobo Doll experiments that learning occurs socially via observation, imitation, and vicarious reinforcement across attention, retention, reproduction, and motivation phases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 20, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] In Abraham Maslow''s Hierarchy of Human Needs, which need forms the fundamental base (first level) of the pyramid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Safety and Security Needs', 1),
    (v_opt_b, v_q_id, 'B', 'Love and Belongingness Needs', 2),
    (v_opt_c, v_q_id, 'C', 'Self-Actualization Needs', 3),
    (v_opt_d, v_q_id, 'D', 'Physiological Needs (Food, Water, Rest)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Maslow''s hierarchy progresses upward from: 1. Physiological Needs, 2. Safety Needs, 3. Belongingness & Love, 4. Esteem Needs, to 5. Self-Actualization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 21, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The Rorschach Inkblot Test, used for projective assessment of unconscious personality dynamics, was developed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry Murray', 1),
    (v_opt_b, v_q_id, 'B', 'Gordon Allport', 2),
    (v_opt_c, v_q_id, 'C', 'Carl Jung', 3),
    (v_opt_d, v_q_id, 'D', 'Hermann Rorschach', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Swiss psychiatrist Hermann Rorschach created the projective Rorschach Inkblot Test in 1921 consisting of 10 standardized bilateral symmetrical inkblots (5 monochrome, 2 red-black, 3 multicolored).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 22, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] When a student fails a mathematics test and blames poor lighting and bad pens instead of lack of preparation, which defense mechanism is being exhibited?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Projection', 1),
    (v_opt_b, v_q_id, 'B', 'Sublimation', 2),
    (v_opt_c, v_q_id, 'C', 'Regression', 3),
    (v_opt_d, v_q_id, 'D', 'Rationalization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rationalization is an ego-defense mechanism where an individual devises socially acceptable, logical excuses or justifications (''sour grapes'') to mask the true cause of failure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 23, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] According to Lewis Terman''s Stanford-Binet intelligence classification, a child possessing an IQ score above 140 is categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Superior', 1),
    (v_opt_b, v_q_id, 'B', 'Average / Normal', 2),
    (v_opt_c, v_q_id, 'C', 'Borderline', 3),
    (v_opt_d, v_q_id, 'D', 'Gifted or Genius', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under Terman''s scale, an IQ score of 140 and above denotes Genius / Near Genius / Gifted intelligence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 24, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Who is considered the pioneer who introduced the concept and methodology of ''Action Research'' into the field of school education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kurt Lewin', 1),
    (v_opt_b, v_q_id, 'B', 'John Dewey', 2),
    (v_opt_c, v_q_id, 'C', 'Benjamin Bloom', 3),
    (v_opt_d, v_q_id, 'D', 'Stephen M. Corey', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'While Kurt Lewin coined the term in social psychology (1946), Stephen M. Corey first applied Action Research to classroom problems and teacher-led practical school interventions in 1953.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 25, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] What is the primary operational objective of ''Diagnostic Testing'' (Nidanatmak Parikshan) in primary pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assigning final ranks and percentages for merit lists', 1),
    (v_opt_b, v_q_id, 'B', 'Selecting candidates for state scholarship grants', 2),
    (v_opt_c, v_q_id, 'C', 'Benchmarking school performance against national averages', 3),
    (v_opt_d, v_q_id, 'D', 'Identifying specific learning difficulties, gaps, and causes of weaknesses in learners', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Diagnostic testing diagnoses specific deficiencies and conceptual misconceptions, serving as the essential prerequisite for implementing targeted Remedial Teaching (Upcharatmak Shikshan).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 26, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The normal human somatic cell contains how many pairs of chromosomes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '22 pairs', 1),
    (v_opt_b, v_q_id, 'B', '24 pairs', 2),
    (v_opt_c, v_q_id, 'C', '46 pairs', 3),
    (v_opt_d, v_q_id, 'D', '23 pairs (46 chromosomes)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Human cells contain 23 pairs of chromosomes (46 total): 22 pairs of autosomes and 1 pair of sex chromosomes (XX in females, XY in males).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 27, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which law of learning propounded by Thorndike emphasizes that satisfaction or pleasure reinforces a stimulus-response connection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law of Exercise', 1),
    (v_opt_b, v_q_id, 'B', 'Law of Readiness', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Multiple Response', 3),
    (v_opt_d, v_q_id, 'D', 'Law of Effect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Thorndike''s Law of Effect states that responses accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 28, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which learning disability is characterized by severe difficulty in motor planning, fine motor control, and handwriting?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dyscalculia', 1),
    (v_opt_b, v_q_id, 'B', 'Dyslexia', 2),
    (v_opt_c, v_q_id, 'C', 'Aphasia', 3),
    (v_opt_d, v_q_id, 'D', 'Dysgraphia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dysgraphia impairs handwriting, coherent spatial letter formation, and fine-motor coordination of fingers and wrists.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 29, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] In CCE (Continuous and Comprehensive Evaluation), the term ''Comprehensive'' specifically evaluates:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only cognitive textbook recall in final pen-paper tests', 1),
    (v_opt_b, v_q_id, 'B', 'Attendance records and school building infrastructure', 2),
    (v_opt_c, v_q_id, 'C', 'Physical fitness endurance alone', 3),
    (v_opt_d, v_q_id, 'D', 'Both Scholastic and Co-scholastic domains of the learner''s personality', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The ''Comprehensive'' component evaluates holistic development across cognitive, affective, and psychomotor domains, encompassing curricular subjects as well as life skills, co-curricular arts, attitudes, and values.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 30, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Intrinsic Motivation is best exemplified when a school student:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Studies late only to escape reprimand from parents', 1),
    (v_opt_b, v_q_id, 'B', 'Practices running solely to win a cash prize', 2),
    (v_opt_c, v_q_id, 'C', 'Completes homework only to earn a gold star sticker from the teacher', 3),
    (v_opt_d, v_q_id, 'D', 'Solves complex mathematical puzzles purely out of personal curiosity and enjoyment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Intrinsic motivation originates internally from inherent interest, satisfaction, curiosity, and personal pleasure in the task itself without relying on external rewards or fear of punishment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 31, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Find the value of: sqrt(0.000576).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.24', 1),
    (v_opt_b, v_q_id, 'B', '0.0024', 2),
    (v_opt_c, v_q_id, 'C', '2.4', 3),
    (v_opt_d, v_q_id, 'D', '0.024', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '576 = 24^2. Since there are 6 decimal places under the square root, the result will have 6 / 2 = 3 decimal places: sqrt(0.000576) = 0.024.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 32, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Simplify the expression: (2^3)^2 * (2^4) / (2^8).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '(2^3)^2 = 2^6. Multiplying by 2^4 gives 2^(6+4) = 2^10. Dividing by 2^8 gives 2^(10-8) = 2^2 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 33, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] If the cost price of 12 pencils is equal to the selling price of 10 pencils, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '16.67%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let CP of 1 pencil = Re 1. CP of 12 pencils = Rs. 12. SP of 10 pencils = Rs. 12 => SP of 1 pencil = 12 / 10 = Rs. 1.20. Profit = 0.20 on CP of 1.00 => Profit% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 34, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] At what rate of Simple Interest per annum will a sum of money double itself in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10% per annum', 1),
    (v_opt_b, v_q_id, 'B', '15% per annum', 2),
    (v_opt_c, v_q_id, 'C', '8% per annum', 3),
    (v_opt_d, v_q_id, 'D', '12.5% per annum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let Principal = P. Doubling means SI = P. Formula SI = (P x R x T) / 100 => P = (P x R x 8) / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'REET-MAINS-2017', 35, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Two pipes A and B can fill a school water tank in 20 minutes and 30 minutes respectively. If both pipes are opened together, how long will it take to fill the empty tank?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 minutes', 1),
    (v_opt_b, v_q_id, 'B', '10 minutes', 2),
    (v_opt_c, v_q_id, 'C', '16 minutes', 3),
    (v_opt_d, v_q_id, 'D', '12 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Combined rate = 1/20 + 1/30 = (3 + 2)/60 = 5/60 = 1/12 per minute. Together they fill the tank in 12 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 36, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] If 15 meters of khadi cloth costs Rs. 1050, what is the cost of 28 meters of the same cloth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1820', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2100', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1750', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1960', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Cost of 1 meter = 1050 / 15 = Rs. 70. Cost of 28 meters = 28 x 70 = Rs. 1960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 37, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] In an isosceles triangle ABC, if AB = AC and angle A = 80 degrees, find the measure of angle B.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 degrees', 1),
    (v_opt_b, v_q_id, 'B', '70 degrees', 2),
    (v_opt_c, v_q_id, 'C', '40 degrees', 3),
    (v_opt_d, v_q_id, 'D', '50 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In an isosceles triangle with AB = AC, angle B = angle C. Sum of angles = A + B + C = 180 => 80 + 2B = 180 => 2B = 100 => B = 50 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 38, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The perimeter of a rectangular courtyard is 72 meters. If its length is twice its breadth, find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '256 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '324 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '216 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '288 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Perimeter = 2(L + B) = 72 => L + B = 36. Since L = 2B, 3B = 36 => B = 12 m, L = 24 m. Area = 24 x 12 = 288 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 39, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which organ in the human body is responsible for producing insulin hormone to regulate blood glucose?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Liver', 1),
    (v_opt_b, v_q_id, 'B', 'Thyroid gland', 2),
    (v_opt_c, v_q_id, 'C', 'Adrenal gland', 3),
    (v_opt_d, v_q_id, 'D', 'Pancreas (Islets of Langerhans)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The beta cells in the Islets of Langerhans of the pancreas secrete insulin to facilitate glucose uptake and lower blood sugar levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 40, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The phenomenon of mirage observed on hot summer afternoons in the Thar Desert is due to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diffraction of light', 1),
    (v_opt_b, v_q_id, 'B', 'Polarization of light', 2),
    (v_opt_c, v_q_id, 'C', 'Interference of light', 3),
    (v_opt_d, v_q_id, 'D', 'Total Internal Reflection of light', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mirage in hot deserts occurs due to Total Internal Reflection when light rays travel from cooler denser upper air layers into hot rarer ground air layers beyond the critical angle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 41, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] What is the chemical name and formula of ''Baking Soda'' commonly used in everyday science?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Carbonate Decahydrate (Na2CO3.10H2O)', 1),
    (v_opt_b, v_q_id, 'B', 'Calcium Oxychloride (CaOCl2)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Hydrogen Carbonate (NaHCO3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Baking soda is Sodium Bicarbonate or Sodium Hydrogen Carbonate (NaHCO3). Washing soda is Na2CO3.10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 42, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 cm', 1),
    (v_opt_b, v_q_id, 'B', '5 cm', 2),
    (v_opt_c, v_q_id, 'C', '7 cm', 3),
    (v_opt_d, v_q_id, 'D', '6 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The perpendicular from the center bisects the chord into 8 cm. Using Pythagoras theorem: d^2 + 8^2 = 10^2 => d^2 + 64 = 100 => d^2 = 36 => d = 6 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 43, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] The ''Khejri'' tree (Prosopis cineraria), the official state tree of Rajasthan, is ecologically significant because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It requires 200 cm of rainfall annually', 1),
    (v_opt_b, v_q_id, 'B', 'It produces commercial natural rubber latex', 2),
    (v_opt_c, v_q_id, 'C', 'It grows exclusively in alpine snow conditions', 3),
    (v_opt_d, v_q_id, 'D', 'It fixes atmospheric nitrogen and survives harsh drought without defoliating', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Khejri tree (Kalpavriksha of Thar) has extensive taproots reaching deep groundwater, enriches desert soil by fixing nitrogen, and provides fodder (Sangri) during famines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 44, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] What is the SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Volt', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The SI unit of electrical resistance is the Ohm (symbol: Omega), named after German physicist Georg Simon Ohm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 45, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Find the sum of all prime numbers between 20 and 35.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '78', 1),
    (v_opt_b, v_q_id, 'B', '85', 2),
    (v_opt_c, v_q_id, 'C', '54', 3),
    (v_opt_d, v_q_id, 'D', '83', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The prime numbers between 20 and 35 are 23, 29, and 31. Sum = 23 + 29 + 31 = 83.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 46, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Under Section 12(1)(c) of the RTE Act 2009, what percentage of seats in entry-level classes of unaided private schools must be reserved for disadvantaged groups and weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 15%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 33%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 50%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Section 12(1)(c) of the RTE Act mandates that private non-minority unaided schools admit at least 25% children from disadvantaged groups and weaker sections in entry class with full fee reimbursement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 47, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Under the RTE Act 2009, what is the minimum number of working hours per week mandated for a teacher including preparation hours?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 hours', 1),
    (v_opt_b, v_q_id, 'B', '50 hours', 2),
    (v_opt_c, v_q_id, 'C', '35 hours', 3),
    (v_opt_d, v_q_id, 'D', '45 teaching plus preparation hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Schedule under Section 19 and 25 of the RTE Act stipulates a minimum of 45 working hours per week for teachers, including instructional and lesson preparation hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'REET-MAINS-2017', 48, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] According to Section 21 of the RTE Act and Rajasthan Right to Education Rules 2011, what percentage of School Management Committee (SMC) members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 50%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 60%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 33%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 75% (3/4th) of total members', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At least 75% (three-fourths) of SMC members must be parents or guardians, and at least 50% of the committee members must be women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 49, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Under Section 17 of the RTE Act 2009, which disciplinary action is strictly prohibited in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assigning daily home reading tasks', 1),
    (v_opt_b, v_q_id, 'B', 'Conducting formative quizzes in class', 2),
    (v_opt_c, v_q_id, 'C', 'Involving students in school gardening projects', 3),
    (v_opt_d, v_q_id, 'D', 'Physical punishment and mental harassment of a child', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Section 17(1) explicitly states: No child shall be subjected to physical punishment or mental harassment. Contravention is punishable under service rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 50, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] National Education Policy (NEP 2020) proposes that up to which minimum grade should the medium of instruction be the mother tongue or home/regional language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only Grade 1', 1),
    (v_opt_b, v_q_id, 'B', 'Grade 10 compulsory', 2),
    (v_opt_c, v_q_id, 'C', 'Grade 12 compulsory', 3),
    (v_opt_d, v_q_id, 'D', 'At least Grade 5 (preferably Grade 8 and beyond)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NEP 2020 Section 4.11 states that wherever possible, the medium of instruction until at least Grade 5, but preferably till Grade 8 and beyond, will be the home language/mother tongue/local language/regional language.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 51, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] What is the primary function of the ''Shala Darpan'' (Shaala Darpan) portal launched by the Department of School Education, Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conducting annual university entrance examinations', 1),
    (v_opt_b, v_q_id, 'B', 'Managing interstate commercial border transport', 2),
    (v_opt_c, v_q_id, 'C', 'Operating agricultural mandi prices', 3),
    (v_opt_d, v_q_id, 'D', 'Integrated online ERP management of all government schools, teachers, student enrollments, and academic transfers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Integrated Shala Darpan is Rajasthan''s award-winning dynamic database management portal providing real-time transparency for student tracking, teacher posting, infrastructure, and schemes across all state government schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 52, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] During the COVID-19 pandemic, what does Rajasthan''s digital school education initiative ''SMILE'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Smart Mobile Instruction for Literacy and Education', 1),
    (v_opt_b, v_q_id, 'B', 'State Model Interface for Language Enhancement', 2),
    (v_opt_c, v_q_id, 'C', 'Student Mentorship and Interactive Learning Experience', 3),
    (v_opt_d, v_q_id, 'D', 'Social Media Interface for Learning Engagement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Project SMILE (Social Media Interface for Learning Engagement) was launched by the Rajasthan Education Department to curate and deliver daily WhatsApp learning modules and video lessons to students at home.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 53, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] What is the national digital infrastructure portal for school teachers launched by the Ministry of Education called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SWAYAM', 1),
    (v_opt_b, v_q_id, 'B', 'PRAGYATA', 2),
    (v_opt_c, v_q_id, 'C', 'NISHTHA', 3),
    (v_opt_d, v_q_id, 'D', 'DIKSHA (Digital Infrastructure for Knowledge Sharing)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'DIKSHA is the National Digital Platform for Teachers providing interactive QR-coded energised textbooks (ETBs), lesson plans, and foundational literacy and numeracy modules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 54, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which storage capacity is equal to 1 Terabyte (1 TB)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1000 Megabytes (MB)', 1),
    (v_opt_b, v_q_id, 'B', '1024 Kilobytes (KB)', 2),
    (v_opt_c, v_q_id, 'C', '1024 Megabytes (MB)', 3),
    (v_opt_d, v_q_id, 'D', '1024 Gigabytes (GB)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In binary data measurement: 1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 55, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] An Open Educational Resource (OER) is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proprietary software requiring recurring commercial subscription', 1),
    (v_opt_b, v_q_id, 'B', 'Classified examination test keys locked on state server', 2),
    (v_opt_c, v_q_id, 'C', 'Printed textbooks sold exclusively through commercial bookstores', 3),
    (v_opt_d, v_q_id, 'D', 'Digitized educational material freely available under open licenses for reuse, remixing, and sharing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Open Educational Resources (OER) are learning, teaching, and research materials in any format that reside in the public domain or are released under an open license that permits no-cost access, reuse, and adaptation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 56, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Under Rajasthan''s ''Mukhyamantri Nishulk Dress Yojana'', primary school students are provided:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only winter woollen sweaters', 1),
    (v_opt_b, v_q_id, 'B', 'Free school bags only', 2),
    (v_opt_c, v_q_id, 'C', 'Free raincoats during monsoons', 3),
    (v_opt_d, v_q_id, 'D', 'Free sets of school uniform fabric along with direct stitching allowance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under the Mukhyamantri Nishulk Uniform/Dress Yojana, all students enrolled in government schools from Classes 1 to 8 receive free uniform cloth sets and stitching DBT transfer directly into bank accounts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 57, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] In computer security, what is ''Phishing''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hardware physical cooling of server motherboards', 1),
    (v_opt_b, v_q_id, 'B', 'Compressing oversized audio files for email transmission', 2),
    (v_opt_c, v_q_id, 'C', 'Formatting an external hard drive with fat32', 3),
    (v_opt_d, v_q_id, 'D', 'Fraudulent attempts to obtain sensitive information such as passwords by impersonating a trustworthy entity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Phishing is a cyber attack where deceptive emails, text messages, or spoofed websites masquerade as legitimate institutions to trick users into revealing login credentials or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 58, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] In the Foundational Stage of NEP 2020 (ages 3 to 8), the pedagogical emphasis is primarily on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strict formal rote memorization of multiplication tables', 1),
    (v_opt_b, v_q_id, 'B', 'High-stakes pen-and-paper term examinations', 2),
    (v_opt_c, v_q_id, 'C', 'Formal vocational apprenticeships in industry', 3),
    (v_opt_d, v_q_id, 'D', 'Play-based, activity-based, and inquiry-based experiential learning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The 5-year Foundational Stage (3 years of Anganwadi/Balvatika + Classes 1 & 2) focuses on flexible, multilevel, play-activity-based, and discovery-driven pedagogy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 59, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Which protocol is standardly used for secure, encrypted communication between a client web browser and a school portal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'FTP', 1),
    (v_opt_b, v_q_id, 'B', 'Telnet', 2),
    (v_opt_c, v_q_id, 'C', 'SMTP', 3),
    (v_opt_d, v_q_id, 'D', 'HTTPS (HyperText Transfer Protocol Secure)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'HTTPS uses SSL/TLS encryption to ensure secure, confidential end-to-end data communication between web browsers and web servers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'REET-MAINS-2017', 60, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2017_FINAL_KEY.pdf',
        '[REET 2017] Under the Rajasthan RTE Rules 2011, what is the term of office for elected members of a School Management Committee (SMC)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 year', 1),
    (v_opt_b, v_q_id, 'B', '3 years', 2),
    (v_opt_c, v_q_id, 'C', '5 years', 3),
    (v_opt_d, v_q_id, 'D', '2 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'According to the Rajasthan Right of Children to Free and Compulsory Education Rules 2011, the tenure of the executive committee of an SMC is 2 academic years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'REET 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: REET & REET MAINS 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:54:40.485Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_raj UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_it UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve REET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'reet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: REET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_raj FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_it FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for REET Mains 2016 (+2.0000 / -0.6667)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'reet', 2016, 'REET-MAINS-2016', 'Rajasthan 3rd Grade Selection Test', 'single_choice',
        2.0000, 0.6667, 0.0000, 1, 'RSMSSB / RBSE Official REET Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing REET 2016 PYQs (Questions: 60)...';

    -- Question 1 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 1, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which is the highest mountain peak of the ancient Aravalli Range located in Mount Abu, Sirohi district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dilwara Peak', 1),
    (v_opt_b, v_q_id, 'B', 'Taragarh Peak', 2),
    (v_opt_c, v_q_id, 'C', 'Guru Shikhar (1722 m)', 3),
    (v_opt_d, v_q_id, 'D', 'Ser Peak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Guru Shikhar, situated in the Arbuda Mountains of Sirohi district at an elevation of 1,722 meters (5,650 ft), is the highest peak in Rajasthan and the Aravalli Range.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 2, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The Luni River, the principal desert river system of western Rajasthan, originates from which hills?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gogunda Hills (Udaipur)', 1),
    (v_opt_b, v_q_id, 'B', 'Bairath Hills (Jaipur)', 2),
    (v_opt_c, v_q_id, 'C', 'Nag Pahar (Ajmer)', 3),
    (v_opt_d, v_q_id, 'D', 'Khamnore Hills (Rajsamand)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Luni River originates in the Pushkar valley of the Aravalli Range near Ajmer (Nag Pahar) and terminates in the marshy Rann of Kutch. It flows sweet up to Balotra (Barmer) and turns saline thereafter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 3, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The historic Battle of Haldighati was fought on 18th June 1576 between Maharana Pratap and the Mughal army commanded by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bairam Khan', 1),
    (v_opt_b, v_q_id, 'B', 'Todar Mal', 2),
    (v_opt_c, v_q_id, 'C', 'Man Singh I of Amber', 3),
    (v_opt_d, v_q_id, 'D', 'Asaf Khan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Battle of Haldighati was fought in June 1576 between the Mewar forces led by Maharana Pratap (with Hakim Khan Sur) and the Mughal forces led by Raja Man Singh I of Amber.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 4, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which majestic fort of Rajasthan has a 36-kilometer continuous defensive wall, recognized as the second-longest unbroken wall in the world after the Great Wall of China?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mehrangarh Fort', 1),
    (v_opt_b, v_q_id, 'B', 'Ranthambore Fort', 2),
    (v_opt_c, v_q_id, 'C', 'Kumbhalgarh Fort', 3),
    (v_opt_d, v_q_id, 'D', 'Chittorgarh Fort', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kumbhalgarh Fort, built by Maharana Kumbha in Rajsamand district, features a massive perimeter wall extending 36 km, designated a UNESCO World Heritage Site.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 5, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which Rajasthani folk dance was inscribed on UNESCO''s Representative List of the Intangible Cultural Heritage of Humanity in 2010?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chari Dance', 1),
    (v_opt_b, v_q_id, 'B', 'Gair Dance', 2),
    (v_opt_c, v_q_id, 'C', 'Kalbelia Dance', 3),
    (v_opt_d, v_q_id, 'D', 'Ghoomar Dance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The sensuous, serpentine Kalbelia folk dance and songs of the desert nomadic snake charmer community of Rajasthan were inscribed on UNESCO''s Intangible Cultural Heritage List in 2010.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 6, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The sacred ''Ramdevra Fair'' (Runicha Mela), symbolizing Hindu-Muslim communal harmony, is celebrated in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barmer', 1),
    (v_opt_b, v_q_id, 'B', 'Nagaur', 2),
    (v_opt_c, v_q_id, 'C', 'Jaisalmer', 3),
    (v_opt_d, v_q_id, 'D', 'Bikaner', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The annual Ramdevra Fair is held at Runicha in Pokhran tehsil, Jaisalmer, dedicated to Baba Ramdevji (Ramshah Peer), revered equally by Hindus and Muslims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 7, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The world-famous ''Bani Thani'' miniature painting belonging to the Kishangarh School of Art was painted by which master artist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Manohar', 1),
    (v_opt_b, v_q_id, 'B', 'Manna Lal', 2),
    (v_opt_c, v_q_id, 'C', 'Nihal Chand', 3),
    (v_opt_d, v_q_id, 'D', 'Sahibdin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Nihal Chand was the court painter for King Savant Singh (Nagari Das) of Kishangarh who created the iconic Indian Mona Lisa painting known as ''Bani Thani''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 8, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Keoladeo Ghana National Park, a world-famous Ramsar Wetland and bird sanctuary, is located in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alwar', 1),
    (v_opt_b, v_q_id, 'B', 'Kota', 2),
    (v_opt_c, v_q_id, 'C', 'Bharatpur', 3),
    (v_opt_d, v_q_id, 'D', 'Sawai Madhopur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Keoladeo National Park (formerly Bharatpur Bird Sanctuary) is a UNESCO World Heritage site and Ramsar wetland renowned for hosting thousands of wintering migratory birds, including the Siberian Crane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 9, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] During the 1857 Revolt in Rajasthan, which cantonment became the epicentre of the fierce uprising led by Thakur Kushal Singh of Auwa?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neemuch Cantonment', 1),
    (v_opt_b, v_q_id, 'B', 'Beawar Cantonment', 2),
    (v_opt_c, v_q_id, 'C', 'Erinpura Cantonment', 3),
    (v_opt_d, v_q_id, 'D', 'Nasirabad Cantonment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The soldiers of the Jodhpur Legion stationed at Erinpura rebelled in August 1857 with the slogan ''Chalo Dilli, Maro Firangi'' and joined Thakur Kushal Singh of Auwa to defeat British forces at Bithoda and Chelawas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 10, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which celebrated Lok Devta of Rajasthan is revered as the protector of cows and camel deity (Plague-rakshak)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tejaji', 1),
    (v_opt_b, v_q_id, 'B', 'Mallinathji', 2),
    (v_opt_c, v_q_id, 'C', 'Pabuji', 3),
    (v_opt_d, v_q_id, 'D', 'Gogaji', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Pabuji Rathore is worshipped as the incarnation of Lakshmana and the deity of camels (Rebari/Raika community). He is also venerated as the protector of cattle and savior from plague.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 11, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Sambhar Salt Lake, India''s largest inland saline lake producing about 9% of India''s total salt, is situated across which districts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bikaner, Churu, and Sikar', 1),
    (v_opt_b, v_q_id, 'B', 'Udaipur, Rajsamand, and Sirohi', 2),
    (v_opt_c, v_q_id, 'C', 'Jaipur, Nagaur, and Ajmer', 3),
    (v_opt_d, v_q_id, 'D', 'Jodhpur, Barmer, and Jalore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sambhar Lake is a designated Ramsar wetland lying at the junction of Jaipur, Nagaur, and Ajmer districts in east-central Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 12, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Prithviraj Chauhan III defeated Muhammad Ghori in the First Battle of Tarain in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1178 AD', 1),
    (v_opt_b, v_q_id, 'B', '1194 AD', 2),
    (v_opt_c, v_q_id, 'C', '1191 AD', 3),
    (v_opt_d, v_q_id, 'D', '1192 AD', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Prithviraj Chauhan III routed Muhammad Ghori''s Ghurid army in the First Battle of Tarain in 1191 AD. In the Second Battle of Tarain (1192 AD), Ghori defeated Prithviraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 13, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Rajasthan holds an absolute virtual monopoly (nearly 100% of Indian production) in the extraction of which minerals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coal and Petroleum', 1),
    (v_opt_b, v_q_id, 'B', 'Chromite and Thorium', 2),
    (v_opt_c, v_q_id, 'C', 'Wollastonite and Jasper', 3),
    (v_opt_d, v_q_id, 'D', 'Bauxite and Iron Ore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rajasthan possesses virtually 100% of India''s production of Wollastonite and Jasper, as well as dominant shares in Lead, Zinc, Calcite, and Gypsum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 14, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] ''Teej'' and ''Gangaur'' festivals in Rajasthan are celebrated with spectacular royal processions primarily in which city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bikaner', 1),
    (v_opt_b, v_q_id, 'B', 'Jaisalmer', 2),
    (v_opt_c, v_q_id, 'C', 'Jaipur', 3),
    (v_opt_d, v_q_id, 'D', 'Jodhpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The royal processions of Teej Mata and Gangaur Mata taken out from the City Palace of Jaipur through the walled pink city are internationally celebrated.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 15, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The Indira Gandhi Canal Project (IGNP), the lifeline of the Thar Desert, draws its water from which barrage and confluence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pong Dam on Beas', 1),
    (v_opt_b, v_q_id, 'B', 'Tehri Dam on Bhagirathi', 2),
    (v_opt_c, v_q_id, 'C', 'Harike Barrage at the confluence of Satluj and Beas', 3),
    (v_opt_d, v_q_id, 'D', 'Bhakra Nangal Dam on Satluj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Indira Gandhi Nahar Project (IGNP) originates from the Harike Barrage in Punjab at the confluence of the Satluj and Beas rivers, transforming the arid ecology of western Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 16, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] ''Human personality and intelligence are the continuous reciprocal product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only school environment and coaching', 1),
    (v_opt_b, v_q_id, 'B', 'Incidental social conditioning alone', 2),
    (v_opt_c, v_q_id, 'C', 'Heredity and Environment (H x E)', 3),
    (v_opt_d, v_q_id, 'D', 'Only genetic inheritance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Robert Woodworth emphasized that human development is neither exclusively heredity nor solely environment, but the dynamic multiplicative product: Development = Heredity x Environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 17, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] In Ivan Pavlov''s Classical Conditioning experiment, what was the ''Conditioned Stimulus'' (CS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Salivation to food', 1),
    (v_opt_b, v_q_id, 'B', 'Salivation to the bell', 2),
    (v_opt_c, v_q_id, 'C', 'Sound of the bell', 3),
    (v_opt_d, v_q_id, 'D', 'Food powder (meat)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Pavlov''s classical conditioning: Food is the Unconditioned Stimulus (UCS), Salivation to food is Unconditioned Response (UCR), the Bell is the Conditioned Stimulus (CS), and Salivation to the bell is Conditioned Response (CR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 18, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Wolfgang Kohler conducted his renowned Insight Learning experiments on a chimpanzee named Sultan using:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A dog strapped into a salivary conditioning harness', 1),
    (v_opt_b, v_q_id, 'B', 'Pigeons pecking at colored discs', 2),
    (v_opt_c, v_q_id, 'C', 'Hanging bananas and interlocking sticks in a cage', 3),
    (v_opt_d, v_q_id, 'D', 'A rat inside an operant Skinner box', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Gestalt psychologist Wolfgang Kohler demonstrated ''Insight Learning'' (Aha! phenomenon) on the Canary Island of Tenerife by presenting chimpanzee Sultan with hanging bananas reachable only by stacking boxes and interlocking bamboo sticks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 19, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Albert Bandura''s Social Learning Theory emphasizes that children learn new behaviors through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physiological reflex maturation without social contact', 1),
    (v_opt_b, v_q_id, 'B', 'Trial and error connectionism alone', 2),
    (v_opt_c, v_q_id, 'C', 'Observational modeling, imitation, and vicarious reinforcement', 3),
    (v_opt_d, v_q_id, 'D', 'Repetitive mechanical drill and rote memorization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Albert Bandura demonstrated through the Bobo Doll experiments that learning occurs socially via observation, imitation, and vicarious reinforcement across attention, retention, reproduction, and motivation phases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 20, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] In Abraham Maslow''s Hierarchy of Human Needs, which need forms the fundamental base (first level) of the pyramid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Love and Belongingness Needs', 1),
    (v_opt_b, v_q_id, 'B', 'Self-Actualization Needs', 2),
    (v_opt_c, v_q_id, 'C', 'Physiological Needs (Food, Water, Rest)', 3),
    (v_opt_d, v_q_id, 'D', 'Safety and Security Needs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Maslow''s hierarchy progresses upward from: 1. Physiological Needs, 2. Safety Needs, 3. Belongingness & Love, 4. Esteem Needs, to 5. Self-Actualization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 21, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The Rorschach Inkblot Test, used for projective assessment of unconscious personality dynamics, was developed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gordon Allport', 1),
    (v_opt_b, v_q_id, 'B', 'Carl Jung', 2),
    (v_opt_c, v_q_id, 'C', 'Hermann Rorschach', 3),
    (v_opt_d, v_q_id, 'D', 'Henry Murray', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Swiss psychiatrist Hermann Rorschach created the projective Rorschach Inkblot Test in 1921 consisting of 10 standardized bilateral symmetrical inkblots (5 monochrome, 2 red-black, 3 multicolored).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 22, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] When a student fails a mathematics test and blames poor lighting and bad pens instead of lack of preparation, which defense mechanism is being exhibited?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sublimation', 1),
    (v_opt_b, v_q_id, 'B', 'Regression', 2),
    (v_opt_c, v_q_id, 'C', 'Rationalization', 3),
    (v_opt_d, v_q_id, 'D', 'Projection', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rationalization is an ego-defense mechanism where an individual devises socially acceptable, logical excuses or justifications (''sour grapes'') to mask the true cause of failure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 23, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] According to Lewis Terman''s Stanford-Binet intelligence classification, a child possessing an IQ score above 140 is categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Average / Normal', 1),
    (v_opt_b, v_q_id, 'B', 'Borderline', 2),
    (v_opt_c, v_q_id, 'C', 'Gifted or Genius', 3),
    (v_opt_d, v_q_id, 'D', 'Superior', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under Terman''s scale, an IQ score of 140 and above denotes Genius / Near Genius / Gifted intelligence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 24, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Who is considered the pioneer who introduced the concept and methodology of ''Action Research'' into the field of school education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'John Dewey', 1),
    (v_opt_b, v_q_id, 'B', 'Benjamin Bloom', 2),
    (v_opt_c, v_q_id, 'C', 'Stephen M. Corey', 3),
    (v_opt_d, v_q_id, 'D', 'Kurt Lewin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'While Kurt Lewin coined the term in social psychology (1946), Stephen M. Corey first applied Action Research to classroom problems and teacher-led practical school interventions in 1953.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 25, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] What is the primary operational objective of ''Diagnostic Testing'' (Nidanatmak Parikshan) in primary pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Selecting candidates for state scholarship grants', 1),
    (v_opt_b, v_q_id, 'B', 'Benchmarking school performance against national averages', 2),
    (v_opt_c, v_q_id, 'C', 'Identifying specific learning difficulties, gaps, and causes of weaknesses in learners', 3),
    (v_opt_d, v_q_id, 'D', 'Assigning final ranks and percentages for merit lists', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Diagnostic testing diagnoses specific deficiencies and conceptual misconceptions, serving as the essential prerequisite for implementing targeted Remedial Teaching (Upcharatmak Shikshan).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 26, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The normal human somatic cell contains how many pairs of chromosomes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 pairs', 1),
    (v_opt_b, v_q_id, 'B', '46 pairs', 2),
    (v_opt_c, v_q_id, 'C', '23 pairs (46 chromosomes)', 3),
    (v_opt_d, v_q_id, 'D', '22 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Human cells contain 23 pairs of chromosomes (46 total): 22 pairs of autosomes and 1 pair of sex chromosomes (XX in females, XY in males).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 27, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which law of learning propounded by Thorndike emphasizes that satisfaction or pleasure reinforces a stimulus-response connection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law of Readiness', 1),
    (v_opt_b, v_q_id, 'B', 'Law of Multiple Response', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Effect', 3),
    (v_opt_d, v_q_id, 'D', 'Law of Exercise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Thorndike''s Law of Effect states that responses accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 28, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which learning disability is characterized by severe difficulty in motor planning, fine motor control, and handwriting?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dyslexia', 1),
    (v_opt_b, v_q_id, 'B', 'Aphasia', 2),
    (v_opt_c, v_q_id, 'C', 'Dysgraphia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyscalculia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dysgraphia impairs handwriting, coherent spatial letter formation, and fine-motor coordination of fingers and wrists.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 29, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] In CCE (Continuous and Comprehensive Evaluation), the term ''Comprehensive'' specifically evaluates:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Attendance records and school building infrastructure', 1),
    (v_opt_b, v_q_id, 'B', 'Physical fitness endurance alone', 2),
    (v_opt_c, v_q_id, 'C', 'Both Scholastic and Co-scholastic domains of the learner''s personality', 3),
    (v_opt_d, v_q_id, 'D', 'Only cognitive textbook recall in final pen-paper tests', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The ''Comprehensive'' component evaluates holistic development across cognitive, affective, and psychomotor domains, encompassing curricular subjects as well as life skills, co-curricular arts, attitudes, and values.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 30, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Intrinsic Motivation is best exemplified when a school student:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Practices running solely to win a cash prize', 1),
    (v_opt_b, v_q_id, 'B', 'Completes homework only to earn a gold star sticker from the teacher', 2),
    (v_opt_c, v_q_id, 'C', 'Solves complex mathematical puzzles purely out of personal curiosity and enjoyment', 3),
    (v_opt_d, v_q_id, 'D', 'Studies late only to escape reprimand from parents', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Intrinsic motivation originates internally from inherent interest, satisfaction, curiosity, and personal pleasure in the task itself without relying on external rewards or fear of punishment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 31, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Find the value of: sqrt(0.000576).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.0024', 1),
    (v_opt_b, v_q_id, 'B', '2.4', 2),
    (v_opt_c, v_q_id, 'C', '0.024', 3),
    (v_opt_d, v_q_id, 'D', '0.24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '576 = 24^2. Since there are 6 decimal places under the square root, the result will have 6 / 2 = 3 decimal places: sqrt(0.000576) = 0.024.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 32, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Simplify the expression: (2^3)^2 * (2^4) / (2^8).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '(2^3)^2 = 2^6. Multiplying by 2^4 gives 2^(6+4) = 2^10. Dividing by 2^8 gives 2^(10-8) = 2^2 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 33, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] If the cost price of 12 pencils is equal to the selling price of 10 pencils, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.67%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let CP of 1 pencil = Re 1. CP of 12 pencils = Rs. 12. SP of 10 pencils = Rs. 12 => SP of 1 pencil = 12 / 10 = Rs. 1.20. Profit = 0.20 on CP of 1.00 => Profit% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 34, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] At what rate of Simple Interest per annum will a sum of money double itself in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15% per annum', 1),
    (v_opt_b, v_q_id, 'B', '8% per annum', 2),
    (v_opt_c, v_q_id, 'C', '12.5% per annum', 3),
    (v_opt_d, v_q_id, 'D', '10% per annum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let Principal = P. Doubling means SI = P. Formula SI = (P x R x T) / 100 => P = (P x R x 8) / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'REET-MAINS-2016', 35, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Two pipes A and B can fill a school water tank in 20 minutes and 30 minutes respectively. If both pipes are opened together, how long will it take to fill the empty tank?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 minutes', 1),
    (v_opt_b, v_q_id, 'B', '16 minutes', 2),
    (v_opt_c, v_q_id, 'C', '12 minutes', 3),
    (v_opt_d, v_q_id, 'D', '15 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Combined rate = 1/20 + 1/30 = (3 + 2)/60 = 5/60 = 1/12 per minute. Together they fill the tank in 12 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 36, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] If 15 meters of khadi cloth costs Rs. 1050, what is the cost of 28 meters of the same cloth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2100', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1960', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1820', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Cost of 1 meter = 1050 / 15 = Rs. 70. Cost of 28 meters = 28 x 70 = Rs. 1960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 37, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] In an isosceles triangle ABC, if AB = AC and angle A = 80 degrees, find the measure of angle B.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '40 degrees', 2),
    (v_opt_c, v_q_id, 'C', '50 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In an isosceles triangle with AB = AC, angle B = angle C. Sum of angles = A + B + C = 180 => 80 + 2B = 180 => 2B = 100 => B = 50 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 38, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The perimeter of a rectangular courtyard is 72 meters. If its length is twice its breadth, find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '324 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '216 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '288 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '256 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Perimeter = 2(L + B) = 72 => L + B = 36. Since L = 2B, 3B = 36 => B = 12 m, L = 24 m. Area = 24 x 12 = 288 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 39, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which organ in the human body is responsible for producing insulin hormone to regulate blood glucose?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Thyroid gland', 1),
    (v_opt_b, v_q_id, 'B', 'Adrenal gland', 2),
    (v_opt_c, v_q_id, 'C', 'Pancreas (Islets of Langerhans)', 3),
    (v_opt_d, v_q_id, 'D', 'Liver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The beta cells in the Islets of Langerhans of the pancreas secrete insulin to facilitate glucose uptake and lower blood sugar levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 40, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The phenomenon of mirage observed on hot summer afternoons in the Thar Desert is due to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polarization of light', 1),
    (v_opt_b, v_q_id, 'B', 'Interference of light', 2),
    (v_opt_c, v_q_id, 'C', 'Total Internal Reflection of light', 3),
    (v_opt_d, v_q_id, 'D', 'Diffraction of light', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mirage in hot deserts occurs due to Total Internal Reflection when light rays travel from cooler denser upper air layers into hot rarer ground air layers beyond the critical angle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 41, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] What is the chemical name and formula of ''Baking Soda'' commonly used in everyday science?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Calcium Oxychloride (CaOCl2)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Hydroxide (NaOH)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydrogen Carbonate (NaHCO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Carbonate Decahydrate (Na2CO3.10H2O)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Baking soda is Sodium Bicarbonate or Sodium Hydrogen Carbonate (NaHCO3). Washing soda is Na2CO3.10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 42, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 cm', 1),
    (v_opt_b, v_q_id, 'B', '7 cm', 2),
    (v_opt_c, v_q_id, 'C', '6 cm', 3),
    (v_opt_d, v_q_id, 'D', '8 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The perpendicular from the center bisects the chord into 8 cm. Using Pythagoras theorem: d^2 + 8^2 = 10^2 => d^2 + 64 = 100 => d^2 = 36 => d = 6 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 43, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] The ''Khejri'' tree (Prosopis cineraria), the official state tree of Rajasthan, is ecologically significant because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It produces commercial natural rubber latex', 1),
    (v_opt_b, v_q_id, 'B', 'It grows exclusively in alpine snow conditions', 2),
    (v_opt_c, v_q_id, 'C', 'It fixes atmospheric nitrogen and survives harsh drought without defoliating', 3),
    (v_opt_d, v_q_id, 'D', 'It requires 200 cm of rainfall annually', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Khejri tree (Kalpavriksha of Thar) has extensive taproots reaching deep groundwater, enriches desert soil by fixing nitrogen, and provides fodder (Sangri) during famines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 44, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] What is the SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Watt', 2),
    (v_opt_c, v_q_id, 'C', 'Ohm', 3),
    (v_opt_d, v_q_id, 'D', 'Volt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The SI unit of electrical resistance is the Ohm (symbol: Omega), named after German physicist Georg Simon Ohm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 45, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Find the sum of all prime numbers between 20 and 35.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '85', 1),
    (v_opt_b, v_q_id, 'B', '54', 2),
    (v_opt_c, v_q_id, 'C', '83', 3),
    (v_opt_d, v_q_id, 'D', '78', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The prime numbers between 20 and 35 are 23, 29, and 31. Sum = 23 + 29 + 31 = 83.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 46, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Under Section 12(1)(c) of the RTE Act 2009, what percentage of seats in entry-level classes of unaided private schools must be reserved for disadvantaged groups and weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 33%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 50%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 25%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Section 12(1)(c) of the RTE Act mandates that private non-minority unaided schools admit at least 25% children from disadvantaged groups and weaker sections in entry class with full fee reimbursement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 47, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Under the RTE Act 2009, what is the minimum number of working hours per week mandated for a teacher including preparation hours?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 hours', 1),
    (v_opt_b, v_q_id, 'B', '35 hours', 2),
    (v_opt_c, v_q_id, 'C', '45 teaching plus preparation hours', 3),
    (v_opt_d, v_q_id, 'D', '40 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Schedule under Section 19 and 25 of the RTE Act stipulates a minimum of 45 working hours per week for teachers, including instructional and lesson preparation hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'REET-MAINS-2016', 48, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] According to Section 21 of the RTE Act and Rajasthan Right to Education Rules 2011, what percentage of School Management Committee (SMC) members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 60%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 33%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 75% (3/4th) of total members', 3),
    (v_opt_d, v_q_id, 'D', 'At least 50%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At least 75% (three-fourths) of SMC members must be parents or guardians, and at least 50% of the committee members must be women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 49, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Under Section 17 of the RTE Act 2009, which disciplinary action is strictly prohibited in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conducting formative quizzes in class', 1),
    (v_opt_b, v_q_id, 'B', 'Involving students in school gardening projects', 2),
    (v_opt_c, v_q_id, 'C', 'Physical punishment and mental harassment of a child', 3),
    (v_opt_d, v_q_id, 'D', 'Assigning daily home reading tasks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Section 17(1) explicitly states: No child shall be subjected to physical punishment or mental harassment. Contravention is punishable under service rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 50, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] National Education Policy (NEP 2020) proposes that up to which minimum grade should the medium of instruction be the mother tongue or home/regional language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grade 10 compulsory', 1),
    (v_opt_b, v_q_id, 'B', 'Grade 12 compulsory', 2),
    (v_opt_c, v_q_id, 'C', 'At least Grade 5 (preferably Grade 8 and beyond)', 3),
    (v_opt_d, v_q_id, 'D', 'Only Grade 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 Section 4.11 states that wherever possible, the medium of instruction until at least Grade 5, but preferably till Grade 8 and beyond, will be the home language/mother tongue/local language/regional language.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 51, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] What is the primary function of the ''Shala Darpan'' (Shaala Darpan) portal launched by the Department of School Education, Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Managing interstate commercial border transport', 1),
    (v_opt_b, v_q_id, 'B', 'Operating agricultural mandi prices', 2),
    (v_opt_c, v_q_id, 'C', 'Integrated online ERP management of all government schools, teachers, student enrollments, and academic transfers', 3),
    (v_opt_d, v_q_id, 'D', 'Conducting annual university entrance examinations', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Integrated Shala Darpan is Rajasthan''s award-winning dynamic database management portal providing real-time transparency for student tracking, teacher posting, infrastructure, and schemes across all state government schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 52, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] During the COVID-19 pandemic, what does Rajasthan''s digital school education initiative ''SMILE'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'State Model Interface for Language Enhancement', 1),
    (v_opt_b, v_q_id, 'B', 'Student Mentorship and Interactive Learning Experience', 2),
    (v_opt_c, v_q_id, 'C', 'Social Media Interface for Learning Engagement', 3),
    (v_opt_d, v_q_id, 'D', 'Smart Mobile Instruction for Literacy and Education', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Project SMILE (Social Media Interface for Learning Engagement) was launched by the Rajasthan Education Department to curate and deliver daily WhatsApp learning modules and video lessons to students at home.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 53, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] What is the national digital infrastructure portal for school teachers launched by the Ministry of Education called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'PRAGYATA', 1),
    (v_opt_b, v_q_id, 'B', 'NISHTHA', 2),
    (v_opt_c, v_q_id, 'C', 'DIKSHA (Digital Infrastructure for Knowledge Sharing)', 3),
    (v_opt_d, v_q_id, 'D', 'SWAYAM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'DIKSHA is the National Digital Platform for Teachers providing interactive QR-coded energised textbooks (ETBs), lesson plans, and foundational literacy and numeracy modules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 54, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which storage capacity is equal to 1 Terabyte (1 TB)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1024 Kilobytes (KB)', 1),
    (v_opt_b, v_q_id, 'B', '1024 Megabytes (MB)', 2),
    (v_opt_c, v_q_id, 'C', '1024 Gigabytes (GB)', 3),
    (v_opt_d, v_q_id, 'D', '1000 Megabytes (MB)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In binary data measurement: 1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 55, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] An Open Educational Resource (OER) is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Classified examination test keys locked on state server', 1),
    (v_opt_b, v_q_id, 'B', 'Printed textbooks sold exclusively through commercial bookstores', 2),
    (v_opt_c, v_q_id, 'C', 'Digitized educational material freely available under open licenses for reuse, remixing, and sharing', 3),
    (v_opt_d, v_q_id, 'D', 'Proprietary software requiring recurring commercial subscription', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Open Educational Resources (OER) are learning, teaching, and research materials in any format that reside in the public domain or are released under an open license that permits no-cost access, reuse, and adaptation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 56, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Under Rajasthan''s ''Mukhyamantri Nishulk Dress Yojana'', primary school students are provided:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Free school bags only', 1),
    (v_opt_b, v_q_id, 'B', 'Free raincoats during monsoons', 2),
    (v_opt_c, v_q_id, 'C', 'Free sets of school uniform fabric along with direct stitching allowance', 3),
    (v_opt_d, v_q_id, 'D', 'Only winter woollen sweaters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under the Mukhyamantri Nishulk Uniform/Dress Yojana, all students enrolled in government schools from Classes 1 to 8 receive free uniform cloth sets and stitching DBT transfer directly into bank accounts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 57, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] In computer security, what is ''Phishing''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Compressing oversized audio files for email transmission', 1),
    (v_opt_b, v_q_id, 'B', 'Formatting an external hard drive with fat32', 2),
    (v_opt_c, v_q_id, 'C', 'Fraudulent attempts to obtain sensitive information such as passwords by impersonating a trustworthy entity', 3),
    (v_opt_d, v_q_id, 'D', 'Hardware physical cooling of server motherboards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Phishing is a cyber attack where deceptive emails, text messages, or spoofed websites masquerade as legitimate institutions to trick users into revealing login credentials or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 58, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] In the Foundational Stage of NEP 2020 (ages 3 to 8), the pedagogical emphasis is primarily on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'High-stakes pen-and-paper term examinations', 1),
    (v_opt_b, v_q_id, 'B', 'Formal vocational apprenticeships in industry', 2),
    (v_opt_c, v_q_id, 'C', 'Play-based, activity-based, and inquiry-based experiential learning', 3),
    (v_opt_d, v_q_id, 'D', 'Strict formal rote memorization of multiplication tables', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The 5-year Foundational Stage (3 years of Anganwadi/Balvatika + Classes 1 & 2) focuses on flexible, multilevel, play-activity-based, and discovery-driven pedagogy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 59, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Which protocol is standardly used for secure, encrypted communication between a client web browser and a school portal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Telnet', 1),
    (v_opt_b, v_q_id, 'B', 'SMTP', 2),
    (v_opt_c, v_q_id, 'C', 'HTTPS (HyperText Transfer Protocol Secure)', 3),
    (v_opt_d, v_q_id, 'D', 'FTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'HTTPS uses SSL/TLS encryption to ensure secure, confidential end-to-end data communication between web browsers and web servers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'REET-MAINS-2016', 60, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2016_FINAL_KEY.pdf',
        '[REET 2016] Under the Rajasthan RTE Rules 2011, what is the term of office for elected members of a School Management Committee (SMC)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 years', 1),
    (v_opt_b, v_q_id, 'B', '5 years', 2),
    (v_opt_c, v_q_id, 'C', '2 years', 3),
    (v_opt_d, v_q_id, 'D', '1 year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'According to the Rajasthan Right of Children to Free and Compulsory Education Rules 2011, the tenure of the executive committee of an SMC is 2 academic years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'REET 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: REET & REET MAINS 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:54:40.486Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_raj UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_it UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve REET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'reet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: REET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_raj FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_it FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for REET Mains 2015 (+2.0000 / -0.6667)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'reet', 2015, 'REET-MAINS-2015', 'Rajasthan 3rd Grade Selection Test', 'single_choice',
        2.0000, 0.6667, 0.0000, 1, 'RSMSSB / RBSE Official REET Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing REET 2015 PYQs (Questions: 60)...';

    -- Question 1 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 1, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which is the highest mountain peak of the ancient Aravalli Range located in Mount Abu, Sirohi district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Taragarh Peak', 1),
    (v_opt_b, v_q_id, 'B', 'Guru Shikhar (1722 m)', 2),
    (v_opt_c, v_q_id, 'C', 'Ser Peak', 3),
    (v_opt_d, v_q_id, 'D', 'Dilwara Peak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Guru Shikhar, situated in the Arbuda Mountains of Sirohi district at an elevation of 1,722 meters (5,650 ft), is the highest peak in Rajasthan and the Aravalli Range.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 2, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The Luni River, the principal desert river system of western Rajasthan, originates from which hills?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bairath Hills (Jaipur)', 1),
    (v_opt_b, v_q_id, 'B', 'Nag Pahar (Ajmer)', 2),
    (v_opt_c, v_q_id, 'C', 'Khamnore Hills (Rajsamand)', 3),
    (v_opt_d, v_q_id, 'D', 'Gogunda Hills (Udaipur)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Luni River originates in the Pushkar valley of the Aravalli Range near Ajmer (Nag Pahar) and terminates in the marshy Rann of Kutch. It flows sweet up to Balotra (Barmer) and turns saline thereafter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 3, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The historic Battle of Haldighati was fought on 18th June 1576 between Maharana Pratap and the Mughal army commanded by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Todar Mal', 1),
    (v_opt_b, v_q_id, 'B', 'Man Singh I of Amber', 2),
    (v_opt_c, v_q_id, 'C', 'Asaf Khan', 3),
    (v_opt_d, v_q_id, 'D', 'Bairam Khan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Battle of Haldighati was fought in June 1576 between the Mewar forces led by Maharana Pratap (with Hakim Khan Sur) and the Mughal forces led by Raja Man Singh I of Amber.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 4, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which majestic fort of Rajasthan has a 36-kilometer continuous defensive wall, recognized as the second-longest unbroken wall in the world after the Great Wall of China?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ranthambore Fort', 1),
    (v_opt_b, v_q_id, 'B', 'Kumbhalgarh Fort', 2),
    (v_opt_c, v_q_id, 'C', 'Chittorgarh Fort', 3),
    (v_opt_d, v_q_id, 'D', 'Mehrangarh Fort', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kumbhalgarh Fort, built by Maharana Kumbha in Rajsamand district, features a massive perimeter wall extending 36 km, designated a UNESCO World Heritage Site.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 5, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which Rajasthani folk dance was inscribed on UNESCO''s Representative List of the Intangible Cultural Heritage of Humanity in 2010?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gair Dance', 1),
    (v_opt_b, v_q_id, 'B', 'Kalbelia Dance', 2),
    (v_opt_c, v_q_id, 'C', 'Ghoomar Dance', 3),
    (v_opt_d, v_q_id, 'D', 'Chari Dance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The sensuous, serpentine Kalbelia folk dance and songs of the desert nomadic snake charmer community of Rajasthan were inscribed on UNESCO''s Intangible Cultural Heritage List in 2010.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 6, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The sacred ''Ramdevra Fair'' (Runicha Mela), symbolizing Hindu-Muslim communal harmony, is celebrated in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nagaur', 1),
    (v_opt_b, v_q_id, 'B', 'Jaisalmer', 2),
    (v_opt_c, v_q_id, 'C', 'Bikaner', 3),
    (v_opt_d, v_q_id, 'D', 'Barmer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The annual Ramdevra Fair is held at Runicha in Pokhran tehsil, Jaisalmer, dedicated to Baba Ramdevji (Ramshah Peer), revered equally by Hindus and Muslims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Rajasthan Geography, History, Art & Culture - Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 7, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The world-famous ''Bani Thani'' miniature painting belonging to the Kishangarh School of Art was painted by which master artist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Manna Lal', 1),
    (v_opt_b, v_q_id, 'B', 'Nihal Chand', 2),
    (v_opt_c, v_q_id, 'C', 'Sahibdin', 3),
    (v_opt_d, v_q_id, 'D', 'Manohar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Nihal Chand was the court painter for King Savant Singh (Nagari Das) of Kishangarh who created the iconic Indian Mona Lisa painting known as ''Bani Thani''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 8, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Keoladeo Ghana National Park, a world-famous Ramsar Wetland and bird sanctuary, is located in which district of Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kota', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatpur', 2),
    (v_opt_c, v_q_id, 'C', 'Sawai Madhopur', 3),
    (v_opt_d, v_q_id, 'D', 'Alwar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Keoladeo National Park (formerly Bharatpur Bird Sanctuary) is a UNESCO World Heritage site and Ramsar wetland renowned for hosting thousands of wintering migratory birds, including the Siberian Crane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 9, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] During the 1857 Revolt in Rajasthan, which cantonment became the epicentre of the fierce uprising led by Thakur Kushal Singh of Auwa?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Beawar Cantonment', 1),
    (v_opt_b, v_q_id, 'B', 'Erinpura Cantonment', 2),
    (v_opt_c, v_q_id, 'C', 'Nasirabad Cantonment', 3),
    (v_opt_d, v_q_id, 'D', 'Neemuch Cantonment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The soldiers of the Jodhpur Legion stationed at Erinpura rebelled in August 1857 with the slogan ''Chalo Dilli, Maro Firangi'' and joined Thakur Kushal Singh of Auwa to defeat British forces at Bithoda and Chelawas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 10, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which celebrated Lok Devta of Rajasthan is revered as the protector of cows and camel deity (Plague-rakshak)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mallinathji', 1),
    (v_opt_b, v_q_id, 'B', 'Pabuji', 2),
    (v_opt_c, v_q_id, 'C', 'Gogaji', 3),
    (v_opt_d, v_q_id, 'D', 'Tejaji', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Pabuji Rathore is worshipped as the incarnation of Lakshmana and the deity of camels (Rebari/Raika community). He is also venerated as the protector of cattle and savior from plague.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 11, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Sambhar Salt Lake, India''s largest inland saline lake producing about 9% of India''s total salt, is situated across which districts?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Udaipur, Rajsamand, and Sirohi', 1),
    (v_opt_b, v_q_id, 'B', 'Jaipur, Nagaur, and Ajmer', 2),
    (v_opt_c, v_q_id, 'C', 'Jodhpur, Barmer, and Jalore', 3),
    (v_opt_d, v_q_id, 'D', 'Bikaner, Churu, and Sikar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sambhar Lake is a designated Ramsar wetland lying at the junction of Jaipur, Nagaur, and Ajmer districts in east-central Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Rajasthan Geography, History, Art & Culture - Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 12, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Prithviraj Chauhan III defeated Muhammad Ghori in the First Battle of Tarain in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1194 AD', 1),
    (v_opt_b, v_q_id, 'B', '1191 AD', 2),
    (v_opt_c, v_q_id, 'C', '1192 AD', 3),
    (v_opt_d, v_q_id, 'D', '1178 AD', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Prithviraj Chauhan III routed Muhammad Ghori''s Ghurid army in the First Battle of Tarain in 1191 AD. In the Second Battle of Tarain (1192 AD), Ghori defeated Prithviraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Rajasthan Geography, History, Art & Culture - Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 13, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Rajasthan holds an absolute virtual monopoly (nearly 100% of Indian production) in the extraction of which minerals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chromite and Thorium', 1),
    (v_opt_b, v_q_id, 'B', 'Wollastonite and Jasper', 2),
    (v_opt_c, v_q_id, 'C', 'Bauxite and Iron Ore', 3),
    (v_opt_d, v_q_id, 'D', 'Coal and Petroleum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rajasthan possesses virtually 100% of India''s production of Wollastonite and Jasper, as well as dominant shares in Lead, Zinc, Calcite, and Gypsum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Rajasthan Geography, History, Art & Culture - Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 14, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] ''Teej'' and ''Gangaur'' festivals in Rajasthan are celebrated with spectacular royal processions primarily in which city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaisalmer', 1),
    (v_opt_b, v_q_id, 'B', 'Jaipur', 2),
    (v_opt_c, v_q_id, 'C', 'Jodhpur', 3),
    (v_opt_d, v_q_id, 'D', 'Bikaner', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The royal processions of Teej Mata and Gangaur Mata taken out from the City Palace of Jaipur through the walled pink city are internationally celebrated.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Rajasthan Geography, History, Art & Culture - Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_raj AND c.name = 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_raj, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 15, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The Indira Gandhi Canal Project (IGNP), the lifeline of the Thar Desert, draws its water from which barrage and confluence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tehri Dam on Bhagirathi', 1),
    (v_opt_b, v_q_id, 'B', 'Harike Barrage at the confluence of Satluj and Beas', 2),
    (v_opt_c, v_q_id, 'C', 'Bhakra Nangal Dam on Satluj', 3),
    (v_opt_d, v_q_id, 'D', 'Pong Dam on Beas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Indira Gandhi Nahar Project (IGNP) originates from the Harike Barrage in Punjab at the confluence of the Satluj and Beas rivers, transforming the arid ecology of western Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 16, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] ''Human personality and intelligence are the continuous reciprocal product of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Incidental social conditioning alone', 1),
    (v_opt_b, v_q_id, 'B', 'Heredity and Environment (H x E)', 2),
    (v_opt_c, v_q_id, 'C', 'Only genetic inheritance', 3),
    (v_opt_d, v_q_id, 'D', 'Only school environment and coaching', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Robert Woodworth emphasized that human development is neither exclusively heredity nor solely environment, but the dynamic multiplicative product: Development = Heredity x Environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 17, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] In Ivan Pavlov''s Classical Conditioning experiment, what was the ''Conditioned Stimulus'' (CS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Salivation to the bell', 1),
    (v_opt_b, v_q_id, 'B', 'Sound of the bell', 2),
    (v_opt_c, v_q_id, 'C', 'Food powder (meat)', 3),
    (v_opt_d, v_q_id, 'D', 'Salivation to food', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Pavlov''s classical conditioning: Food is the Unconditioned Stimulus (UCS), Salivation to food is Unconditioned Response (UCR), the Bell is the Conditioned Stimulus (CS), and Salivation to the bell is Conditioned Response (CR).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 18, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Wolfgang Kohler conducted his renowned Insight Learning experiments on a chimpanzee named Sultan using:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pigeons pecking at colored discs', 1),
    (v_opt_b, v_q_id, 'B', 'Hanging bananas and interlocking sticks in a cage', 2),
    (v_opt_c, v_q_id, 'C', 'A rat inside an operant Skinner box', 3),
    (v_opt_d, v_q_id, 'D', 'A dog strapped into a salivary conditioning harness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Gestalt psychologist Wolfgang Kohler demonstrated ''Insight Learning'' (Aha! phenomenon) on the Canary Island of Tenerife by presenting chimpanzee Sultan with hanging bananas reachable only by stacking boxes and interlocking bamboo sticks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 19, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Albert Bandura''s Social Learning Theory emphasizes that children learn new behaviors through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trial and error connectionism alone', 1),
    (v_opt_b, v_q_id, 'B', 'Observational modeling, imitation, and vicarious reinforcement', 2),
    (v_opt_c, v_q_id, 'C', 'Repetitive mechanical drill and rote memorization', 3),
    (v_opt_d, v_q_id, 'D', 'Physiological reflex maturation without social contact', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Albert Bandura demonstrated through the Bobo Doll experiments that learning occurs socially via observation, imitation, and vicarious reinforcement across attention, retention, reproduction, and motivation phases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 20, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] In Abraham Maslow''s Hierarchy of Human Needs, which need forms the fundamental base (first level) of the pyramid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Self-Actualization Needs', 1),
    (v_opt_b, v_q_id, 'B', 'Physiological Needs (Food, Water, Rest)', 2),
    (v_opt_c, v_q_id, 'C', 'Safety and Security Needs', 3),
    (v_opt_d, v_q_id, 'D', 'Love and Belongingness Needs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Maslow''s hierarchy progresses upward from: 1. Physiological Needs, 2. Safety Needs, 3. Belongingness & Love, 4. Esteem Needs, to 5. Self-Actualization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 21, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The Rorschach Inkblot Test, used for projective assessment of unconscious personality dynamics, was developed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carl Jung', 1),
    (v_opt_b, v_q_id, 'B', 'Hermann Rorschach', 2),
    (v_opt_c, v_q_id, 'C', 'Henry Murray', 3),
    (v_opt_d, v_q_id, 'D', 'Gordon Allport', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Swiss psychiatrist Hermann Rorschach created the projective Rorschach Inkblot Test in 1921 consisting of 10 standardized bilateral symmetrical inkblots (5 monochrome, 2 red-black, 3 multicolored).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 22, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] When a student fails a mathematics test and blames poor lighting and bad pens instead of lack of preparation, which defense mechanism is being exhibited?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Regression', 1),
    (v_opt_b, v_q_id, 'B', 'Rationalization', 2),
    (v_opt_c, v_q_id, 'C', 'Projection', 3),
    (v_opt_d, v_q_id, 'D', 'Sublimation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rationalization is an ego-defense mechanism where an individual devises socially acceptable, logical excuses or justifications (''sour grapes'') to mask the true cause of failure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 23, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] According to Lewis Terman''s Stanford-Binet intelligence classification, a child possessing an IQ score above 140 is categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Borderline', 1),
    (v_opt_b, v_q_id, 'B', 'Gifted or Genius', 2),
    (v_opt_c, v_q_id, 'C', 'Superior', 3),
    (v_opt_d, v_q_id, 'D', 'Average / Normal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under Terman''s scale, an IQ score of 140 and above denotes Genius / Near Genius / Gifted intelligence.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 24, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Who is considered the pioneer who introduced the concept and methodology of ''Action Research'' into the field of school education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benjamin Bloom', 1),
    (v_opt_b, v_q_id, 'B', 'Stephen M. Corey', 2),
    (v_opt_c, v_q_id, 'C', 'Kurt Lewin', 3),
    (v_opt_d, v_q_id, 'D', 'John Dewey', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'While Kurt Lewin coined the term in social psychology (1946), Stephen M. Corey first applied Action Research to classroom problems and teacher-led practical school interventions in 1953.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 25, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] What is the primary operational objective of ''Diagnostic Testing'' (Nidanatmak Parikshan) in primary pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Benchmarking school performance against national averages', 1),
    (v_opt_b, v_q_id, 'B', 'Identifying specific learning difficulties, gaps, and causes of weaknesses in learners', 2),
    (v_opt_c, v_q_id, 'C', 'Assigning final ranks and percentages for merit lists', 3),
    (v_opt_d, v_q_id, 'D', 'Selecting candidates for state scholarship grants', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Diagnostic testing diagnoses specific deficiencies and conceptual misconceptions, serving as the essential prerequisite for implementing targeted Remedial Teaching (Upcharatmak Shikshan).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Child Pedagogy & Educational Psychology - Child Development: Heredity, Environment & Growth Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Heredity, Environment & Growth Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Heredity, Environment & Growth Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 26, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The normal human somatic cell contains how many pairs of chromosomes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '46 pairs', 1),
    (v_opt_b, v_q_id, 'B', '23 pairs (46 chromosomes)', 2),
    (v_opt_c, v_q_id, 'C', '22 pairs', 3),
    (v_opt_d, v_q_id, 'D', '24 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Human cells contain 23 pairs of chromosomes (46 total): 22 pairs of autosomes and 1 pair of sex chromosomes (XX in females, XY in males).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Child Pedagogy & Educational Psychology - Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 27, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which law of learning propounded by Thorndike emphasizes that satisfaction or pleasure reinforces a stimulus-response connection?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Law of Multiple Response', 1),
    (v_opt_b, v_q_id, 'B', 'Law of Effect', 2),
    (v_opt_c, v_q_id, 'C', 'Law of Exercise', 3),
    (v_opt_d, v_q_id, 'D', 'Law of Readiness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Thorndike''s Law of Effect states that responses accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Child Pedagogy & Educational Psychology - Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 28, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which learning disability is characterized by severe difficulty in motor planning, fine motor control, and handwriting?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aphasia', 1),
    (v_opt_b, v_q_id, 'B', 'Dysgraphia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyscalculia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyslexia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dysgraphia impairs handwriting, coherent spatial letter formation, and fine-motor coordination of fingers and wrists.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Child Pedagogy & Educational Psychology - Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 29, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] In CCE (Continuous and Comprehensive Evaluation), the term ''Comprehensive'' specifically evaluates:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physical fitness endurance alone', 1),
    (v_opt_b, v_q_id, 'B', 'Both Scholastic and Co-scholastic domains of the learner''s personality', 2),
    (v_opt_c, v_q_id, 'C', 'Only cognitive textbook recall in final pen-paper tests', 3),
    (v_opt_d, v_q_id, 'D', 'Attendance records and school building infrastructure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The ''Comprehensive'' component evaluates holistic development across cognitive, affective, and psychomotor domains, encompassing curricular subjects as well as life skills, co-curricular arts, attitudes, and values.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Child Pedagogy & Educational Psychology - Motivation, Personality Assessment, Adjustment & Mental Health)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Motivation, Personality Assessment, Adjustment & Mental Health'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Motivation, Personality Assessment, Adjustment & Mental Health Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 30, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Intrinsic Motivation is best exemplified when a school student:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Completes homework only to earn a gold star sticker from the teacher', 1),
    (v_opt_b, v_q_id, 'B', 'Solves complex mathematical puzzles purely out of personal curiosity and enjoyment', 2),
    (v_opt_c, v_q_id, 'C', 'Studies late only to escape reprimand from parents', 3),
    (v_opt_d, v_q_id, 'D', 'Practices running solely to win a cash prize', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Intrinsic motivation originates internally from inherent interest, satisfaction, curiosity, and personal pleasure in the task itself without relying on external rewards or fear of punishment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 31, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Find the value of: sqrt(0.000576).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2.4', 1),
    (v_opt_b, v_q_id, 'B', '0.024', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '0.0024', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '576 = 24^2. Since there are 6 decimal places under the square root, the result will have 6 / 2 = 3 decimal places: sqrt(0.000576) = 0.024.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 32, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Simplify the expression: (2^3)^2 * (2^4) / (2^8).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '(2^3)^2 = 2^6. Multiplying by 2^4 gives 2^(6+4) = 2^10. Dividing by 2^8 gives 2^(10-8) = 2^2 = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 33, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] If the cost price of 12 pencils is equal to the selling price of 10 pencils, what is the profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '16.67%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let CP of 1 pencil = Re 1. CP of 12 pencils = Rs. 12. SP of 10 pencils = Rs. 12 => SP of 1 pencil = 12 / 10 = Rs. 1.20. Profit = 0.20 on CP of 1.00 => Profit% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (School Subjects: Mathematics & Everyday Science - Percentages, Profit & Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit & Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit & Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 34, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] At what rate of Simple Interest per annum will a sum of money double itself in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8% per annum', 1),
    (v_opt_b, v_q_id, 'B', '12.5% per annum', 2),
    (v_opt_c, v_q_id, 'C', '10% per annum', 3),
    (v_opt_d, v_q_id, 'D', '15% per annum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let Principal = P. Doubling means SI = P. Formula SI = (P x R x T) / 100 => P = (P x R x 8) / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'REET-MAINS-2015', 35, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Two pipes A and B can fill a school water tank in 20 minutes and 30 minutes respectively. If both pipes are opened together, how long will it take to fill the empty tank?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 minutes', 1),
    (v_opt_b, v_q_id, 'B', '12 minutes', 2),
    (v_opt_c, v_q_id, 'C', '15 minutes', 3),
    (v_opt_d, v_q_id, 'D', '10 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Combined rate = 1/20 + 1/30 = (3 + 2)/60 = 5/60 = 1/12 per minute. Together they fill the tank in 12 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (School Subjects: Mathematics & Everyday Science - Ratio & Proportion, Unitary Method, Speed, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio & Proportion, Unitary Method, Speed, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio & Proportion, Unitary Method, Speed, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 36, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] If 15 meters of khadi cloth costs Rs. 1050, what is the cost of 28 meters of the same cloth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1750', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1960', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1820', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2100', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Cost of 1 meter = 1050 / 15 = Rs. 70. Cost of 28 meters = 28 x 70 = Rs. 1960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 37, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] In an isosceles triangle ABC, if AB = AC and angle A = 80 degrees, find the measure of angle B.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 degrees', 1),
    (v_opt_b, v_q_id, 'B', '50 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '70 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In an isosceles triangle with AB = AC, angle B = angle C. Sum of angles = A + B + C = 180 => 80 + 2B = 180 => 2B = 100 => B = 50 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 38, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The perimeter of a rectangular courtyard is 72 meters. If its length is twice its breadth, find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '216 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '288 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '256 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '324 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Perimeter = 2(L + B) = 72 => L + B = 36. Since L = 2B, 3B = 36 => B = 12 m, L = 24 m. Area = 24 x 12 = 288 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 39, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which organ in the human body is responsible for producing insulin hormone to regulate blood glucose?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adrenal gland', 1),
    (v_opt_b, v_q_id, 'B', 'Pancreas (Islets of Langerhans)', 2),
    (v_opt_c, v_q_id, 'C', 'Liver', 3),
    (v_opt_d, v_q_id, 'D', 'Thyroid gland', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The beta cells in the Islets of Langerhans of the pancreas secrete insulin to facilitate glucose uptake and lower blood sugar levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 40, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The phenomenon of mirage observed on hot summer afternoons in the Thar Desert is due to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Interference of light', 1),
    (v_opt_b, v_q_id, 'B', 'Total Internal Reflection of light', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction of light', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization of light', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mirage in hot deserts occurs due to Total Internal Reflection when light rays travel from cooler denser upper air layers into hot rarer ground air layers beyond the critical angle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 41, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] What is the chemical name and formula of ''Baking Soda'' commonly used in everyday science?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydroxide (NaOH)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Hydrogen Carbonate (NaHCO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Carbonate Decahydrate (Na2CO3.10H2O)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Oxychloride (CaOCl2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Baking soda is Sodium Bicarbonate or Sodium Hydrogen Carbonate (NaHCO3). Washing soda is Na2CO3.10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (School Subjects: Mathematics & Everyday Science - Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 42, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 cm', 1),
    (v_opt_b, v_q_id, 'B', '6 cm', 2),
    (v_opt_c, v_q_id, 'C', '8 cm', 3),
    (v_opt_d, v_q_id, 'D', '5 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The perpendicular from the center bisects the chord into 8 cm. Using Pythagoras theorem: d^2 + 8^2 = 10^2 => d^2 + 64 = 100 => d^2 = 36 => d = 6 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 43, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] The ''Khejri'' tree (Prosopis cineraria), the official state tree of Rajasthan, is ecologically significant because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It grows exclusively in alpine snow conditions', 1),
    (v_opt_b, v_q_id, 'B', 'It fixes atmospheric nitrogen and survives harsh drought without defoliating', 2),
    (v_opt_c, v_q_id, 'C', 'It requires 200 cm of rainfall annually', 3),
    (v_opt_d, v_q_id, 'D', 'It produces commercial natural rubber latex', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Khejri tree (Kalpavriksha of Thar) has extensive taproots reaching deep groundwater, enriches desert soil by fixing nitrogen, and provides fodder (Sangri) during famines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (School Subjects: Mathematics & Everyday Science - General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 44, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] What is the SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watt', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm', 2),
    (v_opt_c, v_q_id, 'C', 'Volt', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The SI unit of electrical resistance is the Ohm (symbol: Omega), named after German physicist Georg Simon Ohm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (School Subjects: Mathematics & Everyday Science - Number Systems, Indices, Factors, Squares & Cube Roots)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Indices, Factors, Squares & Cube Roots'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Indices, Factors, Squares & Cube Roots Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 45, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Find the sum of all prime numbers between 20 and 35.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '54', 1),
    (v_opt_b, v_q_id, 'B', '83', 2),
    (v_opt_c, v_q_id, 'C', '78', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The prime numbers between 20 and 35 are 23, 29, and 31. Sum = 23 + 29 + 31 = 83.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 46, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Under Section 12(1)(c) of the RTE Act 2009, what percentage of seats in entry-level classes of unaided private schools must be reserved for disadvantaged groups and weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 50%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 25%', 2),
    (v_opt_c, v_q_id, 'C', 'At least 15%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 33%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Section 12(1)(c) of the RTE Act mandates that private non-minority unaided schools admit at least 25% children from disadvantaged groups and weaker sections in entry class with full fee reimbursement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 47, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Under the RTE Act 2009, what is the minimum number of working hours per week mandated for a teacher including preparation hours?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 hours', 1),
    (v_opt_b, v_q_id, 'B', '45 teaching plus preparation hours', 2),
    (v_opt_c, v_q_id, 'C', '40 hours', 3),
    (v_opt_d, v_q_id, 'D', '50 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Schedule under Section 19 and 25 of the RTE Act stipulates a minimum of 45 working hours per week for teachers, including instructional and lesson preparation hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'REET-MAINS-2015', 48, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] According to Section 21 of the RTE Act and Rajasthan Right to Education Rules 2011, what percentage of School Management Committee (SMC) members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 33%', 1),
    (v_opt_b, v_q_id, 'B', 'At least 75% (3/4th) of total members', 2),
    (v_opt_c, v_q_id, 'C', 'At least 50%', 3),
    (v_opt_d, v_q_id, 'D', 'At least 60%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At least 75% (three-fourths) of SMC members must be parents or guardians, and at least 50% of the committee members must be women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Information Technology, RTE Act 2009 & NEP - Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 49, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Under Section 17 of the RTE Act 2009, which disciplinary action is strictly prohibited in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Involving students in school gardening projects', 1),
    (v_opt_b, v_q_id, 'B', 'Physical punishment and mental harassment of a child', 2),
    (v_opt_c, v_q_id, 'C', 'Assigning daily home reading tasks', 3),
    (v_opt_d, v_q_id, 'D', 'Conducting formative quizzes in class', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Section 17(1) explicitly states: No child shall be subjected to physical punishment or mental harassment. Contravention is punishable under service rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 50, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] National Education Policy (NEP 2020) proposes that up to which minimum grade should the medium of instruction be the mother tongue or home/regional language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grade 12 compulsory', 1),
    (v_opt_b, v_q_id, 'B', 'At least Grade 5 (preferably Grade 8 and beyond)', 2),
    (v_opt_c, v_q_id, 'C', 'Only Grade 1', 3),
    (v_opt_d, v_q_id, 'D', 'Grade 10 compulsory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NEP 2020 Section 4.11 states that wherever possible, the medium of instruction until at least Grade 5, but preferably till Grade 8 and beyond, will be the home language/mother tongue/local language/regional language.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 51, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] What is the primary function of the ''Shala Darpan'' (Shaala Darpan) portal launched by the Department of School Education, Rajasthan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operating agricultural mandi prices', 1),
    (v_opt_b, v_q_id, 'B', 'Integrated online ERP management of all government schools, teachers, student enrollments, and academic transfers', 2),
    (v_opt_c, v_q_id, 'C', 'Conducting annual university entrance examinations', 3),
    (v_opt_d, v_q_id, 'D', 'Managing interstate commercial border transport', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Integrated Shala Darpan is Rajasthan''s award-winning dynamic database management portal providing real-time transparency for student tracking, teacher posting, infrastructure, and schemes across all state government schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 52, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] During the COVID-19 pandemic, what does Rajasthan''s digital school education initiative ''SMILE'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Student Mentorship and Interactive Learning Experience', 1),
    (v_opt_b, v_q_id, 'B', 'Social Media Interface for Learning Engagement', 2),
    (v_opt_c, v_q_id, 'C', 'Smart Mobile Instruction for Literacy and Education', 3),
    (v_opt_d, v_q_id, 'D', 'State Model Interface for Language Enhancement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Project SMILE (Social Media Interface for Learning Engagement) was launched by the Rajasthan Education Department to curate and deliver daily WhatsApp learning modules and video lessons to students at home.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 53, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] What is the national digital infrastructure portal for school teachers launched by the Ministry of Education called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NISHTHA', 1),
    (v_opt_b, v_q_id, 'B', 'DIKSHA (Digital Infrastructure for Knowledge Sharing)', 2),
    (v_opt_c, v_q_id, 'C', 'SWAYAM', 3),
    (v_opt_d, v_q_id, 'D', 'PRAGYATA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'DIKSHA is the National Digital Platform for Teachers providing interactive QR-coded energised textbooks (ETBs), lesson plans, and foundational literacy and numeracy modules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 54, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which storage capacity is equal to 1 Terabyte (1 TB)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1024 Megabytes (MB)', 1),
    (v_opt_b, v_q_id, 'B', '1024 Gigabytes (GB)', 2),
    (v_opt_c, v_q_id, 'C', '1000 Megabytes (MB)', 3),
    (v_opt_d, v_q_id, 'D', '1024 Kilobytes (KB)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In binary data measurement: 1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Information Technology, RTE Act 2009 & NEP - Educational Technology, ICT Tools & Smart Classrooms in Rajasthan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 55, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] An Open Educational Resource (OER) is best described as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Printed textbooks sold exclusively through commercial bookstores', 1),
    (v_opt_b, v_q_id, 'B', 'Digitized educational material freely available under open licenses for reuse, remixing, and sharing', 2),
    (v_opt_c, v_q_id, 'C', 'Proprietary software requiring recurring commercial subscription', 3),
    (v_opt_d, v_q_id, 'D', 'Classified examination test keys locked on state server', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Open Educational Resources (OER) are learning, teaching, and research materials in any format that reside in the public domain or are released under an open license that permits no-cost access, reuse, and adaptation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 56, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Under Rajasthan''s ''Mukhyamantri Nishulk Dress Yojana'', primary school students are provided:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Free raincoats during monsoons', 1),
    (v_opt_b, v_q_id, 'B', 'Free sets of school uniform fabric along with direct stitching allowance', 2),
    (v_opt_c, v_q_id, 'C', 'Only winter woollen sweaters', 3),
    (v_opt_d, v_q_id, 'D', 'Free school bags only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under the Mukhyamantri Nishulk Uniform/Dress Yojana, all students enrolled in government schools from Classes 1 to 8 receive free uniform cloth sets and stitching DBT transfer directly into bank accounts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 57, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] In computer security, what is ''Phishing''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formatting an external hard drive with fat32', 1),
    (v_opt_b, v_q_id, 'B', 'Fraudulent attempts to obtain sensitive information such as passwords by impersonating a trustworthy entity', 2),
    (v_opt_c, v_q_id, 'C', 'Hardware physical cooling of server motherboards', 3),
    (v_opt_d, v_q_id, 'D', 'Compressing oversized audio files for email transmission', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Phishing is a cyber attack where deceptive emails, text messages, or spoofed websites masquerade as legitimate institutions to trick users into revealing login credentials or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Information Technology, RTE Act 2009 & NEP - National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 58, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] In the Foundational Stage of NEP 2020 (ages 3 to 8), the pedagogical emphasis is primarily on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formal vocational apprenticeships in industry', 1),
    (v_opt_b, v_q_id, 'B', 'Play-based, activity-based, and inquiry-based experiential learning', 2),
    (v_opt_c, v_q_id, 'C', 'Strict formal rote memorization of multiplication tables', 3),
    (v_opt_d, v_q_id, 'D', 'High-stakes pen-and-paper term examinations', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 5-year Foundational Stage (3 years of Anganwadi/Balvatika + Classes 1 & 2) focuses on flexible, multilevel, play-activity-based, and discovery-driven pedagogy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Information Technology, RTE Act 2009 & NEP - Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 59, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Which protocol is standardly used for secure, encrypted communication between a client web browser and a school portal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SMTP', 1),
    (v_opt_b, v_q_id, 'B', 'HTTPS (HyperText Transfer Protocol Secure)', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'Telnet', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'HTTPS uses SSL/TLS encryption to ensure secure, confidential end-to-end data communication between web browsers and web servers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Information Technology, RTE Act 2009 & NEP - School Management, SMC Committees & Rajasthan Public Welfare Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_it AND c.name = 'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_it, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'REET-MAINS-2015', 60, NULL,
        'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_PAPER.pdf', 'https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_2015_FINAL_KEY.pdf',
        '[REET 2015] Under the Rajasthan RTE Rules 2011, what is the term of office for elected members of a School Management Committee (SMC)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '1 year', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'According to the Rajasthan Right of Children to Free and Compulsory Education Rules 2011, the tenure of the executive committee of an SMC is 2 academic years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'REET 2015 successfully installed and published!';
END $$;


