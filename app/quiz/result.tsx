import React, { useState, useMemo } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  ScrollView,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import {
  Award,
  CheckCircle2,
  XCircle,
  HelpCircle,
  Zap,
  BookOpen,
  ArrowRight,
  RotateCcw,
  Home,
  Clock,
  TrendingUp,
} from 'lucide-react-native';
import * as Haptics from 'expo-haptics';
import { COLORS, SHADOWS } from '@/constants/theme';
import { useQuizStore } from '@/lib/store/quiz.store';

type TopicFilter = 'all' | 'needs_work' | 'strong';

export default function QuizResultScreen() {
  const router = useRouter();
  const { lastResult } = useQuizStore();
  const [topicFilter, setTopicFilter] = useState<TopicFilter>('all');

  // Total time spent across questions (Declared before early return to obey Rules of Hooks)
  const totalTimeSeconds = useMemo(() => {
    if (!lastResult?.questions || lastResult.questions.length === 0) return 0;
    return lastResult.questions.reduce((sum, q) => sum + (q.time_spent_seconds || 0), 0);
  }, [lastResult?.questions]);

  const formatTotalTime = (secs: number) => {
    if (secs < 60) return `${secs}s`;
    const mins = Math.floor(secs / 60);
    const remainder = secs % 60;
    return remainder > 0 ? `${mins}m ${remainder}s` : `${mins}m`;
  };

  const avgTimePerQuestion = useMemo(() => {
    if (!lastResult?.questions || lastResult.questions.length === 0) return 0;
    return Math.round(totalTimeSeconds / lastResult.questions.length);
  }, [totalTimeSeconds, lastResult?.questions]);

  // Performance verdict badge
  const performanceVerdict = useMemo(() => {
    const acc = lastResult?.accuracy_percentage ?? 0;
    if (acc >= 80) {
      return {
        label: 'EXCELLENT WORK',
        bg: 'rgba(16, 185, 129, 0.2)',
        border: 'rgba(16, 185, 129, 0.4)',
        color: '#34D399',
      };
    }
    if (acc >= 50) {
      return {
        label: 'GOOD ATTEMPT',
        bg: 'rgba(129, 140, 248, 0.2)',
        border: 'rgba(129, 140, 248, 0.4)',
        color: '#A5B4FC',
      };
    }
    return {
      label: 'NEEDS PRACTICE',
      bg: 'rgba(245, 158, 11, 0.2)',
      border: 'rgba(245, 158, 11, 0.4)',
      color: '#FBBF24',
    };
  }, [lastResult?.accuracy_percentage]);

  // Topic diagnostics categorisation
  const weakTopicsCount = useMemo(() => {
    if (!lastResult?.weak_topics) return 0;
    return lastResult.weak_topics.filter((t) => t.wrong_count > 0).length;
  }, [lastResult?.weak_topics]);

  const strongTopicsCount = useMemo(() => {
    if (!lastResult?.weak_topics) return 0;
    return lastResult.weak_topics.filter((t) => t.correct_count > 0 && t.wrong_count === 0).length;
  }, [lastResult?.weak_topics]);

  const filteredTopics = useMemo(() => {
    if (!lastResult?.weak_topics) return [];
    if (topicFilter === 'needs_work') {
      return lastResult.weak_topics.filter((t) => t.wrong_count > 0);
    }
    if (topicFilter === 'strong') {
      return lastResult.weak_topics.filter((t) => t.correct_count > 0 && t.wrong_count === 0);
    }
    return lastResult.weak_topics;
  }, [lastResult?.weak_topics, topicFilter]);

  if (!lastResult) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.centerContainer}>
          <Text style={styles.emptyText}>No assessment result found.</Text>
          <TouchableOpacity
            style={styles.primaryButton}
            onPress={() => router.replace('/quiz')}
          >
            <Text style={styles.primaryButtonText}>Back to Quiz Hub</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  const {
    total_score,
    max_possible_score,
    accuracy_percentage,
    correct_count,
    wrong_count,
    skipped_count,
    xp_awarded,
    weak_topics,
    questions,
  } = lastResult;

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
      >
        {/* Hero Score Card (Midnight Navy & Violet Gradient Aesthetic) */}
        <View style={styles.heroCard}>
          <View style={styles.decorativeCircleOuter} pointerEvents="none" />
          <View style={styles.decorativeCircleInner} pointerEvents="none" />

          {/* Top Status & Trophy Row */}
          <View style={styles.heroTopRow}>
            <View style={styles.heroStatusRow}>
              <View style={styles.heroPulseDot} />
              <Text style={styles.heroLabel}>ASSESSMENT COMPLETED</Text>
            </View>

            <View style={[styles.verdictBadge, { backgroundColor: performanceVerdict.bg, borderColor: performanceVerdict.border }]}>
              <Text style={[styles.verdictText, { color: performanceVerdict.color }]}>
                {performanceVerdict.label}
              </Text>
            </View>
          </View>

          {/* Main Marks Display */}
          <View style={styles.scoreRow}>
            <View>
              <Text style={styles.scoreEyebrow}>MARKS SCORED</Text>
              <View style={styles.scoreNumbersWrap}>
                <Text style={styles.scoreBig}>{total_score}</Text>
                <Text style={styles.scoreMax}>/ {max_possible_score}</Text>
              </View>
            </View>

            <View style={styles.trophyBadge}>
              <Award size={26} color="#A78BFA" strokeWidth={2.2} />
            </View>
          </View>

          {/* Accuracy Progress Track */}
          <View style={styles.heroProgressTrack}>
            <View
              style={[
                styles.heroProgressFill,
                { width: `${Math.min(100, Math.max(0, accuracy_percentage))}%` },
              ]}
            />
          </View>

          {/* Key Insights Badges */}
          <View style={styles.heroBadgesRow}>
            <View style={styles.accuracyPill}>
              <TrendingUp size={13} color="#34D399" strokeWidth={2.4} />
              <Text style={styles.accuracyText}>{accuracy_percentage}% Accuracy</Text>
            </View>

            {xp_awarded > 0 && (
              <View style={styles.xpBadge}>
                <Zap size={13} color="#FBBF24" fill="#FBBF24" />
                <Text style={styles.xpText}>+{xp_awarded} XP Earned</Text>
              </View>
            )}

            {totalTimeSeconds > 0 && (
              <View style={styles.timePill}>
                <Clock size={12} color="#CBD5E1" strokeWidth={2.2} />
                <Text style={styles.timeText}>{formatTotalTime(totalTimeSeconds)}</Text>
              </View>
            )}
          </View>
        </View>

        {/* Breakdown Metric Tiles with Direct Score Correlation */}
        <View style={styles.metricsRow}>
          {/* Correct Tile */}
          <View style={[styles.metricTile, styles.metricTileCorrect]}>
            <View style={styles.metricIconBoxMint}>
              <CheckCircle2 size={18} color="#059669" strokeWidth={2.5} />
            </View>
            <Text style={[styles.metricValue, { color: '#059669' }]}>{correct_count}</Text>
            <Text style={styles.metricLabel}>Correct</Text>
            <View style={styles.metricSubBadgeMint}>
              <Text style={styles.metricSubBadgeTextMint}>+{correct_count * 2} Marks</Text>
            </View>
          </View>

          {/* Wrong Tile */}
          <View style={[styles.metricTile, styles.metricTileWrong]}>
            <View style={styles.metricIconBoxCoral}>
              <XCircle size={18} color="#DC2626" strokeWidth={2.5} />
            </View>
            <Text style={[styles.metricValue, { color: '#DC2626' }]}>{wrong_count}</Text>
            <Text style={styles.metricLabel}>Wrong</Text>
            <View style={styles.metricSubBadgeCoral}>
              <Text style={styles.metricSubBadgeTextCoral}>
                {wrong_count > 0 ? `-${(wrong_count * 0.5).toFixed(1)} Mark` : '0 Penalty'}
              </Text>
            </View>
          </View>

          {/* Skipped Tile */}
          <View style={[styles.metricTile, styles.metricTileSkipped]}>
            <View style={styles.metricIconBoxNeutral}>
              <HelpCircle size={18} color="#64748B" strokeWidth={2.2} />
            </View>
            <Text style={[styles.metricValue, { color: '#334155' }]}>{skipped_count}</Text>
            <Text style={styles.metricLabel}>Skipped</Text>
            <View style={styles.metricSubBadgeNeutral}>
              <Text style={styles.metricSubBadgeTextNeutral}>0 Marks</Text>
            </View>
          </View>
        </View>

        {/* Quick Question Matrix Strip (Tap to Review Solution) */}
        {questions && questions.length > 0 && (
          <View style={styles.matrixContainer}>
            <View style={styles.matrixHeaderRow}>
              <Text style={styles.matrixTitle}>QUESTION-BY-QUESTION SUMMARY</Text>
              <TouchableOpacity
                onPress={() => {
                  Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
                  router.push('/quiz/review');
                }}
              >
                <Text style={styles.matrixActionText}>Detailed Solutions &gt;</Text>
              </TouchableOpacity>
            </View>

            <ScrollView
              horizontal
              showsHorizontalScrollIndicator={false}
              contentContainerStyle={styles.matrixScrollContent}
            >
              {questions.map((q, idx) => {
                const isCorrect = q.is_correct;
                const isSkipped = q.is_skipped;

                let bg = '#F1F5F9';
                let border = '#CBD5E1';
                let iconColor = '#64748B';

                if (isCorrect) {
                  bg = '#ECFDF5';
                  border = '#A7F3D0';
                  iconColor = '#059669';
                } else if (!isSkipped) {
                  bg = '#FEF2F2';
                  border = '#FECACA';
                  iconColor = '#DC2626';
                }

                return (
                  <TouchableOpacity
                    key={q.question_id || idx}
                    style={[styles.matrixPill, { backgroundColor: bg, borderColor: border }]}
                    onPress={() => {
                      Haptics.selectionAsync().catch(() => {});
                      const targetFilter = isCorrect
                        ? 'correct'
                        : isSkipped
                        ? 'skipped'
                        : 'incorrect';
                      router.push({ pathname: '/quiz/review', params: { filter: targetFilter } });
                    }}
                    activeOpacity={0.75}
                  >
                    <Text style={[styles.matrixPillNum, { color: iconColor }]}>
                      Q{idx + 1}
                    </Text>
                    {isCorrect ? (
                      <CheckCircle2 size={12} color="#059669" strokeWidth={2.5} />
                    ) : !isSkipped ? (
                      <XCircle size={12} color="#DC2626" strokeWidth={2.5} />
                    ) : (
                      <HelpCircle size={12} color="#64748B" strokeWidth={2.2} />
                    )}
                  </TouchableOpacity>
                );
              })}
            </ScrollView>
          </View>
        )}

        {/* Topic Diagnostics Section */}
        {weak_topics && weak_topics.length > 0 && (
          <View style={styles.weakTopicsSection}>
            <View style={styles.sectionHeaderRow}>
              <View>
                <Text style={styles.sectionTitle}>TOPIC MASTERY & DIAGNOSTICS</Text>
                <Text style={styles.sectionSubtitle}>
                  Identifies specific areas to review based on your answers
                </Text>
              </View>
              <Text style={styles.sectionCount}>{weak_topics.length} topics</Text>
            </View>

            {/* Diagnostic Filter Tabs */}
            <View style={styles.topicFilterTabs}>
              {(
                [
                  { key: 'all', label: `All (${weak_topics.length})` },
                  { key: 'needs_work', label: `Needs Review (${weakTopicsCount})` },
                  { key: 'strong', label: `Strong (${strongTopicsCount})` },
                ] as const
              ).map((tab) => {
                const isActive = topicFilter === tab.key;
                return (
                  <TouchableOpacity
                    key={tab.key}
                    style={[
                      styles.topicFilterTab,
                      isActive && styles.topicFilterTabActive,
                    ]}
                    onPress={() => setTopicFilter(tab.key)}
                    activeOpacity={0.75}
                  >
                    <Text
                      style={[
                        styles.topicFilterText,
                        isActive && styles.topicFilterTextActive,
                      ]}
                    >
                      {tab.label}
                    </Text>
                  </TouchableOpacity>
                );
              })}
            </View>

            {/* Topic Cards List */}
            {filteredTopics.map((topic, idx) => {
              const hasWrong = topic.wrong_count > 0;
              const isAllCorrect = topic.correct_count > 0 && topic.wrong_count === 0;
              const isAllSkipped = topic.attempted_count === 0 || topic.skipped_count === topic.total_count;

              let cardBorder = '#EAE8E2';
              let badgeBg = '#F1F5F9';
              let badgeBorder = '#E2E8F0';
              let badgeTextColor = '#475569';
              let badgeLabel = 'UNATTEMPTED';
              let barColor = '#94A3B8';
              let accuracyCalc = topic.accuracy;

              if (hasWrong) {
                cardBorder = '#FECACA';
                badgeBg = '#FEF2F2';
                badgeBorder = '#FECACA';
                badgeTextColor = '#DC2626';
                badgeLabel = 'NEEDS REVISION';
                barColor = '#DC2626';
              } else if (isAllCorrect) {
                cardBorder = '#A7F3D0';
                badgeBg = '#ECFDF5';
                badgeBorder = '#A7F3D0';
                badgeTextColor = '#059669';
                badgeLabel = '100% CORRECT';
                barColor = '#059669';
              } else if (!isAllSkipped) {
                cardBorder = '#FDE68A';
                badgeBg = '#FFFBEB';
                badgeBorder = '#FDE68A';
                badgeTextColor = '#D97706';
                badgeLabel = 'PARTIAL';
                barColor = '#D97706';
              }

              // Calculate session percentage
              const sessionAccuracy =
                topic.attempted_count > 0
                  ? Math.round((topic.correct_count / topic.attempted_count) * 100)
                  : 0;

              return (
                <View
                  key={topic.topic_id || idx}
                  style={[styles.topicCard, { borderColor: cardBorder }]}
                >
                  <View style={styles.topicHeader}>
                    <View style={styles.topicTextContainer}>
                      {Boolean(topic.chapter_name) && (
                        <Text style={styles.topicChapter} numberOfLines={1}>
                          {topic.chapter_name}
                        </Text>
                      )}
                      <Text style={styles.topicTitle}>{topic.topic_name}</Text>
                    </View>

                    <View
                      style={[
                        styles.classificationBadge,
                        { backgroundColor: badgeBg, borderColor: badgeBorder },
                      ]}
                    >
                      <Text style={[styles.classificationText, { color: badgeTextColor }]}>
                        {badgeLabel}
                      </Text>
                    </View>
                  </View>

                  {/* Topic Stats Breakdown */}
                  <View style={styles.topicStatsRow}>
                    <Text style={styles.topicStatText}>
                      This test:{' '}
                      <Text
                        style={[
                          styles.topicStatBold,
                          hasWrong ? { color: '#DC2626' } : isAllCorrect ? { color: '#059669' } : {},
                        ]}
                      >
                        {topic.correct_count}/{topic.total_count} Correct
                      </Text>
                    </Text>

                    <Text style={styles.topicStatMuted}>
                      {topic.wrong_count > 0 ? `${topic.wrong_count} Wrong` : `${topic.skipped_count} Skipped`}
                    </Text>
                  </View>

                  {/* Progress Line */}
                  <View style={styles.topicProgressTrack}>
                    <View
                      style={[
                        styles.topicProgressFill,
                        {
                          width: `${isAllCorrect ? 100 : hasWrong ? (topic.correct_count > 0 ? 50 : 15) : 0}%`,
                          backgroundColor: barColor,
                        },
                      ]}
                    />
                  </View>

                  {/* Recommendation Callout */}
                  {topic.recommended_practice_cta && (
                    <TouchableOpacity
                      style={styles.topicCtaButton}
                      onPress={() => {
                        Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
                        router.replace('/quiz');
                      }}
                      activeOpacity={0.75}
                    >
                      <Text style={styles.topicCtaText}>{topic.recommended_practice_cta}</Text>
                      <ArrowRight size={13} color={COLORS.violet} />
                    </TouchableOpacity>
                  )}
                </View>
              );
            })}
          </View>
        )}

        {/* Primary Action Buttons */}
        <View style={styles.actionsContainer}>
          <TouchableOpacity
            style={styles.reviewButton}
            onPress={() => {
              Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
              router.push('/quiz/review');
            }}
            activeOpacity={0.85}
          >
            <BookOpen size={18} color={COLORS.surface} strokeWidth={2.4} />
            <Text style={styles.reviewButtonText}>Review Detailed Solutions</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.anotherQuizButton}
            onPress={() => {
              Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
              router.replace('/quiz');
            }}
            activeOpacity={0.8}
          >
            <RotateCcw size={17} color={COLORS.violet} strokeWidth={2.4} />
            <Text style={styles.anotherQuizText}>Practice Another Quiz</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.learnTabButton}
            onPress={() => {
              Haptics.selectionAsync().catch(() => {});
              router.replace('/(tabs)/learn');
            }}
            activeOpacity={0.75}
          >
            <Home size={17} color={COLORS.t2} strokeWidth={2.2} />
            <Text style={styles.learnTabText}>Back to Curriculum</Text>
          </TouchableOpacity>
        </View>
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
    padding: 24,
  },
  emptyText: {
    fontSize: 16,
    color: COLORS.t2,
    marginBottom: 16,
    fontFamily: 'DMSans-Medium',
  },
  scrollContent: {
    padding: 18,
    paddingBottom: 44,
  },
  heroCard: {
    backgroundColor: '#0F1026',
    borderRadius: 24,
    padding: 22,
    marginBottom: 16,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.1)',
    overflow: 'hidden',
    position: 'relative',
    shadowColor: '#0F1026',
    shadowOffset: { width: 0, height: 8 },
    shadowOpacity: 0.28,
    shadowRadius: 18,
    elevation: 8,
  },
  decorativeCircleOuter: {
    position: 'absolute',
    top: -60,
    right: -45,
    width: 250,
    height: 250,
    borderRadius: 125,
    backgroundColor: 'rgba(91, 79, 232, 0.18)',
  },
  decorativeCircleInner: {
    position: 'absolute',
    top: -20,
    right: -20,
    width: 170,
    height: 170,
    borderRadius: 85,
    backgroundColor: 'rgba(91, 79, 232, 0.28)',
  },
  heroTopRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 16,
    zIndex: 2,
  },
  heroStatusRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 7,
  },
  heroPulseDot: {
    width: 7,
    height: 7,
    borderRadius: 3.5,
    backgroundColor: '#34D399',
  },
  heroLabel: {
    fontSize: 11,
    fontFamily: 'DMSans-Bold',
    color: '#94A3B8',
    letterSpacing: 1,
    textTransform: 'uppercase',
  },
  verdictBadge: {
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: 10,
    borderWidth: 1,
  },
  verdictText: {
    fontSize: 10,
    fontFamily: 'DMSans-Bold',
    letterSpacing: 0.5,
  },
  scoreRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 16,
    zIndex: 2,
  },
  scoreEyebrow: {
    fontSize: 10.5,
    fontFamily: 'DMSans-Bold',
    color: '#94A3B8',
    letterSpacing: 1,
    marginBottom: 2,
  },
  scoreNumbersWrap: {
    flexDirection: 'row',
    alignItems: 'baseline',
  },
  scoreBig: {
    fontSize: 52,
    fontFamily: 'Outfit-Bold',
    color: '#FFFFFF',
    letterSpacing: -1,
  },
  scoreMax: {
    fontSize: 18,
    fontFamily: 'DMMono-Medium',
    color: 'rgba(255, 255, 255, 0.5)',
    marginLeft: 8,
  },
  trophyBadge: {
    width: 50,
    height: 50,
    borderRadius: 16,
    backgroundColor: 'rgba(167, 139, 250, 0.16)',
    borderWidth: 1,
    borderColor: 'rgba(167, 139, 250, 0.35)',
    alignItems: 'center',
    justifyContent: 'center',
  },
  heroProgressTrack: {
    height: 6,
    borderRadius: 3,
    backgroundColor: 'rgba(255, 255, 255, 0.12)',
    overflow: 'hidden',
    marginBottom: 16,
    zIndex: 2,
  },
  heroProgressFill: {
    height: '100%',
    borderRadius: 3,
    backgroundColor: '#34D399',
  },
  heroBadgesRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    flexWrap: 'wrap',
    zIndex: 2,
  },
  accuracyPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: 'rgba(255, 255, 255, 0.08)',
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.14)',
    borderRadius: 12,
    paddingHorizontal: 11,
    paddingVertical: 5.5,
  },
  accuracyText: {
    fontSize: 12,
    fontFamily: 'DMSans-Bold',
    color: '#F1F5F9',
  },
  xpBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'rgba(251, 191, 36, 0.14)',
    borderWidth: 1,
    borderColor: 'rgba(251, 191, 36, 0.32)',
    paddingHorizontal: 11,
    paddingVertical: 5.5,
    borderRadius: 12,
    gap: 5,
  },
  xpText: {
    color: '#FBBF24',
    fontSize: 12,
    fontFamily: 'DMSans-Bold',
  },
  timePill: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'rgba(255, 255, 255, 0.08)',
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.14)',
    paddingHorizontal: 10,
    paddingVertical: 5.5,
    borderRadius: 12,
    gap: 4,
  },
  timeText: {
    color: '#CBD5E1',
    fontSize: 11.5,
    fontFamily: 'DMMono-Medium',
  },
  metricsRow: {
    flexDirection: 'row',
    gap: 10,
    marginBottom: 16,
  },
  metricTile: {
    flex: 1,
    backgroundColor: COLORS.surface,
    borderRadius: 20,
    paddingVertical: 14,
    paddingHorizontal: 10,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1.2,
    shadowColor: COLORS.navy,
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.03,
    shadowRadius: 6,
    elevation: 2,
  },
  metricTileCorrect: {
    backgroundColor: '#FFFFFF',
    borderColor: '#A7F3D0',
  },
  metricTileWrong: {
    backgroundColor: '#FFFFFF',
    borderColor: '#FECACA',
  },
  metricTileSkipped: {
    backgroundColor: '#FFFFFF',
    borderColor: '#E2E8F0',
  },
  metricIconBoxMint: {
    width: 36,
    height: 36,
    borderRadius: 11,
    backgroundColor: '#ECFDF5',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 6,
  },
  metricIconBoxCoral: {
    width: 36,
    height: 36,
    borderRadius: 11,
    backgroundColor: '#FEF2F2',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 6,
  },
  metricIconBoxNeutral: {
    width: 36,
    height: 36,
    borderRadius: 11,
    backgroundColor: '#F1F5F9',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 6,
  },
  metricValue: {
    fontSize: 24,
    fontFamily: 'Outfit-Bold',
    marginBottom: 1,
  },
  metricLabel: {
    fontSize: 12,
    color: COLORS.t2,
    fontFamily: 'DMSans-Bold',
  },
  metricSubBadgeMint: {
    marginTop: 6,
    paddingHorizontal: 7,
    paddingVertical: 2,
    borderRadius: 6,
    backgroundColor: '#ECFDF5',
  },
  metricSubBadgeTextMint: {
    fontSize: 10,
    fontFamily: 'DMMono-Medium',
    color: '#059669',
    fontWeight: '700',
  },
  metricSubBadgeCoral: {
    marginTop: 6,
    paddingHorizontal: 7,
    paddingVertical: 2,
    borderRadius: 6,
    backgroundColor: '#FEF2F2',
  },
  metricSubBadgeTextCoral: {
    fontSize: 10,
    fontFamily: 'DMMono-Medium',
    color: '#DC2626',
    fontWeight: '700',
  },
  metricSubBadgeNeutral: {
    marginTop: 6,
    paddingHorizontal: 7,
    paddingVertical: 2,
    borderRadius: 6,
    backgroundColor: '#F1F5F9',
  },
  metricSubBadgeTextNeutral: {
    fontSize: 10,
    fontFamily: 'DMMono-Medium',
    color: '#64748B',
    fontWeight: '700',
  },
  matrixContainer: {
    backgroundColor: COLORS.surface,
    borderRadius: 20,
    padding: 16,
    borderWidth: 1,
    borderColor: '#EAE8E2',
    marginBottom: 18,
    ...SHADOWS.card.ios,
    elevation: 1,
  },
  matrixHeaderRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 12,
  },
  matrixTitle: {
    fontSize: 10.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t2,
    letterSpacing: 0.8,
  },
  matrixActionText: {
    fontSize: 11.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.violet,
  },
  matrixScrollContent: {
    gap: 8,
    alignItems: 'center',
  },
  matrixPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    paddingHorizontal: 10,
    paddingVertical: 6,
    borderRadius: 10,
    borderWidth: 1.2,
  },
  matrixPillNum: {
    fontSize: 11.5,
    fontFamily: 'Outfit-Bold',
  },
  weakTopicsSection: {
    marginBottom: 24,
  },
  sectionHeaderRow: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    justifyContent: 'space-between',
    marginBottom: 12,
  },
  sectionTitle: {
    fontSize: 11,
    color: COLORS.t1,
    fontFamily: 'Outfit-Bold',
    letterSpacing: 0.8,
    textTransform: 'uppercase',
  },
  sectionSubtitle: {
    fontSize: 11.5,
    color: COLORS.t3,
    fontFamily: 'DMSans-Medium',
    marginTop: 2,
  },
  sectionCount: {
    fontSize: 11.5,
    color: COLORS.t3,
    fontFamily: 'DMSans-Medium',
  },
  topicFilterTabs: {
    flexDirection: 'row',
    gap: 6,
    marginBottom: 12,
    flexWrap: 'wrap',
  },
  topicFilterTab: {
    paddingHorizontal: 11,
    paddingVertical: 5,
    borderRadius: 10,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: '#EAE8E2',
  },
  topicFilterTabActive: {
    backgroundColor: COLORS.violet,
    borderColor: COLORS.violet,
  },
  topicFilterText: {
    fontSize: 11.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t2,
  },
  topicFilterTextActive: {
    color: COLORS.surface,
  },
  topicCard: {
    backgroundColor: COLORS.surface,
    borderRadius: 18,
    padding: 16,
    borderWidth: 1.2,
    marginBottom: 10,
    shadowColor: COLORS.navy,
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.02,
    shadowRadius: 5,
    elevation: 1,
  },
  topicHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'flex-start',
    marginBottom: 8,
  },
  topicTextContainer: {
    flex: 1,
    marginRight: 10,
  },
  topicTitle: {
    fontSize: 14.5,
    fontFamily: 'DMSans-Bold',
    color: COLORS.t1,
    lineHeight: 20,
  },
  topicChapter: {
    fontSize: 10.5,
    color: COLORS.t3,
    fontFamily: 'DMSans-Bold',
    marginBottom: 2,
    textTransform: 'uppercase',
    letterSpacing: 0.4,
  },
  classificationBadge: {
    paddingHorizontal: 8.5,
    paddingVertical: 3.5,
    borderRadius: 8,
    borderWidth: 1,
  },
  classificationText: {
    fontSize: 9.5,
    fontFamily: 'DMSans-Bold',
    letterSpacing: 0.4,
  },
  topicStatsRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingTop: 8,
    borderTopWidth: 1,
    borderTopColor: '#F5F4F0',
  },
  topicStatText: {
    fontSize: 12,
    color: COLORS.t2,
    fontFamily: 'DMSans-Medium',
  },
  topicStatBold: {
    fontFamily: 'DMMono-Medium',
    fontWeight: '700',
    color: COLORS.t1,
  },
  topicStatMuted: {
    fontSize: 11.5,
    color: COLORS.t3,
    fontFamily: 'DMSans-Medium',
  },
  topicProgressTrack: {
    height: 4,
    borderRadius: 2,
    backgroundColor: '#F1F0EB',
    overflow: 'hidden',
    marginTop: 8,
  },
  topicProgressFill: {
    height: '100%',
    borderRadius: 2,
  },
  topicCtaButton: {
    flexDirection: 'row',
    alignItems: 'center',
    alignSelf: 'flex-end',
    marginTop: 8,
    gap: 4,
    backgroundColor: '#F3F0FF',
    paddingHorizontal: 9,
    paddingVertical: 4.5,
    borderRadius: 8,
  },
  topicCtaText: {
    fontSize: 11,
    color: COLORS.violet,
    fontFamily: 'DMSans-Bold',
  },
  actionsContainer: {
    gap: 10,
    marginTop: 6,
  },
  primaryButton: {
    backgroundColor: COLORS.violet,
    paddingHorizontal: 20,
    paddingVertical: 12,
    borderRadius: 18,
  },
  primaryButtonText: {
    color: COLORS.surface,
    fontWeight: 'bold',
    fontSize: 14,
    fontFamily: 'DMSans-Bold',
  },
  reviewButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#5B4FE8',
    paddingVertical: 15,
    borderRadius: 18,
    shadowColor: '#5B4FE8',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 10,
    elevation: 5,
    gap: 8,
  },
  reviewButtonText: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontSize: 15,
  },
  anotherQuizButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#FFFFFF',
    borderWidth: 1.5,
    borderColor: '#5B4FE8',
    paddingVertical: 13.5,
    borderRadius: 18,
    gap: 8,
  },
  anotherQuizText: {
    color: '#5B4FE8',
    fontFamily: 'DMSans-Bold',
    fontSize: 14,
  },
  learnTabButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#F8F7F4',
    borderWidth: 1,
    borderColor: '#E8E7E3',
    paddingVertical: 13.5,
    borderRadius: 18,
    gap: 8,
  },
  learnTabText: {
    color: '#5C5C70',
    fontFamily: 'DMSans-Bold',
    fontSize: 13.5,
  },
});
