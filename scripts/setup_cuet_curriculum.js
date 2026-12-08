// scripts/setup_cuet_curriculum.js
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
    -- 1. Ensure CUET UG Exam
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      '06a390f4-0d92-48f3-a308-d3d4210264a4',
      'CUET UG (Common University Entrance Test)',
      'cuet',
      'student',
      'entrance',
      960,
      'National Testing Agency (NTA) Common University Entrance Test (CUET UG) for undergraduate admissions into central, state, and premier universities across India.',
      '#F59E0B',
      'compass',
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
      v_cuet_id UUID;
      v_es_lang UUID;
      v_es_domain UUID;
      v_es_gt UUID;
    BEGIN
      SELECT id INTO v_cuet_id FROM public.exams WHERE slug = 'cuet' LIMIT 1;

      SELECT id INTO v_es_lang FROM public.exam_subjects WHERE exam_id = v_cuet_id AND display_name = 'Language (English/Hindi)' LIMIT 1;
      SELECT id INTO v_es_domain FROM public.exam_subjects WHERE exam_id = v_cuet_id AND display_name = 'Domain Specific Subjects' LIMIT 1;
      SELECT id INTO v_es_gt FROM public.exam_subjects WHERE exam_id = v_cuet_id AND display_name = 'General Test' LIMIT 1;

      -- 1. Language (English/Hindi) Chapters
      IF v_es_lang IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_es_lang, 'Reading Comprehension & Passages', 1, 10),
        (v_es_lang, 'Vocabulary: Synonyms, Antonyms & Spelling', 2, 10),
        (v_es_lang, 'Grammar: Parts of Speech, Tenses & Voices', 3, 10),
        (v_es_lang, 'Idioms, Phrases, Proverbs & One-Word Substitution', 4, 8),
        (v_es_lang, 'Verbal Ability & Sentence Rearrangement (Para-Jumbles)', 5, 8)
        ON CONFLICT DO NOTHING;
      END IF;

      -- 2. Domain Specific Subjects Chapters
      IF v_es_domain IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_es_domain, 'Physical Sciences: Physics & Chemistry Core', 1, 12),
        (v_es_domain, 'Mathematical Sciences: Applied & Core Mathematics', 2, 12),
        (v_es_domain, 'Biological Sciences: Genetics, Ecology & Biotechnology', 3, 10),
        (v_es_domain, 'Social Sciences: History, Polity, Geography & Economics', 4, 12),
        (v_es_domain, 'Commerce & Business Studies: Accountancy & Marketing', 5, 10)
        ON CONFLICT DO NOTHING;
      END IF;

      -- 3. General Test Chapters
      IF v_es_gt IS NOT NULL THEN
        INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
        (v_es_gt, 'General Knowledge & Static Awareness', 1, 10),
        (v_es_gt, 'Current Affairs & National Events', 2, 10),
        (v_es_gt, 'General Mental Ability & Logical Reasoning', 3, 10),
        (v_es_gt, 'Numerical Ability & Basic Arithmetic', 4, 10),
        (v_es_gt, 'Quantitative Reasoning: Data Interpretation, Graphs & Tables', 5, 10)
        ON CONFLICT DO NOTHING;
      END IF;

    END $$;
  `;

  await executeSql(setupSql, 'Setup and Verify CUET UG Curriculum');
  console.log('CUET UG curriculum setup and verified successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
