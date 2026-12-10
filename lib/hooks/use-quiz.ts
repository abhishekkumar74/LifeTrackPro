import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { supabase } from '@/lib/supabase/client';
import { useAuthStore } from '@/lib/store/auth.store';
import { useQuizStore } from '@/lib/store/quiz.store';
import {
  QuizSessionResponse,
  QuizResultResponse,
  QuizQuestionItem,
  QuizAnswerSubmissionItem,
  QuestionDifficulty,
  QuestionCountOption,
} from '@/types/quiz.types';
import {
  generateLocalQuizSession,
  evaluateLocalQuizAttempt,
} from '@/lib/constants/quiz-fallback-data';

export interface StartQuizParams {
  examId: string;
  examSlug?: string | null;
  subjectId?: string | null;
  subjectName?: string | null;
  chapterId?: string | null;
  difficulties?: QuestionDifficulty[];
  pyqOnly?: boolean;
  questionCount?: QuestionCountOption;
  durationMinutes?: number | null;
  pyqYear?: number | null;
}

export interface SubmitQuizParams {
  attemptId: string;
  answers: QuizAnswerSubmissionItem[];
}

export function useStartQuizMutation() {
  const { startSession } = useQuizStore();

  return useMutation<QuizSessionResponse, Error, StartQuizParams>({
    mutationFn: async ({
      examId,
      examSlug = null,
      subjectId = null,
      subjectName = null,
      chapterId = null,
      difficulties = ['easy', 'medium', 'hard'],
      pyqOnly = false,
      questionCount = 10,
      durationMinutes = null,
      pyqYear = null,
    }) => {
      // 1. Attempt Server-Authoritative Session Generation via Supabase RPC
      try {
        const payload: Record<string, any> = {
          p_exam_id: examId,
          p_difficulties: difficulties && difficulties.length > 0 ? difficulties : ['easy', 'medium', 'hard'],
          p_pyq_only: pyqOnly,
          p_question_count: questionCount,
        };
        if (subjectId) payload.p_subject_id = subjectId;
        if (chapterId) payload.p_chapter_id = chapterId;
        if (durationMinutes) payload.p_duration_minutes = durationMinutes;
        if (pyqYear !== null && pyqYear !== undefined) {
          payload.p_pyq_year = pyqYear;
        }

        const { data, error } = await supabase.rpc('create_quiz_session', payload);

        if (!error && data) {
          return data as QuizSessionResponse;
        }

        // 2. Retry without p_pyq_year if database has 7-arg signature
        const isSchemaMismatch =
          error?.message?.includes('schema cache') ||
          error?.message?.includes('Could not find the function') ||
          error?.code === 'PGRST202';

        if (isSchemaMismatch && payload.p_pyq_year !== undefined) {
          const legacyPayload = { ...payload };
          delete legacyPayload.p_pyq_year;
          const { data: legData, error: legErr } = await supabase.rpc('create_quiz_session', legacyPayload);
          if (!legErr && legData) {
            return legData as QuizSessionResponse;
          }
        }

        // 3. If database functions are not yet installed or schema cache is pending,
        // seamlessly fall back to the built-in authentic NEET question bank so user is never blocked
        if (isSchemaMismatch || error?.code === '42501' || error?.message?.includes('INSUFFICIENT_QUESTIONS')) {
          return generateLocalQuizSession({
            examId,
            examSlug,
            subjectId,
            subjectName,
            chapterId,
            difficulties,
            pyqOnly,
            questionCount,
            durationMinutes,
            pyqYear,
          });
        }

        throw new Error(error?.message || 'Failed to create quiz session');
      } catch (err: any) {
        const msg = err?.message || '';
        if (
          msg.includes('schema cache') ||
          msg.includes('Could not find the function') ||
          msg.includes('permission denied') ||
          msg.includes('INSUFFICIENT_QUESTIONS')
        ) {
          return generateLocalQuizSession({
            examId,
            examSlug,
            subjectId,
            subjectName,
            chapterId,
            difficulties,
            pyqOnly,
            questionCount,
            durationMinutes,
            pyqYear,
          });
        }
        throw err;
      }
    },
    onSuccess: (data) => {
      startSession(data);
    },
  });
}

