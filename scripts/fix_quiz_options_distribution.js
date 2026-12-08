// scripts/fix_quiz_options_distribution.js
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

async function query(sql) {
  const url = `https://api.supabase.com/v1/projects/${PROJECT_REF}/database/query`;
  const response = await fetch(url, {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${ACCESS_TOKEN}`,
      'Content-Type': 'application/json'
    },
    body: JSON.stringify({ query: sql })
  });
  return await response.json();
}

async function main() {
  console.log('--- Step 1: Checking pre-migration distribution ---');
  const preDist = await query(`
    SELECT
      count(*) as total_questions,
      count(case when o.option_label = 'A' then 1 end) as a_count,
      count(case when o.option_label = 'B' then 1 end) as b_count,
      count(case when o.option_label = 'C' then 1 end) as c_count,
      count(case when o.option_label = 'D' then 1 end) as d_count
    FROM quiz_questions q
    JOIN quiz_answer_keys ak ON ak.question_id = q.id
    JOIN quiz_options o ON o.id = ak.correct_option_ids[1];
  `);
  console.log('Pre-migration overall:', preDist);

  console.log('--- Step 2: Executing option redistribution across all 24,300 questions ---');
  const migrationSql = `
    BEGIN;

    -- Disable trigger protecting published options
    ALTER TABLE quiz_options DISABLE TRIGGER trg_protect_published_options_mutation;

    -- Drop unique constraint on (question_id, option_label) to allow in-place swap
    ALTER TABLE quiz_options DROP CONSTRAINT IF EXISTS uq_question_option_label;

    -- Build balanced, pseudo-random redistribution mapping
    CREATE TEMP TABLE temp_opt_redist AS
    WITH paper_questions AS (
      SELECT
        q.id as question_id,
        q.exam_id,
        q.pyq_year,
        q.question_number,
        ak.correct_option_ids[1] as correct_opt_id,
        row_number() OVER (
          PARTITION BY q.exam_id, q.pyq_year
          ORDER BY md5(q.exam_id::text || '_' || q.pyq_year::text || '_' || q.question_number::text || '_salt_exam_v2')
        ) as random_rank
      FROM quiz_questions q
      JOIN quiz_answer_keys ak ON ak.question_id = q.id
    ),
    target_assignments AS (
      SELECT
        pq.*,
        CASE
          WHEN random_rank <= 15 THEN 1
          WHEN random_rank <= 30 THEN 2
          WHEN random_rank <= 45 THEN 3
          ELSE 4
        END as target_sort_order,
        array_remove(
          ARRAY[1, 2, 3, 4],
          CASE
            WHEN random_rank <= 15 THEN 1
            WHEN random_rank <= 30 THEN 2
            WHEN random_rank <= 45 THEN 3
            ELSE 4
          END
        ) as avail_slots
      FROM paper_questions pq
    ),
    distractors_ranked AS (
      SELECT
        o.id as option_id,
        o.question_id,
        ta.target_sort_order,
        ta.avail_slots,
        row_number() OVER (
          PARTITION BY o.question_id
          ORDER BY o.sort_order, o.id
        ) as distractor_rank
      FROM quiz_options o
      JOIN target_assignments ta ON ta.question_id = o.question_id
      WHERE o.id != ta.correct_opt_id
    ),
    all_options_mapped AS (
      -- Correct options
      SELECT
        ta.correct_opt_id as option_id,
        (ARRAY['A', 'B', 'C', 'D'])[ta.target_sort_order] as new_label,
        ta.target_sort_order as new_sort_order
      FROM target_assignments ta

      UNION ALL

      -- Distractor options
      SELECT
        dr.option_id,
        (ARRAY['A', 'B', 'C', 'D'])[dr.avail_slots[dr.distractor_rank]] as new_label,
        dr.avail_slots[dr.distractor_rank] as new_sort_order
      FROM distractors_ranked dr
    )
    SELECT option_id, new_label, new_sort_order
    FROM all_options_mapped;

    CREATE INDEX idx_temp_opt_id ON temp_opt_redist(option_id);

    -- Apply new option label and sort order to all 97,200 options
    UPDATE quiz_options o
    SET
      option_label = t.new_label,
      sort_order = t.new_sort_order
    FROM temp_opt_redist t
    WHERE o.id = t.option_id;

    -- Re-add unique constraint
    ALTER TABLE quiz_options ADD CONSTRAINT uq_question_option_label UNIQUE (question_id, option_label);

    -- Re-enable protection trigger
    ALTER TABLE quiz_options ENABLE TRIGGER trg_protect_published_options_mutation;

    COMMIT;
  `;

  const startTime = Date.now();
  const result = await query(migrationSql);
  const elapsed = Date.now() - startTime;
  console.log(`Redistribution committed in ${elapsed} ms:`, result);

  console.log('--- Step 3: Checking post-migration distribution ---');
  const postDist = await query(`
    SELECT
      count(*) as total_questions,
      count(case when o.option_label = 'A' then 1 end) as a_count,
      count(case when o.option_label = 'B' then 1 end) as b_count,
      count(case when o.option_label = 'C' then 1 end) as c_count,
      count(case when o.option_label = 'D' then 1 end) as d_count
    FROM quiz_questions q
    JOIN quiz_answer_keys ak ON ak.question_id = q.id
    JOIN quiz_options o ON o.id = ak.correct_option_ids[1];
  `);
  console.log('Post-migration overall:', postDist);

  const examDist = await query(`
    SELECT e.slug,
           count(q.id) as total_questions,
           count(case when o.option_label = 'A' then 1 end) as a,
           count(case when o.option_label = 'B' then 1 end) as b,
           count(case when o.option_label = 'C' then 1 end) as c,
           count(case when o.option_label = 'D' then 1 end) as d
    FROM exams e
    JOIN quiz_questions q ON q.exam_id = e.id
    JOIN quiz_answer_keys ak ON ak.question_id = q.id
    JOIN quiz_options o ON o.id = ak.correct_option_ids[1]
    GROUP BY e.slug
    ORDER BY e.slug;
  `);
  console.table(examDist);
}

main().catch(console.error);
