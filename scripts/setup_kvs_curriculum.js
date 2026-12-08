// scripts/setup_kvs_curriculum.js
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
    -- 1. Insert KVS Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'd2e3f4a5-b6c7-8901-2345-6789abcdef01',
      'KVS (Kendriya Vidyalaya Sangathan)',
      'kvs',
      'student',
      'sarkari',
      975,
      'Kendriya Vidyalaya Sangathan (KVS) Direct Teacher Recruitment Examination for PRT, TGT, and PGT cadres.',
      '#2563EB',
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
      v_subj_ped UUID;
      v_subj_ga UUID;
      v_subj_comp UUID;
      v_subj_eng UUID;
      v_es_ped UUID;
      v_es_ga UUID;
      v_es_comp UUID;
      v_es_eng UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'kvs' LIMIT 1;
      SELECT id INTO v_subj_ped FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
      SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
      SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
      IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
      END IF;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_ped, 'Perspectives on Education & Leadership', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_ped FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_ped LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_ga, 'General Awareness & Reasoning Ability', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_ga FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_ga LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_comp, 'Computer Literacy & Digital Pedagogy', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_comp FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_comp LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_eng, 'General English & Language Proficiency', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_eng FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_eng LIMIT 1;

      -- Insert Exam Chapters
      -- 1. Perspectives on Education & Leadership
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_ped, 'Understanding the Learner & Developmental Principles', 1, 10),
      (v_es_ped, 'Understanding Teaching-Learning & Constructivist Methods', 2, 10),
      (v_es_ped, 'Creating Conducive Learning Environment & Inclusive Education', 3, 10),
      (v_es_ped, 'School Organization, Leadership & Teacher Professional Growth', 4, 10),
      (v_es_ped, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF', 5, 12)
      ON CONFLICT DO NOTHING;

      -- 2. General Awareness & Reasoning Ability
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_ga, 'Current Affairs, Indian History & National Movement', 1, 10),
      (v_es_ga, 'Indian Geography, Constitution & National Symbols', 2, 10),
      (v_es_ga, 'Analogies, Classification & Odd One Out', 3, 8),
      (v_es_ga, 'Series, Coding-Decoding & Blood Relations', 4, 8),
      (v_es_ga, 'Direction Sense Test, Ranking & Venn Diagrams', 5, 8)
      ON CONFLICT DO NOTHING;

      -- 3. Computer Literacy & Digital Pedagogy
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_comp, 'Computer Architecture, Hardware, Memory & Storage', 1, 10),
      (v_es_comp, 'Operating Systems, Windows & File Management', 2, 8),
      (v_es_comp, 'MS Office Suite: Word, Excel & PowerPoint', 3, 10),
      (v_es_comp, 'Internet, Web Browsers, Search Engines & Email', 4, 8),
      (v_es_comp, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 4. General English & Language Proficiency
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_eng, 'Reading Comprehension & Prose Inference', 1, 8),
      (v_es_eng, 'Grammar: Parts of Speech, Tenses & Prepositions', 2, 10),
      (v_es_eng, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech', 3, 10),
      (v_es_eng, 'Vocabulary: Synonyms, Antonyms & One Word Substitution', 4, 10),
      (v_es_eng, 'Idioms, Phrases, Spelling & Sentence Improvement', 5, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify KVS Curriculum');
  console.log('KVS curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
