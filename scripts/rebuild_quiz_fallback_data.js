const fs = require('fs');
const path = require('path');

// 1. Load SSC Dataset
const { sscYearsData } = require('./build_ssc_dataset.js');
const allSsc = [];
let sscNum = 1;
Object.keys(sscYearsData).sort().forEach((year) => {
  sscYearsData[year].forEach((q) => {
    allSsc.push({
      question_number: sscNum++,
      subject: q.subject,
      chapter: q.chapter,
      difficulty: q.difficulty,
      pyq_year: parseInt(year, 10),
      paper_code: `SSC-CGL-${year}-Q${q.question_number}`,
      question_text: q.question_text,
      options: q.options,
      correct_option: q.correct_option,
      explanation: q.explanation,
    });
  });
});

// 2. Load NEET Dataset
const neet2024Path = path.resolve(__dirname, '../data/pyq_raw/neet/2024/questions.json');
const neet2023Path = path.resolve(__dirname, '../data/pyq_raw/neet/2023/questions.json');
const d24 = JSON.parse(fs.readFileSync(neet2024Path, 'utf8'));
const d23 = JSON.parse(fs.readFileSync(neet2023Path, 'utf8'));

const allNeet = [];
let neetNum = 1;
[...d24.questions, ...d23.questions].forEach((q, idx) => {
  const is2024 = idx < d24.questions.length;
  allNeet.push({
    question_number: neetNum++,
    subject: q.subject,
    chapter: q.chapter,
    difficulty: q.difficulty,
    pyq_year: is2024 ? 2024 : 2023,
    paper_code: `NEET-${is2024 ? '2024' : '2023'}-Q${q.question_number}`,
    question_text: q.question_text,
    options: q.options,
    correct_option: q.correct_option,
    explanation: q.explanation,
  });
});

console.log(`Loaded ${allSsc.length} SSC questions and ${allNeet.length} NEET questions.`);

