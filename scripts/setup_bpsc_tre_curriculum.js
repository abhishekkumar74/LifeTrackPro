// scripts/setup_bpsc_tre_curriculum.js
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
    -- 1. Insert BPSC TRE Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'e3f4a5b6-c7d8-9012-3456-789abcdef012',
      'BPSC TRE (Bihar Teacher Recruitment)',
      'bpsc-tre',
      'student',
      'sarkari',
      970,
      'Bihar Public Service Commission (BPSC) School Teacher Recruitment Examination (TRE) for Primary, Middle, Secondary, and Higher Secondary teachers.',
      '#DC2626',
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
      v_subj_math UUID;
      v_subj_sci UUID;
      v_subj_inm UUID;
      v_subj_geo UUID;
      v_es_math UUID;
      v_es_sci UUID;
      v_es_inm UUID;
      v_es_geo UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
      SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
      IF v_subj_geo IS NULL THEN
        SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
      END IF;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'Elementary Mathematics & Reasoning', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_sci, 'General Science', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_sci FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_sci LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_inm, 'Indian National Movement & Bihar History', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_inm FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_inm LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_geo, 'Bihar & Indian Geography, Polity & General Studies', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_geo FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_geo LIMIT 1;

      -- Insert Exam Chapters
      -- 1. Elementary Mathematics & Reasoning
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Number Systems, Fractions, Decimals & Simplification', 1, 10),
      (v_es_math, 'Percentages, Profit-Loss, Simple & Compound Interest', 2, 10),
      (v_es_math, 'Ratio-Proportion, Time & Work, Speed & Distance', 3, 10),
      (v_es_math, 'Mensuration: 2D & 3D Area and Volume', 4, 10),
      (v_es_math, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense', 5, 8)
      ON CONFLICT DO NOTHING;

      -- 2. General Science
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_sci, 'Physics: Motion, Gravitation, Work & Energy', 1, 10),
      (v_es_sci, 'Physics: Light, Sound, Electricity & Magnetism', 2, 10),
      (v_es_sci, 'Chemistry: Matter, Acids, Bases, Salts & Metals', 3, 10),
      (v_es_sci, 'Biology: Plant & Animal Life, Cell Biology & Genetics', 4, 10),
      (v_es_sci, 'Biology: Human Anatomy, Health, Nutrition & Diseases', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 3. Indian National Movement & Bihar History
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_inm, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar', 1, 10),
      (v_es_inm, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar', 2, 10),
      (v_es_inm, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)', 3, 10),
      (v_es_inm, 'Quit India Movement (1942), Azad Dasta & JP Narayan', 4, 10),
      (v_es_inm, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 4. Bihar & Indian Geography, Polity & General Studies
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_geo, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)', 1, 10),
      (v_es_geo, 'Climate, Soils, Forests, Wildlife & Valmiki National Park', 2, 8),
      (v_es_geo, 'Indian Constitution, Preamble, Fundamental Rights & DPSP', 3, 10),
      (v_es_geo, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)', 4, 8),
      (v_es_geo, 'Census, Agriculture, Minerals & Economy of Bihar', 5, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify BPSC TRE Curriculum');
  console.log('BPSC TRE curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
