// scripts/reet_pyq_pipeline.js
const fs = require('fs');
const path = require('path');

const REET_SYLLABUS = {
  'Rajasthan Geography, History, Art & Culture': [
    'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate',
    'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt',
    'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites',
    'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals',
    'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries'
  ],
  'Child Pedagogy & Educational Psychology': [
    'Child Development: Heredity, Environment & Growth Factors',
    'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura',
    'Motivation, Personality Assessment, Adjustment & Mental Health',
    'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children',
    'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment'
  ],
  'School Subjects: Mathematics & Everyday Science': [
    'Number Systems, Indices, Factors, Squares & Cube Roots',
    'Percentages, Profit & Loss, Simple & Compound Interest',
    'Ratio & Proportion, Unitary Method, Speed, Time & Work',
    'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration',
    'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions'
  ],
  'Information Technology, RTE Act 2009 & NEP': [
    'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)',
    'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)',
    'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan',
    'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)',
    'School Management, SMC Committees & Rajasthan Public Welfare Schemes'
  ]
};

function generateReetSql(year, questions, sourceDocUrl, answerKeyUrl) {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: REET & REET MAINS ${year} OFFICIAL PYQ INGESTION
-- Generated: ${new Date().toISOString()}
-- Total Questions: ${questions.length}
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

    -- 4. Create/Ensure Pattern Config for REET Mains ${year} (+2.0000 / -0.6667)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'reet', ${year}, 'REET-MAINS-${year}', 'Rajasthan 3rd Grade Selection Test', 'single_choice',
        2.0000, 0.6667, 0.0000, 1, 'RSMSSB / RBSE Official REET Final Answer Key ${year}', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing REET ${year} PYQs (Questions: ${questions.length})...';
`;

  questions.forEach((q, idx) => {
    const qNum = q.question_number || (idx + 1);
    let subjVar = 'v_subj_raj';
    if (q.subject === 'Child Pedagogy & Educational Psychology') {
      subjVar = 'v_subj_cdp';
    } else if (q.subject === 'School Subjects: Mathematics & Everyday Science') {
      subjVar = 'v_subj_math';
    } else if (q.subject === 'Information Technology, RTE Act 2009 & NEP') {
      subjVar = 'v_subj_it';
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
        true, ${year}, 'REET-MAINS-${year}', ${qNum}, ${imgUrlLiteral},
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
    RAISE NOTICE 'REET ${year} successfully installed and published!';
END $$;
`;

  return sql;
}

module.exports = {
  REET_SYLLABUS,
  generateReetSql
};