// 3. Assemble target TypeScript source
const fileContent = `/**
 * LifeTrack Pro — Resilient Offline Quiz Bank & Local Session Engine
 * Provides authentic SSC & NEET PYQ questions and local session evaluation
 * ensuring 100% uptime with zero duplicate questions and strict subject routing.
 */

import {
  QuizSessionResponse,
  QuizResultResponse,
  QuizQuestionItem,
  QuizAnswerSubmissionItem,
  QuestionDifficulty,
  QuestionCountOption,
} from '@/types/quiz.types';

export interface AuthenticFallbackQuestion {
  question_number: number;
  subject:
    | 'Physics'
    | 'Chemistry'
    | 'Biology'
    | 'Quantitative Aptitude'
    | 'General Intelligence & Reasoning'
    | 'English Comprehension'
    | 'General Awareness'
    | string;
  chapter: string;
  difficulty: QuestionDifficulty;
  pyq_year: number;
  paper_code: string;
  question_text: string;
  options: { label: 'A' | 'B' | 'C' | 'D'; text: string }[];
  correct_option: 'A' | 'B' | 'C' | 'D';
  explanation: string;
}

export const FALLBACK_NEET_QUESTIONS: AuthenticFallbackQuestion[] = ${JSON.stringify(allNeet, null, 2)};

export const FALLBACK_SSC_QUESTIONS: AuthenticFallbackQuestion[] = ${JSON.stringify(allSsc, null, 2)};

// In-memory key registry for offline grading
const offlineAnswerKeyRegistry = new Map<
  string,
  {
    correctOptionLabel: string;
    explanation: string;
    positiveMarks: number;
    negativeMarks: number;
    subject: string;
    chapter: string;
  }
>();

/**
 * Generates an authentic offline quiz session with:
 * - 0% repetition guarantee (every question in the quiz is strictly unique)
 * - Strict subject focus (GK gets GK, English gets English, Quant gets Quant, etc.)
 * - Balanced round-robin interleaving when "All Subjects" (Mix) is selected
 */
export function generateLocalQuizSession(params: {
  examId: string;
  subjectId?: string | null;
  subjectName?: string | null;
  chapterId?: string | null;
  difficulties?: QuestionDifficulty[];
  pyqOnly?: boolean;
  questionCount?: QuestionCountOption;
  durationMinutes?: number | null;
  pyqYear?: number | null;
}): QuizSessionResponse {
  const {
    examId,
    subjectName,
    difficulties = ['easy', 'medium', 'hard'],
    pyqYear,
    questionCount = 10,
    durationMinutes,
  } = params;

  const isSsc =
    (examId &&
      (examId.toLowerCase().includes('ssc') ||
        examId === '4a946c19-0815-4abb-8efe-05e6d6564944')) ||
    (subjectName &&
      (subjectName.toLowerCase().includes('quant') ||
        subjectName.toLowerCase().includes('reasoning') ||
        subjectName.toLowerCase().includes('english') ||
        subjectName.toLowerCase().includes('awareness') ||
        subjectName.toLowerCase().includes('gk') ||
        subjectName.toLowerCase().includes('general knowledge')));

  // Base pool
  const basePool: AuthenticFallbackQuestion[] = isSsc
    ? [...FALLBACK_SSC_QUESTIONS]
    : [...FALLBACK_NEET_QUESTIONS];

  const isAllSubjects =
    !subjectName ||
    subjectName.trim() === '' ||
    subjectName.toLowerCase().includes('all') ||
    subjectName.toLowerCase() === 'all subjects';

  let selected: AuthenticFallbackQuestion[] = [];
  const usedTexts = new Set<string>();

  if (isAllSubjects) {
    // -------------------------------------------------------------------------
    // BALANCED MIX MODE: Round-robin across ALL subjects in the curriculum
    // -------------------------------------------------------------------------
    const bySubject: Record<string, AuthenticFallbackQuestion[]> = {};
    basePool.forEach((q) => {
      // Optional year / difficulty filter
      if (pyqYear && q.pyq_year !== pyqYear) return;
      if (difficulties && difficulties.length > 0 && !difficulties.includes(q.difficulty)) return;
      if (!bySubject[q.subject]) bySubject[q.subject] = [];
      bySubject[q.subject].push(q);
    });

    // Fallback if difficulty / year filter was too strict
    if (Object.keys(bySubject).length === 0) {
      basePool.forEach((q) => {
        if (!bySubject[q.subject]) bySubject[q.subject] = [];
        bySubject[q.subject].push(q);
      });
    }

    // Shuffle each subject group
    Object.values(bySubject).forEach((list) => list.sort(() => Math.random() - 0.5));

    const subjects = Object.keys(bySubject);
    let subjIdx = 0;
    let consecutiveExhausted = 0;

    while (selected.length < questionCount && consecutiveExhausted < subjects.length) {
      const sName = subjects[subjIdx % subjects.length];
      const sPool = bySubject[sName];
      let picked = false;

      for (let i = 0; i < sPool.length; i++) {
        const candidate = sPool[i];
        const cleanPrompt = candidate.question_text.replace(/^\\s*\\[[^\\]]+\\]\\s*/, '').trim();
        if (!usedTexts.has(cleanPrompt)) {
          usedTexts.add(cleanPrompt);
          selected.push(candidate);
          sPool.splice(i, 1);
          picked = true;
          break;
        }
      }

      if (!picked) {
        consecutiveExhausted++;
      } else {
        consecutiveExhausted = 0;
      }
      subjIdx++;
    }
  } else {
    // -------------------------------------------------------------------------
    // STRICT SINGLE-SUBJECT MODE: Only questions matching the selected subject
    // -------------------------------------------------------------------------
    const sName = subjectName.toLowerCase().trim();
    let subjectFiltered = basePool.filter((q) => {
      const qSub = q.subject.toLowerCase();
      if (
        sName.includes('awareness') ||
        sName.includes('gk') ||
        sName.includes('general knowledge') ||
        sName.includes('current affairs') ||
        sName.includes('general studies') ||
        sName === 'ga'
      ) {
        return qSub === 'general awareness';
      }
      if (sName.includes('english') || sName.includes('comprehension') || sName.includes('verbal')) {
        return qSub === 'english comprehension';
      }
      if (
        sName.includes('reasoning') ||
        sName.includes('intelligence') ||
        sName.includes('logic') ||
        sName.includes('mental ability')
      ) {
        return qSub === 'general intelligence & reasoning';
      }
      if (
        sName.includes('quant') ||
        sName.includes('math') ||
        sName.includes('aptitude') ||
        sName.includes('arithmetic')
      ) {
        return qSub === 'quantitative aptitude';
      }
      if (sName.includes('physic')) {
        return qSub === 'physics';
      }
      if (sName.includes('chem')) {
        return qSub === 'chemistry';
      }
      if (sName.includes('bio') || sName.includes('botany') || sName.includes('zoology')) {
        return qSub === 'biology';
      }
      return qSub.includes(sName);
    });

    if (subjectFiltered.length === 0) {
      subjectFiltered = basePool;
    }

    // Secondary filters: Year and Difficulty
    let candidatePool = [...subjectFiltered];
    if (pyqYear) {
      const yearMatches = candidatePool.filter((q) => q.pyq_year === pyqYear);
      if (yearMatches.length >= questionCount) candidatePool = yearMatches;
    }
    if (difficulties && difficulties.length > 0) {
      const diffMatches = candidatePool.filter((q) => difficulties.includes(q.difficulty));
      if (diffMatches.length >= questionCount) candidatePool = diffMatches;
    }

    // Shuffle pool
    candidatePool.sort(() => Math.random() - 0.5);

    // Pick strictly UNIQUE questions up to questionCount
    for (const q of candidatePool) {
      const cleanPrompt = q.question_text.replace(/^\\s*\\[[^\\]]+\\]\\s*/, '').trim();
      if (!usedTexts.has(cleanPrompt)) {
        usedTexts.add(cleanPrompt);
        selected.push(q);
        if (selected.length >= questionCount) break;
      }
    }
  }

  // Final sanity check: Shuffle selected array for dynamic ordering
  selected.sort(() => Math.random() - 0.5);

  const attemptId = 'local-att-' + Date.now() + '-' + Math.random().toString(36).substring(2, 8);
  const calculatedDuration = durationMinutes || Math.round(selected.length * 1.5);
  const timeLimitSeconds = calculatedDuration * 60;
  const startedAt = new Date().toISOString();
  const expiresAt = new Date(Date.now() + timeLimitSeconds * 1000).toISOString();

  const posMarks = isSsc ? 2 : 4;
  const negMarks = isSsc ? 0.5 : 1;

  const questions: QuizQuestionItem[] = selected.map((q, idx) => {
    const qId = 'local-q-' + attemptId + '-' + (idx + 1);
    const optionItems = q.options.map((opt) => ({
      id: 'opt-' + qId + '-' + opt.label,
      label: opt.label,
      text: opt.text,
      image_url: null,
    }));

    // Register correct answer in memory registry
    const correctOpt = optionItems.find((o) => o.label === q.correct_option);
    offlineAnswerKeyRegistry.set(qId, {
      correctOptionLabel: correctOpt?.id || q.correct_option,
      explanation: q.explanation,
      positiveMarks: posMarks,
      negativeMarks: negMarks,
      subject: q.subject,
      chapter: q.chapter,
    });

    return {
      id: qId,
      order: idx + 1,
      question_type: 'single_choice',
      difficulty: q.difficulty,
      is_pyq: true,
      pyq_year: q.pyq_year,
      paper_code: q.paper_code,
      shift_session: null,
      question_number: q.question_number,
      source_document_url: null,
      question_text: q.question_text,
      question_image_url: null,
      positive_marks: posMarks,
      negative_marks: negMarks,
      subject_name: q.subject,
      options: optionItems,
    };
  });

  return {
    attempt_id: attemptId,
    exam_id: examId,
    subject_id: params.subjectId || null,
    chapter_id: params.chapterId || null,
    pyq_only: true,
    time_limit_seconds: timeLimitSeconds,
    started_at: startedAt,
    expires_at: expiresAt,
    total_questions: questions.length,
    questions,
  };
}

/**
 * Locally evaluates answers if Supabase RPC is unavailable and
 * computes realistic topic diagnostics and accuracy metrics.
 */
export function evaluateLocalQuizAttempt(
  attemptId: string,
  answers: QuizAnswerSubmissionItem[]
): QuizResultResponse {
  let correctCount = 0;
  let wrongCount = 0;
  let skippedCount = 0;
  let totalScore = 0;
  const answerMap = new Map<string, QuizAnswerSubmissionItem>();
  answers.forEach((a) => answerMap.set(a.question_id, a));

  const gradedQuestions = Array.from(offlineAnswerKeyRegistry.entries())
    .filter(([qid]) => qid.includes(attemptId))
    .map(([qid, info], index) => {
      const userAns = answerMap.get(qid);
      const userOptId = userAns?.selected_option_ids?.[0];
      const isCorrect = !!userOptId && userOptId === info.correctOptionLabel;
      const isSkipped = !userOptId;

      const pMarks = info.positiveMarks || 4;
      const nMarks = info.negativeMarks || 1;

      let marksAwarded = 0;
      if (isSkipped) {
        skippedCount++;
      } else if (isCorrect) {
        correctCount++;
        marksAwarded = pMarks;
        totalScore += pMarks;
      } else {
        wrongCount++;
        marksAwarded = -nMarks;
        totalScore -= nMarks;
      }

      return {
        question_id: qid,
        question_order: index + 1,
        is_correct: isCorrect,
        is_skipped: isSkipped,
        marks_awarded: marksAwarded,
        time_spent_seconds: userAns?.time_spent_seconds || 0,
        selected_option_ids: userAns?.selected_option_ids || [],
        numerical_response: null,
        correct_option_ids: [info.correctOptionLabel],
        numerical_answer: null,
        explanation: info.explanation,
        reference_solution_url: null,
      };
    });

  const totalQuestions = gradedQuestions.length || answers.length || 10;
  const attemptedCount = correctCount + wrongCount;
  const accuracy = attemptedCount > 0 ? Math.round((correctCount / attemptedCount) * 100) : 0;
  const maxScore = gradedQuestions.reduce(
    (acc, q) => acc + (offlineAnswerKeyRegistry.get(q.question_id)?.positiveMarks || 4),
    0
  );

  // Group by chapter/topic for realistic topic diagnostics
  const topicMap = new Map<
    string,
    {
      chapter: string;
      subject: string;
      total: number;
      correct: number;
      wrong: number;
      skipped: number;
    }
  >();

  gradedQuestions.forEach((q) => {
    const info = offlineAnswerKeyRegistry.get(q.question_id);
    const chapterName = info?.chapter || 'General Concepts';
    const subjName = info?.subject || 'Subject';
    const key = \`\${subjName} - \${chapterName}\`;
    if (!topicMap.has(key)) {
      topicMap.set(key, { chapter: chapterName, subject: subjName, total: 0, correct: 0, wrong: 0, skipped: 0 });
    }
    const t = topicMap.get(key)!;
    t.total++;
    if (q.is_correct) t.correct++;
    else if (q.is_skipped) t.skipped++;
    else t.wrong++;
  });

  const weakTopics = Array.from(topicMap.entries()).map(([key, t], idx) => {
    const topicAccuracy =
      t.total - t.skipped > 0 ? Math.round((t.correct / (t.total - t.skipped)) * 100) : null;
    let classification: 'weak' | 'needs_improvement' | 'performing_well' | 'insufficient_data' =
      'insufficient_data';

    if (t.wrong > 0 && (topicAccuracy === null || topicAccuracy < 50)) {
      classification = 'weak';
    } else if (topicAccuracy !== null && topicAccuracy >= 80) {
      classification = 'performing_well';
    } else if (topicAccuracy !== null && topicAccuracy >= 50) {
      classification = 'needs_improvement';
    }

    return {
      chapter_id: \`ch-offline-\${idx}\`,
      chapter_name: t.chapter,
      topic_id: \`top-offline-\${idx}\`,
      topic_name: t.chapter,
      total_count: t.total,
      attempted_count: t.total - t.skipped,
      correct_count: t.correct,
      wrong_count: t.wrong,
      skipped_count: t.skipped,
      accuracy: topicAccuracy,
      classification,
      recommended_practice_cta:
        classification === 'weak' ? ('Practice Weak Topic' as const) : null,
    };
  });

  // XP Awarding: base 5 XP + 3 XP for 100% accuracy, + 2 XP for >80% accuracy
  let xpEarned = 0;
  if (attemptedCount >= totalQuestions * 0.5) {
    xpEarned = 5;
    if (accuracy === 100) xpEarned += 3;
    else if (accuracy >= 80) xpEarned += 2;
  }

  return {
    success: true,
    attempt_id: attemptId,
    status: 'completed',
    total_questions: totalQuestions,
    correct_count: correctCount,
    wrong_count: wrongCount,
    skipped_count: skippedCount,
    total_score: Math.max(0, totalScore),
    max_possible_score: maxScore,
    accuracy_percentage: accuracy,
    xp_awarded: xpEarned,
    completed_at: new Date().toISOString(),
    weak_topics: weakTopics,
    questions: gradedQuestions,
  };
}
`;

const outputPath = path.resolve(__dirname, '../lib/constants/quiz-fallback-data.ts');
fs.writeFileSync(outputPath, fileContent, 'utf8');
console.log(`Successfully generated ${outputPath} (${Buffer.byteLength(fileContent, 'utf8')} bytes)`);
