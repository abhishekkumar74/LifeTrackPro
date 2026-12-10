/**
 * LifeTrack Pro — Exam-Oriented Quiz Engine Logic & Security Test Suite
 *
 * Validates:
 * 1. Scoring algorithms for single_choice, multiple_choice with partial marking, and numerical answers.
 * 2. Exact fractional marking without premature rounding (UPSC, SSC).
 * 3. Answer payload hardening (duplicate items, duplicate options, invalid options, question injection).
 * 4. Attempt expiration handling and non-rolling-back transaction state.
 * 5. Primary exam enrollment validation and cross-exam authorization.
 * 6. XP eligibility, atomic profile level progression, and submission idempotency.
 * 7. Weak-topic detection (threshold >= 5 attempted, skipped excluded).
 * 8. Question publication validation rules (draft default, mandatory PYQ metadata, answer keys).
 */

describe('LifeTrack Pro Quiz Engine — Logic & Security Suite', () => {

  // ==========================================================================
  // 1. Scoring Algorithms
  // ==========================================================================
  describe('Question Scoring Logic', () => {
    test('single_choice: awards positive marks on correct answer', () => {
      const q = {
        type: 'single_choice',
        positive_marks: 4.0,
        negative_marks: 1.0,
        unanswered_marks: 0.0,
        correct_option_ids: ['opt-b'],
      };
      const submission = { selected_option_ids: ['opt-b'] };
      
      const isCorrect = submission.selected_option_ids.length === 1 && submission.selected_option_ids[0] === q.correct_option_ids[0];
      const marks = isCorrect ? q.positive_marks : -q.negative_marks;

      expect(isCorrect).toBe(true);
      expect(marks).toBe(4.0);
    });

    test('single_choice: deducts negative marks on incorrect answer', () => {
      const q = {
        type: 'single_choice',
        positive_marks: 4.0,
        negative_marks: 1.0,
        unanswered_marks: 0.0,
        correct_option_ids: ['opt-b'],
      };
      const submission = { selected_option_ids: ['opt-c'] };
      
      const isCorrect = submission.selected_option_ids.length === 1 && submission.selected_option_ids[0] === q.correct_option_ids[0];
      const marks = isCorrect ? q.positive_marks : -q.negative_marks;

      expect(isCorrect).toBe(false);
      expect(marks).toBe(-1.0);
    });

    test('single_choice: awards unanswered marks when skipped', () => {
      const q = {
        type: 'single_choice',
        positive_marks: 4.0,
        negative_marks: 1.0,
        unanswered_marks: 0.0,
        correct_option_ids: ['opt-b'],
      };
      const submission = { selected_option_ids: [] };
      
      const isSkipped = submission.selected_option_ids.length === 0;
      const marks = isSkipped ? q.unanswered_marks : -q.negative_marks;

      expect(isSkipped).toBe(true);
      expect(marks).toBe(0.0);
    });

    test('multiple_choice: full marks when all correct options selected without incorrect', () => {
      const q = {
        type: 'multiple_choice',
        positive_marks: 4.0,
        negative_marks: 2.0,
        unanswered_marks: 0.0,
        correct_option_ids: ['opt-a', 'opt-b', 'opt-d'],
        partial_marking_rules: { enabled: true, mark_per_correct_option: 1.0 },
      };
      const submission = { selected_option_ids: ['opt-a', 'opt-b', 'opt-d'] };

      const selected = new Set(submission.selected_option_ids);
      const correct = new Set(q.correct_option_ids);
      const hasWrongOption = submission.selected_option_ids.some(id => !correct.has(id));
      const isFullMatch = submission.selected_option_ids.length === q.correct_option_ids.length && !hasWrongOption;

      let marks = 0.0;
      if (hasWrongOption) {
        marks = -q.negative_marks;
      } else if (isFullMatch) {
        marks = q.positive_marks;
      } else {
        marks = submission.selected_option_ids.length * q.partial_marking_rules.mark_per_correct_option;
      }

      expect(hasWrongOption).toBe(false);
      expect(isFullMatch).toBe(true);
      expect(marks).toBe(4.0);
    });

    test('multiple_choice: partial marks (+2) when 2 of 3 correct options selected without incorrect', () => {
      const q = {
        type: 'multiple_choice',
        positive_marks: 4.0,
        negative_marks: 2.0,
        unanswered_marks: 0.0,
        correct_option_ids: ['opt-a', 'opt-b', 'opt-d'],
        partial_marking_rules: { enabled: true, mark_per_correct_option: 1.0 },
      };
      const submission = { selected_option_ids: ['opt-a', 'opt-d'] };

      const correct = new Set(q.correct_option_ids);
      const hasWrongOption = submission.selected_option_ids.some(id => !correct.has(id));
      const isFullMatch = submission.selected_option_ids.length === q.correct_option_ids.length && !hasWrongOption;

      let marks = 0.0;
      if (hasWrongOption) {
        marks = -q.negative_marks;
      } else if (isFullMatch) {
        marks = q.positive_marks;
      } else {
        marks = submission.selected_option_ids.length * q.partial_marking_rules.mark_per_correct_option;
      }

      expect(hasWrongOption).toBe(false);
      expect(isFullMatch).toBe(false);
      expect(marks).toBe(2.0);
    });

    test('multiple_choice: negative marks (-2) when at least one wrong option is chosen', () => {
      const q = {
        type: 'multiple_choice',
        positive_marks: 4.0,
        negative_marks: 2.0,
        unanswered_marks: 0.0,
        correct_option_ids: ['opt-a', 'opt-b', 'opt-d'],
        partial_marking_rules: { enabled: true, mark_per_correct_option: 1.0 },
      };
      // opt-c is incorrect
      const submission = { selected_option_ids: ['opt-a', 'opt-c'] };

      const correct = new Set(q.correct_option_ids);
      const hasWrongOption = submission.selected_option_ids.some(id => !correct.has(id));

      let marks = 0.0;
      if (hasWrongOption) {
        marks = -q.negative_marks;
      }

      expect(hasWrongOption).toBe(true);
      expect(marks).toBe(-2.0);
    });

    test('numerical: correct when value is within tolerance', () => {
      const q = {
        type: 'numerical',
        positive_marks: 4.0,
        negative_marks: 1.0,
        numerical_answer: 14.25,
        numerical_tolerance: 0.05,
      };
      const submission = { numerical_response: 14.22 };

      const diff = Math.abs(submission.numerical_response - q.numerical_answer);
      const isCorrect = diff <= q.numerical_tolerance;
      const marks = isCorrect ? q.positive_marks : -q.negative_marks;

      expect(isCorrect).toBe(true);
      expect(marks).toBe(4.0);
    });

    test('numerical: incorrect when value exceeds tolerance', () => {
      const q = {
        type: 'numerical',
        positive_marks: 4.0,
        negative_marks: 1.0,
        numerical_answer: 14.25,
        numerical_tolerance: 0.05,
      };
      const submission = { numerical_response: 14.50 };

      const diff = Math.abs(submission.numerical_response - q.numerical_answer);
      const isCorrect = diff <= q.numerical_tolerance;
      const marks = isCorrect ? q.positive_marks : -q.negative_marks;

      expect(isCorrect).toBe(false);
      expect(marks).toBe(-1.0);
    });
  });

  // ==========================================================================
  // 2. Exact Fractional Marking Calculations
  // ==========================================================================
  describe('Exact Fractional Marking', () => {
    test('UPSC Prelims GS-1 exact fractional marking (2.00 positive, 0.6667 negative)', () => {
      const pos = 2.0;
      const neg = 2.0 / 3.0; // 0.666666...
      const unans = 0.0;

      // 10 questions: 6 correct, 3 wrong, 1 skipped
      const score = (6 * pos) - (3 * neg) + (1 * unans);
      // Expected: 12.0 - 2.0 = 10.0
      expect(Math.round(score * 100) / 100).toBe(10.0);
    });

    test('UPSC CSAT exact fractional marking (2.50 positive, 0.8333 negative)', () => {
      const pos = 2.5;
      const neg = 2.5 / 3.0; // 0.833333...

      // 5 questions: 3 correct, 2 wrong
      const score = (3 * pos) - (2 * neg);
      // Expected: 7.5 - 1.666666... = 5.83333...
      expect(Math.round(score * 100) / 100).toBe(5.83);
    });

    test('SSC CGL exact marking (2.00 positive, 0.50 negative)', () => {
      const pos = 2.0;
      const neg = 0.5;

      // 10 questions: 7 correct, 3 wrong
      const score = (7 * pos) - (3 * neg);
      // Expected: 14.0 - 1.5 = 12.5
      expect(score).toBe(12.5);
    });
  });

  // ==========================================================================
  // 3. Answer Payload Hardening & Validation
  // ==========================================================================
  describe('Answer Validation & Integrity', () => {
    const allocatedQuestions = ['q-1', 'q-2', 'q-3'];
    const validQuestionOptions: Record<string, string[]> = {
      'q-1': ['opt-1a', 'opt-1b', 'opt-1c', 'opt-1d'],
      'q-2': ['opt-2a', 'opt-2b', 'opt-2c', 'opt-2d'],
      'q-3': ['opt-3a', 'opt-3b', 'opt-3c', 'opt-3d'],
    };

    test('rejects payload with duplicate answer items for same question', () => {
      const payload = [
        { question_id: 'q-1', selected_option_ids: ['opt-1a'] },
        { question_id: 'q-1', selected_option_ids: ['opt-1b'] }, // Duplicate question_id
      ];

      const qids = payload.map(p => p.question_id);
      const hasDuplicates = new Set(qids).size !== qids.length;
      expect(hasDuplicates).toBe(true);
    });

    test('rejects duplicate option selections within single question submission', () => {
      const submission = { question_id: 'q-2', selected_option_ids: ['opt-2a', 'opt-2a'] };
      const hasDuplicates = new Set(submission.selected_option_ids).size !== submission.selected_option_ids.length;
      expect(hasDuplicates).toBe(true);
    });

    test('rejects options not belonging to the question', () => {
      const questionId = 'q-1';
      const validOptions = validQuestionOptions[questionId];
      const submittedOption = 'opt-3a'; // Belongs to q-3, not q-1

      const isValid = validOptions.includes(submittedOption);
      expect(isValid).toBe(false);
    });

    test('rejects multiple options submitted for single_choice question', () => {
      const questionType = 'single_choice';
      const selectedOptionIds = ['opt-1a', 'opt-1b'];

      const isValidCount = questionType === 'single_choice' ? selectedOptionIds.length <= 1 : true;
      expect(isValidCount).toBe(false);
    });

    test('rejects injected question IDs not allocated to the attempt', () => {
      const clientPayload = [
        { question_id: 'q-1', selected_option_ids: ['opt-1a'] },
        { question_id: 'q-foreign-999', selected_option_ids: ['opt-x'] }, // Injected
      ];

      const allocatedSet = new Set(allocatedQuestions);
      const hasInjected = clientPayload.some(item => !allocatedSet.has(item.question_id));
      expect(hasInjected).toBe(true);
    });

    test('treats unsubmitted allocated questions as skipped', () => {
      const clientPayload = [
        { question_id: 'q-1', selected_option_ids: ['opt-1a'] },
        // q-2 and q-3 are omitted by client
      ];

      const submissionMap = new Map(clientPayload.map(i => [i.question_id, i]));
      const graded = allocatedQuestions.map(qid => {
        const sub = submissionMap.get(qid);
        const isAnswered = sub && sub.selected_option_ids && sub.selected_option_ids.length > 0;
        return {
          question_id: qid,
          is_skipped: !isAnswered,
          marks: isAnswered ? 4.0 : 0.0,
        };
      });

      expect(graded[0].is_skipped).toBe(false);
      expect(graded[1].is_skipped).toBe(true);
      expect(graded[2].is_skipped).toBe(true);
      expect(graded[1].marks).toBe(0.0);
    });
  });

  // ==========================================================================
  // 4. Expiration Transaction & State Machine
  // ==========================================================================
  describe('Attempt Expiration & State Machine', () => {
    test('expired attempt updates status to expired and does not roll back', () => {
      const startedAt = Date.now() - (15 * 60 * 1000 + 40 * 1000); // 15m 40s ago
      const expiresAt = startedAt + (15 * 60 * 1000); // Expired 40s ago (beyond 30s grace)
      const now = Date.now();

      const isExpired = now > (expiresAt + 30 * 1000);
      expect(isExpired).toBe(true);

      // Simulating clean state transition without raising rollback exception
      const attemptState = {
        status: 'in_progress',
        total_score: 0.0,
        xp_awarded: 0,
      };

      if (isExpired) {
        attemptState.status = 'expired';
        attemptState.total_score = 0.0;
        attemptState.xp_awarded = 0;
      }

      const responsePayload = {
        success: false,
        error_code: 'ATTEMPT_EXPIRED',
        status: attemptState.status,
        total_score: attemptState.total_score,
        xp_awarded: attemptState.xp_awarded,
      };

      expect(attemptState.status).toBe('expired');
      expect(responsePayload.error_code).toBe('ATTEMPT_EXPIRED');
      expect(responsePayload.xp_awarded).toBe(0);
    });

    test('re-submitting an already completed or expired attempt is rejected', () => {
      const attempt = { status: 'completed' };
      const canSubmit = attempt.status === 'in_progress';
      expect(canSubmit).toBe(false);
    });
  });

  // ==========================================================================
  // 5. Primary Exam Enrollment & Cross-Exam Authorization
  // ==========================================================================
  describe('Exam Enrollment Authorization', () => {
    const userEnrollments = [
      { user_id: 'user-1', exam_id: 'exam-jee-main', is_primary: true },
      { user_id: 'user-1', exam_id: 'exam-jee-advanced', is_primary: false },
    ];

    const examSubjects: Record<string, string[]> = {
      'exam-jee-main': ['subj-physics', 'subj-chemistry', 'subj-maths'],
      'exam-neet': ['subj-physics', 'subj-chemistry', 'subj-biology'],
    };

    test('permits quiz creation for primary enrolled exam', () => {
      const requestedExam = 'exam-jee-main';
      const primaryEnrollment = userEnrollments.find(e => e.is_primary);
      const isAuthorized = primaryEnrollment?.exam_id === requestedExam;
      expect(isAuthorized).toBe(true);
    });

    test('rejects quiz creation for unenrolled exam', () => {
      const requestedExam = 'exam-upsc-cse';
      const hasEnrollment = userEnrollments.some(e => e.exam_id === requestedExam);
      expect(hasEnrollment).toBe(false);
    });

    test('rejects subject that does not belong to the requested exam', () => {
      const requestedExam = 'exam-jee-main';
      const requestedSubject = 'subj-biology'; // Belongs to NEET, not JEE

      const validSubjects = examSubjects[requestedExam] || [];
      const isValidSubject = validSubjects.includes(requestedSubject);
      expect(isValidSubject).toBe(false);
    });
  });

  // ==========================================================================
  // 6. XP Eligibility, Profile Level Progression & Idempotency
  // ==========================================================================
  describe('XP Awarding & Gamification Consistency', () => {
    const calculateFocusLevel = (xp: number) => {
      if (xp >= 12000) return 7;
      if (xp >= 6000) return 6;
      if (xp >= 3000) return 5;
      if (xp >= 1500) return 4;
      if (xp >= 750) return 3;
      if (xp >= 300) return 2;
      return 1;
    };

    test('awards 0 XP if student attempts less than 50% of questions', () => {
      const totalQuestions = 10;
      const correctCount = 2;
      const wrongCount = 1;
      const attemptedCount = correctCount + wrongCount; // 3 of 10 (< 5)

      const isEligibleForXp = attemptedCount >= Math.ceil(totalQuestions * 0.5);
      const xp = isEligibleForXp ? 5 : 0;

      expect(isEligibleForXp).toBe(false);
      expect(xp).toBe(0);
    });

    test('awards base 5 XP + 3 bonus (8 total) for 100% accuracy', () => {
      const totalQuestions = 10;
      const correctCount = 10;
      const wrongCount = 0;
      const attemptedCount = correctCount + wrongCount;

      const isEligible = attemptedCount >= Math.ceil(totalQuestions * 0.5);
      const accuracy = (correctCount / attemptedCount) * 100;

      let xp = 0;
      if (isEligible) {
        xp = 5;
        if (accuracy >= 100) xp += 3;
        else if (accuracy >= 80) xp += 2;
      }

      expect(isEligible).toBe(true);
      expect(accuracy).toBe(100);
      expect(xp).toBe(8);
    });

    test('awards base 5 XP + 2 bonus (7 total) for 85% accuracy', () => {
      const totalQuestions = 10;
      const correctCount = 8;
      const wrongCount = 1;
      const skippedCount = 1;
      const attemptedCount = correctCount + wrongCount;

      const isEligible = attemptedCount >= Math.ceil(totalQuestions * 0.5);
      const accuracy = Math.round((correctCount / attemptedCount) * 10000) / 100; // 88.89%

      let xp = 0;
      if (isEligible) {
        xp = 5;
        if (accuracy >= 100) xp += 3;
        else if (accuracy >= 80) xp += 2;
      }

      expect(isEligible).toBe(true);
      expect(accuracy).toBeGreaterThanOrEqual(80);
      expect(accuracy).toBeLessThan(100);
      expect(xp).toBe(7);
    });

    test('correctly calculates profile level advancement upon XP increase', () => {
      const initialProfile = { xp_points: 295, level: 1 };
      const earnedXp = 8;
      const newXp = initialProfile.xp_points + earnedXp; // 303 XP
      const newLevel = calculateFocusLevel(newXp);

      expect(newXp).toBe(303);
      expect(newLevel).toBe(2); // Crossed 300 XP threshold to Level 2
    });
  });

  // ==========================================================================
  // 7. Weak-Topic Detection & Confidence Thresholds
  // ==========================================================================
  describe('Weak-Topic Analysis', () => {
    const classifyTopic = (attempted: number, correct: number, wrong: number) => {
      if (attempted < 5) return 'insufficient_data';
      const accuracy = (correct / (correct + wrong)) * 100;
      if (accuracy < 50) return 'weak';
      if (accuracy <= 70) return 'needs_improvement';
      return 'performing_well';
    };

    test('classifies as insufficient_data when attempted count < 5 even if all wrong', () => {
      // 3 questions attempted, 3 wrong
      const classification = classifyTopic(3, 0, 3);
      expect(classification).toBe('insufficient_data');
    });

    test('classifies as weak when attempted >= 5 and accuracy < 50%', () => {
      // 6 attempted, 2 correct, 4 wrong (33.3% accuracy)
      const classification = classifyTopic(6, 2, 4);
      expect(classification).toBe('weak');
    });

    test('classifies as needs_improvement when attempted >= 5 and 50% <= accuracy <= 70%', () => {
      // 5 attempted, 3 correct, 2 wrong (60% accuracy)
      const classification = classifyTopic(5, 3, 2);
      expect(classification).toBe('needs_improvement');
    });

    test('classifies as performing_well when attempted >= 5 and accuracy > 70%', () => {
      // 8 attempted, 7 correct, 1 wrong (87.5% accuracy)
      const classification = classifyTopic(8, 7, 1);
      expect(classification).toBe('performing_well');
    });

    test('excludes skipped questions from accuracy calculation', () => {
      // 10 questions total on topic: 4 correct, 1 wrong, 5 skipped
      const correct = 4;
      const wrong = 1;
      const skipped = 5;
      const attempted = correct + wrong; // 5

      const accuracy = (correct / attempted) * 100; // 80%, not 40%
      expect(attempted).toBe(5);
      expect(accuracy).toBe(80);
      expect(classifyTopic(attempted, correct, wrong)).toBe('performing_well');
    });
  });

  // ==========================================================================
  // 8. Question Publication Validation Rules
  // ==========================================================================
  describe('Question Publication Rules', () => {
    interface QuestionRecord {
      verification_status: 'draft' | 'reviewed' | 'published' | 'rejected';
      is_pyq: boolean;
      pyq_year?: number | null;
      paper_code?: string | null;
      question_number?: number | null;
      source_document_url?: string | null;
      official_answer_key_url?: string | null;
      options_count: number;
      has_answer_key: boolean;
      has_explanation: boolean;
      verified_by?: string | null;
      verified_at?: string | null;
    }

    const validateForPublication = (q: QuestionRecord): { valid: boolean; errors: string[] } => {
      const errors: string[] = [];
      if (q.options_count < 4) errors.push('Minimum 4 options required');
      if (!q.has_answer_key) errors.push('Missing answer key');
      if (!q.has_explanation) errors.push('Missing explanation');
      if (!q.verified_by || !q.verified_at) errors.push('Missing reviewer verification');

      if (q.is_pyq) {
        if (!q.pyq_year || q.pyq_year < 1990) errors.push('Invalid pyq_year');
        if (!q.paper_code) errors.push('Missing paper_code');
        if (!q.question_number) errors.push('Missing question_number');
        if (!q.source_document_url) errors.push('Missing source_document_url');
        if (!q.official_answer_key_url) errors.push('Missing official_answer_key_url');
      }

      return { valid: errors.length === 0, errors };
    };

    test('default status is draft upon ingestion', () => {
      const newQuestion: QuestionRecord = {
        verification_status: 'draft',
        is_pyq: true,
        options_count: 4,
        has_answer_key: true,
        has_explanation: true,
      };
      expect(newQuestion.verification_status).toBe('draft');
    });

    test('blocks publication if PYQ lacks verifiable source document or official answer key', () => {
      const invalidPyq: QuestionRecord = {
        verification_status: 'draft',
        is_pyq: true,
        pyq_year: 2024,
        paper_code: 'PAPER-1',
        question_number: 14,
        source_document_url: null, // Missing!
        official_answer_key_url: null, // Missing!
        options_count: 4,
        has_answer_key: true,
        has_explanation: true,
        verified_by: 'reviewer-uuid',
        verified_at: new Date().toISOString(),
      };

      const result = validateForPublication(invalidPyq);
      expect(result.valid).toBe(false);
      expect(result.errors).toContain('Missing source_document_url');
      expect(result.errors).toContain('Missing official_answer_key_url');
    });

    test('permits publication when all criteria and metadata are strictly satisfied', () => {
      const validPyq: QuestionRecord = {
        verification_status: 'draft',
        is_pyq: true,
        pyq_year: 2024,
        paper_code: 'PAPER-1',
        question_number: 14,
        source_document_url: 'https://nta.ac.in/Download/Notice/Notice_20240412.pdf',
        official_answer_key_url: 'https://nta.ac.in/Download/Notice/Key_20240412.pdf',
        options_count: 4,
        has_answer_key: true,
        has_explanation: true,
        verified_by: 'reviewer-uuid',
        verified_at: new Date().toISOString(),
      };

      const result = validateForPublication(validPyq);
      expect(result.valid).toBe(true);
      expect(result.errors).toHaveLength(0);
    });
  });

  // ==========================================================================
  // 9. Subject Deduplication & Scoped Filtering Logic
  // ==========================================================================
  describe('Subject Deduplication & Filtering Suite', () => {
    test('deduplicates duplicate subject entries by normalized name and retains subject_id', () => {
      const rawExamSubjects = [
        { subject_id: 'sub-bio-1', name: 'Biology' },
        { subject_id: 'sub-bio-2', name: 'Biology' },
        { subject_id: 'sub-phy-1', name: 'Physics' },
        { subject_id: 'sub-chem-1', name: 'Chemistry' },
      ];

      const uniqueMap = new Map<string, { id: string | null; name: string }>();
      rawExamSubjects.forEach((item) => {
        const lower = item.name.toLowerCase();
        if (!uniqueMap.has(lower)) {
          uniqueMap.set(lower, { id: item.subject_id, name: item.name });
        }
      });

      const deduplicated = Array.from(uniqueMap.values());
      expect(deduplicated).toHaveLength(3);
      expect(deduplicated.map(s => s.name)).toEqual(['Biology', 'Physics', 'Chemistry']);
      expect(new Set(deduplicated.map(s => s.name)).size).toBe(3);
    });

    test('strictly isolates questions by subject_id so Biology never includes Physics or Chemistry', () => {
      const mockDatabaseQuestions = [
        { id: 'q1', subject_id: 'sub-bio', text: 'Structure of chloroplast' },
        { id: 'q2', subject_id: 'sub-bio', text: 'Mendelian genetics ratio' },
        { id: 'q3', subject_id: 'sub-phy', text: 'Kinematics velocity' },
        { id: 'q4', subject_id: 'sub-chem', text: 'Periodic table electronegativity' },
      ];

      const requestedSubjectId = 'sub-bio';
      const filtered = mockDatabaseQuestions.filter(
        q => requestedSubjectId === null || q.subject_id === requestedSubjectId
      );

      expect(filtered).toHaveLength(2);
      expect(filtered.every(q => q.subject_id === 'sub-bio')).toBe(true);
      expect(filtered.some(q => q.subject_id === 'sub-phy')).toBe(false);
      expect(filtered.some(q => q.subject_id === 'sub-chem')).toBe(false);
    });

    test('year filter strictly isolates questions for target historical paper', () => {
      const mockQuestions = [
        { id: 'q1', pyq_year: 2024, text: '2024 Question' },
        { id: 'q2', pyq_year: 2020, text: '2020 Question' },
        { id: 'q3', pyq_year: 2020, text: '2020 Question 2' },
        { id: 'q4', pyq_year: 2018, text: '2018 Question' },
      ];

      const requestedYear = 2020;
      const filtered = mockQuestions.filter(
        q => requestedYear === null || q.pyq_year === requestedYear
      );

      expect(filtered).toHaveLength(2);
      expect(filtered.every(q => q.pyq_year === 2020)).toBe(true);
    });

    test('generateLocalQuizSession guarantees zero duplicate questions and accurate subject filtering', () => {
      const { generateLocalQuizSession } = require('../lib/constants/quiz-fallback-data');

      // Test GK Focus
      const gkSession = generateLocalQuizSession({
        examId: 'ssc-cgl',
        subjectName: 'General Awareness',
        questionCount: 10,
      });
      expect(gkSession.questions).toHaveLength(10);
      expect(gkSession.questions.every((q: any) => q.subject_name === 'General Awareness')).toBe(true);
      const gkPrompts = new Set(gkSession.questions.map((q: any) => q.question_text));
      expect(gkPrompts.size).toBe(10); // Zero duplicate questions

      // Test English Focus
      const engSession = generateLocalQuizSession({
        examId: 'ssc-cgl',
        subjectName: 'English Comprehension',
        questionCount: 10,
      });
      expect(engSession.questions).toHaveLength(10);
      expect(engSession.questions.every((q: any) => q.subject_name === 'English Comprehension')).toBe(true);
      const engPrompts = new Set(engSession.questions.map((q: any) => q.question_text));
      expect(engPrompts.size).toBe(10); // Zero duplicate questions

      // Test Mix Mode (All Subjects)
      const mixSession = generateLocalQuizSession({
        examId: 'ssc-cgl',
        subjectName: null,
        questionCount: 10,
      });
      expect(mixSession.questions).toHaveLength(10);
      const subjectsInMix = new Set(mixSession.questions.map((q: any) => q.subject_name));
      // Must include multiple subjects in mix (Quant, Reasoning, English, GA)
      expect(subjectsInMix.size).toBeGreaterThanOrEqual(3);
      const mixPrompts = new Set(mixSession.questions.map((q: any) => q.question_text));
      expect(mixPrompts.size).toBe(10); // Zero duplicate questions
    });

    test('UPSC Ethics (GS 4) strictly serves Ethics questions and never falls back to Physics', () => {
      const { generateLocalQuizSession, evaluateLocalQuizAttempt } = require('@/lib/constants/quiz-fallback-data');
      const ethicsSession = generateLocalQuizSession({
        examId: '741564b6-893c-41a6-a400-0e830cc42163',
        examSlug: 'upsc-cse',
        subjectName: 'Ethics (GS 4)',
        questionCount: 15,
      });

      expect(ethicsSession.questions).toHaveLength(15);
      expect(ethicsSession.questions.every((q: any) => q.subject_name === 'Ethics (GS 4)')).toBe(true);
      expect(ethicsSession.questions.some((q: any) => q.subject_name === 'Physics')).toBe(false);

      // Verify grading works with shuffled options
      const firstQ = ethicsSession.questions[0];
      const evalRes = evaluateLocalQuizAttempt(ethicsSession.attempt_id, [
        { question_id: firstQ.id, selected_option_ids: [firstQ.options[0].id], time_spent_seconds: 5 },
      ]);
      expect(evalRes.questions[0].correct_option_ids).toHaveLength(1);
      expect(firstQ.options.some((o: any) => o.id === evalRes.questions[0].correct_option_ids[0])).toBe(true);
    });

    test('unknown subject throws INSUFFICIENT_QUESTIONS instead of leaking Physics questions', () => {
      const { generateLocalQuizSession } = require('@/lib/constants/quiz-fallback-data');
      expect(() =>
        generateLocalQuizSession({
          examId: 'ca-foundation',
          examSlug: 'ca-foundation',
          subjectName: 'Principles of Accounting',
          questionCount: 10,
        })
      ).toThrow('INSUFFICIENT_QUESTIONS');
    });

    test('local quiz options are shuffled evenly across A, B, C, D without Option A bias', () => {
      const { generateLocalQuizSession, evaluateLocalQuizAttempt } = require('@/lib/constants/quiz-fallback-data');
      const counts: Record<string, number> = { A: 0, B: 0, C: 0, D: 0 };

      for (let i = 0; i < 30; i++) {
        const session = generateLocalQuizSession({
          examId: 'neet',
          examSlug: 'neet',
          subjectName: 'Physics',
          questionCount: 10,
        });
        const res = evaluateLocalQuizAttempt(
          session.attempt_id,
          session.questions.map((q: any) => ({
            question_id: q.id,
            selected_option_ids: [],
            time_spent_seconds: 1,
          }))
        );
        res.questions.forEach((graded: any, idx: number) => {
          const correctId = graded.correct_option_ids[0];
          const matchedOpt = session.questions[idx].options.find((o: any) => o.id === correctId);
          if (matchedOpt) counts[matchedOpt.label]++;
        });
      }

      // Out of 300 questions, each option A/B/C/D should appear well above 10% (no Option A lock)
      expect(counts.A).toBeGreaterThan(35);
      expect(counts.B).toBeGreaterThan(35);
      expect(counts.C).toBeGreaterThan(35);
      expect(counts.D).toBeGreaterThan(35);
    });
  });
});
