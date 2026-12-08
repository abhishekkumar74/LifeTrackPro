// scripts/setup_delhi_police_curriculum.js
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
    -- 1. Insert Delhi Police Constable (Executive)
    INSERT INTO public.exams (
      id, name, slug, category, exam_type, popularity_score, description, color, icon_name, is_active
    ) VALUES (
      'e8a71b42-491b-4395-9271-8472f8a19001',
      'Delhi Police Constable (Executive)',
      'delhi-police-constable',
      'student',
      'sarkari',
      920,
      'Staff Selection Commission Delhi Police Constable (Executive) Male and Female Computer Based Examination',
      '#1E3A8A',
      'shield',
      true
    ) ON CONFLICT (slug) DO UPDATE SET 
      name = EXCLUDED.name, 
      description = EXCLUDED.description,
      is_active = true;

    -- 2. Link Exam Subjects
    DO $$
    DECLARE
      v_dp_id UUID;
      v_subj_reas UUID;
      v_subj_ga UUID;
      v_subj_quant UUID;
      v_subj_comp UUID;
      v_es_reas UUID;
      v_es_ga UUID;
      v_es_quant UUID;
      v_es_comp UUID;
    BEGIN
      SELECT id INTO v_dp_id FROM public.exams WHERE slug = 'delhi-police-constable' LIMIT 1;
      SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
      SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
      SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
      SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;

      -- Insert / Resolve exam_subjects
      -- 1. Reasoning
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_dp_id, v_subj_reas, 'Reasoning', 1)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_reas FROM public.exam_subjects WHERE exam_id = v_dp_id AND subject_id = v_subj_reas LIMIT 1;

      -- 2. General Knowledge & Current Affairs
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_dp_id, v_subj_ga, 'General Knowledge & Current Affairs', 2)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_ga FROM public.exam_subjects WHERE exam_id = v_dp_id AND subject_id = v_subj_ga LIMIT 1;

      -- 3. Numerical Ability
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_dp_id, v_subj_quant, 'Numerical Ability', 3)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_quant FROM public.exam_subjects WHERE exam_id = v_dp_id AND subject_id = v_subj_quant LIMIT 1;

      -- 4. Computer Fundamentals
      INSERT INTO public.exam_subjects (exam_id, subject_id, display_name, order_index)
      VALUES (v_dp_id, v_subj_comp, 'Computer Fundamentals', 4)
      ON CONFLICT DO NOTHING;
      SELECT id INTO v_es_comp FROM public.exam_subjects WHERE exam_id = v_dp_id AND subject_id = v_subj_comp LIMIT 1;

      -- Insert Exam Chapters
      -- 1. Reasoning Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_reas, 'Analogies, Similarities & Differences', 1, 8),
      (v_es_reas, 'Spatial Orientation & Visual Memory', 2, 8),
      (v_es_reas, 'Observation, Discrimination & Relationship Concepts', 3, 10),
      (v_es_reas, 'Arithmetical Reasoning & Number Series', 4, 10),
      (v_es_reas, 'Coding-Decoding & Non-Verbal Patterns', 5, 10)
      ON CONFLICT DO NOTHING;

      -- 2. General Knowledge & Current Affairs Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_ga, 'Indian History, Culture, Heritage & Freedom Movement', 1, 12),
      (v_es_ga, 'Geography, Physical Environment & Natural Resources', 2, 10),
      (v_es_ga, 'Indian Constitution, Polity & Governance', 3, 10),
      (v_es_ga, 'Indian Economy, Budget & Banking Awareness', 4, 8),
      (v_es_ga, 'General Science, Physics, Chemistry & Biology', 5, 12),
      (v_es_ga, 'Current Affairs, Awards, Books, Sports & Important Dates', 6, 12)
      ON CONFLICT DO NOTHING;

      -- 3. Numerical Ability Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_quant, 'Number Systems, Decimals & Fractions', 1, 8),
      (v_es_quant, 'Percentages, Ratio & Proportion', 2, 10),
      (v_es_quant, 'Averages, Simple & Compound Interest', 3, 10),
      (v_es_quant, 'Profit, Loss & Discount', 4, 10),
      (v_es_quant, 'Mensuration, Time & Distance, Time & Work', 5, 12)
      ON CONFLICT DO NOTHING;

      -- 4. Computer Fundamentals Chapters
      INSERT INTO public.exam_chapters (exam_subject_id, name, order_index, estimated_hours) VALUES
      (v_es_comp, 'Basics of Computer Systems & Operating Systems', 1, 6),
      (v_es_comp, 'MS Word, Text Editing & Formatting', 2, 6),
      (v_es_comp, 'MS Excel, Spreadsheets, Functions & Charts', 3, 8),
      (v_es_comp, 'Internet, WWW, Web Browsers & Search Engines', 4, 6),
      (v_es_comp, 'Communication, E-mail, Protocols & Cyber Awareness', 5, 6)
      ON CONFLICT DO NOTHING;

    END $$;
  `;

  await executeSql(setupSql, 'Setup Delhi Police Constable Exam, Subjects, and Chapters');
  console.log('Delhi Police Constable setup completed successfully!');
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
