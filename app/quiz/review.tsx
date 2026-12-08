import React, { useState, useMemo } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  ScrollView,
  Linking,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter, useLocalSearchParams } from 'expo-router';
import {
  ArrowLeft,
  CheckCircle2,
  XCircle,
  HelpCircle,
  ExternalLink,
  BookOpen,
} from 'lucide-react-native';
import { COLORS, SPACING, RADIUS, TYPOGRAPHY } from '@/constants/theme';
import { useQuizStore } from '@/lib/store/quiz.store';

type ReviewFilter = 'all' | 'incorrect' | 'skipped' | 'correct';

export default function QuizReviewScreen() {
  const router = useRouter();
  const params = useLocalSearchParams<{ filter?: string }>();
  const { lastResult, lastReviewQuestions } = useQuizStore();

  const initialFilter: ReviewFilter =
    params.filter === 'incorrect' ||
    params.filter === 'skipped' ||
    params.filter === 'correct'
      ? params.filter
      : 'all';

  const [filter, setFilter] = useState<ReviewFilter>(initialFilter);

  // Declared before early return to obey React Rules of Hooks
  const filteredQuestions = useMemo(() => {
    if (!lastResult?.questions) return [];
    const questions = lastResult.questions;
    if (filter === 'correct') {
      return questions.filter((q) => q.is_correct);
    }
    if (filter === 'incorrect') {
      return questions.filter((q) => !q.is_correct && !q.is_skipped);
    }
    if (filter === 'skipped') {
      return questions.filter((q) => q.is_skipped);
    }
    return questions;
  }, [lastResult?.questions, filter]);

  if (!lastResult) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.centerContainer}>
          <Text style={styles.emptyText}>No assessment review available.</Text>
          <TouchableOpacity style={styles.backCta} onPress={() => router.replace('/quiz')}>
            <Text style={styles.backCtaText}>Go to Quiz Hub</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  const { questions } = lastResult;

  return (
    <SafeAreaView style={styles.container}>
      {/* Header */}
      <View style={styles.header}>
        <TouchableOpacity onPress={() => router.back()} style={styles.backButton} activeOpacity={0.7}>
          <ArrowLeft size={20} color="#17172A" />
        </TouchableOpacity>
        <View style={styles.headerTitleWrap}>
          <Text style={styles.headerTitle}>Detailed Solutions</Text>
          <Text style={styles.headerSubtitle}>
            {questions.length} QUESTIONS GRADED
          </Text>
        </View>
        <View style={{ width: 40 }} />
      </View>

      {/* Filter Tabs */}
      <View style={styles.filterRow}>
        {(['all', 'incorrect', 'skipped', 'correct'] as ReviewFilter[]).map((f) => {
          const isSelected = filter === f;
          return (
            <TouchableOpacity
              key={f}
              style={[styles.filterPill, isSelected && styles.filterPillActive]}
              onPress={() => setFilter(f)}
            >
              <Text style={[styles.filterPillText, isSelected && styles.filterPillTextActive]}>
                {f.toUpperCase()}
              </Text>
            </TouchableOpacity>
          );
        })}
      </View>

      {/* Questions Review List */}
      <ScrollView contentContainerStyle={styles.scrollContent} showsVerticalScrollIndicator={false}>
        {filteredQuestions.map((q) => {
          const isCorrect = q.is_correct;
          const isSkipped = q.is_skipped;
          const isWrong = !isCorrect && !isSkipped;
          const questionMeta = lastReviewQuestions?.find((item) => item.id === q.question_id);

          const rawText = questionMeta?.question_text || '';
          const leadingTagMatch = rawText.match(/^\s*\[([^\]]+)\]\s*([\s\S]*)$/);
          const cleanQuestionText = leadingTagMatch ? leadingTagMatch[2].trim() : rawText;

          const selectedLabels =
            questionMeta?.options
              ?.filter((o) => q.selected_option_ids?.includes(o.id))
              .map((o) => o.label)
              .join(', ') || '';
          const correctLabels =
            questionMeta?.options
              ?.filter((o) => q.correct_option_ids?.includes(o.id))
              .map((o) => o.label)
              .join(', ') || '';

          return (
            <View key={q.question_id} style={styles.questionCard}>
              {/* Question Header */}
              <View style={styles.cardHeader}>
                <View style={styles.statusBadgeRow}>
                  {isCorrect && (
                    <View style={[styles.statusBadge, { backgroundColor: COLORS.mintSoft }]}>
                      <CheckCircle2 size={14} color={COLORS.mint} />
                      <Text style={[styles.statusBadgeText, { color: COLORS.mint }]}>CORRECT</Text>
                    </View>
                  )}
                  {isWrong && (
                    <View style={[styles.statusBadge, { backgroundColor: COLORS.coralSoft }]}>
                      <XCircle size={14} color={COLORS.coral} />
                      <Text style={[styles.statusBadgeText, { color: COLORS.coral }]}>INCORRECT</Text>
                    </View>
                  )}
                  {isSkipped && (
                    <View style={[styles.statusBadge, { backgroundColor: COLORS.border }]}>
                      <HelpCircle size={14} color={COLORS.t2} />
                      <Text style={[styles.statusBadgeText, { color: COLORS.t2 }]}>SKIPPED</Text>
                    </View>
                  )}
                  <Text style={styles.questionOrderText}>Q{q.question_order}</Text>
                </View>

                <View style={styles.scoreBadge}>
                  <Text
                    style={[
                      styles.scoreText,
                      q.marks_awarded > 0
                        ? { color: COLORS.mint }
                        : q.marks_awarded < 0
                        ? { color: COLORS.coral }
                        : { color: COLORS.t2 },
                    ]}
                  >
                    {q.marks_awarded > 0 ? `+${q.marks_awarded}` : q.marks_awarded} marks
                  </Text>
                </View>
              </View>

              {/* Subject & Question Text */}
              {questionMeta?.subject_name && (
                <Text style={styles.reviewSubjectEyebrow}>
                  {questionMeta.subject_name.toUpperCase()}
                  {questionMeta.pyq_year ? ` · ${questionMeta.pyq_year}` : ''}
                </Text>
              )}
              {cleanQuestionText ? (
                <Text style={styles.reviewQuestionText}>{cleanQuestionText}</Text>
              ) : null}

              {/* MCQ Options Breakdown (Your Answer vs Correct Answer) */}
              {q.numerical_answer === null && questionMeta?.options && questionMeta.options.length > 0 && (
                <View style={styles.reviewOptionsList}>
                  {questionMeta.options.map((opt) => {
                    const isOptCorrect = q.correct_option_ids?.includes(opt.id);
                    const isOptSelected = q.selected_option_ids?.includes(opt.id);
                    const isOptWrongSelection = isOptSelected && !isOptCorrect;

                    return (
                      <View
                        key={opt.id}
                        style={[
                          styles.reviewOptionRow,
                          isOptCorrect && styles.reviewOptionCorrect,
                          isOptWrongSelection && styles.reviewOptionWrong,
                        ]}
                      >
                        <View
                          style={[
                            styles.reviewOptionBadge,
                            isOptCorrect && styles.reviewOptionBadgeCorrect,
                            isOptWrongSelection && styles.reviewOptionBadgeWrong,
                          ]}
                        >
                          <Text
                            style={[
                              styles.reviewOptionBadgeText,
                              (isOptCorrect || isOptWrongSelection) && { color: '#FFFFFF' },
                            ]}
                          >
                            {opt.label}
                          </Text>
                        </View>
                        <Text
                          style={[
                            styles.reviewOptionText,
                            isOptCorrect && styles.reviewOptionTextBold,
                          ]}
                        >
                          {opt.text}
                        </Text>
                        {isOptCorrect && (
                          <View style={styles.optionTagCorrect}>
                            <CheckCircle2 size={13} color={COLORS.mint} />
                            <Text style={styles.optionTagCorrectText}>Correct</Text>
                          </View>
                        )}
                        {isOptWrongSelection && (
                          <View style={styles.optionTagWrong}>
                            <XCircle size={13} color={COLORS.coral} />
                            <Text style={styles.optionTagWrongText}>Yours</Text>
                          </View>
                        )}
                      </View>
                    );
                  })}
                </View>
              )}

              {/* Quick Answer Key Summary for MCQ (especially helpful if options missing) */}
              {q.numerical_answer === null && (correctLabels || selectedLabels || isSkipped) && (
                <View style={styles.numericalComparisonBox}>
                  <View style={styles.comparisonItem}>
                    <Text style={styles.comparisonLabel}>Your Answer</Text>
                    <Text
                      style={[
                        styles.comparisonValue,
                        isCorrect
                          ? { color: COLORS.mint }
                          : isSkipped
                          ? { color: COLORS.t2 }
                          : { color: COLORS.coral },
                      ]}
                    >
                      {isSkipped ? 'Skipped' : selectedLabels ? `Option ${selectedLabels}` : 'Answered'}
                    </Text>
                  </View>
                  <View style={styles.comparisonItem}>
                    <Text style={styles.comparisonLabel}>Correct Answer</Text>
                    <Text style={[styles.comparisonValue, { color: COLORS.mint }]}>
                      {correctLabels ? `Option ${correctLabels}` : 'See Explanation'}
                    </Text>
                  </View>
                </View>
              )}

              {/* Numerical Response Breakdown */}
              {q.numerical_answer !== null ? (
                <View style={styles.numericalComparisonBox}>
                  <View style={styles.comparisonItem}>
                    <Text style={styles.comparisonLabel}>Your Response:</Text>
                    <Text
                      style={[
                        styles.comparisonValue,
                        isCorrect ? { color: COLORS.mint } : { color: COLORS.coral },
                      ]}
                    >
                      {q.numerical_response !== null ? q.numerical_response : 'Not Answered'}
                    </Text>
                  </View>
                  <View style={styles.comparisonItem}>
                    <Text style={styles.comparisonLabel}>Official Key:</Text>
                    <Text style={[styles.comparisonValue, { color: COLORS.mint }]}>
                      {q.numerical_answer}
                    </Text>
                  </View>
                </View>
              ) : null}

              {/* Official Solution & Explanation Box */}
              {q.explanation ? (
                <View style={styles.explanationBox}>
                  <View style={styles.explanationHeader}>
                    <BookOpen size={16} color={COLORS.violet} />
                    <Text style={styles.explanationTitle}>Explanation & Revision Notes</Text>
                  </View>
                  <Text style={styles.explanationBody}>{q.explanation}</Text>

                  {q.reference_solution_url && (
                    <TouchableOpacity
                      style={styles.referenceLink}
                      onPress={() => Linking.openURL(q.reference_solution_url!)}
                    >
                      <Text style={styles.referenceLinkText}>View Official Master Key Document</Text>
                      <ExternalLink size={14} color={COLORS.violet} />
                    </TouchableOpacity>
                  )}
                </View>
              ) : null}
            </View>
          );
        })}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.bg,
  },
  centerContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: SPACING.xl,
  },
  emptyText: {
    fontSize: TYPOGRAPHY.sizes.md,
    color: COLORS.t2,
    marginBottom: SPACING.md,
  },
  backCta: {
    backgroundColor: COLORS.violet,
    paddingHorizontal: SPACING.lg,
    paddingVertical: SPACING.sm + 2,
    borderRadius: RADIUS.md,
  },
  backCtaText: {
    color: COLORS.surface,
    fontWeight: 'bold',
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 20,
    paddingTop: 8,
    paddingBottom: 14,
  },
  backButton: {
    width: 40,
    height: 40,
    borderRadius: 20,
    backgroundColor: '#FFFFFF',
    borderWidth: 1,
    borderColor: '#E8E7E3',
    alignItems: 'center',
    justifyContent: 'center',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.04,
    shadowRadius: 3,
    elevation: 1,
  },
  headerTitleWrap: {
    alignItems: 'center',
  },
  headerTitle: {
    fontSize: 20,
    fontFamily: 'Outfit-Bold',
    color: '#17172A',
    letterSpacing: -0.3,
  },
  headerSubtitle: {
    fontSize: 10,
    color: '#5B4FE8',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
    letterSpacing: 0.9,
    marginTop: 1,
  },
  filterRow: {
    flexDirection: 'row',
    paddingHorizontal: 20,
    paddingVertical: 10,
    gap: 8,
  },
  filterPill: {
    flex: 1,
    alignItems: 'center',
    paddingVertical: 8,
    borderRadius: 18,
    backgroundColor: '#FFFFFF',
    borderWidth: 1,
    borderColor: '#E8E7E3',
  },
  filterPillActive: {
    backgroundColor: '#17172A',
    borderColor: '#17172A',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.12,
    shadowRadius: 4,
    elevation: 2,
  },
  filterPillText: {
    fontSize: 11,
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
    color: '#7E8098',
    letterSpacing: 0.4,
  },
  filterPillTextActive: {
    color: '#FFFFFF',
  },
  scrollContent: {
    paddingHorizontal: 20,
    paddingBottom: 48,
    gap: 16,
  },
  questionCard: {
    backgroundColor: '#FFFFFF',
    borderRadius: 20,
    padding: 20,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.04,
    shadowRadius: 8,
    elevation: 2,
  },
  cardHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: SPACING.md,
  },
  statusBadgeRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.sm,
  },
  statusBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: SPACING.sm,
    paddingVertical: 2,
    borderRadius: RADIUS.sm,
    gap: 4,
  },
  statusBadgeText: {
    fontSize: 10,
    fontWeight: 'bold',
  },
  questionOrderText: {
    fontSize: TYPOGRAPHY.sizes.xs,
    fontWeight: 'bold',
    color: COLORS.t2,
  },
  scoreBadge: {
    backgroundColor: COLORS.bg,
    paddingHorizontal: SPACING.sm,
    paddingVertical: 2,
    borderRadius: RADIUS.sm,
  },
  scoreText: {
    fontSize: TYPOGRAPHY.sizes.xs,
    fontFamily: TYPOGRAPHY.fonts.mono,
    fontWeight: 'bold',
  },
  reviewSubjectEyebrow: {
    fontSize: 10.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.violet,
    letterSpacing: 0.8,
    marginBottom: 6,
  },
  reviewQuestionText: {
    fontSize: 15,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t1,
    lineHeight: 22.5,
    marginBottom: 14,
  },
  reviewOptionsList: {
    gap: 8,
    marginBottom: 14,
  },
  reviewOptionRow: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: COLORS.bg,
    borderWidth: 1,
    borderColor: COLORS.border,
    borderRadius: 12,
    paddingHorizontal: 12,
    paddingVertical: 10,
    gap: 10,
  },
  reviewOptionCorrect: {
    backgroundColor: COLORS.mintSoft,
    borderColor: '#A7E8D8',
  },
  reviewOptionWrong: {
    backgroundColor: COLORS.coralSoft,
    borderColor: '#F5C2C2',
  },
  reviewOptionBadge: {
    width: 26,
    height: 26,
    borderRadius: 8,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.border,
    alignItems: 'center',
    justifyContent: 'center',
  },
  reviewOptionBadgeCorrect: {
    backgroundColor: COLORS.mint,
    borderColor: COLORS.mint,
  },
  reviewOptionBadgeWrong: {
    backgroundColor: COLORS.coral,
    borderColor: COLORS.coral,
  },
  reviewOptionBadgeText: {
    fontSize: 11.5,
    fontFamily: 'Outfit-Bold',
    color: COLORS.t2,
  },
  reviewOptionText: {
    flex: 1,
    fontSize: 13.5,
    fontFamily: 'DMSans',
    color: COLORS.t1,
    lineHeight: 19,
  },
  reviewOptionTextBold: {
    fontFamily: 'DMSans-Bold',
  },
  optionTagCorrect: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
  },
  optionTagCorrectText: {
    fontSize: 10.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.mint,
  },
  optionTagWrong: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
  },
  optionTagWrongText: {
    fontSize: 10.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.coral,
  },
  numericalComparisonBox: {
    flexDirection: 'row',
    backgroundColor: COLORS.bg,
    borderRadius: RADIUS.md,
    padding: SPACING.md,
    marginBottom: SPACING.md,
    justifyContent: 'space-around',
  },
  comparisonItem: {
    alignItems: 'center',
  },
  comparisonLabel: {
    fontSize: TYPOGRAPHY.sizes.xs,
    color: COLORS.t2,
    marginBottom: 2,
  },
  comparisonValue: {
    fontSize: TYPOGRAPHY.sizes.md,
    fontFamily: TYPOGRAPHY.fonts.mono,
    fontWeight: 'bold',
  },
  explanationBox: {
    backgroundColor: COLORS.violetSoft,
    borderRadius: RADIUS.md,
    padding: SPACING.md,
    borderWidth: 1,
    borderColor: 'rgba(91, 79, 232, 0.15)',
  },
  explanationHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: SPACING.xs,
    gap: SPACING.xs,
  },
  explanationTitle: {
    fontSize: TYPOGRAPHY.sizes.xs,
    fontWeight: 'bold',
    color: COLORS.violet,
  },
  explanationBody: {
    fontSize: TYPOGRAPHY.sizes.sm,
    color: COLORS.t1,
    lineHeight: 20,
  },
  referenceLink: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: SPACING.sm,
    gap: 4,
  },
  referenceLinkText: {
    fontSize: TYPOGRAPHY.sizes.xs,
    color: COLORS.violet,
    fontWeight: '600',
  },
});
