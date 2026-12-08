// scripts/setup_ssc_gd_curriculum.js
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
    -- 1. Insert SSC GD Constable
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'f8a64b53-8812-4cd2-a131-8460b2f1c002',
      'SSC GD Constable',
      'ssc-gd',
      'student',
      'sarkari',
      950,
      'Staff Selection Commission General Duty Constable in CAPFs, SSF, and Rifleman (GD) in Assam Rifles',
      '#059669',
      'shield',
      true
    ) ON CONFLICT (slug) DO UPDATE SET 
      name = EXCLUDED.name, 
      description = EXCLUDED.description,
      is_active = true;

    -- 2. Link Exam Subjects
    DO $$
    DECLARE
      v_gd_id UUID;
      v_subj_quant UUID;
      v_subj_reas UUID;
      v_subj_eng UUID;
      v_subj_ga UUID;
      v_es_quant UUID;
      v_es_reas UUID;
      v_es_eng UUID;
      v_es_ga UUID;
    BEGIN
      SELECT id INTO v_gd_id FROM public.exams WHERE slug = 'ssc-gd' LIMIT 1;
      SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
      SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
      SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

      -- Insert / Resolve exam_subjects
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_quant, 'Elementary Mathematics', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_quant FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_quant LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_reas, 'General Intelligence & Reasoning', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_reas FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_reas LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_ga, 'General Knowledge & General Awareness', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_ga FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_ga LIMIT 1;

      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_gd_id, v_subj_eng, 'English Comprehension', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_eng FROM public.exam_subjects WHERE exam_id = v_gd_id AND subject_id = v_subj_eng LIMIT 1;

      -- Insert Exam Chapters
      -- Quant / Elementary Mathematics
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_quant, 'Number Systems & Computation of Whole Numbers', 1, 8),
      (v_es_quant, 'Decimals, Fractions & Relationship Between Numbers', 2, 8),
      (v_es_quant, 'Percentages, Ratio & Proportion', 3, 10),
      (v_es_quant, 'Averages, Interest & Profit-Loss, Discount', 4, 12),
      (v_es_quant, 'Mensuration, Time & Distance, Ratio & Time, Time & Work', 5, 12)
      ON CONFLICT DO NOTHING;

      -- Reasoning
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_reas, 'Analogies & Similarities', 1, 8),
      (v_es_reas, 'Spatial Orientation & Spatial Visualization', 2, 8),
      (v_es_reas, 'Coding-Decoding & Series', 3, 10),
      (v_es_reas, 'Relationship Concepts & Non-Verbal Series', 4, 8)
      ON CONFLICT DO NOTHING;

      -- GA
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_ga, 'India & Its Neighboring Countries, History & Culture', 1, 10),
      (v_es_ga, 'Geography & Economic Scene', 2, 10),
      (v_es_ga, 'General Polity & Indian Constitution', 3, 10),
      (v_es_ga, 'Scientific Research & General Science', 4, 10)
      ON CONFLICT DO NOTHING;

      -- English
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_eng, 'Basic English Grammar & Sentence Completion', 1, 10),
      (v_es_eng, 'Vocabulary, Synonyms & Antonyms', 2, 10),
      (v_es_eng, 'Spotting Errors & Idioms', 3, 10),
      (v_es_eng, 'Reading Comprehension', 4, 8)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup SSC GD Constable Exam, Subjects, and Chapters');
  console.log('SSC GD setup completed successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