export function useSubmitQuizMutation() {
  const { setResult, setIsSubmitting } = useQuizStore();
  const queryClient = useQueryClient();

  return useMutation<QuizResultResponse, Error, SubmitQuizParams>({
    mutationFn: async ({ attemptId, answers }) => {
      setIsSubmitting(true);
      try {
        if (attemptId.startsWith('local-att-')) {
          return evaluateLocalQuizAttempt(attemptId, answers);
        }

        const { data, error } = await supabase.rpc('submit_quiz_attempt', {
          p_attempt_id: attemptId,
          p_answers: answers,
        });

        if (error) {
          const isSchemaErr =
            error.message?.includes('schema cache') ||
            error.message?.includes('Could not find the function') ||
            error.code === 'PGRST202';
          if (isSchemaErr) {
            return evaluateLocalQuizAttempt(attemptId, answers);
          }
          throw new Error(error.message || 'Failed to submit quiz attempt');
        }

        return data as QuizResultResponse;
      } catch (err: any) {
        if (
          err?.message?.includes('schema cache') ||
          err?.message?.includes('Could not find the function') ||
          attemptId.startsWith('local-att-')
        ) {
          return evaluateLocalQuizAttempt(attemptId, answers);
        }
        throw err;
      } finally {
        setIsSubmitting(false);
      }
    },
    onSuccess: (data) => {
      setResult(data);
      // Invalidate attempt history and profile query
      queryClient.invalidateQueries({ queryKey: ['quiz_attempts'] });
      queryClient.invalidateQueries({ queryKey: ['profile'] });
    },
  });
}

export function useAbandonQuizMutation() {
  const { clearSession } = useQuizStore();
  const queryClient = useQueryClient();

  return useMutation<boolean, Error, string>({
    mutationFn: async (attemptId: string) => {
      const { data, error } = await supabase.rpc('abandon_quiz_attempt', {
        p_attempt_id: attemptId,
      });

      if (error) {
        throw new Error(error.message || 'Failed to abandon quiz attempt');
      }

      return Boolean(data);
    },
    onSuccess: () => {
      clearSession();
      queryClient.invalidateQueries({ queryKey: ['quiz_attempts'] });
    },
  });
}

export function useQuizHistory(examId?: string) {
  const { user, profile } = useAuthStore();
  const userId = user?.id || profile?.id;

  return useQuery({
    queryKey: ['quiz_attempts', userId, examId],
    enabled: Boolean(userId),
    queryFn: async () => {
      let query = supabase
        .from('quiz_attempts')
        .select('*')
        .eq('user_id', userId)
        .order('created_at', { ascending: false });

      if (examId) {
        query = query.eq('exam_id', examId);
      }

      const { data, error } = await query;
      if (error) throw error;
      return data || [];
    },
  });
}

export function useLoadQuizAttemptReviewMutation() {
  return useMutation<
    { result: QuizResultResponse; review_questions: QuizQuestionItem[] },
    Error,
    string
  >({
    mutationFn: async (attemptId: string) => {
      const { data, error } = await supabase.rpc('get_quiz_attempt_review', {
        p_attempt_id: attemptId,
      });

      if (error) {
        throw new Error(error.message || 'Could not load quiz review');
      }

      if (!data?.result) {
        throw new Error('Review data unavailable for this attempt');
      }

      return data as { result: QuizResultResponse; review_questions: QuizQuestionItem[] };
    },
    onSuccess: (data) => {
      useQuizStore.setState({
        lastResult: data.result,
        lastReviewQuestions: data.review_questions || [],
      });
    },
  });
}
