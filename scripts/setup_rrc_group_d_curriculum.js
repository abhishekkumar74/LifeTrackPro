// scripts/setup_rrc_group_d_curriculum.js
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
    -- 0. Refine RRB NTPC name
    UPDATE public.exams 
    SET name = 'RRB NTPC (Non-Technical Popular Categories)'
    WHERE slug = 'rrb-ntpc';

    -- 1. Insert RRB Group D (RRC Level-1)
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'b6f5291a-7c38-4e89-9182-51a4387d8902',
      'RRB Group D (RRC Level-1)',
      'rrc-group-d',
      'student',
      'sarkari',
      948,
      'Railway Recruitment Cell (RRC) Group D Level-1 Track Maintainer, Pointsman, Assistant Workshop Posts Computer Based Test',
      '#D97706',
      'train',
      true
    ) ON CONFLICT (slug) DO UPDATE SET 
      name = EXCLUDED.name, 
      description = EXCLUDED.description,
      is_active = true;

    -- 2. Link Exam Subjects
    DO $$
    DECLARE
      v_gd_id UUID;
      v_subj_sci UUID;
      v_subj_math UUID;
      v_subj_reas UUID;
      v_subj_ga UUID;
      v_es_sci UUID;
      v_es_math UUID;
      v_es_reas UUID;
      v_es_ga UUID;
    BEGIN
      SELECT id INTO v_gd_id FROM public.exams WHERE slug = 'rrc-group-d' LIMIT 1;
      SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
      SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

      -- Insert / Resolve exam_subjects
      -- 1. General Science
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_sci, 'General Science', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_sci FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_sci LIMIT 1;

      -- 2. Mathematics
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_math, 'Mathematics', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_math LIMIT 1;

      -- 3. General Intelligence & Reasoning
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_reas, 'General Intelligence & Reasoning', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_reas FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_reas LIMIT 1;

      -- 4. General Awareness
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_ga, 'General Awareness & Current Affairs', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_ga FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_ga LIMIT 1;

      -- Insert Exam Chapters
      -- 1. General Science Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_sci, 'Physics: Motion, Force, Work, Energy & Power', 1, 10),
      (v_es_sci, 'Physics: Gravitation, Heat, Light, Electricity & Magnetism', 2, 12),
      (v_es_sci, 'Chemistry: Matter, Atoms, Molecules & Chemical Reactions', 3, 10),
      (v_es_sci, 'Chemistry: Periodic Table, Acids, Bases & Metals', 4, 10),
      (v_es_sci, 'Life Sciences: Cell Biology, Tissues & Organ Systems', 5, 12),
      (v_es_sci, 'Life Sciences: Genetics, Ecology & Diseases', 6, 10)
      ON CONFLICT DO NOTHING;

      -- 2. Mathematics Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Number System, BODMAS, Decimals & Fractions', 1, 8),
      (v_es_math, 'LCM, HCF, Ratio & Proportion', 2, 8),
      (v_es_math, 'Percentages, Profit & Loss, Discount', 3, 10),
      (v_es_math, 'Time & Work, Pipes & Cistern', 4, 10),
      (v_es_math, 'Time, Speed & Distance, Train Problems', 5, 10),
      (v_es_math, 'Simple & Compound Interest', 6, 8),
      (v_es_math, 'Mensuration (2D & 3D Area & Volume)', 7, 10),
      (v_es_math, 'Algebra, Elementary Statistics, Calendar & Clock', 8, 10)
      ON CONFLICT DO NOTHING;

      -- 3. General Intelligence & Reasoning Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_reas, 'Analogies, Similarities & Classification', 1, 8),
      (v_es_reas, 'Alphabetical & Number Series, Coding-Decoding', 2, 8),
      (v_es_reas, 'Mathematical Operations, Syllogism & Venn Diagrams', 3, 10),
      (v_es_reas, 'Blood Relations, Directions & Ordering', 4, 8),
      (v_es_reas, 'Data Interpretation, Arguments & Assumptions', 5, 8),
      (v_es_reas, 'Non-Verbal Series & Mirror Images', 6, 8)
      ON CONFLICT DO NOTHING;

      -- 4. General Awareness Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_ga, 'Science & Technology, Indian Space & Defense', 1, 8),
      (v_es_ga, 'Sports, Awards & Important Personalities', 2, 8),
      (v_es_ga, 'Indian History, National Movement & Culture', 3, 10),
      (v_es_ga, 'Indian Geography, Rivers & National Parks', 4, 10),
      (v_es_ga, 'Indian Polity, Constitution & Governance', 5, 8),
      (v_es_ga, 'Indian Economy, Railway Infrastructure & Schemes', 6, 10)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup RRB Group D Exam, Subjects, and Chapters');
  console.log('RRB Group D setup completed successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
