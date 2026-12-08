const fs = require('fs');
const path = require('path');

const PROJECT_REF = 'zvfeafmixnevqbelxnqp';
const ACCESS_TOKEN = process.env.SUPABASE_ACCESS_TOKEN || '';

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

async function verifyCounts() {
  const checkSql = `
    SELECT 
      pyq_year AS year, 
      COUNT(*) AS total_questions,
      COUNT(CASE WHEN verification_status = 'published' THEN 1 END) AS published_count
    FROM public.quiz_questions
    WHERE is_pyq = true
    GROUP BY pyq_year
    ORDER BY pyq_year DESC;
  `;
  const res = await executeSql(checkSql, 'Verification Query');
  console.log('\n--- LIVE DATABASE VERIFICATION SUMMARY ---');
  console.table(res);

  const totalSql = `SELECT COUNT(*) AS total_neet_questions FROM public.quiz_questions WHERE is_pyq = true;`;
  const totalRes = await executeSql(totalSql, 'Total Count Query');
  console.log('\nTOTAL QUESTIONS IN DATABASE:', totalRes);
}

async function main() {
  console.log('Connecting to Supabase project:', PROJECT_REF);

  // 1. Update Quiz RPCs and schema reload
  const rpcPath = path.join(__dirname, '..', 'supabase', 'update_quiz_rpc.sql');
  if (fs.existsSync(rpcPath)) {
    const rpcSql = fs.readFileSync(rpcPath, 'utf8');
    await executeSql(rpcSql, 'Update Quiz RPCs Suite');
  }

  // 2. Part 2: 2019 - 2015
  const part2Path = path.join(__dirname, '..', 'supabase', 'seeds', 'neet', 'batches', 'neet_part2_2019_2015.sql');
  if (fs.existsSync(part2Path)) {
    const part2Sql = fs.readFileSync(part2Path, 'utf8');
    await executeSql(part2Sql, 'Batch 2: NEET 2019 - 2015 (300 Questions)');
  }

  // 3. Part 3: 2014 - 2010
  const part3Path = path.join(__dirname, '..', 'supabase', 'seeds', 'neet', 'batches', 'neet_part3_2014_2010.sql');
  if (fs.existsSync(part3Path)) {
    const part3Sql = fs.readFileSync(part3Path, 'utf8');
    await executeSql(part3Sql, 'Batch 3: NEET 2014 - 2010 (300 Questions)');
  }

  // 4. Verification
  await verifyCounts();
}

main().catch(err => {
  console.error('\nEXECUTION ERROR:', err.message);
  process.exit(1);
});
