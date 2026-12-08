// scripts/ssc_pyq_pipeline.js
const fs = require('fs');
const path = require('path');

const SSC_SYLLABUS = {
  'Quantitative Aptitude': [
    'Arithmetic (Percentage, Profit/Loss, SI/CI)',
    'Algebra & Number System',
    'Geometry & Mensuration',
    'Trigonometry & DI'
  ],
  'General Intelligence & Reasoning': [
    'Analogies & Classification',
    'Series Completion (Number, Letter)',
    'Coding-Decoding & Blood Relations',
    'Direction Sense & Distance',
    'Syllogism & Venn Diagrams',
    'Seating Arrangement & Puzzles',
    'Statement & Conclusions',
    'Non-Verbal Reasoning (Paper Folding, Mirror Images)'
  ],
  'English Comprehension': [
    'Grammar Rules & Error Spotting',
    'Vocabulary & Idioms',
    'Reading Comprehension'
  ],
  'General Awareness': [
    'History & Polity',
    'Science & Geography',
    'Current Affairs GK'
  ]
};

function validateQuestion(q, idx, year) {
  const errors = [];
  if (!q.question_text || q.question_text.trim().length === 0) {
    errors.push(`Q${idx + 1}: Missing question_text`);
  }
  if (!SSC_SYLLABUS[q.subject]) {
    errors.push(`Q${idx + 1}: Invalid subject "${q.subject}". Must be one of: ${Object.keys(SSC_SYLLABUS).join(', ')}`);
  }
  const validChapters = SSC_SYLLABUS[q.subject] || [];
  if (!q.chapter || !validChapters.includes(q.chapter)) {
    errors.push(`Q${idx + 1}: Chapter "${q.chapter}" not found in SSC ${q.subject} syllabus. Valid: ${validChapters.join(', ')}`);
  }
  if (!['easy', 'medium', 'hard'].includes(q.difficulty)) {
    errors.push(`Q${idx + 1}: Invalid difficulty "${q.difficulty}". Must be easy, medium, or hard`);
  }
  if (!Array.isArray(q.options) || q.options.length !== 4) {
    errors.push(`Q${idx + 1}: Options must be an array of exactly 4 items`);
  } else {
    const labels = q.options.map(o => o.label);
    if (JSON.stringify(labels) !== JSON.stringify(['A', 'B', 'C', 'D'])) {
      errors.push(`Q${idx + 1}: Option labels must be ['A', 'B', 'C', 'D']`);
    }
  }
  if (!['A', 'B', 'C', 'D'].includes(q.correct_option)) {
    errors.push(`Q${idx + 1}: Invalid correct_option "${q.correct_option}". Must be A, B, C, or D`);
  }
  if (!q.explanation || q.explanation.trim().length === 0) {
    errors.push(`Q${idx + 1}: Missing explanation`);
  }
  return errors;
}

function generateSscSql(year, questions, sourceDocUrl, answerKeyUrl) {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: SSC CGL ${year} TIER-1 OFFICIAL PYQ INGESTION
-- Generated: ${new Date().toISOString()}
-- Total Questions: ${questions.length}
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_quant UUID;
    v_subj_reasoning UUID;
    v_subj_english UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve SSC CGL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-cgl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CGL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CGL ${year} (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-cgl', ${year}, 'SSC-CGL-${year}', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official Tier 1 Final Answer Key ${year}', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CGL ${year} PYQs (Questions: ${questions.length})...';
`;

  questions.forEach((q, idx) => {
    const qNum = q.question_number || (idx + 1);
    let subjVar = 'v_subj_quant';
    if (q.subject === 'General Intelligence & Reasoning') subjVar = 'v_subj_reasoning';
    else if (q.subject === 'English Comprehension') subjVar = 'v_subj_english';
    else if (q.subject === 'General Awareness') subjVar = 'v_subj_ga';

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
        true, ${year}, 'SSC-CGL-${year}', ${qNum}, ${imgUrlLiteral},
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
    RAISE NOTICE 'SSC CGL ${year} successfully installed and published!';
END $$;
`;

  return sql;
}

module.exports = {
  SSC_SYLLABUS,
  validateQuestion,
  generateSscSql
};
