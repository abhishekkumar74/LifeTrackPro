-- ============================================================================
-- LIFETRACK PRO: PRODUCTION QUIZ ENGINE ROLLBACK
-- File: supabase/migrations/20261125_quiz_engine_rollback.sql
-- Description: Accurately and completely reverses all tables, indexes,
--              triggers, functions, and policies installed by the Quiz Engine migration.
-- ============================================================================

BEGIN;

-- 1. Drop Triggers
DROP TRIGGER IF EXISTS trg_protect_published_answer_keys_mutation ON public.quiz_answer_keys;
DROP TRIGGER IF EXISTS trg_protect_published_options_mutation ON public.quiz_options;
DROP TRIGGER IF EXISTS trg_protect_published_question_mutation ON public.quiz_questions;
DROP TRIGGER IF EXISTS trg_validate_quiz_question_publication ON public.quiz_questions;

-- 2. Drop Validation and Guard Functions
DROP FUNCTION IF EXISTS public.fn_protect_published_answer_keys_mutation();
DROP FUNCTION IF EXISTS public.fn_protect_published_options_mutation();
DROP FUNCTION IF EXISTS public.fn_protect_published_question_mutation();
DROP FUNCTION IF EXISTS public.fn_validate_quiz_question_publication();

-- 3. Drop RPC Functions
DROP FUNCTION IF EXISTS public.abandon_quiz_attempt(UUID);
DROP FUNCTION IF EXISTS public.submit_quiz_attempt(UUID, JSONB);
DROP FUNCTION IF EXISTS public.create_quiz_session(UUID, UUID, UUID, TEXT[], BOOLEAN, INT, INT);

-- 4. Drop Tables in Reverse Dependency Order
DROP TABLE IF EXISTS public.quiz_attempt_answers CASCADE;
DROP TABLE IF EXISTS public.quiz_attempts CASCADE;
DROP TABLE IF EXISTS public.quiz_answer_keys CASCADE;
DROP TABLE IF EXISTS public.quiz_options CASCADE;
DROP TABLE IF EXISTS public.quiz_questions CASCADE;
DROP TABLE IF EXISTS public.exam_pattern_configs CASCADE;

COMMIT;
