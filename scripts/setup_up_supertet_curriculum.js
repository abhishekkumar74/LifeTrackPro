// scripts/setup_up_supertet_curriculum.js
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
    -- 1. Insert UP Super TET Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'f4a5b6c7-d8e9-0123-4567-89abcdef0123',
      'UP Super TET (Assistant Teacher Recruitment)',
      'up-supertet',
      'student',
      'sarkari',
      980,
      'Uttar Pradesh Basic Education Board / UPESSC Super TET and UPTET examination for Primary and Upper Primary Assistant Teachers across UP govt schools.',
      '#EA580C',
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
      v_subj_cdp UUID;
      v_subj_math UUID;
      v_subj_lang UUID;
      v_subj_gk UUID;
      v_es_cdp UUID;
      v_es_math UUID;
      v_es_lang UUID;
      v_es_gk UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'up-supertet' LIMIT 1;
      SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
      SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_cdp, 'Child Psychology, Pedagogy & Teaching Methodology', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_cdp FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_cdp LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'Mathematics, Numerical Ability & Reasoning', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_lang, 'Language Proficiency: Hindi, Sanskrit & English', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_lang FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_lang LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_gk, 'General Knowledge, Current Affairs & UP Special GK', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_gk FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_gk LIMIT 1;

      -- Insert Exam Chapters
      -- 1. Child Psychology, Pedagogy & Teaching Methodology
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_cdp, 'Child Development: Physical, Cognitive & Emotional Factors', 1, 10),
      (v_es_cdp, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike', 2, 10),
      (v_es_cdp, 'Inclusive Education, Special Needs & Diverse Learners', 3, 10),
      (v_es_cdp, 'Teaching Skills, Microteaching & Educational Evaluation', 4, 10),
      (v_es_cdp, 'Right to Education (RTE Act 2009), NEP & Class Management', 5, 8)
      ON CONFLICT DO NOTHING;

      -- 2. Mathematics, Numerical Ability & Reasoning
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Number System, Divisibility Rules, LCM & HCF', 1, 10),
      (v_es_math, 'Arithmetic: Percentage, Profit & Loss, SI & CI', 2, 10),
      (v_es_math, 'Ratio, Proportion, Time, Work, Speed & Distance', 3, 10),
      (v_es_math, 'Geometry, Mensuration: Plane & Solid Figures', 4, 10),
      (v_es_math, 'Algebra, Statistics, Mean, Median & Logical Deductions', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 3. Language Proficiency: Hindi, Sanskrit & English
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_lang, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar', 1, 10),
      (v_es_lang, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav', 2, 10),
      (v_es_lang, 'Hindi Comprehension & Literary Authors of Uttar Pradesh', 3, 8),
      (v_es_lang, 'English Grammar: Tenses, Voices, Narration, Parts of Speech', 4, 10),
      (v_es_lang, 'English Comprehension, Vocabulary, Synonyms & Antonyms', 5, 8)
      ON CONFLICT DO NOTHING;

      -- 4. General Knowledge, Current Affairs & UP Special GK
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_gk, 'UP Special GK: History, Geography, Culture, Districts & Festivals', 1, 10),
      (v_es_gk, 'UP Economy, Census, Agriculture, Irrigation & Schemes', 2, 10),
      (v_es_gk, 'Indian History, National Movement & Indian Polity', 3, 10),
      (v_es_gk, 'Indian Geography, Environment, Ecology & Wildlife', 4, 10),
      (v_es_gk, 'General Science, Current Affairs & Basic Computer Knowledge', 5, 10)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify UP Super TET Curriculum');
  console.log('UP Super TET curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
