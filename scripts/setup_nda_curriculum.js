// scripts/setup_nda_curriculum.js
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
    -- 1. Refresh NDA & NA Exam details
    UPDATE public.exams SET
      name = 'UPSC NDA & NA',
      description = 'Union Public Service Commission (UPSC) National Defence Academy & Naval Academy Examination for Army, Navy, and Air Force Officer Cadets.',
      popularity_score = 970,
      color = '#7C3AED',
      icon_name = 'shield',
      is_active = true
    WHERE slug = 'nda';

    -- 2. Verify and ensure exam_subjects exist
    DO $$
    DECLARE
      v_exam_id UUID;
      v_subj_math UUID;
      v_subj_gat UUID;
      v_es_math UUID;
      v_es_gat UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'nda' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_gat FROM public.subjects WHERE name = 'General Ability Test (GAT)' LIMIT 1;

      -- Check or Insert exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'Mathematics', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_gat, 'General Ability Test (GAT)', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_gat FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_gat LIMIT 1;

      -- Ensure Exam Chapters
      -- Mathematics
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Algebra, Matrices & Determinants', 1, 14),
      (v_es_math, 'Trigonometry & Calculus', 2, 16),
      (v_es_math, 'Vector Algebra & Statistics', 3, 14)
      ON CONFLICT DO NOTHING;

      -- GAT
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_gat, 'English (Grammar & Comprehension)', 1, 12),
      (v_es_gat, 'General Science (Physics/Chem/Bio)', 2, 14),
      (v_es_gat, 'History, Freedom Movement & Geography', 3, 12),
      (v_es_gat, 'Current Events', 4, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify NDA Curriculum');
  console.log('UPSC NDA curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
