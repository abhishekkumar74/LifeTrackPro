// scripts/setup_airforce_agniveer_vayu_curriculum.js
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
    -- 1. Insert Air Force Agniveer Vayu Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'b1c2d3e4-f5a6-7081-92a3-b4c5d6e7f8a9',
      'Air Force Agniveer Vayu',
      'airforce-agniveer-vayu',
      'student',
      'sarkari',
      955,
      'Indian Air Force (IAF) Agniveer Vayu Intake Examination for Science and Other than Science Subjects (Airmen).',
      '#0284C7',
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
      v_subj_eng UUID;
      v_subj_math UUID;
      v_subj_phy UUID;
      v_subj_raga UUID;
      v_es_eng UUID;
      v_es_math UUID;
      v_es_phy UUID;
      v_es_raga UUID;
    BEGIN
      SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'airforce-agniveer-vayu' LIMIT 1;
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
      IF v_subj_eng IS NULL THEN
        SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
      END IF;

      SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
      SELECT id INTO v_subj_phy FROM public.subjects WHERE name = 'Physics' LIMIT 1;
      SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
      IF v_subj_raga IS NULL THEN
        SELECT id INTO v_subj_raga FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
      END IF;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_eng, 'English Language', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_eng FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_eng LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_math, 'Mathematics', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_math FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_math LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_phy, 'Physics', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_phy FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_phy LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_exam_id, v_subj_raga, 'Reasoning & General Awareness (RAGA)', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_raga FROM public.exam_subjects WHERE exam_id = v_exam_id AND subject_id = v_subj_raga LIMIT 1;

      -- Insert Exam Chapters
      -- English Language
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_eng, 'Reading Comprehension & Passage Inference', 1, 8),
      (v_es_eng, 'Grammar: Parts of Speech, Tenses & Prepositions', 2, 10),
      (v_es_eng, 'Grammar: Voice (Active/Passive) & Direct/Indirect Narration', 3, 10),
      (v_es_eng, 'Vocabulary: Synonyms, Antonyms & One Word Substitution', 4, 10),
      (v_es_eng, 'Idioms, Phrases & Sentence Correction / Spotting Errors', 5, 8)
      ON CONFLICT DO NOTHING;

      -- Mathematics
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_math, 'Sets, Relations, Functions & Trigonometry', 1, 10),
      (v_es_math, 'Algebra: Complex Numbers, Quadratic Equations & Sequences', 2, 10),
      (v_es_math, 'Matrices, Determinants & Permutations-Combinations', 3, 10),
      (v_es_math, 'Coordinate Geometry: Straight Lines, Circles & Conics', 4, 10),
      (v_es_math, 'Differential & Integral Calculus, Limits & Continuity', 5, 12),
      (v_es_math, 'Probability, Statistics & Vector Algebra', 6, 10)
      ON CONFLICT DO NOTHING;

      -- Physics
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_phy, 'Physical World, Measurement, Kinematics & Laws of Motion', 1, 10),
      (v_es_phy, 'Work, Energy, Power & Motion of System of Particles', 2, 10),
      (v_es_phy, 'Properties of Bulk Matter, Thermodynamics & Kinetic Theory', 3, 10),
      (v_es_phy, 'Oscillations, Waves & Electrostatics', 4, 10),
      (v_es_phy, 'Current Electricity, Magnetic Effects of Current & Magnetism', 5, 12),
      (v_es_phy, 'Electromagnetic Induction, Alternating Currents, Optics & Modern Physics', 6, 12)
      ON CONFLICT DO NOTHING;

      -- Reasoning & General Awareness (RAGA)
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_raga, 'Verbal & Non-Verbal Reasoning, Analogies & Series', 1, 8),
      (v_es_raga, 'Coding-Decoding, Direction Sense & Blood Relations', 2, 8),
      (v_es_raga, 'Number Ranking, Time Sequence & Mathematical Operations', 3, 8),
      (v_es_raga, 'General Science & Everyday Applications', 4, 8),
      (v_es_raga, 'Indian Air Force, Defence Commands & National/International GK', 5, 10),
      (v_es_raga, 'Geography, Indian Constitution & Basic Economics', 6, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup Air Force Agniveer Vayu Exam, Subjects, and Chapters');
  console.log('Air Force Agniveer Vayu setup completed successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
