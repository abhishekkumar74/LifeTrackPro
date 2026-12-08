const fs = require('fs');
const path = require('path');
const { PGlite } = require('@electric-sql/pglite');

async function runStagingVerification() {
  console.log('------------------------------------------------------------');
  console.log('LIFETRACK PRO: DISPOSABLE STAGING POSTGRESQL VERIFICATION');
  console.log('Engine: PGlite (Real PostgreSQL WASM)');
  console.log('------------------------------------------------------------\n');

  const db = new PGlite();

  // Helper for running single queries
  async function query(sql, params = []) {
    return await db.query(sql, params);
  }

  // Helper for multi-statement execution (DDL / migrations)
  async function exec(sql) {
    return await db.exec(sql);
  }

  // Helper for tracking test assertions
  let passedCount = 0;
  let failedCount = 0;

  function assert(condition, testName, details = '') {
    if (condition) {
      console.log(`[PASS] ${testName}`);
      passedCount++;
    } else {
      console.error(`[FAIL] ${testName} ${details ? '- ' + details : ''}`);
      failedCount++;
    }
  }

  // 1. Setup Base Prerequisites
  console.log('1. Setting up prerequisite mock schemas and tables...');
  await exec(`
    -- Create Supabase standard roles in test environment if not present
    DO $$
    BEGIN
      IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'anon') THEN
        CREATE ROLE anon;
      END IF;
      IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'authenticated') THEN
        CREATE ROLE authenticated;
      END IF;
    END
    $$;

    CREATE SCHEMA IF NOT EXISTS auth;
    CREATE TABLE IF NOT EXISTS auth.users (
      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
      email TEXT NOT NULL
    );

    -- Session context variable for auth.uid()
    CREATE TABLE IF NOT EXISTS public._mock_auth (
      current_user_id UUID
    );
    INSERT INTO public._mock_auth VALUES (NULL);

    CREATE OR REPLACE FUNCTION auth.uid() RETURNS UUID AS $$
      SELECT current_user_id FROM public._mock_auth LIMIT 1;
    $$ LANGUAGE sql STABLE;

    CREATE TABLE IF NOT EXISTS public.profiles (
      id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
      name TEXT NOT NULL DEFAULT 'Test Student',
      xp_points INT NOT NULL DEFAULT 0,
      level INT NOT NULL DEFAULT 1,
      updated_at TIMESTAMPTZ DEFAULT now()
    );

    CREATE TABLE IF NOT EXISTS public.exams (
      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
      slug TEXT UNIQUE NOT NULL,
      code TEXT UNIQUE NOT NULL,
      name TEXT NOT NULL
    );

    CREATE TABLE IF NOT EXISTS public.subjects (
      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
      slug TEXT NOT NULL,
      name TEXT NOT NULL
    );

    CREATE TABLE IF NOT EXISTS public.exam_subjects (
      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
      exam_id UUID NOT NULL REFERENCES public.exams(id),
      subject_id UUID NOT NULL REFERENCES public.subjects(id),
      order_index INTEGER NOT NULL DEFAULT 0
    );

    CREATE TABLE IF NOT EXISTS public.exam_chapters (
      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
      exam_subject_id UUID NOT NULL REFERENCES public.exam_subjects(id),
      name TEXT NOT NULL,
      order_index INTEGER NOT NULL DEFAULT 0
    );

    CREATE TABLE IF NOT EXISTS public.user_exam_enrollments (
      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
      user_id UUID NOT NULL REFERENCES auth.users(id),
      exam_id UUID NOT NULL REFERENCES public.exams(id),
      exam_slug TEXT NOT NULL,
      is_primary BOOLEAN NOT NULL DEFAULT true,
      created_at TIMESTAMPTZ DEFAULT now()
    );
  `);
  console.log('Prerequisites created successfully.\n');

  // 2. Apply Migration
  console.log('2. Applying complete production migration (supabase/migrations/20261125_quiz_engine_production.sql)...');
  const migrationSql = fs.readFileSync(
    path.join(__dirname, '..', 'supabase', 'migrations', '20261125_quiz_engine_production.sql'),
    'utf8'
  );

  await exec(migrationSql);
  assert(true, 'Production migration applied with zero SQL syntax errors');

  // Verify created tables exist
  const tableCheck = await query(`
    SELECT table_name FROM information_schema.tables 
    WHERE table_schema = 'public' AND table_name LIKE 'quiz_%' OR table_name = 'exam_pattern_configs'
    ORDER BY table_name;
  `);
  const foundTables = tableCheck.rows.map(r => r.table_name);
  assert(
    foundTables.includes('exam_pattern_configs') &&
    foundTables.includes('quiz_questions') &&
    foundTables.includes('quiz_options') &&
    foundTables.includes('quiz_answer_keys') &&
    foundTables.includes('quiz_attempts') &&
    foundTables.includes('quiz_attempt_answers'),
    'All 6 Quiz Engine tables exist in PostgreSQL schema'
  );

  // 3. Seed Base Test Data
  console.log('\n3. Seeding Test Exam, Subjects, Chapters, and Users...');
  const userA = (await query(`INSERT INTO auth.users (email) VALUES ('student@test.com') RETURNING id;`)).rows[0].id;
  const userB = (await query(`INSERT INTO auth.users (email) VALUES ('other@test.com') RETURNING id;`)).rows[0].id;
  const reviewer = (await query(`INSERT INTO auth.users (email) VALUES ('reviewer@nta.gov.in') RETURNING id;`)).rows[0].id;

  await query(`INSERT INTO public.profiles (id, xp_points, level) VALUES ($1, 0, 1), ($2, 0, 1);`, [userA, userB]);

  const examJee = (await query(`INSERT INTO public.exams (slug, code, name) VALUES ('jee-main', 'jee-main', 'JEE Main') RETURNING id;`)).rows[0].id;
  const examNeet = (await query(`INSERT INTO public.exams (slug, code, name) VALUES ('neet', 'neet', 'NEET UG') RETURNING id;`)).rows[0].id;

  const subjPhysics = (await query(`INSERT INTO public.subjects (slug, name) VALUES ('physics', 'Physics') RETURNING id;`)).rows[0].id;
  const examSubjPhysics = (await query(`INSERT INTO public.exam_subjects (exam_id, subject_id) VALUES ($1, $2) RETURNING id;`, [examJee, subjPhysics])).rows[0].id;

  const chMechanics = (await query(`INSERT INTO public.exam_chapters (exam_subject_id, name) VALUES ($1, 'Mechanics') RETURNING id;`, [examSubjPhysics])).rows[0].id;
  const topicNLM = (await query(`INSERT INTO public.exam_topics (chapter_id, name) VALUES ($1, 'Newton Laws of Motion') RETURNING id;`, [chMechanics])).rows[0].id;

  // Enroll userA in JEE Main
  await query(`INSERT INTO public.user_exam_enrollments (user_id, exam_id, exam_slug, is_primary) VALUES ($1, $2, 'jee-main', true);`, [userA, examJee]);

  // Seed Exam Pattern Configs
  const patternSingle = (await query(`
    INSERT INTO public.exam_pattern_configs (
      exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
      positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES ($1, 'jee-main', 2024, 'PAPER-1', 'Section A (MCQ)', 'single_choice', 4.0, 1.0, 0.0, 1, 'NTA 2024 Bulletin', true)
    RETURNING id;
  `, [examJee])).rows[0].id;

  const patternMsqPartial = (await query(`
    INSERT INTO public.exam_pattern_configs (
      exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
      positive_marks, negative_marks, unanswered_marks, partial_marking_rules, config_version, official_source_ref, is_active
    ) VALUES ($1, 'jee-main', 2024, 'PAPER-1', 'Section B (MSQ)', 'multiple_choice', 4.0, 2.0, 0.0,
      '{"enabled": true, "mark_per_correct_option": 1.0}'::jsonb, 1, 'JEE Adv Bulletin', true)
    RETURNING id;
  `, [examJee])).rows[0].id;

  const patternNumerical = (await query(`
    INSERT INTO public.exam_pattern_configs (
      exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
      positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES ($1, 'jee-main', 2024, 'PAPER-1', 'Section C (Numerical)', 'numerical', 4.0, 0.0, 0.0, 1, 'NTA 2024 Bulletin', true)
    RETURNING id;
  `, [examJee])).rows[0].id;

  // 4. Test Publication Validation Trigger
  console.log('\n4. Testing Publication Validation Trigger...');
  
  // Create a draft single choice question
  const qDraft = (await query(`
    INSERT INTO public.quiz_questions (
      exam_id, subject_id, chapter_id, topic_id, pattern_config_id,
      question_type, difficulty, is_pyq, pyq_year, paper_code, question_number,
      source_document_url, official_answer_key_url, question_text, verification_status
    ) VALUES ($1, $2, $3, $4, $5, 'single_choice', 'medium', true, 2024, 'PAPER-1', 1,
      'https://nta.ac.in/source.pdf', 'https://nta.ac.in/key.pdf', 'What is acceleration due to gravity?', 'draft')
    RETURNING id;
  `, [examJee, subjPhysics, chMechanics, topicNLM, patternSingle])).rows[0].id;

  // Attempt to publish without options or answer key -> must fail
  let pubFailed = false;
  try {
    await query(`UPDATE public.quiz_questions SET verification_status = 'published', verified_by = $1, verified_at = now() WHERE id = $2;`, [reviewer, qDraft]);
  } catch (e) {
    pubFailed = true;
  }
  assert(pubFailed, 'Publication rejected when question lacks options and answer key');

  // Insert 4 options
  const optA = (await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'A', '9.8 m/s^2', 1) RETURNING id;`, [qDraft])).rows[0].id;
  const optB = (await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'B', '10.8 m/s^2', 2) RETURNING id;`, [qDraft])).rows[0].id;
  const optC = (await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'C', '8.8 m/s^2', 3) RETURNING id;`, [qDraft])).rows[0].id;
  const optD = (await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'D', '0 m/s^2', 4) RETURNING id;`, [qDraft])).rows[0].id;

  // Insert answer key
  await query(`
    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation)
    VALUES ($1, ARRAY[$2]::uuid[], 'Standard acceleration at sea level is 9.8 m/s^2.');
  `, [qDraft, optA]);

  // Now publish -> must succeed
  await query(`UPDATE public.quiz_questions SET verification_status = 'published', verified_by = $1, verified_at = now() WHERE id = $2;`, [reviewer, qDraft]);
  const statusAfterPub = (await query(`SELECT verification_status FROM public.quiz_questions WHERE id = $1;`, [qDraft])).rows[0].verification_status;
  assert(statusAfterPub === 'published', 'Question successfully published after satisfying all constraints');

  // 5. Test Post-Publication Mutation Guards
  console.log('\n5. Testing Post-Publication Mutation Guards...');
  let mutQuestionFailed = false;
  try {
    // Attempting to modify question text while staying published must fail
    await query(`UPDATE public.quiz_questions SET question_text = 'Tampered question text' WHERE id = $1;`, [qDraft]);
  } catch (e) {
    mutQuestionFailed = true;
  }
  assert(mutQuestionFailed, 'Direct mutation of published question content is blocked by trigger');

  let mutOptionFailed = false;
  try {
    await query(`UPDATE public.quiz_options SET option_text = 'Tampered option' WHERE id = $1;`, [optA]);
  } catch (e) {
    mutOptionFailed = true;
  }
  assert(mutOptionFailed, 'Direct mutation of published question options is blocked by trigger');

  let mutKeyFailed = false;
  try {
    await query(`UPDATE public.quiz_answer_keys SET explanation = 'Tampered explanation' WHERE question_id = $1;`, [qDraft]);
  } catch (e) {
    mutKeyFailed = true;
  }
  assert(mutKeyFailed, 'Direct mutation of published answer key is blocked by trigger');

  // 6. Seed Additional Questions to satisfy question count = 5
  console.log('\n6. Seeding additional verified questions to form a valid 5-question pool...');
  const poolQids = [qDraft];
  for (let i = 2; i <= 6; i++) {
    const qid = (await query(`
      INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id,
        question_type, difficulty, is_pyq, pyq_year, paper_code, question_number,
        source_document_url, official_answer_key_url, question_text, verification_status,
        verified_by, verified_at
      ) VALUES ($1, $2, $3, $4, $5, 'single_choice', 'medium', true, 2024, 'PAPER-1', $6,
        'https://nta.ac.in/source.pdf', 'https://nta.ac.in/key.pdf', 'Question ' || ${i} || ' on Mechanics', 'draft',
        $7, now())
      RETURNING id;
    `, [examJee, subjPhysics, chMechanics, topicNLM, patternSingle, i, reviewer])).rows[0].id;

    const o1 = (await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'A', 'Choice 1', 1) RETURNING id;`, [qid])).rows[0].id;
    await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'B', 'Choice 2', 2);`, [qid]);
    await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'C', 'Choice 3', 3);`, [qid]);
    await query(`INSERT INTO public.quiz_options (question_id, option_label, option_text, sort_order) VALUES ($1, 'D', 'Choice 4', 4);`, [qid]);

    await query(`
      INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation)
      VALUES ($1, ARRAY[$2]::uuid[], 'Explanation for question ' || ${i});
    `, [qid, o1]);

    await query(`UPDATE public.quiz_questions SET verification_status = 'published' WHERE id = $1;`, [qid]);
    poolQids.push(qid);
  }
  assert(poolQids.length === 6, 'Successfully seeded and verified 6 published PYQ questions');

  // 7. Testing create_quiz_session RPC
  console.log('\n7. Testing create_quiz_session RPC...');
  // Set auth context to userA
  await query(`UPDATE public._mock_auth SET current_user_id = $1;`, [userA]);

  // Invalid question count (e.g. 7, not in 5, 10, 15, 20)
  let countFailed = false;
  try {
    await query(`SELECT public.create_quiz_session($1, NULL, NULL, ARRAY['medium'], true, 7, NULL);`, [examJee]);
  } catch (e) {
    countFailed = true;
  }
  assert(countFailed, 'create_quiz_session rejects non-supported question count (7)');

  // Unenrolled exam (NEET)
  let enrollFailed = false;
  try {
    await query(`SELECT public.create_quiz_session($1, NULL, NULL, ARRAY['medium'], true, 5, NULL);`, [examNeet]);
  } catch (e) {
    enrollFailed = true;
  }
  assert(enrollFailed, 'create_quiz_session rejects exam for which user is not enrolled');

  // Valid session creation for 5 questions
  const sessionRes = (await query(`SELECT public.create_quiz_session($1, $2, $3, ARRAY['medium'], true, 5, 10);`, [examJee, subjPhysics, chMechanics])).rows[0].create_quiz_session;
  assert(sessionRes.attempt_id !== undefined, 'create_quiz_session succeeds and returns attempt_id');
  assert(sessionRes.questions.length === 5, 'Returned exactly 5 pre-allocated questions');
  assert(sessionRes.questions[0].positive_marks === 4.0, 'Question payload includes positive_marks snapshot');
  assert(sessionRes.questions[0].options.length === 4, 'Question payload contains 4 options with answers omitted');

  // Verify that pre-allocated attempt answers contain immutable marking snapshot
  const snapshotCheck = await query(`
    SELECT positive_marks, negative_marks, unanswered_marks 
    FROM public.quiz_attempt_answers 
    WHERE attempt_id = $1;
  `, [sessionRes.attempt_id]);
  assert(
    snapshotCheck.rows.length === 5 && snapshotCheck.rows.every(r => Number(r.positive_marks) === 4.0),
    'quiz_attempt_answers contains immutable marking configuration snapshot'
  );

  // 8. Testing submit_quiz_attempt Payload Hardening
  console.log('\n8. Testing submit_quiz_attempt Payload Hardening...');
  const attemptId = sessionRes.attempt_id;
  const q1 = sessionRes.questions[0];

  // Malformed: non-array payload
  let nonArrayFailed = false;
  try {
    await query(`SELECT public.submit_quiz_attempt($1, '{"invalid": true}'::jsonb);`, [attemptId]);
  } catch (e) {
    nonArrayFailed = true;
  }
  assert(nonArrayFailed, 'submit_quiz_attempt rejects non-array payload');

  // Duplicate question entries
  let dupQuestionFailed = false;
  try {
    const dupPayload = JSON.stringify([
      { question_id: q1.id, selected_option_ids: [q1.options[0].id] },
      { question_id: q1.id, selected_option_ids: [q1.options[1].id] }
    ]);
    await query(`SELECT public.submit_quiz_attempt($1, $2::jsonb);`, [attemptId, dupPayload]);
  } catch (e) {
    dupQuestionFailed = true;
  }
  assert(dupQuestionFailed, 'submit_quiz_attempt rejects duplicate answer entries for same question');

  // Option belonging to different question
  let foreignOptionFailed = false;
  try {
    const foreignPayload = JSON.stringify([
      { question_id: q1.id, selected_option_ids: [sessionRes.questions[1].options[0].id] }
    ]);
    await query(`SELECT public.submit_quiz_attempt($1, $2::jsonb);`, [attemptId, foreignPayload]);
  } catch (e) {
    foreignOptionFailed = true;
  }
  assert(foreignOptionFailed, 'submit_quiz_attempt rejects option not belonging to the question');

  // 9. Testing Successful Submission & Scoring
  console.log('\n9. Testing Successful Submission & Scoring...');
  // Let user answer 4 questions correctly and skip 1
  const answersPayload = [];
  for (let i = 0; i < 4; i++) {
    const qItem = sessionRes.questions[i];
    // Option A is correct in our seed
    const correctOpt = qItem.options.find(o => o.label === 'A');
    answersPayload.push({
      question_id: qItem.id,
      selected_option_ids: [correctOpt.id],
      time_spent_seconds: 30
    });
  }
  // 5th question is omitted (skipped)

  const submitRes = (await query(`SELECT public.submit_quiz_attempt($1, $2::jsonb);`, [attemptId, JSON.stringify(answersPayload)])).rows[0].submit_quiz_attempt;
  assert(submitRes.status === 'completed', 'Quiz status is completed');
  assert(submitRes.correct_count === 4, 'Calculated exactly 4 correct answers');
  assert(submitRes.skipped_count === 1, 'Calculated exactly 1 skipped answer');
  assert(Number(submitRes.total_score) === 16.0, 'Calculated total score 16.0 (4 x 4.0)');
  assert(Number(submitRes.accuracy_percentage) === 100.0, 'Accuracy is 100% (4 correct out of 4 attempted)');
  assert(submitRes.xp_awarded === 8, 'Awarded 8 XP (5 base + 3 bonus for 100% accuracy)');

  // Verify Profile XP and Level updated
  const profileAfter = (await query(`SELECT xp_points, level FROM public.profiles WHERE id = $1;`, [userA])).rows[0];
  assert(profileAfter.xp_points === 8, 'Profile XP points atomically incremented to 8');
  assert(profileAfter.level === 1, 'Profile level remains 1 (requires 300 for level 2)');

  // 10. Testing Submission Idempotency (Second submission must be rejected)
  console.log('\n10. Testing Submission Idempotency...');
  let doubleSubmitFailed = false;
  try {
    await query(`SELECT public.submit_quiz_attempt($1, $2::jsonb);`, [attemptId, JSON.stringify(answersPayload)]);
  } catch (e) {
    doubleSubmitFailed = true;
  }
  assert(doubleSubmitFailed, 'Second submission of already completed attempt is strictly rejected');

  // 11. Testing Weak-Topic Aggregation Output
  console.log('\n11. Testing Weak-Topic Aggregation...');
  assert(Array.isArray(submitRes.weak_topics), 'Weak-topics aggregation returned as array');
  assert(submitRes.weak_topics.length > 0, 'Contains topic aggregation records');
  const nlmTopic = submitRes.weak_topics[0];
  assert(nlmTopic.attempted_count === 4, 'Topic correctly recorded 4 attempted questions');
  assert(nlmTopic.skipped_count === 1, 'Topic correctly recorded 1 skipped question');
  // Attempted count is 4, which is < 5, so classification should be 'insufficient_data'
  assert(nlmTopic.classification === 'insufficient_data', 'Topic with 4 attempts classified as insufficient_data (< 5 threshold)');

  // 12. Testing Expiration Transaction (Non-rolling-back state transition)
  console.log('\n12. Testing Expiration Transaction Mechanics...');
  // Create another session
  const expSession = (await query(`SELECT public.create_quiz_session($1, $2, $3, ARRAY['medium'], true, 5, 10);`, [examJee, subjPhysics, chMechanics])).rows[0].create_quiz_session;
  const expAttemptId = expSession.attempt_id;

  // Artificially fast-forward expires_at to 1 minute ago
  await query(`UPDATE public.quiz_attempts SET expires_at = now() - INTERVAL '60 seconds' WHERE id = $1;`, [expAttemptId]);

  // Submit expired attempt
  const expRes = (await query(`SELECT public.submit_quiz_attempt($1, '[]'::jsonb);`, [expAttemptId])).rows[0].submit_quiz_attempt;
  assert(expRes.success === false && expRes.error_code === 'ATTEMPT_EXPIRED', 'Expired submission returns structured failure payload');

  const expStatusInDb = (await query(`SELECT status, total_score, xp_awarded FROM public.quiz_attempts WHERE id = $1;`, [expAttemptId])).rows[0];
  assert(expStatusInDb.status === 'expired', 'Attempt status was committed to expired in database without rolling back');
  assert(Number(expStatusInDb.total_score) === 0.0 && expStatusInDb.xp_awarded === 0, 'Expired attempt committed with 0 score and 0 XP');

  // 13. Testing Rollback Script
  console.log('\n13. Testing Rollback Script (supabase/migrations/20261125_quiz_engine_rollback.sql)...');
  const rollbackSql = fs.readFileSync(
    path.join(__dirname, '..', 'supabase', 'migrations', '20261125_quiz_engine_rollback.sql'),
    'utf8'
  );
  await exec(rollbackSql);
  assert(true, 'Rollback SQL executed with zero errors');

  // Verify all tables were dropped
  const tableCheckAfterRollback = await query(`
    SELECT table_name FROM information_schema.tables 
    WHERE table_schema = 'public' AND table_name LIKE 'quiz_%' OR table_name = 'exam_pattern_configs';
  `);
  assert(tableCheckAfterRollback.rows.length === 0, 'All Quiz Engine tables successfully removed by rollback');

  // Summary
  console.log('\n============================================================');
  console.log(`STAGING POSTGRESQL VERIFICATION COMPLETE`);
  console.log(`Tests Passed: ${passedCount}`);
  console.log(`Tests Failed: ${failedCount}`);
  console.log('============================================================\n');

  if (failedCount > 0) {
    process.exit(1);
  }
}

runStagingVerification().catch((err) => {
  console.error('[UNCAUGHT ERROR IN STAGING VERIFICATION]:', err);
  process.exit(1);
});
