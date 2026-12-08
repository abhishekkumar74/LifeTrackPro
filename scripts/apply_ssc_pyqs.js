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

async function verifySscCounts() {
  const checkSql = `
    SELECT 
      e.slug AS exam,
      s.name AS subject,
      q.pyq_year AS year, 
      COUNT(*) AS total_questions,
      COUNT(CASE WHEN q.verification_status = 'published' THEN 1 END) AS published_count
    FROM public.quiz_questions q
    JOIN public.exams e ON e.id = q.exam_id
    JOIN public.subjects s ON s.id = q.subject_id
    WHERE e.slug = 'ssc-cgl' AND q.is_pyq = true
    GROUP BY e.slug, s.name, q.pyq_year
    ORDER BY q.pyq_year DESC, s.name ASC;
  `;
  const res = await executeSql(checkSql, 'SSC CGL Verification Query');
  console.log('\n--- LIVE SSC CGL DATABASE VERIFICATION SUMMARY ---');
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
    WHERE e.slug = 'ssc-cgl'
    GROUP BY e.slug;
  `;
  const totalRes = await executeSql(totalSql, 'Total SSC Count Query');
  console.log('\nTOTAL SSC CGL IN DATABASE:', totalRes);

  const patternSql = `
    SELECT exam_slug, exam_year, paper_code, positive_marks, negative_marks, is_active
    FROM public.exam_pattern_configs
    WHERE exam_slug = 'ssc-cgl'
    ORDER BY exam_year DESC;
  `;
  const patternRes = await executeSql(patternSql, 'SSC CGL Pattern Configs Query');
  console.log('\nSSC CGL PATTERN CONFIGS:', patternRes);
}

async function main() {
  console.log('Connecting to Supabase project:', PROJECT_REF);

  const sscSeedPath = path.join(__dirname, '..', 'supabase', 'seeds', 'ssc', 'ssc_cgl_master_pyq.sql');
  if (!fs.existsSync(sscSeedPath)) {
    throw new Error('Seed file not found: ' + sscSeedPath);
  }

  const sscSql = fs.readFileSync(sscSeedPath, 'utf8');
  await executeSql(sscSql, 'SSC CGL Master PYQ Batch (2024-2020)');

  await verifySscCounts();
}

main().catch(err => {
  console.error('\nEXECUTION ERROR:', err.message);
  process.exit(1);
});
