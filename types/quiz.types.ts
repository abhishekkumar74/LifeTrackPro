/**
 * LifeTrack Pro — Quiz Engine Domain Types
 * Strict TypeScript contracts for session generation, answer payloads,
 * scoring breakdowns, and weak-topic analytics.
 */

export type QuestionType = 'single_choice' | 'multiple_choice' | 'numerical';
export type QuestionDifficulty = 'easy' | 'medium' | 'hard';
export type QuizAttemptStatus = 'in_progress' | 'completed' | 'abandoned' | 'expired';
export type TopicClassification = 'insufficient_data' | 'weak' | 'needs_improvement' | 'performing_well';
export type QuestionCountOption = 5 | 10 | 15 | 20;

export interface QuizOption {
  id: string;
  label: 'A' | 'B' | 'C' | 'D' | 'E' | 'F';
  text: string;
  image_url: string | null;
}

export interface QuizQuestionItem {
  id: string;
  order: number;
  question_type: QuestionType;
  difficulty: QuestionDifficulty;
  is_pyq: boolean;
  pyq_year: number | null;
  paper_code: string | null;
  shift_session: string | null;
  question_number: number | null;
  source_document_url: string | null;
  question_text: string;
  question_image_url: string | null;
  positive_marks: number;
  negative_marks: number;
  subject_name?: string | null;
  options: QuizOption[];
}

export interface QuizSessionResponse {
  attempt_id: string;
  exam_id: string;
  subject_id: string | null;
  chapter_id: string | null;
  pyq_only: boolean;
  time_limit_seconds: number;
  started_at: string;
  expires_at: string;
  total_questions: number;
  questions: QuizQuestionItem[];
}

export interface QuizAnswerSubmissionItem {
  question_id: string;
  selected_option_ids?: string[];
  numerical_response?: number | null;
  time_spent_seconds: number;
  is_marked_for_review?: boolean;
}

export interface WeakTopicAnalysisItem {
  chapter_id: string | null;
  chapter_name: string;
  topic_id: string | null;
  topic_name: string;
  total_count: number;
  attempted_count: number;
  correct_count: number;
  wrong_count: number;
  skipped_count: number;
  accuracy: number | null;
  classification: TopicClassification;
  recommended_practice_cta: 'Practice Weak Topic' | 'Revise Topic' | null;
}

export interface QuizGradedQuestionResult {
  question_id: string;
  question_order: number;
  is_correct: boolean;
  is_skipped: boolean;
  marks_awarded: number;
  time_spent_seconds: number;
  selected_option_ids: string[];
  numerical_response: number | null;
  correct_option_ids: string[];
  numerical_answer: number | null;
  explanation: string;
  reference_solution_url: string | null;
}

export interface QuizResultResponse {
  success: boolean;
  error_code?: string;
  attempt_id: string;
  status: QuizAttemptStatus;
  total_questions: number;
  correct_count: number;
  wrong_count: number;
  skipped_count: number;
  total_score: number;
  max_possible_score: number;
  accuracy_percentage: number;
  xp_awarded: number;
  completed_at: string;
  weak_topics: WeakTopicAnalysisItem[];
  questions: QuizGradedQuestionResult[];
}
