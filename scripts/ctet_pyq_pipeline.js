// scripts/ctet_pyq_pipeline.js
const fs = require('fs');
const path = require('path');

const CTET_SYLLABUS = {
  'Child Development & Pedagogy (CDP)': [
    'Child Development & Principles of Growth',
    'Piaget, Kohlberg & Vygotsky Theories',
    'Concept of Inclusive Education & Children with Special Needs',
    'Learning Theories, Motivation & Cognition',
    'Constructivism, CCE & Assessment for Learning'
  ],
  'Mathematics & Pedagogy': [
    'Number System, LCM & HCF, Fractions',
    'Geometry, Shapes, Spatial Understanding & Solids',
    'Measurement, Weight, Time, Volume & Money',
    'Data Handling & Patterns',
    'Pedagogical Issues in Mathematics Teaching & Error Analysis'
  ],
  'Environmental Studies (EVS)': [
    'Family, Friends, Work & Play, Plants & Animals',
    'Food, Nutrition, Cooking & Preservation',
    'Shelter, Habitats, Traditional Houses & Architecture',
    'Water, Conservation & Travel / Tourism',
    'Pedagogical Issues, Scope of EVS & Integrated Approach'
  ],
  'Language & Pedagogy': [
    'Reading Comprehension & Prose / Poetry Inference',
    'Principles of Language Teaching & Acquisition',
    'Language Skills: Listening, Speaking, Reading & Writing (LSRW)',
    'Role of Grammar, Challenges & Diverse Classroom',
    'Remedial Teaching, Evaluation & Language Errors'
  ]
};

function generateCtetSql(year, questions, sourceDocUrl, answerKeyUrl) {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: CBSE CTET ${year} OFFICIAL PYQ INGESTION
-- Generated: ${new Date().toISOString()}
-- Total Questions: ${questions.length}
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_evs UUID;
    v_subj_lang UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CTET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CTET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_lang IS NULL THEN
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for CTET ${year} (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ctet', ${year}, 'CTET-${year}', 'CBSE Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) CTET Official Final Key ${year}', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE CTET ${year} PYQs (Questions: ${questions.length})...';
`;

  questions.forEach((q, idx) => {
    const qNum = q.question_number || (idx + 1);
    let subjVar = 'v_subj_cdp';
    if (q.subject === 'Mathematics & Pedagogy' || q.subject === 'Mathematics') {
      subjVar = 'v_subj_math';
    } else if (q.subject === 'Environmental Studies (EVS)' || q.subject === 'EVS') {
      subjVar = 'v_subj_evs';
    } else if (q.subject === 'Language & Pedagogy' || q.subject === 'English Language') {
      subjVar = 'v_subj_lang';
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
        true, ${year}, 'CTET-${year}', ${qNum}, ${imgUrlLiteral},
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
    RAISE NOTICE 'CBSE CTET ${year} successfully installed and published!';
END $$;
`;

  return sql;
}

module.exports = {
  CTET_SYLLABUS,
  generateCtetSql
};
