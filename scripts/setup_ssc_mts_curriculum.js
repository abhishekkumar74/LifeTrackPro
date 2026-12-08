// scripts/setup_ssc_mts_curriculum.js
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
    -- 1. Rename SSC CHSL cleanly
    UPDATE public.exams 
    SET name = 'SSC CHSL (10+2)'
    WHERE slug = 'ssc-chsl';

    -- 2. Insert SSC MTS & Havaldar
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'e7f53a42-9901-4bc1-9e20-7359a1e0b001',
      'SSC MTS & Havaldar',
      'ssc-mts',
      'student',
      'sarkari',
      930,
      'Staff Selection Commission Multi-Tasking (Non-Technical) Staff and Havaldar Examination',
      '#059669',
      'shield',
      true
    ) ON CONFLICT (slug) DO UPDATE SET 
      name = EXCLUDED.name, 
      description = EXCLUDED.description,
      is_active = true;

    -- 3. Link Exam Subjects
    DO $$
    DECLARE
      v_mts_id UUID;
      v_subj_quant UUID;
      v_subj_reas UUID;
      v_subj_eng UUID;
      v_subj_ga UUID;
      v_es_quant UUID;
      v_es_reas UUID;
      v_es_eng UUID;
      v_es_ga UUID;
    BEGIN
      SELECT id INTO v_mts_id FROM public.exams WHERE slug = 'ssc-mts' LIMIT 1;
      SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
      SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
      SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_mts_id, v_subj_quant, 'Numerical and Mathematical Ability', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_quant FROM public.exam_subjects WHERE exam_id = v_mts_id AND subject_id = v_subj_quant LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_mts_id, v_subj_reas, 'Reasoning Ability and Problem Solving', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_reas FROM public.exam_subjects WHERE exam_id = v_mts_id AND subject_id = v_subj_reas LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_mts_id, v_subj_ga, 'General Awareness', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_ga FROM public.exam_subjects WHERE exam_id = v_mts_id AND subject_id = v_subj_ga LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_mts_id, v_subj_eng, 'English Language and Comprehension', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_eng FROM public.exam_subjects WHERE exam_id = v_mts_id AND subject_id = v_subj_eng LIMIT 1;

      -- Insert Exam Chapters
      -- Quant / Numerical Ability
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_quant, 'Integers, Whole Numbers & LCM-HCF', 1, 8),
      (v_es_quant, 'Decimals, Fractions & Percentages', 2, 10),
      (v_es_quant, 'Ratio, Proportion & Work-Time', 3, 12),
      (v_es_quant, 'Average, Simple Interest & Profit-Loss', 4, 12),
      (v_es_quant, 'Basic Mensuration & Geometry', 5, 10)
      ON CONFLICT DO NOTHING;

      -- Reasoning
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_reas, 'Alphanumeric Series & Coding-Decoding', 1, 8),
      (v_es_reas, 'Analogies & Directions', 2, 8),
      (v_es_reas, 'Similarity and Differences', 3, 10),
      (v_es_reas, 'Non-Verbal Reasoning & Diagrams', 4, 8)
      ON CONFLICT DO NOTHING;

      -- English
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_eng, 'Basic English Grammar & Vocabulary', 1, 10),
      (v_es_eng, 'Sentence Structure & Error Detection', 2, 10),
      (v_es_eng, 'Synonyms, Antonyms & Spelling', 3, 12),
      (v_es_eng, 'Comprehension Passage', 4, 8)
      ON CONFLICT DO NOTHING;

      -- GA
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_ga, 'Indian History, Art & Culture', 1, 12),
      (v_es_ga, 'Geography & Natural Environment', 2, 10),
      (v_es_ga, 'Indian Polity & Constitution', 3, 10),
      (v_es_ga, 'General Science & Daily Current GK', 4, 12)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup SSC MTS Exam, Subjects, and Chapters');
  console.log('SSC MTS setup completed successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
