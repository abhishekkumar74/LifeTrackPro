// scripts/sync_pyqs_to_supabase.js
const fs = require('fs');
const path = require('path');
const { createClient } = require('@supabase/supabase-js');
require('dotenv').config();

async function main() {
  const supabaseUrl = process.env.EXPO_PUBLIC_SUPABASE_URL;
  const serviceKey = process.env.SUPABASE_SERVICE_ROLE_KEY || process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY;

  if (!supabaseUrl || !serviceKey) {
    console.error('Error: Supabase URL or Key not found in environment.');
    console.error('Ensure EXPO_PUBLIC_SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are set.');
    process.exit(1);
  }

  console.log('Connecting to Supabase at:', supabaseUrl);
  console.log('Reading Master Consolidated 15-Year NEET Seed...');
  const masterSqlPath = path.join(__dirname, '..', 'supabase', 'seeds', 'neet', 'neet_master_all_years.sql');

  if (!fs.existsSync(masterSqlPath)) {
    console.error(`Master SQL file not found at: ${masterSqlPath}`);
    process.exit(1);
  }

  console.log('\nMaster SQL seed ready at:');
  console.log(`  ${masterSqlPath}`);
  console.log('\nTo apply to your live database in 1 single step:');
  console.log('1. Open Supabase Dashboard -> SQL Editor');
  console.log('2. Copy & paste the contents of neet_master_all_years.sql');
  console.log('3. Click Run.');
}

if (require.main === module) {
  main();
}
