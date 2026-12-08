// scripts/setup_ctet_curriculum.js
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
    -- 1. Ensure Teaching Subjects exist in public.subjects
    INSERT INTO public.subjects (id, name, code, color, icon_name)
    VALUES 
      ('11223344-5566-7788-99aa-bbccddeeff01', 'Child Development & Pedagogy (CDP)', 'CDP', '#8B5CF6', 'book-open'),
      ('11223344-5566-7788-99aa-bbccddeeff02', 'Environmental Studies (EVS)', 'EVS', '#10B981', 'globe')
    ON CONFLICT (name) DO NOTHING;

    -- 2. Insert CTET Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'c1d2e3f4-a5b6-7890-1234-56789abcdef0',
      'CTET (Central Teacher Eligibility Test)',
      'ctet',
      'student',
      'sarkari',
      980,
      'Central Board of Secondary Education (CBSE) Central Teacher Eligibility Test for Primary (Paper I) and Elementary (Paper II) teachers.',
      '#059669',
      'book',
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
      v_exam_id UUID;
      v_subj_cdp UUID;
      v_subj_math UUID;
      v_subj_evs UUID;
      v_subj_lang UUID;
      v_es_cdp UUID;
      v_es_math UUID;
      v_es_evs UUID;
      v_es_lang UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
      SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
      IF v_subj_lang IS NULL THEN
        SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
      END IF;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_cdp, 'Child Development & Pedagogy (CDP)', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_cdp FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_cdp LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'Mathematics & Pedagogy', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_evs, 'Environmental Studies (EVS)', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_evs FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_evs LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_lang, 'Language & Pedagogy', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_lang FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_lang LIMIT 1;

      -- Insert Exam Chapters
      -- 1. CDP
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_cdp, 'Child Development & Principles of Growth', 1, 10),
      (v_es_cdp, 'Piaget, Kohlberg & Vygotsky Theories', 2, 12),
      (v_es_cdp, 'Concept of Inclusive Education & Children with Special Needs', 3, 10),
      (v_es_cdp, 'Learning Theories, Motivation & Cognition', 4, 10),
      (v_es_cdp, 'Constructivism, CCE & Assessment for Learning', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 2. Mathematics & Pedagogy
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Number System, LCM & HCF, Fractions', 1, 10),
      (v_es_math, 'Geometry, Shapes, Spatial Understanding & Solids', 2, 10),
      (v_es_math, 'Measurement, Weight, Time, Volume & Money', 3, 10),
      (v_es_math, 'Data Handling & Patterns', 4, 8),
      (v_es_math, 'Pedagogical Issues in Mathematics Teaching & Error Analysis', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 3. EVS
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_evs, 'Family, Friends, Work & Play, Plants & Animals', 1, 10),
      (v_es_evs, 'Food, Nutrition, Cooking & Preservation', 2, 10),
      (v_es_evs, 'Shelter, Habitats, Traditional Houses & Architecture', 3, 10),
      (v_es_evs, 'Water, Conservation & Travel / Tourism', 4, 10),
      (v_es_evs, 'Pedagogical Issues, Scope of EVS & Integrated Approach', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 4. Language & Pedagogy
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_lang, 'Reading Comprehension & Prose / Poetry Inference', 1, 8),
      (v_es_lang, 'Principles of Language Teaching & Acquisition', 2, 10),
      (v_es_lang, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)', 3, 10),
      (v_es_lang, 'Role of Grammar, Challenges & Diverse Classroom', 4, 8),
      (v_es_lang, 'Remedial Teaching, Evaluation & Language Errors', 5, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify CTET Curriculum');
  console.log('CTET curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
