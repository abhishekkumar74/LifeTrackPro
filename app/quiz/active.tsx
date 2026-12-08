import React, { useState, useEffect, useRef, useMemo } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  ScrollView,
  TextInput,
  Modal,
  Alert,
  ActivityIndicator,
} from 'react-native';
import { SafeAreaView, useSafeAreaInsets } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import {
  Clock,
  Bookmark,
  ChevronLeft,
  ChevronRight,
  Send,
  X,
  AlertTriangle,
  CheckCircle2,
  Check,
  LayoutGrid,
  Award,
  RotateCcw,
} from 'lucide-react-native';
import * as Haptics from 'expo-haptics';
import { COLORS, SHADOWS } from '@/constants/theme';
import { useQuizStore } from '@/lib/store/quiz.store';
import { useAuthStore } from '@/lib/store/auth.store';
import { useSubmitQuizMutation, useAbandonQuizMutation } from '@/lib/hooks/use-quiz';
import { AdBanner } from '@/components/ads';

type PaletteFilter = 'all' | 'answered' | 'review' | 'unanswered';

// Memoized banner wrapper so 1-second timer ticks and question changes do not re-render or reload the ad
const QuizBottomBanner = React.memo(() => {
  const isPremium = useAuthStore((s) => s.profile?.is_premium ?? false);
  if (isPremium) return null;
  return <AdBanner style={styles.quizBannerContainer} />;
});

