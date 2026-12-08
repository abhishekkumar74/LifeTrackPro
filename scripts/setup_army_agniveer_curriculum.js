// scripts/setup_army_agniveer_curriculum.js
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
    -- 1. Insert Army Agniveer Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'a9b81c2d-3e4f-5061-7283-94a5b6c7d8e9',
      'Army Agniveer (General Duty & Tradesman)',
      'army-agniveer',
      'student',
      'sarkari',
      960,
      'Indian Army Agniveer Common Entrance Examination (CEE) for General Duty, Tradesman, Clerk, and Technical cadres.',
      '#4D7C0F',
      'shield',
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
      v_subj_gk UUID;
      v_subj_sci UUID;
      v_subj_math UUID;
      v_subj_reas UUID;
      v_es_gk UUID;
      v_es_sci UUID;
      v_es_math UUID;
      v_es_reas UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'army-agniveer' LIMIT 1;
      SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
      SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'Logical Reasoning' LIMIT 1;

      IF v_subj_reas IS NULL THEN
        SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
      END IF;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_gk, 'General Knowledge', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_gk FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_gk LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_sci, 'General Science', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_sci FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_sci LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'Mathematics', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_reas, 'Logical Reasoning', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_reas FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_reas LIMIT 1;

      -- Insert Exam Chapters
      -- General Knowledge
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_gk, 'Indian History, Culture & Heritage', 1, 10),
      (v_es_gk, 'Indian Geography & National Parks', 2, 10),
      (v_es_gk, 'Indian Polity, Constitution & Armed Forces', 3, 10),
      (v_es_gk, 'Awards, Honors, Books & Authors', 4, 8),
      (v_es_gk, 'National Symbols, International Organizations & Static GK', 5, 8)
      ON CONFLICT DO NOTHING;

      -- General Science
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_sci, 'Physics: Units, Motion, Work, Power & Energy', 1, 10),
      (v_es_sci, 'Physics: Light, Electricity, Magnetism & Sound', 2, 10),
      (v_es_sci, 'Chemistry: Matter, Elements, Compounds & Chemical Reactions', 3, 10),
      (v_es_sci, 'Chemistry: Acids, Bases, Salts & Metals', 4, 10),
      (v_es_sci, 'Biology: Human Anatomy, Physiology & Diseases', 5, 10),
      (v_es_sci, 'Biology: Plant Life, Nutrition & Cell Biology', 6, 8)
      ON CONFLICT DO NOTHING;

      -- Mathematics
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Number Systems, HCF & LCM', 1, 10),
      (v_es_math, 'Percentages, Profit, Loss & Discount', 2, 10),
      (v_es_math, 'Simple & Compound Interest, Ratio & Proportion', 3, 10),
      (v_es_math, 'Time & Work, Pipes & Cisterns, Speed, Time & Distance', 4, 12),
      (v_es_math, 'Basic Algebra, Linear Equations & Polynomials', 5, 10),
      (v_es_math, 'Mensuration: 2D & 3D Figures, Area & Volume', 6, 12)
      ON CONFLICT DO NOTHING;

      -- Logical Reasoning
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_reas, 'Number & Alphabet Series, Analogy', 1, 8),
      (v_es_reas, 'Coding-Decoding & Odd One Out', 2, 8),
      (v_es_reas, 'Blood Relations & Direction Sense Test', 3, 8),
      (v_es_reas, 'Ranking, Ordering & Syllogism', 4, 8),
      (v_es_reas, 'Non-Verbal Reasoning & Figure Patterns', 5, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup Army Agniveer Exam, Subjects, and Chapters');
  console.log('Army Agniveer setup completed successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
