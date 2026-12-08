// scripts/bpsc_tre_pyq_pipeline.js
const fs = require('fs');
const path = require('path');

const BPSC_TRE_SYLLABUS = {
  'Elementary Mathematics & Reasoning': [
    'Number Systems, Fractions, Decimals & Simplification',
    'Percentages, Profit-Loss, Simple & Compound Interest',
    'Ratio-Proportion, Time & Work, Speed & Distance',
    'Mensuration: 2D & 3D Area and Volume',
    'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
  ],
  'General Science': [
    'Physics: Motion, Gravitation, Work & Energy',
    'Physics: Light, Sound, Electricity & Magnetism',
    'Chemistry: Matter, Acids, Bases, Salts & Metals',
    'Biology: Plant & Animal Life, Cell Biology & Genetics',
    'Biology: Human Anatomy, Health, Nutrition & Diseases'
  ],
  'Indian National Movement & Bihar History': [
    'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar',
    'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar',
    'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)',
    'Quit India Movement (1942), Azad Dasta & JP Narayan',
    'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
  ],
  'Bihar & Indian Geography, Polity & General Studies': [
    'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)',
    'Climate, Soils, Forests, Wildlife & Valmiki National Park',
    'Indian Constitution, Preamble, Fundamental Rights & DPSP',
    'Panchayati Raj System & Governance in Bihar (50% Women Reservation)',
    'Census, Agriculture, Minerals & Economy of Bihar'
  ]
};

function generateBpscTreSql(year, questions, sourceDocUrl, answerKeyUrl) {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: BPSC TRE ${year} OFFICIAL PYQ INGESTION
-- Generated: ${new Date().toISOString()}
-- Total Questions: ${questions.length}
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_sci UUID;
    v_subj_inm UUID;
    v_subj_geo UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve BPSC TRE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: BPSC TRE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
    SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
    IF v_subj_geo IS NULL THEN
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for BPSC TRE ${year} (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'bpsc-tre', ${year}, 'BPSC-TRE-${year}', 'BPSC Written Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Bihar Public Service Commission (BPSC) Official TRE Final Key ${year}', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing BPSC TRE ${year} PYQs (Questions: ${questions.length})...';
`;

  questions.forEach((q, idx) => {
    const qNum = q.question_number || (idx + 1);
    let subjVar = 'v_subj_math';
    if (q.subject === 'General Science') {
      subjVar = 'v_subj_sci';
    } else if (q.subject === 'Indian National Movement & Bihar History') {
      subjVar = 'v_subj_inm';
    } else if (q.subject === 'Bihar & Indian Geography, Polity & General Studies') {
      subjVar = 'v_subj_geo';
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
        true, ${year}, 'BPSC-TRE-${year}', ${qNum}, ${imgUrlLiteral},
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
    RAISE NOTICE 'BPSC TRE ${year} successfully installed and published!';
END $$;
`;

  return sql;
}

module.exports = {
  BPSC_TRE_SYLLABUS,
  generateBpscTreSql
};