export default function ActiveQuizScreen() {
  const router = useRouter();
  const insets = useSafeAreaInsets();

  const {
    session,
    currentQuestionIndex,
    answers,
    selectOption,
    setNumericalResponse,
    toggleMarkForReview,
    recordTimeSpent,
    nextQuestion,
    prevQuestion,
    goToQuestion,
    prepareSubmissionPayload,
  } = useQuizStore();

  const submitMutation = useSubmitQuizMutation();
  const abandonMutation = useAbandonQuizMutation();

  const [showSubmitModal, setShowSubmitModal] = useState<boolean>(false);
  const [showQuestionPalette, setShowQuestionPalette] = useState<boolean>(false);
  const [paletteFilter, setPaletteFilter] = useState<PaletteFilter>('all');
  const [remainingSeconds, setRemainingSeconds] = useState<number>(() => {
    if (!session?.expires_at) return 0;
    return Math.max(0, Math.floor((new Date(session.expires_at).getTime() - Date.now()) / 1000));
  });

  const timerRef = useRef<NodeJS.Timeout | null>(null);
  const paletteScrollRef = useRef<ScrollView | null>(null);

  // Fallback if no active session
  useEffect(() => {
    if (!session) {
      router.replace('/quiz');
    }
  }, [session]);

  // Wall-clock authoritative countdown timer
  useEffect(() => {
    if (!session?.expires_at) return;

    timerRef.current = setInterval(() => {
      const remaining = Math.max(
        0,
        Math.floor((new Date(session.expires_at).getTime() - Date.now()) / 1000)
      );
      setRemainingSeconds(remaining);

      // Track time spent on current question
      const currentQ = session.questions[currentQuestionIndex];
      if (currentQ) {
        recordTimeSpent(currentQ.id, 1);
      }

      // Auto-submit upon expiration
      if (remaining === 0) {
        if (timerRef.current) clearInterval(timerRef.current);
        handleForceSubmitExpired();
      }
    }, 1000);

    return () => {
      if (timerRef.current) clearInterval(timerRef.current);
    };
  }, [session?.expires_at, currentQuestionIndex]);

  // Auto-scroll inline question palette when question index changes
  useEffect(() => {
    if (paletteScrollRef.current) {
      const targetOffset = Math.max(0, currentQuestionIndex * 46 - 120);
      paletteScrollRef.current.scrollTo({ x: targetOffset, animated: true });
    }
  }, [currentQuestionIndex]);

  // Handle auto-submission when timer expires
  const handleForceSubmitExpired = async () => {
    if (!session) return;
    try {
      const payload = prepareSubmissionPayload();
      await submitMutation.mutateAsync({
        attemptId: session.attempt_id,
        answers: payload,
      });
      router.replace('/quiz/result');
    } catch {
      router.replace('/quiz');
    }
  };

  // Submit assessment handler
  const handleConfirmSubmit = async () => {
    if (!session) return;
    try {
      const payload = prepareSubmissionPayload();
      await submitMutation.mutateAsync({
        attemptId: session.attempt_id,
        answers: payload,
      });
      setShowSubmitModal(false);
      router.replace('/quiz/result');
    } catch (err: any) {
      Alert.alert('Submission Error', err.message || 'Could not submit your attempt.');
    }
  };

  // Abandon attempt handler
  const handleAbandonPress = () => {
    Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
    Alert.alert(
      'Abandon Assessment?',
      'Are you sure you want to exit? Your progress will be discarded and zero XP will be awarded.',
      [
        { text: 'Resume Test', style: 'cancel' },
        {
          text: 'Abandon',
          style: 'destructive',
          onPress: async () => {
            if (session) {
              await abandonMutation.mutateAsync(session.attempt_id);
            }
            router.replace('/quiz');
          },
        },
      ]
    );
  };

  // Filtered palette questions (Must be declared before early return to obey Rules of Hooks)
  const filteredPaletteQuestions = useMemo(() => {
    if (!session) return [];
    return session.questions.map((q, idx) => ({ q, idx })).filter(({ q }) => {
      const ans = answers[q.id];
      const isAns =
        ans &&
        (ans.selectedOptionIds.length > 0 ||
          Boolean(ans.numericalResponse && ans.numericalResponse.trim() !== ''));
      const isRev = Boolean(ans?.isMarkedForReview);

      if (paletteFilter === 'answered') return isAns;
      if (paletteFilter === 'review') return isRev;
      if (paletteFilter === 'unanswered') return !isAns;
      return true;
    });
  }, [session, answers, paletteFilter]);

  if (!session) {
    return null;
  }

  const currentQ = session.questions[currentQuestionIndex];
  const totalQuestions = session.questions.length;
  const currentAnswer = answers[currentQ.id] || {
    selectedOptionIds: [],
    numericalResponse: '',
    isMarkedForReview: false,
    timeSpentSeconds: 0,
  };

  // Timer display helper (MM:SS)
  const formatTime = (secs: number) => {
    const mins = Math.floor(secs / 60);
    const s = secs % 60;
    return `${mins.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  };

  // Stats for submission modal and palette
  const answeredCount = Object.values(answers).filter(
    (a) => a.selectedOptionIds.length > 0 || (a.numericalResponse && a.numericalResponse.trim() !== '')
  ).length;
  const reviewCount = Object.values(answers).filter((a) => a.isMarkedForReview).length;
  const skippedCount = totalQuestions - answeredCount;
  const isCurrentAnswered =
    currentAnswer.selectedOptionIds.length > 0 ||
    Boolean(currentAnswer.numericalResponse && currentAnswer.numericalResponse.trim() !== '');

  // Clear answer handler
  const handleClearAnswer = () => {
    if (!isCurrentAnswered) return;
    Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
    if (currentQ.question_type === 'single_choice' && currentAnswer.selectedOptionIds.length > 0) {
      selectOption(currentQ.id, currentAnswer.selectedOptionIds[0], 'single_choice');
    } else if (currentQ.question_type === 'numerical') {
      setNumericalResponse(currentQ.id, '');
    } else if (currentQ.question_type === 'multiple_choice') {
      currentAnswer.selectedOptionIds.forEach((id) => {
        selectOption(currentQ.id, id, 'multiple_choice');
      });
    }
  };

  const difficultyStyle =
    currentQ.difficulty === 'easy'
      ? { bg: '#ECFDF5', text: '#059669', dot: '#10B981', label: 'EASY' }
      : currentQ.difficulty === 'hard'
      ? { bg: '#FEF2F2', text: '#DC2626', dot: '#EF4444', label: 'HARD' }
      : { bg: '#FFFBEB', text: '#D97706', dot: '#F59E0B', label: 'MEDIUM' };

  const rawQuestionText = currentQ.question_text || '';
  const leadingTagMatch = rawQuestionText.match(/^\s*\[([^\]]+)\]\s*([\s\S]*)$/);
  const extractedExamYearTag = leadingTagMatch ? leadingTagMatch[1].trim() : null;
  const cleanQuestionText = leadingTagMatch ? leadingTagMatch[2].trim() : rawQuestionText;
  const displayYearTag =
    extractedExamYearTag ||
    (currentQ.is_pyq && currentQ.pyq_year ? `${currentQ.pyq_year}` : null);

  const isUrgent = remainingSeconds < 120 && remainingSeconds > 0;

  return (
    <SafeAreaView style={styles.container} edges={['top', 'left', 'right']}>
      {/* Refined Sophisticated Top Bar */}
      <View style={styles.headerWrapper}>
        <View style={styles.topBar}>
          <TouchableOpacity
            onPress={handleAbandonPress}
            style={styles.closeButton}
            activeOpacity={0.75}
            accessibilityLabel="Exit assessment"
          >
            <X size={18} color={COLORS.t1} />
          </TouchableOpacity>

          {/* Precision Timer Pill */}
          <View style={[styles.timerPill, isUrgent && styles.timerUrgent]}>
            <Clock size={14} color={isUrgent ? COLORS.coral : COLORS.t2} strokeWidth={2.2} />
            <Text style={[styles.timerText, isUrgent && styles.timerTextUrgent]}>
              {formatTime(remainingSeconds)}
            </Text>
          </View>

          {/* Finish Action */}
          <TouchableOpacity
            style={styles.headerSubmitButton}
            onPress={() => {
              Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
              setShowSubmitModal(true);
            }}
            activeOpacity={0.82}
          >
            <CheckCircle2 size={13} color={COLORS.surface} strokeWidth={2.5} />
            <Text style={styles.headerSubmitText}>Finish</Text>
          </TouchableOpacity>
        </View>

        {/* Progress & Palette Trigger Strip */}
        <View style={styles.progressContainer}>
          <View style={styles.progressHeader}>
            <View style={styles.progressTitleGroup}>
              <Text style={styles.progressLabel}>
                Question {currentQuestionIndex + 1}
                <Text style={styles.progressLabelMuted}> of {totalQuestions}</Text>
              </Text>
              <View style={styles.progressDotSeparator} />
              <Text style={styles.progressAnsweredCount}>
                {answeredCount}/{totalQuestions} answered
                {reviewCount > 0 ? ` · ${reviewCount} review` : ''}
              </Text>
            </View>

            <TouchableOpacity
              style={styles.paletteTrigger}
              onPress={() => {
                Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
                setShowQuestionPalette(true);
              }}
              activeOpacity={0.75}
            >
              <LayoutGrid size={13} color={COLORS.violet} />
              <Text style={styles.paletteTriggerText}>Grid</Text>
            </TouchableOpacity>
          </View>

          {/* Sleek Dual-Tone Progress Line */}
          <View style={styles.progressBarBackground}>
            <View
              style={[
                styles.progressBarFill,
                { width: `${((currentQuestionIndex + 1) / totalQuestions) * 100}%` },
              ]}
            />
          </View>
        </View>

        {/* Interactive Quick-Jump Palette Strip */}
        <ScrollView
          ref={paletteScrollRef}
          horizontal
          showsHorizontalScrollIndicator={false}
          contentContainerStyle={styles.inlinePaletteContent}
          style={styles.inlinePaletteStrip}
        >
          {session.questions.map((q, idx) => {
            const ans = answers[q.id];
            const isAnswered =
              ans &&
              (ans.selectedOptionIds.length > 0 ||
                Boolean(ans.numericalResponse && ans.numericalResponse.trim() !== ''));
            const isReview = Boolean(ans?.isMarkedForReview);
            const isCurrent = idx === currentQuestionIndex;

            let bg: string = COLORS.surface;
            let border: string = COLORS.border;
            let textCol: string = COLORS.t2;

            if (isCurrent) {
              bg = COLORS.violet;
              border = COLORS.violet;
              textCol = COLORS.surface;
            } else if (isReview) {
              bg = '#FFFBEB';
              border = '#FDE68A';
              textCol = '#D97706';
            } else if (isAnswered) {
              bg = '#ECFDF5';
              border = '#A7F3D0';
              textCol = '#059669';
            }

            return (
              <TouchableOpacity
                key={q.id}
                style={[
                  styles.inlinePaletteItem,
                  { backgroundColor: bg, borderColor: border },
                  isCurrent && styles.inlinePaletteItemCurrent,
                ]}
                onPress={() => {
                  Haptics.selectionAsync().catch(() => {});
                  goToQuestion(idx);
                }}
                activeOpacity={0.75}
              >
                <Text
                  style={[
                    styles.inlinePaletteText,
                    { color: textCol },
                    isCurrent && styles.inlinePaletteTextCurrent,
                  ]}
                >
                  {idx + 1}
                </Text>
                {isReview && !isCurrent && (
                  <View style={styles.inlinePaletteReviewDot} />
                )}
                {isAnswered && !isReview && !isCurrent && (
                  <View style={styles.inlinePaletteAnsweredDot} />
                )}
              </TouchableOpacity>
            );
          })}
        </ScrollView>
      </View>

      {/* Main Question Body */}
      <ScrollView
        style={styles.scrollView}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
      >
        {/* Unified Elevated Question Card */}
        <View style={styles.questionCardContainer}>
          {/* Eyebrow Meta Bar */}
          <View style={styles.metaRow}>
            <View style={styles.badgeRow}>
              {/* Difficulty Badge */}
              <View style={[styles.diffBadge, { backgroundColor: difficultyStyle.bg }]}>
                <View style={[styles.diffDot, { backgroundColor: difficultyStyle.dot }]} />
                <Text style={[styles.diffBadgeText, { color: difficultyStyle.text }]}>
                  {difficultyStyle.label}
                </Text>
              </View>

              {/* Question Format Badge */}
              <View style={styles.typeBadge}>
                <Text style={styles.typeBadgeText}>
                  {currentQ.question_type === 'single_choice'
                    ? 'SINGLE MCQ'
                    : currentQ.question_type === 'multiple_choice'
                    ? 'MULTI MSQ'
                    : 'NUMERICAL'}
                </Text>
              </View>
            </View>

            {/* PYQ Year Badge */}
            {displayYearTag ? (
              <View style={styles.examYearPill}>
                <Text style={styles.examYearText} numberOfLines={1}>
                  {displayYearTag}
                </Text>
              </View>
            ) : null}
          </View>

          {/* Subject Eyebrow */}
          {currentQ.subject_name && (
            <Text style={styles.subjectEyebrow} numberOfLines={1}>
              {currentQ.subject_name.toUpperCase()}
            </Text>
          )}

          {/* Primary Question Prompt */}
          <Text style={styles.questionText}>{cleanQuestionText}</Text>

          {/* Card Footer: Review Toggle, Marking Scheme & Clear */}
          <View style={styles.questionCardFooter}>
            <TouchableOpacity
              style={[
                styles.reviewButton,
                currentAnswer.isMarkedForReview && styles.reviewButtonActive,
              ]}
              onPress={() => {
                Haptics.selectionAsync().catch(() => {});
                toggleMarkForReview(currentQ.id);
              }}
              activeOpacity={0.8}
            >
              <Bookmark
                size={13}
                color={currentAnswer.isMarkedForReview ? COLORS.surface : '#D97706'}
                fill={currentAnswer.isMarkedForReview ? COLORS.surface : 'none'}
                strokeWidth={2.2}
              />
              <Text
                style={[
                  styles.reviewButtonText,
                  currentAnswer.isMarkedForReview && styles.reviewButtonTextActive,
                ]}
              >
                {currentAnswer.isMarkedForReview ? 'Marked for Review' : 'Mark for Review'}
              </Text>
            </TouchableOpacity>

            <View style={styles.footerRightGroup}>
              {isCurrentAnswered && (
                <TouchableOpacity
                  style={styles.clearButton}
                  onPress={handleClearAnswer}
                  activeOpacity={0.7}
                >
                  <RotateCcw size={11} color={COLORS.t3} strokeWidth={2.2} />
                  <Text style={styles.clearButtonText}>Clear</Text>
                </TouchableOpacity>
              )}

              {/* Marking Scheme Badge */}
              <View style={styles.markingScheme}>
                <Text style={styles.markingPositive}>+{currentQ.positive_marks}</Text>
                <Text style={styles.markingDivider}>/</Text>
                <Text style={styles.markingNegative}>-{currentQ.negative_marks}</Text>
              </View>
            </View>
          </View>
        </View>

        {/* Answer Choices Rendering */}
        <View style={styles.optionsContainer}>
          {currentQ.question_type === 'numerical' ? (
            <View style={styles.numericalCard}>
              <Text style={styles.numericalLabel}>Enter numerical response (integer or decimal):</Text>
              <TextInput
                style={styles.numericalInput}
                keyboardType="numeric"
                value={currentAnswer.numericalResponse}
                onChangeText={(val) => setNumericalResponse(currentQ.id, val)}
                placeholder="e.g. 14.25"
                placeholderTextColor={COLORS.t3}
              />
            </View>
          ) : (
            currentQ.options.map((opt) => {
              const isSelected = currentAnswer.selectedOptionIds.includes(opt.id);
              const isMulti = currentQ.question_type === 'multiple_choice';

              return (
                <TouchableOpacity
                  key={opt.id}
                  style={[styles.optionCard, isSelected && styles.optionCardSelected]}
                  onPress={() => {
                    Haptics.selectionAsync().catch(() => {});
                    selectOption(currentQ.id, opt.id, currentQ.question_type);
                  }}
                  activeOpacity={0.78}
                >
                  {/* Option Letter Squircle */}
                  <View
                    style={[
                      styles.optionIndicator,
                      isSelected && styles.optionIndicatorSelected,
                    ]}
                  >
                    <Text
                      style={[
                        styles.optionLabelText,
                        isSelected && styles.optionLabelTextSelected,
                      ]}
                    >
                      {opt.label}
                    </Text>
                  </View>

                  {/* Option Choice Text */}
                  <Text
                    style={[styles.optionText, isSelected && styles.optionTextSelected]}
                  >
                    {opt.text}
                  </Text>

                  {/* Radio / Checkbox Indicator */}
                  <View
                    style={[
                      styles.optionSelectionRing,
                      isMulti && styles.optionSelectionRingMulti,
                      isSelected && styles.optionSelectionRingSelected,
                    ]}
                  >
                    {isSelected && (
                      <Check size={12} color={COLORS.surface} strokeWidth={3} />
                    )}
                  </View>
                </TouchableOpacity>
              );
            })
          )}
        </View>
      </ScrollView>

      {/* Optimized Sticky Lower Banner Ad (hidden for Premium users and collapsed on error) */}
      <QuizBottomBanner />

      {/* Sticky Bottom Action Bar with Inset Padding */}
      <View
        style={[
          styles.bottomBar,
          { paddingBottom: Math.max(insets.bottom, 12) },
        ]}
      >
        {/* Previous Question CTA */}
        <TouchableOpacity
          style={[
            styles.navButton,
            currentQuestionIndex === 0 && styles.navButtonDisabled,
          ]}
          onPress={() => {
            Haptics.selectionAsync().catch(() => {});
            prevQuestion();
          }}
          disabled={currentQuestionIndex === 0}
          activeOpacity={0.75}
        >
          <ChevronLeft
            size={18}
            color={currentQuestionIndex === 0 ? COLORS.t3 : COLORS.t1}
            strokeWidth={2.2}
          />
          <Text
            style={[
              styles.navButtonText,
              currentQuestionIndex === 0 && styles.navTextDisabled,
            ]}
          >
            Prev
          </Text>
        </TouchableOpacity>

        {/* Center Saved Status Pill */}
        <View
          style={[
            styles.savedStatusPill,
            isCurrentAnswered && styles.savedStatusPillActive,
          ]}
        >
          {isCurrentAnswered ? (
            <>
              <Check size={12} color="#059669" strokeWidth={2.75} />
              <Text style={styles.savedStatusTextActive}>Answered</Text>
            </>
          ) : (
            <Text style={styles.savedStatusText}>Unanswered</Text>
          )}
        </View>

        {/* Next or Finish CTA */}
        {currentQuestionIndex === totalQuestions - 1 ? (
          <TouchableOpacity
            style={styles.submitCtaButton}
            onPress={() => {
              Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Medium).catch(() => {});
              setShowSubmitModal(true);
            }}
            activeOpacity={0.85}
          >
            <Send size={15} color={COLORS.surface} strokeWidth={2.2} />
            <Text style={styles.submitCtaText}>Submit</Text>
          </TouchableOpacity>
        ) : (
          <TouchableOpacity
            style={styles.nextCtaButton}
            onPress={() => {
              Haptics.selectionAsync().catch(() => {});
              nextQuestion();
            }}
            activeOpacity={0.85}
          >
            <Text style={styles.nextCtaText}>Next</Text>
            <ChevronRight size={18} color={COLORS.surface} strokeWidth={2.4} />
          </TouchableOpacity>
        )}
      </View>

      {/* Advanced Question Palette Modal */}
      <Modal visible={showQuestionPalette} animationType="slide" transparent>
        <View style={styles.modalOverlay}>
          <View style={styles.paletteSheet}>
            <View style={styles.paletteHeader}>
              <View>
                <Text style={styles.paletteTitle}>Question Palette</Text>
                <Text style={styles.paletteSubtitle}>
                  Tap any number to navigate instantly
                </Text>
              </View>
              <TouchableOpacity
                onPress={() => setShowQuestionPalette(false)}
                style={styles.modalCloseBtn}
                activeOpacity={0.7}
              >
                <X size={17} color={COLORS.t1} />
              </TouchableOpacity>
            </View>

            {/* Filter Tabs Strip */}
            <View style={styles.paletteFilterRow}>
              {(
                [
                  { key: 'all', label: `All (${totalQuestions})` },
                  { key: 'answered', label: `Answered (${answeredCount})` },
                  { key: 'review', label: `Review (${reviewCount})` },
                  { key: 'unanswered', label: `Unanswered (${skippedCount})` },
                ] as const
              ).map((tab) => {
                const isActive = paletteFilter === tab.key;
                return (
                  <TouchableOpacity
                    key={tab.key}
                    style={[
                      styles.paletteFilterTab,
                      isActive && styles.paletteFilterTabActive,
                    ]}
                    onPress={() => setPaletteFilter(tab.key)}
                    activeOpacity={0.75}
                  >
                    <Text
                      style={[
                        styles.paletteFilterText,
                        isActive && styles.paletteFilterTextActive,
                      ]}
                    >
                      {tab.label}
                    </Text>
                  </TouchableOpacity>
                );
              })}
            </View>

            {/* Questions Grid */}
            <ScrollView
              contentContainerStyle={styles.paletteGrid}
              showsVerticalScrollIndicator={false}
            >
              {filteredPaletteQuestions.map(({ q, idx }) => {
                const ans = answers[q.id];
                const isAnswered =
                  ans &&
                  (ans.selectedOptionIds.length > 0 ||
                    Boolean(ans.numericalResponse && ans.numericalResponse.trim() !== ''));
                const isReview = Boolean(ans?.isMarkedForReview);
                const isCurrent = idx === currentQuestionIndex;

                let pillColor: string = COLORS.bg;
                let textColor: string = COLORS.t1;
                let borderColor: string = COLORS.border;

                if (isReview) {
                  pillColor = '#FFFBEB';
                  borderColor = '#FDE68A';
                  textColor = '#D97706';
                } else if (isAnswered) {
                  pillColor = '#ECFDF5';
                  borderColor = '#A7F3D0';
                  textColor = '#059669';
                }

                if (isCurrent) {
                  borderColor = COLORS.violet;
                  pillColor = COLORS.violetSoft;
                  textColor = COLORS.violet;
                }

                return (
                  <TouchableOpacity
                    key={q.id}
                    style={[
                      styles.paletteItem,
                      {
                        backgroundColor: pillColor,
                        borderColor,
                        borderWidth: isCurrent ? 2.5 : 1.2,
                      },
                    ]}
                    onPress={() => {
                      Haptics.selectionAsync().catch(() => {});
                      goToQuestion(idx);
                      setShowQuestionPalette(false);
                    }}
                    activeOpacity={0.75}
                  >
                    <Text
                      style={[
                        styles.paletteItemText,
                        { color: textColor },
                        isCurrent && styles.paletteItemTextCurrent,
                      ]}
                    >
                      {idx + 1}
                    </Text>
                  </TouchableOpacity>
                );
              })}
            </ScrollView>

            {/* Legend Footer */}
            <View style={styles.legendRow}>
              <View style={styles.legendItem}>
                <View style={[styles.legendDot, { backgroundColor: '#10B981' }]} />
                <Text style={styles.legendText}>Answered</Text>
              </View>
              <View style={styles.legendItem}>
                <View style={[styles.legendDot, { backgroundColor: '#F59E0B' }]} />
                <Text style={styles.legendText}>Review</Text>
              </View>
              <View style={styles.legendItem}>
                <View style={[styles.legendDot, { backgroundColor: COLORS.border }]} />
                <Text style={styles.legendText}>Unanswered</Text>
              </View>
            </View>
          </View>
        </View>
      </Modal>

      {/* Modern Submit Confirmation Dialog */}
      <Modal visible={showSubmitModal} animationType="fade" transparent>
        <View style={styles.modalOverlay}>
          <View style={styles.submitModalCard}>
            <View style={styles.submitModalHeader}>
              <View style={styles.submitModalIconWrap}>
                <AlertTriangle size={26} color="#D97706" strokeWidth={2.2} />
              </View>
              <Text style={styles.submitModalTitle}>Submit Assessment?</Text>
              <Text style={styles.submitModalSubtitle}>
                Review your progress summary before final submission.
              </Text>
            </View>

            {/* 3-Column Scorecard Metrics Breakdown */}
            <View style={styles.summaryStatsBox}>
              <View style={[styles.statTile, styles.statTileAnswered]}>
                <Text style={[styles.statTileValue, { color: '#059669' }]}>
                  {answeredCount}
                </Text>
                <Text style={styles.statTileLabel}>Answered</Text>
              </View>

              <View style={[styles.statTile, styles.statTileReview]}>
                <Text style={[styles.statTileValue, { color: '#D97706' }]}>
                  {reviewCount}
                </Text>
                <Text style={styles.statTileLabel}>Review</Text>
              </View>

              <View style={[styles.statTile, styles.statTileSkipped]}>
                <Text style={[styles.statTileValue, { color: '#DC2626' }]}>
                  {skippedCount}
                </Text>
                <Text style={styles.statTileLabel}>Skipped</Text>
              </View>
            </View>

            {skippedCount > 0 && (
              <View style={styles.submitWarningBox}>
                <Text style={styles.submitWarningText}>
                  You have {skippedCount} unanswered questions. Unanswered questions receive 0 marks.
                </Text>
              </View>
            )}

            <View style={styles.modalActionsRow}>
              <TouchableOpacity
                style={styles.modalCancelButton}
                onPress={() => setShowSubmitModal(false)}
                activeOpacity={0.75}
              >
                <Text style={styles.modalCancelText}>Resume Test</Text>
              </TouchableOpacity>
              <TouchableOpacity
                style={styles.modalConfirmButton}
                onPress={handleConfirmSubmit}
                disabled={submitMutation.isPending}
                activeOpacity={0.85}
              >
                {submitMutation.isPending ? (
                  <ActivityIndicator size="small" color={COLORS.surface} />
                ) : (
                  <Text style={styles.modalConfirmText}>Confirm & Submit</Text>
                )}
              </TouchableOpacity>
            </View>
          </View>
        </View>
      </Modal>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.bg,
  },
  headerWrapper: {
    paddingBottom: 10,
    backgroundColor: COLORS.bg,
    borderBottomWidth: 1,
    borderBottomColor: '#EDEBE6',
  },
  topBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 20,
    paddingTop: 8,
    paddingBottom: 10,
  },
  closeButton: {
    width: 38,
    height: 38,
    borderRadius: 19,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.border,
    alignItems: 'center',
    justifyContent: 'center',
    ...SHADOWS.card.ios,
    elevation: 1,
  },
  timerPill: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.border,
    paddingHorizontal: 15,
    paddingVertical: 7,
    borderRadius: 20,
    gap: 7,
    ...SHADOWS.card.ios,
    elevation: 1,
  },
  timerUrgent: {
    backgroundColor: '#FEF2F2',
    borderColor: '#FECACA',
  },
  timerText: {
    fontSize: 14,
    fontFamily: 'DMMono',
    color: COLORS.t1,
    letterSpacing: 0.5,
  },
  timerTextUrgent: {
    color: '#DC2626',
  },
  headerSubmitButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    paddingHorizontal: 16,
    paddingVertical: 8.5,
    backgroundColor: COLORS.navy,
    borderRadius: 20,
    ...SHADOWS.card.ios,
    elevation: 2,
  },
  headerSubmitText: {
    color: COLORS.surface,
    fontSize: 12.5,
    fontFamily: 'DMSans-Bold',
    letterSpacing: 0.3,
  },
  progressContainer: {
    paddingHorizontal: 20,
    marginTop: 4,
  },
  progressHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 8,
  },
  progressTitleGroup: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  progressLabel: {
    fontSize: 14,
    color: COLORS.t1,
    fontFamily: 'Outfit-Bold',
    letterSpacing: -0.2,
  },
  progressLabelMuted: {
    color: COLORS.t2,
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
  },
  progressDotSeparator: {
    width: 3.5,
    height: 3.5,
    borderRadius: 2,
    backgroundColor: COLORS.t3,
  },
  progressAnsweredCount: {
    fontSize: 12,
    color: COLORS.t2,
    fontFamily: 'DMSans-Medium',
  },
  paletteTrigger: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: '#F3F0FF',
    borderWidth: 1,
    borderColor: '#DDD6FE',
    paddingVertical: 4.5,
    paddingHorizontal: 10,
    borderRadius: 12,
  },
  paletteTriggerText: {
    fontSize: 11.5,
    color: COLORS.violet,
    fontFamily: 'DMSans-Bold',
  },
  progressBarBackground: {
    height: 4.5,
    backgroundColor: '#EAE8E2',
    borderRadius: 3,
    overflow: 'hidden',
  },
  progressBarFill: {
    height: '100%',
    backgroundColor: COLORS.violet,
    borderRadius: 3,
  },
  inlinePaletteStrip: {
    marginTop: 10,
  },
  inlinePaletteContent: {
    paddingHorizontal: 20,
    gap: 8,
    alignItems: 'center',
  },
  inlinePaletteItem: {
    width: 38,
    height: 38,
    borderRadius: 13,
    borderWidth: 1.2,
    alignItems: 'center',
    justifyContent: 'center',
    position: 'relative',
  },
  inlinePaletteItemCurrent: {
    borderWidth: 1.5,
    shadowColor: COLORS.violet,
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.28,
    shadowRadius: 5,
    elevation: 3,
  },
  inlinePaletteText: {
    fontSize: 13,
    fontFamily: 'Outfit-Bold',
  },
  inlinePaletteTextCurrent: {
    color: COLORS.surface,
  },
  inlinePaletteReviewDot: {
    position: 'absolute',
    top: 3,
    right: 3,
    width: 6,
    height: 6,
    borderRadius: 3,
    backgroundColor: '#F59E0B',
  },
  inlinePaletteAnsweredDot: {
    position: 'absolute',
    top: 3,
    right: 3,
    width: 5,
    height: 5,
    borderRadius: 2.5,
    backgroundColor: '#10B981',
  },
  scrollView: {
    flex: 1,
  },
  scrollContent: {
    paddingHorizontal: 20,
    paddingTop: 14,
    paddingBottom: 28,
  },
  questionCardContainer: {
    backgroundColor: COLORS.surface,
    borderRadius: 24,
    padding: 20,
    borderWidth: 1,
    borderColor: '#EAE8E2',
    marginBottom: 16,
    shadowColor: COLORS.navy,
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.04,
    shadowRadius: 10,
    elevation: 2,
  },
  metaRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    gap: 8,
    marginBottom: 10,
  },
  badgeRow: {
    flexDirection: 'row',
    gap: 6,
  },
  subjectEyebrow: {
    fontSize: 10.5,
    color: COLORS.t2,
    fontFamily: 'DMSans-Bold',
    letterSpacing: 1,
    marginBottom: 8,
  },
  diffBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    paddingHorizontal: 8.5,
    paddingVertical: 3.5,
    borderRadius: 8,
  },
  diffDot: {
    width: 5,
    height: 5,
    borderRadius: 2.5,
  },
  diffBadgeText: {
    fontSize: 10,
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
    letterSpacing: 0.5,
  },
  typeBadge: {
    backgroundColor: '#F1F5F9',
    borderWidth: 1,
    borderColor: '#E2E8F0',
    paddingHorizontal: 8.5,
    paddingVertical: 3.5,
    borderRadius: 8,
  },
  typeBadgeText: {
    color: '#475569',
    fontSize: 10,
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
    letterSpacing: 0.4,
  },
  examYearPill: {
    backgroundColor: '#F8F7F4',
    borderWidth: 1,
    borderColor: COLORS.border,
    paddingHorizontal: 9,
    paddingVertical: 3.5,
    borderRadius: 8,
  },
  examYearText: {
    fontSize: 10.5,
    color: COLORS.t2,
    fontFamily: 'DMSans-Bold',
    letterSpacing: 0.3,
  },
  questionText: {
    fontSize: 18,
    color: COLORS.t1,
    fontFamily: 'PlusJakartaSans-SemiBold',
    lineHeight: 28,
    letterSpacing: -0.2,
    marginBottom: 20,
  },
  questionCardFooter: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingTop: 14,
    borderTopWidth: 1,
    borderTopColor: '#F1F0EC',
  },
  reviewButton: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#F8F7F4',
    borderWidth: 1,
    borderColor: '#E5E3DC',
    paddingHorizontal: 12,
    paddingVertical: 6,
    borderRadius: 12,
    gap: 6,
  },
  reviewButtonActive: {
    backgroundColor: '#F59E0B',
    borderColor: '#F59E0B',
  },
  reviewButtonText: {
    fontSize: 11.5,
    color: '#5C5C70',
    fontFamily: 'DMSans-Bold',
  },
  reviewButtonTextActive: {
    color: COLORS.surface,
  },
  footerRightGroup: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  clearButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    paddingHorizontal: 8,
    paddingVertical: 5,
    borderRadius: 8,
    backgroundColor: '#F8F7F4',
  },
  clearButtonText: {
    fontSize: 11,
    color: COLORS.t3,
    fontFamily: 'DMSans-Bold',
  },
  markingScheme: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#F8F7F4',
    paddingHorizontal: 9,
    paddingVertical: 4.5,
    borderRadius: 8,
    borderWidth: 1,
    borderColor: '#EAE8E2',
  },
  markingPositive: {
    color: '#059669',
    fontFamily: 'DMMono',
    fontSize: 11.5,
  },
  markingDivider: {
    color: COLORS.t3,
    marginHorizontal: 3,
    fontSize: 11,
  },
  markingNegative: {
    color: '#DC2626',
    fontFamily: 'DMMono',
    fontSize: 11.5,
  },
  optionsContainer: {
    gap: 12,
  },
  optionCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: COLORS.surface,
    borderRadius: 18,
    paddingVertical: 14,
    paddingHorizontal: 16,
    borderWidth: 1.5,
    borderColor: '#EAE8E2',
    shadowColor: COLORS.navy,
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.03,
    shadowRadius: 4,
    elevation: 1,
  },
  optionCardSelected: {
    borderWidth: 2,
    borderColor: COLORS.violet,
    backgroundColor: '#F5F3FF',
    shadowColor: COLORS.violet,
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.15,
    shadowRadius: 8,
    elevation: 3,
  },
  optionIndicator: {
    width: 38,
    height: 38,
    borderRadius: 12,
    borderWidth: 1,
    borderColor: '#E5E3DC',
    backgroundColor: '#F8F7F4',
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 14,
  },
  optionIndicatorSelected: {
    backgroundColor: COLORS.violet,
    borderColor: COLORS.violet,
  },
  optionLabelText: {
    fontSize: 14,
    fontFamily: 'Outfit-Bold',
    color: COLORS.t2,
  },
  optionLabelTextSelected: {
    color: COLORS.surface,
  },
  optionText: {
    flex: 1,
    fontSize: 15.5,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t1,
    lineHeight: 23,
  },
  optionTextSelected: {
    color: '#1E1B4B',
    fontFamily: 'DMSans-Bold',
  },
  optionSelectionRing: {
    width: 22,
    height: 22,
    borderRadius: 11,
    borderWidth: 1.5,
    borderColor: '#CBD5E1',
    alignItems: 'center',
    justifyContent: 'center',
    marginLeft: 10,
    backgroundColor: COLORS.surface,
  },
  optionSelectionRingMulti: {
    borderRadius: 6,
  },
  optionSelectionRingSelected: {
    backgroundColor: COLORS.violet,
    borderColor: COLORS.violet,
  },
  numericalCard: {
    backgroundColor: COLORS.surface,
    padding: 20,
    borderRadius: 20,
    borderWidth: 1,
    borderColor: '#EAE8E2',
  },
  numericalLabel: {
    fontSize: 13,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t2,
    marginBottom: 10,
  },
  numericalInput: {
    borderWidth: 1.5,
    borderColor: COLORS.border,
    borderRadius: 14,
    paddingHorizontal: 16,
    paddingVertical: 13,
    fontSize: 16,
    fontFamily: 'DMMono',
    color: COLORS.t1,
    backgroundColor: COLORS.bg,
  },
  quizBannerContainer: {
    marginVertical: 0,
    paddingVertical: 6,
    backgroundColor: COLORS.bg,
    borderTopWidth: 1,
    borderTopColor: '#EDEBE6',
  },
  bottomBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 20,
    paddingTop: 12,
    backgroundColor: COLORS.surface,
    borderTopWidth: 1,
    borderTopColor: '#EDEBE6',
    gap: 10,
  },
  savedStatusPill: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 5,
    paddingHorizontal: 12,
    paddingVertical: 7,
    borderRadius: 20,
    backgroundColor: '#F8F7F4',
    borderWidth: 1,
    borderColor: '#E5E3DC',
  },
  savedStatusPillActive: {
    backgroundColor: '#ECFDF5',
    borderColor: '#A7F3D0',
  },
  savedStatusText: {
    fontSize: 11.5,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t3,
  },
  savedStatusTextActive: {
    fontSize: 11.5,
    fontFamily: 'DMSans-Bold',
    color: '#059669',
  },
  navButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    height: 48,
    paddingHorizontal: 16,
    borderRadius: 16,
    borderWidth: 1.2,
    borderColor: '#E5E3DC',
    backgroundColor: '#F8F7F4',
    gap: 4,
  },
  navButtonDisabled: {
    opacity: 0.4,
  },
  navButtonText: {
    fontSize: 13.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t1,
  },
  navTextDisabled: {
    color: COLORS.t3,
  },
  nextCtaButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    height: 48,
    backgroundColor: COLORS.violet,
    paddingHorizontal: 22,
    borderRadius: 16,
    gap: 5,
    shadowColor: COLORS.violet,
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.25,
    shadowRadius: 8,
    elevation: 4,
  },
  nextCtaText: {
    fontSize: 14.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.surface,
  },
  submitCtaButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    height: 48,
    backgroundColor: '#059669',
    paddingHorizontal: 22,
    borderRadius: 16,
    gap: 7,
    shadowColor: '#059669',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.25,
    shadowRadius: 8,
    elevation: 4,
  },
  submitCtaText: {
    fontSize: 14.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.surface,
  },
  modalOverlay: {
    flex: 1,
    backgroundColor: 'rgba(15, 23, 42, 0.65)',
    justifyContent: 'flex-end',
  },
  paletteSheet: {
    backgroundColor: COLORS.surface,
    borderTopLeftRadius: 28,
    borderTopRightRadius: 28,
    padding: 22,
    maxHeight: '68%',
  },
  paletteHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'flex-start',
    marginBottom: 14,
  },
  paletteTitle: {
    fontSize: 19,
    fontFamily: 'Outfit-Bold',
    color: COLORS.t1,
  },
  paletteSubtitle: {
    fontSize: 12,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t2,
    marginTop: 2,
  },
  modalCloseBtn: {
    width: 34,
    height: 34,
    borderRadius: 17,
    backgroundColor: '#F8F7F4',
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: '#E5E3DC',
  },
  paletteFilterRow: {
    flexDirection: 'row',
    gap: 6,
    marginBottom: 16,
    flexWrap: 'wrap',
  },
  paletteFilterTab: {
    paddingHorizontal: 11,
    paddingVertical: 5.5,
    borderRadius: 10,
    backgroundColor: '#F8F7F4',
    borderWidth: 1,
    borderColor: '#E5E3DC',
  },
  paletteFilterTabActive: {
    backgroundColor: COLORS.violet,
    borderColor: COLORS.violet,
  },
  paletteFilterText: {
    fontSize: 11.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t2,
  },
  paletteFilterTextActive: {
    color: COLORS.surface,
  },
  paletteGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 12,
    paddingBottom: 20,
  },
  paletteItem: {
    width: 48,
    height: 48,
    borderRadius: 14,
    alignItems: 'center',
    justifyContent: 'center',
  },
  paletteItemText: {
    fontSize: 14,
    fontFamily: 'Outfit-Bold',
  },
  paletteItemTextCurrent: {
    fontSize: 15,
  },
  legendRow: {
    flexDirection: 'row',
    justifyContent: 'space-around',
    paddingTop: 14,
    borderTopWidth: 1,
    borderTopColor: '#EDEBE6',
  },
  legendItem: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  legendDot: {
    width: 8,
    height: 8,
    borderRadius: 4,
    marginRight: 6,
  },
  legendText: {
    fontSize: 12,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t2,
  },
  submitModalCard: {
    backgroundColor: COLORS.surface,
    borderRadius: 28,
    padding: 24,
    margin: 20,
    marginBottom: 44,
    shadowColor: COLORS.navy,
    shadowOffset: { width: 0, height: 10 },
    shadowOpacity: 0.15,
    shadowRadius: 20,
    elevation: 8,
  },
  submitModalHeader: {
    alignItems: 'center',
    marginBottom: 18,
  },
  submitModalIconWrap: {
    width: 52,
    height: 52,
    borderRadius: 26,
    backgroundColor: '#FFFBEB',
    borderWidth: 1,
    borderColor: '#FDE68A',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 10,
  },
  submitModalTitle: {
    fontSize: 20,
    fontFamily: 'Outfit-Bold',
    color: COLORS.t1,
  },
  submitModalSubtitle: {
    fontSize: 13,
    fontFamily: 'DMSans-Medium',
    color: COLORS.t2,
    textAlign: 'center',
    marginTop: 4,
    paddingHorizontal: 10,
  },
  summaryStatsBox: {
    flexDirection: 'row',
    gap: 10,
    marginBottom: 16,
  },
  statTile: {
    flex: 1,
    paddingVertical: 14,
    paddingHorizontal: 8,
    borderRadius: 16,
    alignItems: 'center',
    borderWidth: 1,
  },
  statTileAnswered: {
    backgroundColor: '#ECFDF5',
    borderColor: '#A7F3D0',
  },
  statTileReview: {
    backgroundColor: '#FFFBEB',
    borderColor: '#FDE68A',
  },
  statTileSkipped: {
    backgroundColor: '#FEF2F2',
    borderColor: '#FECACA',
  },
  statTileValue: {
    fontSize: 20,
    fontFamily: 'Outfit-Bold',
    marginBottom: 2,
  },
  statTileLabel: {
    fontSize: 11,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t2,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
  },
  submitWarningBox: {
    backgroundColor: '#FEF2F2',
    borderRadius: 12,
    padding: 10,
    marginBottom: 16,
    borderWidth: 1,
    borderColor: '#FECACA',
  },
  submitWarningText: {
    fontSize: 12,
    fontFamily: 'DMSans-Medium',
    color: '#DC2626',
    textAlign: 'center',
  },
  modalActionsRow: {
    flexDirection: 'row',
    gap: 12,
  },
  modalCancelButton: {
    flex: 1,
    paddingVertical: 13,
    borderRadius: 15,
    borderWidth: 1.2,
    borderColor: '#E5E3DC',
    backgroundColor: '#F8F7F4',
    alignItems: 'center',
  },
  modalCancelText: {
    fontSize: 14,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t2,
  },
  modalConfirmButton: {
    flex: 1.3,
    paddingVertical: 13,
    borderRadius: 15,
    backgroundColor: COLORS.violet,
    alignItems: 'center',
    shadowColor: COLORS.violet,
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.25,
    shadowRadius: 6,
    elevation: 3,
  },
  modalConfirmText: {
    fontSize: 14,
    fontFamily: 'DMSans-Bold',
    color: COLORS.surface,
  },
});
