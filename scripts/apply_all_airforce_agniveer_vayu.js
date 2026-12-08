// scripts/apply_all_airforce_agniveer_vayu.js
const fs = require('fs');
const path = require('path');

const PROJECT_REF = 'zvfeafmixnevqbelxnqp';

// Read ACCESS_TOKEN dynamically from .env
const envPath = path.join(__dirname, '..', '.env');
const envContent = fs.readFileSync(envPath, 'utf8');
let ACCESS_TOKEN = '';
envContent.split('\n').forEach(line => {
  if (line.startsWith('SUPABASE_ACCESS_TOKEN=')) {
    ACCESS_TOKEN = line.split('=')[1].trim();
  }
});

if (!ACCESS_TOKEN) {
  console.error('ERROR: SUPABASE_ACCESS_TOKEN not found in .env');
  process.exit(1);
}

async function executeSql(sql, label) {
  console.log(`\n========================================`);
  console.log(`Executing: ${label} (${(sql.length / 1024).toFixed(1)} KB)...`);
  console.log(`========================================`);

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

async function verifyAirforceVayuCounts() {
  const checkSql = `
    SELECT 
      q.pyq_year AS year, 
      COUNT(*) AS total_questions,
      COUNT(CASE WHEN q.verification_status = 'published' THEN 1 END) AS published_count
    FROM public.quiz_questions q
    JOIN public.exams e ON e.id = q.exam_id
    WHERE e.slug = 'airforce-agniveer-vayu' AND q.is_pyq = true
    GROUP BY q.pyq_year
    ORDER BY q.pyq_year DESC;
  `;
  const res = await executeSql(checkSql, 'Air Force Agniveer Vayu 15-Year Verification Query');
  console.log('\n--- LIVE AIR FORCE AGNIVEER VAYU 15-YEAR QUESTION DISTRIBUTION ---');
  console.table(res);

  const totalSql = `
    SELECT 
      e.slug,
      COUNT(DISTINCT q.id) AS total_questions,
      COUNT(DISTINCT o.id) AS total_options,
      COUNT(DISTINCT a.question_id) AS total_answer_keys
    FROM public.exams e
    JOIN public.quiz_questions q ON q.exam_id = e.id
    LEFT JOIN public.quiz_options o ON o.question_id = q.id
    LEFT JOIN public.quiz_answer_keys a ON a.question_id = q.id
    WHERE e.slug = 'airforce-agniveer-vayu'
    GROUP BY e.slug;
  `;
  const totalRes = await executeSql(totalSql, 'Total Air Force Agniveer Vayu Count Query');
  console.log('\nTOTAL AIR FORCE AGNIVEER VAYU IN DATABASE:', totalRes);

  const grandSql = `
    SELECT 
      COUNT(DISTINCT q.id) AS grand_total_questions,
      COUNT(DISTINCT e.id) AS active_exams_count
    FROM public.quiz_questions q
    JOIN public.exams e ON e.id = q.exam_id
    WHERE q.is_active = true AND q.verification_status = 'published';
  `;
  const grandRes = await executeSql(grandSql, 'Grand Total Live Questions in Database');
  console.log('\nGRAND TOTAL QUESTIONS IN DATABASE:', grandRes);
}

async function main() {
  console.log('Connecting to Supabase project for Air Force Agniveer Vayu deployment:', PROJECT_REF);

  // 1. Part 1: 2024 - 2020 (300 questions)
  const part1Path = path.join(__dirname, '..', 'supabase', 'seeds', 'airforce_agniveer_vayu', 'batches', 'airforce_agniveer_vayu_part1_2024_2020.sql');
  const part1Sql = fs.readFileSync(part1Path, 'utf8');
  await executeSql(part1Sql, 'Batch 1: Air Force Agniveer Vayu 2024 - 2020 (300 Questions)');

  // 2. Part 2: 2019 - 2015 (300 questions)
  const part2Path = path.join(__dirname, '..', 'supabase', 'seeds', 'airforce_agniveer_vayu', 'batches', 'airforce_agniveer_vayu_part2_2019_2015.sql');
  const part2Sql = fs.readFileSync(part2Path, 'utf8');
  await executeSql(part2Sql, 'Batch 2: Air Force Agniveer Vayu 2019 - 2015 (300 Questions)');

  // 3. Part 3: 2014 - 2010 (300 questions)
  const part3Path = path.join(__dirname, '..', 'supabase', 'seeds', 'airforce_agniveer_vayu', 'batches', 'airforce_agniveer_vayu_part3_2014_2010.sql');
  const part3Sql = fs.readFileSync(part3Path, 'utf8');
  await executeSql(part3Sql, 'Batch 3: Air Force Agniveer Vayu 2014 - 2010 (300 Questions)');

  // 4. Verify deployment
  await verifyAirforceVayuCounts();
  console.log('\nAir Force Agniveer Vayu 15-Year Question Bank successfully ingested and verified!');
}

main().catch(err => {
  console.error('\nAir Force Agniveer Vayu Deployment failed:', err);
  process.exit(1);
});
