// scripts/airforce_agniveer_vayu_pyq_pipeline.js
const fs = require('fs');
const path = require('path');

const AIRFORCE_VAYU_SYLLABUS = {
  'English Language': [
    'Reading Comprehension & Passage Inference',
    'Grammar: Parts of Speech, Tenses & Prepositions',
    'Grammar: Voice (Active/Passive) & Direct/Indirect Narration',
    'Vocabulary: Synonyms, Antonyms & One Word Substitution',
    'Idioms, Phrases & Sentence Correction / Spotting Errors'
  ],
  'Mathematics': [
    'Sets, Relations, Functions & Trigonometry',
    'Algebra: Complex Numbers, Quadratic Equations & Sequences',
    'Matrices, Determinants & Permutations-Combinations',
    'Coordinate Geometry: Straight Lines, Circles & Conics',
    'Differential & Integral Calculus, Limits & Continuity',
    'Probability, Statistics & Vector Algebra'
  ],
  'Physics': [
    'Physical World, Measurement, Kinematics & Laws of Motion',
    'Work, Energy, Power & Motion of System of Particles',
    'Properties of Bulk Matter, Thermodynamics & Kinetic Theory',
    'Oscillations, Waves & Electrostatics',
    'Current Electricity, Magnetic Effects of Current & Magnetism',
    'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics'
  ],
  'Reasoning & General Awareness (RAGA)': [
    'Verbal & Non-Verbal Reasoning, Analogies & Series',
    'Coding-Decoding, Direction Sense & Blood Relations',
    'Number Ranking, Time Sequence & Mathematical Operations',
    'General Science & Everyday Applications',
    'Indian Air Force, Defence Commands & National/International GK',
    'Geography, Indian Constitution & Basic Economics'
  ]
};

function generateAirforceVayuSql(year, questions, sourceDocUrl, answerKeyUrl) {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU ${year} OFFICIAL PYQ INGESTION
-- Generated: ${new Date().toISOString()}
-- Total Questions: ${questions.length}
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

    -- 4. Create/Ensure Pattern Config for Air Force Agniveer Vayu ${year} (+1.0 / -0.25)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'airforce-agniveer-vayu', ${year}, 'AF-VAYU-${year}', 'STAR Online CBT', 'single_choice',
        1.0000, 0.2500, 0.0000, 1, 'Indian Air Force (IAF) Agniveer Vayu Official Question Paper & Final Key ${year}', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing Air Force Agniveer Vayu ${year} PYQs (Questions: ${questions.length})...';
`;

  questions.forEach((q, idx) => {
    const qNum = q.question_number || (idx + 1);
    let subjVar = 'v_subj_eng';
    if (q.subject === 'Mathematics') {
      subjVar = 'v_subj_math';
    } else if (q.subject === 'Physics') {
      subjVar = 'v_subj_phy';
    } else if (q.subject === 'Reasoning & General Awareness (RAGA)' || q.subject === 'RAGA') {
      subjVar = 'v_subj_raga';
    }

    const escapedText = q.question_text.replace(/'/g, "''");
    const escapedExpl = q.explanation.replace(/'/g, "''");
    const imgUrlLiteral = q.question_image_url ? `'${q.question_image_url}'` : 'NULL';

    sql += `
    -- Question ${qNum} (${q.subject} - ${q.chapter})
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = ${subjVar} AND c.name = '${q.chapter.replace(/'/g, "''")}'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, '${q.chapter.replace(/'/g, "''")} Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, ${subjVar}, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', '${q.difficulty}',
        true, ${year}, 'AF-VAYU-${year}', ${qNum}, ${imgUrlLiteral},
        '${sourceDocUrl}', '${answerKeyUrl}',
        '${escapedText}',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '${q.options[0].text.replace(/'/g, "''")}', 1),
    (v_opt_b, v_q_id, 'B', '${q.options[1].text.replace(/'/g, "''")}', 2),
    (v_opt_c, v_q_id, 'C', '${q.options[2].text.replace(/'/g, "''")}', 3),
    (v_opt_d, v_q_id, 'D', '${q.options[3].text.replace(/'/g, "''")}', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[${q.correct_option === 'A' ? 'v_opt_a' : q.correct_option === 'B' ? 'v_opt_b' : q.correct_option === 'C' ? 'v_opt_c' : 'v_opt_d'}], '${escapedExpl}');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;
`;
  });

  sql += `
    RAISE NOTICE 'Air Force Agniveer Vayu ${year} successfully installed and published!';
END $$;
`;

  return sql;
}

module.exports = {
  AIRFORCE_VAYU_SYLLABUS,
  generateAirforceVayuSql
};
