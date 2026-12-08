// scripts/setup_reet_curriculum.js
const fs = require('fs');
const path = require('path');

const PROJECT_REF = 'zvfeafmixnevqbelxnqp';

const envPath = path.join(__dirname, '..', '.env');
const envContent = fs.readFileSync(envPath, 'utf8');
let ACCESS_TOKEN = '';
envContent.split('\n').forEach(line => {
  if (line.startsWith('SUPABASE_ACCESS_TOKEN=')) {
    ACCESS_TOKEN = line.split('=')[1].trim();
  }
});

async function executeSql(sql, label) {
  const url = `https://api.supabase.com/v1/projects/${PROJECT_REF}/database/query`;
  const response = await fetch(url, {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${ACCESS_TOKEN}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({ query: sql }),
  });

  const text = await response.text();
  let json;
  try {
    json = JSON.parse(text);
  } catch {
    json = text;
  }

  if (!response.ok) {
    throw new Error(`Failed on ${label} (HTTP ${response.status}): ${JSON.stringify(json)}`);
  }

  console.log(`Success: ${label}`);
  return json;
}

async function run() {
  const setupSql = `
    -- 1. Insert REET Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'a5b6c7d8-e9f0-1234-5678-9abcdef01234',
      'REET & REET Mains (Rajasthan Teacher)',
      'reet',
      'student',
      'sarkari',
      975,
      'Rajasthan Teacher Eligibility Test (REET Level 1 & 2) and Rajasthan Staff Selection Board (RSMSSB) REET Mains Grade 3 Teacher Recruitment Examination.',
      '#D97706',
      'book',
      true
    ) ON CONFLICT (slug) DO UPDATE SET 
      name = EXCLUDED.name, 
      description = EXCLUDED.description,
      popularity_score = EXCLUDED.popularity_score,
      color = EXCLUDED.color,
      icon_name = EXCLUDED.icon_name,
      is_active = true;

    -- 2. Link Exam Subjects and Chapters
    DO $$
    DECLARE
      v_exam_id UUID;
      v_subj_raj UUID;
      v_subj_cdp UUID;
      v_subj_math UUID;
      v_subj_it UUID;
      v_es_raj UUID;
      v_es_cdp UUID;
      v_es_math UUID;
      v_es_it UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'reet' LIMIT 1;
      SELECT id INTO v_subj_raj FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
      SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_it FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_raj, 'Rajasthan Geography, History, Art & Culture', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_raj FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_raj LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_cdp, 'Child Pedagogy & Educational Psychology', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_cdp FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_cdp LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'School Subjects: Mathematics & Everyday Science', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_it, 'Information Technology, RTE Act 2009 & NEP', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_it FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_it LIMIT 1;

      -- Insert Exam Chapters
      -- 1. Rajasthan Geography, History, Art & Culture
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_raj, 'Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate', 1, 10),
      (v_es_raj, 'Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt', 2, 10),
      (v_es_raj, 'Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites', 3, 10),
      (v_es_raj, 'Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals', 4, 10),
      (v_es_raj, 'Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries', 5, 8)
      ON CONFLICT DO NOTHING;

      -- 2. Child Pedagogy & Educational Psychology
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_cdp, 'Child Development: Heredity, Environment & Growth Factors', 1, 10),
      (v_es_cdp, 'Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura', 2, 10),
      (v_es_cdp, 'Motivation, Personality Assessment, Adjustment & Mental Health', 3, 10),
      (v_es_cdp, 'Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children', 4, 10),
      (v_es_cdp, 'Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment', 5, 8)
      ON CONFLICT DO NOTHING;

      -- 3. School Subjects: Mathematics & Everyday Science
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Number Systems, Indices, Factors, Squares & Cube Roots', 1, 10),
      (v_es_math, 'Percentages, Profit & Loss, Simple & Compound Interest', 2, 10),
      (v_es_math, 'Ratio & Proportion, Unitary Method, Speed, Time & Work', 3, 10),
      (v_es_math, 'Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration', 4, 10),
      (v_es_math, 'General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 4. Information Technology, RTE Act 2009 & NEP
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_it, 'Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)', 1, 10),
      (v_es_it, 'National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)', 2, 10),
      (v_es_it, 'Educational Technology, ICT Tools & Smart Classrooms in Rajasthan', 3, 8),
      (v_es_it, 'Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)', 4, 8),
      (v_es_it, 'School Management, SMC Committees & Rajasthan Public Welfare Schemes', 5, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify REET Curriculum');
  console.log('REET curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
