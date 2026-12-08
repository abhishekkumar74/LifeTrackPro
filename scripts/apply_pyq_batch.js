const fs = require('fs');
const path = require('path');

const envPath = path.join(__dirname, '..', '.env');
let envToken = '';
if (fs.existsSync(envPath)) {
  const envContent = fs.readFileSync(envPath, 'utf8');
  const match = envContent.match(/SUPABASE_ACCESS_TOKEN=([^\r\n]+)/);
  if (match) envToken = match[1].trim();
}

const PROJECT_REF = process.env.SUPABASE_PROJECT_REF || 'zvfeafmixnevqbelxnqp';
const ACCESS_TOKEN = process.env.SUPABASE_ACCESS_TOKEN || envToken || '';

async function runQuery(sql) {
  if (!ACCESS_TOKEN) {
    throw new Error('SUPABASE_ACCESS_TOKEN not set in environment.');
  }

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
    throw new Error(`Supabase API error (${response.status}): ${JSON.stringify(json)}`);
  }

  return json;
}

async function main() {
  const filePath = process.argv[2] || path.join(__dirname, '..', 'supabase', 'seeds', 'neet', 'neet_2024_pyq.sql');
  console.log(`Starting execution of: ${filePath}`);
  const sql = fs.readFileSync(filePath, 'utf8');
  console.log(`Executing SQL (${(sql.length / 1024).toFixed(1)} KB)...`);
  const res = await runQuery(sql);
  console.log('Result:', res);
}

if (require.main === module) {
  main().catch(err => {
    console.error('Error:', err.message);
    process.exit(1);
  });
}

module.exports = { runQuery };
