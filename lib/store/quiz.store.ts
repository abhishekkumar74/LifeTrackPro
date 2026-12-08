import AsyncStorage from '@react-native-async-storage/async-storage';
import { create } from 'zustand';
import { createJSONStorage, persist } from 'zustand/middleware';
import {
  QuizSessionResponse,
  QuizResultResponse,
  QuizQuestionItem,
  QuestionType,
  QuizAnswerSubmissionItem,
} from '@/types/quiz.types';

export interface UserQuestionAnswer {
  selectedOptionIds: string[];
  numericalResponse: string;
  isMarkedForReview: boolean;
  timeSpentSeconds: number;
}

interface QuizState {
  // Active session
  session: QuizSessionResponse | null;
  currentQuestionIndex: number;
  answers: Record<string, UserQuestionAnswer>;
  isSubmitting: boolean;

  // Last completed result
  lastResult: QuizResultResponse | null;
  lastReviewQuestions: QuizQuestionItem[];

  // Actions
  startSession: (session: QuizSessionResponse) => void;
  selectOption: (questionId: string, optionId: string, questionType: QuestionType) => void;
  setNumericalResponse: (questionId: string, value: string) => void;
  toggleMarkForReview: (questionId: string) => void;
  recordTimeSpent: (questionId: string, seconds: number) => void;
  goToQuestion: (index: number) => void;
  nextQuestion: () => void;
  prevQuestion: () => void;
  setIsSubmitting: (isSubmitting: boolean) => void;
  setResult: (result: QuizResultResponse) => void;
  clearSession: () => void;
  prepareSubmissionPayload: () => QuizAnswerSubmissionItem[];
}

export const useQuizStore = create<QuizState>()(
  persist(
    (set, get) => ({
      session: null,
      currentQuestionIndex: 0,
      answers: {},
      isSubmitting: false,
      lastResult: null,
      lastReviewQuestions: [],

      startSession: (session: QuizSessionResponse) => {
        const initialAnswers: Record<string, UserQuestionAnswer> = {};
        session.questions.forEach((q) => {
          initialAnswers[q.id] = {
            selectedOptionIds: [],
            numericalResponse: '',
            isMarkedForReview: false,
            timeSpentSeconds: 0,
          };
        });

        set({
          session,
          currentQuestionIndex: 0,
          answers: initialAnswers,
          isSubmitting: false,
          lastResult: null,
          lastReviewQuestions: [],
        });
      },

      selectOption: (questionId: string, optionId: string, questionType: QuestionType) => {
        const { answers } = get();
        const current = answers[questionId] || {
          selectedOptionIds: [],
          numericalResponse: '',
          isMarkedForReview: false,
          timeSpentSeconds: 0,
        };

        let updatedOptions: string[] = [];

        if (questionType === 'single_choice') {
          // Toggle if already selected, otherwise replace
          updatedOptions = current.selectedOptionIds.includes(optionId) ? [] : [optionId];
        } else if (questionType === 'multiple_choice') {
          // Toggle within set
          if (current.selectedOptionIds.includes(optionId)) {
            updatedOptions = current.selectedOptionIds.filter((id) => id !== optionId);
          } else {
            updatedOptions = [...current.selectedOptionIds, optionId];
          }
        }

        set({
          answers: {
            ...answers,
            [questionId]: {
              ...current,
              selectedOptionIds: updatedOptions,
            },
          },
        });
      },

      setNumericalResponse: (questionId: string, value: string) => {
        const { answers } = get();
        const current = answers[questionId] || {
          selectedOptionIds: [],
          numericalResponse: '',
          isMarkedForReview: false,
          timeSpentSeconds: 0,
        };

        set({
          answers: {
            ...answers,
            [questionId]: {
              ...current,
              numericalResponse: value,
            },
          },
        });
      },

      toggleMarkForReview: (questionId: string) => {
        const { answers } = get();
        const current = answers[questionId] || {
          selectedOptionIds: [],
          numericalResponse: '',
          isMarkedForReview: false,
          timeSpentSeconds: 0,
        };

        set({
          answers: {
            ...answers,
            [questionId]: {
              ...current,
              isMarkedForReview: !current.isMarkedForReview,
            },
          },
        });
      },

      recordTimeSpent: (questionId: string, seconds: number) => {
        const { answers } = get();
        const current = answers[questionId];
        if (!current) return;

        set({
          answers: {
            ...answers,
            [questionId]: {
              ...current,
              timeSpentSeconds: current.timeSpentSeconds + seconds,
            },
          },
        });
      },

      goToQuestion: (index: number) => {
        const { session } = get();
        if (!session) return;
        if (index >= 0 && index < session.questions.length) {
          set({ currentQuestionIndex: index });
        }
      },

      nextQuestion: () => {
        const { currentQuestionIndex, session } = get();
        if (!session) return;
        if (currentQuestionIndex < session.questions.length - 1) {
          set({ currentQuestionIndex: currentQuestionIndex + 1 });
        }
      },

      prevQuestion: () => {
        const { currentQuestionIndex } = get();
        if (currentQuestionIndex > 0) {
          set({ currentQuestionIndex: currentQuestionIndex - 1 });
        }
      },

      setIsSubmitting: (isSubmitting: boolean) => set({ isSubmitting }),

      setResult: (result: QuizResultResponse) =>
        set({
          lastResult: result,
          lastReviewQuestions: get().session?.questions || [],
          session: null,
        }),

      clearSession: () =>
        set({
          session: null,
          currentQuestionIndex: 0,
          answers: {},
          isSubmitting: false,
        }),

      prepareSubmissionPayload: (): QuizAnswerSubmissionItem[] => {
        const { answers, session } = get();
        if (!session) return [];

        return session.questions.map((q) => {
          const ans = answers[q.id];
          const payloadItem: QuizAnswerSubmissionItem = {
            question_id: q.id,
            time_spent_seconds: ans?.timeSpentSeconds || 0,
            is_marked_for_review: ans?.isMarkedForReview || false,
          };

          if (q.question_type === 'numerical') {
            const numVal = ans?.numericalResponse ? parseFloat(ans.numericalResponse) : null;
            payloadItem.numerical_response = isNaN(numVal as number) ? null : numVal;
          } else {
            payloadItem.selected_option_ids = ans?.selectedOptionIds || [];
          }

          return payloadItem;
        });
      },
    }),
    {
      name: 'lifetrack_quiz_store',
      storage: createJSONStorage(() => AsyncStorage),
      partialize: (state) => ({
        session: state.session,
        currentQuestionIndex: state.currentQuestionIndex,
        answers: state.answers,
        lastResult: state.lastResult,
        lastReviewQuestions: state.lastReviewQuestions,
      }),
    }
  )
);
