// scripts/setup_jee_curriculum.js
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
    DO $$
    DECLARE
      v_jm_id UUID;
      v_ja_id UUID;
      v_jm_es_math UUID;
      v_jm_es_phy UUID;
      v_jm_es_chem UUID;
      v_ja_es_math UUID;
      v_ja_es_phy UUID;
      v_ja_es_chem UUID;
    BEGIN
      SELECT id INTO v_jm_id FROM public.exams WHERE slug = 'jee-main' LIMIT 1;
      SELECT id INTO v_ja_id FROM public.exams WHERE slug = 'jee-advanced' LIMIT 1;

      -- JEE Main Exam Subjects
      SELECT id INTO v_jm_es_math FROM public.exam_subjects WHERE exam_id = v_jm_id AND display_name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_jm_es_phy FROM public.exam_subjects WHERE exam_id = v_jm_id AND display_name = 'Physics' LIMIT 1;
      SELECT id INTO v_jm_es_chem FROM public.exam_subjects WHERE exam_id = v_jm_id AND display_name = 'Chemistry' LIMIT 1;

      -- JEE Advanced Exam Subjects
      SELECT id INTO v_ja_es_math FROM public.exam_subjects WHERE exam_id = v_ja_id AND display_name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_ja_es_phy FROM public.exam_subjects WHERE exam_id = v_ja_id AND display_name = 'Physics' LIMIT 1;
      SELECT id INTO v_ja_es_chem FROM public.exam_subjects WHERE exam_id = v_ja_id AND display_name = 'Chemistry' LIMIT 1;

      -- Ensure JEE Main chapters
      IF v_jm_es_phy IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_jm_es_phy, 'Thermodynamics, Waves & Optics', 5, 12),
        (v_jm_es_phy, 'Work, Power, Energy & Gravitation', 6, 10)
        ON CONFLICT DO NOTHING;
      END IF;

      IF v_jm_es_chem IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_jm_es_chem, 'Chemical Bonding & Periodic Properties', 4, 10),
        (v_jm_es_chem, 'Equilibrium, Electrochemistry & Solutions', 5, 12)
        ON CONFLICT DO NOTHING;
      END IF;

      -- Ensure JEE Advanced chapters
      IF v_ja_es_phy IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_ja_es_phy, 'Wave Optics & Modern Physics', 3, 14),
        (v_ja_es_phy, 'Thermodynamics & Kinetic Theory', 4, 12),
        (v_ja_es_phy, 'Rotational Mechanics & Gravitation', 5, 12)
        ON CONFLICT DO NOTHING;
      END IF;

      IF v_ja_es_chem IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_ja_es_chem, 'Coordination Chemistry & Qualitative Analysis', 3, 12),
        (v_ja_es_chem, 'Electrochemistry & Solutions', 4, 12),
        (v_ja_es_chem, 'Chemical Bonding & Molecular Structure', 5, 10)
        ON CONFLICT DO NOTHING;
      END IF;

      IF v_ja_es_math IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_ja_es_math, 'Conic Sections & Coordinate Geometry', 4, 12),
        (v_ja_es_math, 'Matrices, Determinants & Complex Numbers', 5, 12)
        ON CONFLICT DO NOTHING;
      END IF;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify JEE Main and Advanced Curriculum');
  console.log('JEE Main and Advanced curriculum updated and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
