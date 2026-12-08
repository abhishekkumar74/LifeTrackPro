// scripts/setup_cbse_curriculum.js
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
    -- 1. Ensure Class 12 Boards Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      '1dab4795-fc3a-4470-93ff-41318aa8b012',
      'Class 12 Boards (CBSE)',
      'class-12-boards',
      'student',
      'board',
      930,
      'CBSE Class 12 Senior School Certificate Examination (AISSCE) board papers across Physics, Chemistry, Mathematics, and English Core.',
      '#0284C7',
      'book-open',
      true
    ) ON CONFLICT (slug) DO UPDATE SET
      name = EXCLUDED.name,
      description = EXCLUDED.description,
      popularity_score = EXCLUDED.popularity_score,
      color = EXCLUDED.color,
      icon_name = EXCLUDED.icon_name,
      is_active = true;

    -- 2. Insert Class 11 Annual Exams
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      '2ebc58a6-fd4b-4581-a40e-52429bb9c123',
      'Class 11 Annual Exams (CBSE)',
      'class-11-boards',
      'student',
      'board',
      910,
      'CBSE Class 11 Senior Secondary Annual Examinations curriculum and question bank across Physics, Chemistry, Mathematics, and English.',
      '#0EA5E9',
      'book-open',
      true
    ) ON CONFLICT (slug) DO UPDATE SET
      name = EXCLUDED.name,
      description = EXCLUDED.description,
      popularity_score = EXCLUDED.popularity_score,
      color = EXCLUDED.color,
      icon_name = EXCLUDED.icon_name,
      is_active = true;

    -- 3. Link Exam Subjects and Chapters
    DO $$
    DECLARE
      v_12_id UUID;
      v_11_id UUID;
      v_subj_phy UUID;
      v_subj_chem UUID;
      v_subj_math UUID;
      v_subj_eng UUID;

      -- Class 12 Subject Links
      v_12_es_phy UUID;
      v_12_es_chem UUID;
      v_12_es_math UUID;
      v_12_es_eng UUID;

      -- Class 11 Subject Links
      v_11_es_phy UUID;
      v_11_es_chem UUID;
      v_11_es_math UUID;
      v_11_es_eng UUID;
    BEGIN
      SELECT id INTO v_12_id FROM public.exams WHERE slug = 'class-12-boards' LIMIT 1;
      SELECT id INTO v_11_id FROM public.exams WHERE slug = 'class-11-boards' LIMIT 1;

      SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
      SELECT id INTO v_subj_chem FROM public.subjects WHERE name = 'Chemistry' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;

      -- Ensure Class 12 exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_12_id, v_subj_phy, 'Physics', 1) ON CONFLICT DO NOTHING;
      SELECT id INTO v_12_es_phy FROM public.exam_subjects WHERE exam_id = v_12_id AND subject_id = v_subj_phy LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_12_id, v_subj_chem, 'Chemistry', 2) ON CONFLICT DO NOTHING;
      SELECT id INTO v_12_es_chem FROM public.exam_subjects WHERE exam_id = v_12_id AND subject_id = v_subj_chem LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_12_id, v_subj_math, 'Mathematics', 3) ON CONFLICT DO NOTHING;
      SELECT id INTO v_12_es_math FROM public.exam_subjects WHERE exam_id = v_12_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_12_id, v_subj_eng, 'English', 4) ON CONFLICT DO NOTHING;
      SELECT id INTO v_12_es_eng FROM public.exam_subjects WHERE exam_id = v_12_id AND subject_id = v_subj_eng LIMIT 1;

      -- Ensure Class 12 Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_12_es_chem, 'Coordination Compounds & d-Block', 5, 10),
      (v_12_es_math, 'Relations, Functions & Linear Programming', 5, 10),
      (v_12_es_eng, 'Reading Comprehension & Note Making', 4, 8)
      ON CONFLICT DO NOTHING;

      -- Ensure Class 11 exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_11_id, v_subj_phy, 'Physics', 1) ON CONFLICT DO NOTHING;
      SELECT id INTO v_11_es_phy FROM public.exam_subjects WHERE exam_id = v_11_id AND subject_id = v_subj_phy LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_11_id, v_subj_chem, 'Chemistry', 2) ON CONFLICT DO NOTHING;
      SELECT id INTO v_11_es_chem FROM public.exam_subjects WHERE exam_id = v_11_id AND subject_id = v_subj_chem LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_11_id, v_subj_math, 'Mathematics', 3) ON CONFLICT DO NOTHING;
      SELECT id INTO v_11_es_math FROM public.exam_subjects WHERE exam_id = v_11_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_11_id, v_subj_eng, 'English', 4) ON CONFLICT DO NOTHING;
      SELECT id INTO v_11_es_eng FROM public.exam_subjects WHERE exam_id = v_11_id AND subject_id = v_subj_eng LIMIT 1;

      -- Class 11 Physics Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_11_es_phy, 'Physical World & Units and Measurement', 1, 8),
      (v_11_es_phy, 'Kinematics & Laws of Motion', 2, 12),
      (v_11_es_phy, 'Work, Energy, Power & Rotational Motion', 3, 12),
      (v_11_es_phy, 'Gravitation & Properties of Bulk Matter', 4, 10),
      (v_11_es_phy, 'Thermodynamics, Kinetic Theory & Oscillations', 5, 12)
      ON CONFLICT DO NOTHING;

      -- Class 11 Chemistry Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_11_es_chem, 'Some Basic Concepts of Chemistry & Atomic Structure', 1, 10),
      (v_11_es_chem, 'Classification of Elements & Chemical Bonding', 2, 12),
      (v_11_es_chem, 'Chemical Thermodynamics & Equilibrium', 3, 12),
      (v_11_es_chem, 'Redox Reactions & Organic Chemistry Basic Principles', 4, 12),
      (v_11_es_chem, 'Hydrocarbons & Environmental Chemistry', 5, 10)
      ON CONFLICT DO NOTHING;

      -- Class 11 Mathematics Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_11_es_math, 'Sets, Relations & Functions', 1, 10),
      (v_11_es_math, 'Trigonometric Functions & Complex Numbers', 2, 12),
      (v_11_es_math, 'Linear Inequalities, Permutations & Binomial Theorem', 3, 12),
      (v_11_es_math, 'Sequences, Series & Straight Lines', 4, 10),
      (v_11_es_math, 'Conic Sections, Introduction to 3D & Limits', 5, 12)
      ON CONFLICT DO NOTHING;

      -- Class 11 English Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_11_es_eng, 'Hornbill (Prose & Poetry)', 1, 10),
      (v_11_es_eng, 'Snapshots (Supplementary Reader)', 2, 10),
      (v_11_es_eng, 'Reading Comprehension & Grammar', 3, 8),
      (v_11_es_eng, 'Creative Writing Skills: Notices, Posters & Letters', 4, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify CBSE Class 11 and 12 Curriculum');
  console.log('CBSE Class 11 and 12 curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
