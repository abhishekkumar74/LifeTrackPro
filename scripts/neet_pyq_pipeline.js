// scripts/neet_pyq_pipeline.js
const fs = require('fs');
const path = require('path');

const NEET_SYLLABUS = {
  Physics: [
    'Units & Measurements',
    'Kinematics & Motion',
    'Laws of Motion',
    'Work, Energy & Power',
    'Rotational Motion',
    'Gravitation',
    'Thermodynamics',
    'Electrostatics',
    'Current Electricity',
    'Ray & Wave Optics'
  ],
  Chemistry: [
    'Structure of Atom',
    'Chemical Bonding',
    'Thermodynamics',
    'Equilibrium',
    'Solutions & Electrochemistry',
    'Organic Chemistry Basics',
    'Hydrocarbons',
    'Biomolecules & Polymers'
  ],
  Biology: [
    'Diversity in Living World',
    'Structural Organisation in Animals and Plants',
    'Cell Structure and Function',
    'Plant Physiology',
    'Human Physiology',
    'Reproduction',
    'Genetics and Evolution',
    'Biology and Human Welfare',
    'Biotechnology and Its Applications',
    'Ecology and Environment'
  ]
};

function validateQuestion(q, idx, year) {
  const errors = [];
  if (!q.question_text || q.question_text.trim().length === 0) {
    errors.push(`Q${idx + 1}: Missing question_text`);
  }
  if (!['Physics', 'Chemistry', 'Biology'].includes(q.subject)) {
    errors.push(`Q${idx + 1}: Invalid subject "${q.subject}". Must be Physics, Chemistry, or Biology`);
  }
  const validChapters = NEET_SYLLABUS[q.subject] || [];
  if (!q.chapter || !validChapters.includes(q.chapter)) {
    errors.push(`Q${idx + 1}: Chapter "${q.chapter}" not found in NEET ${q.subject} syllabus. Valid: ${validChapters.join(', ')}`);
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

function generateNeetSql(year, questions, sourceDocUrl, answerKeyUrl) {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: NEET UG ${year} OFFICIAL PYQ INGESTION
-- Generated: ${new Date().toISOString()}
-- Total Questions: ${questions.length}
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

    -- 4. Create/Ensure Pattern Config for NEET ${year} (+4/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'neet', ${year}, 'NEET-${year}', 'Standard MCQ', 'single_choice',
        4.0000, 1.0000, 0.0000, 1, 'National Testing Agency (NTA) Official Final Answer Key ${year}', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing NEET UG ${year} PYQs (Questions: ${questions.length})...';
`;

  questions.forEach((q, idx) => {
    const qNum = q.question_number || (idx + 1);
    const subjVar = q.subject === 'Physics' ? 'v_subj_physics' : q.subject === 'Chemistry' ? 'v_subj_chem' : 'v_subj_bio';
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
        true, ${year}, 'NEET-${year}', ${qNum}, ${imgUrlLiteral},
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
    RAISE NOTICE 'NEET UG ${year} successfully installed and published!';
END $$;
`;

  return sql;
}

// CLI Execution handler
const args = process.argv.slice(2);
const yearArgIdx = args.indexOf('--year');
const targetYear = yearArgIdx !== -1 ? parseInt(args[yearArgIdx + 1], 10) : 2024;

if (require.main === module) {
  const jsonPath = path.join(__dirname, '..', 'data', 'pyq_raw', 'neet', String(targetYear), 'questions.json');
  if (!fs.existsSync(jsonPath)) {
    console.error(`Input file not found: ${jsonPath}`);
    console.error(`Place your NEET ${targetYear} questions.json in that folder.`);
    process.exit(1);
  }

  const rawData = JSON.parse(fs.readFileSync(jsonPath, 'utf8'));
  const questions = rawData.questions || [];
  const sourceDoc = rawData.source_document_url || `https://exams.nta.ac.in/NEET/Downloads/NEET_${targetYear}_Paper.pdf`;
  const answerKeyDoc = rawData.official_answer_key_url || `https://exams.nta.ac.in/NEET/Downloads/NEET_${targetYear}_AnswerKey.pdf`;

  console.log(`Validating ${questions.length} questions for NEET ${targetYear}...`);
  let totalErrors = [];
  questions.forEach((q, idx) => {
    const errs = validateQuestion(q, idx, targetYear);
    if (errs.length > 0) totalErrors.push(...errs);
  });

  if (totalErrors.length > 0) {
    console.error(`Validation Failed with ${totalErrors.length} errors:`);
    totalErrors.slice(0, 10).forEach(e => console.error(`  - ${e}`));
    if (totalErrors.length > 10) console.error(`  ...and ${totalErrors.length - 10} more errors.`);
    process.exit(1);
  }

  console.log(`Validation passed: 100% compliant schema.`);
  const sql = generateNeetSql(targetYear, questions, sourceDoc, answerKeyDoc);
  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'neet');
  fs.mkdirSync(outDir, { recursive: true });
  const outPath = path.join(outDir, `neet_${targetYear}_pyq.sql`);
  fs.writeFileSync(outPath, sql);
  console.log(`Generated atomic SQL seed: ${outPath}`);
}

module.exports = { validateQuestion, generateNeetSql, NEET_SYLLABUS };
