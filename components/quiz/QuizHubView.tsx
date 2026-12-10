import React, { useState, useMemo } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  ScrollView,
  ActivityIndicator,
  Alert,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import * as Haptics from 'expo-haptics';
import {
  ArrowLeft,
  ArrowRight,
  BookOpen,
  Target,
  Clock,
  Sparkles,
  Sliders,
  CheckCircle2,
  Zap,
  Award,
  Calendar,
  Layers,
  TrendingUp,
  Flame,
  Shield,
  GraduationCap,
  Building2,
  Check,
} from 'lucide-react-native';
import { COLORS, SPACING, RADIUS, TYPOGRAPHY } from '@/constants/theme';
import { useUserExamEnrollments, useSyllabus } from '@/lib/hooks/use-syllabus';
import { useExamSubjects, useExams } from '@/lib/hooks/use-exams';
import { useStartQuizMutation, useQuizHistory, useLoadQuizAttemptReviewMutation } from '@/lib/hooks/use-quiz';
import { useAuthStore } from '@/lib/store/auth.store';
import { QuestionDifficulty, QuestionCountOption } from '@/types/quiz.types';
import { supabase } from '@/lib/supabase/client';

interface QuizHubViewProps {
  embedded?: boolean;
}

const DIFFICULTY_CONFIG: Record<
  QuestionDifficulty,
  {
    label: string;
    subLabel: string;
    IconComponent: React.ComponentType<{ size: number; color: string; strokeWidth?: number }>;
    color: string;
    activeBg: string;
    activeBorder: string;
    activeText: string;
  }
> = {
  easy: {
    label: 'Easy',
    subLabel: 'Fundamentals',
    IconComponent: Shield,
    color: '#10B981',
    activeBg: '#ECFDF5',
    activeBorder: '#10B981',
    activeText: '#065F46',
  },
  medium: {
    label: 'Medium',
    subLabel: 'Core PYQs',
    IconComponent: Zap,
    color: '#F59E0B',
    activeBg: '#FFFBEB',
    activeBorder: '#F59E0B',
    activeText: '#92400E',
  },
  hard: {
    label: 'Hard',
    subLabel: 'Rank Decider',
    IconComponent: Flame,
    color: '#EF4444',
    activeBg: '#FEF2F2',
    activeBorder: '#EF4444',
    activeText: '#991B1B',
  },
};

const QUESTION_COUNT_OPTIONS: {
  count: QuestionCountOption;
  label: string;
  duration: string;
  badge?: string;
}[] = [
  { count: 5, label: 'Rapid Sprint', duration: '7 min', badge: 'QUICK' },
  { count: 10, label: 'Standard Drill', duration: '15 min', badge: 'POPULAR' },
  { count: 15, label: 'Deep Practice', duration: '22 min' },
  { count: 20, label: 'Full Mock', duration: '30 min', badge: 'EXAM' },
];

export function QuizHubView({ embedded = false }: QuizHubViewProps) {
  const router = useRouter();
  const { data: enrollments, isLoading: isEnrollmentsLoading } = useUserExamEnrollments();
  const { profile } = useAuthStore();
  const { data: allExams } = useExams();
  const { data: syllabus } = useSyllabus();

  // Combine user enrolled exams from both user_exam_enrollments table and profile.sub_category
  const userExamsList = useMemo(() => {
    const list: { id: string; slug: string; name: string }[] = [];
    const seenIds = new Set<string>();

    if (enrollments && enrollments.length > 0) {
      enrollments.forEach((en) => {
        const matched = allExams?.find(
          (e) => e.id === en.exam_id || e.slug === en.exam_slug
        );
        const name = matched?.name || en.exam_slug.toUpperCase().replace(/-/g, ' ');
        if (!seenIds.has(en.exam_id)) {
          seenIds.add(en.exam_id);
          list.push({ id: en.exam_id, slug: en.exam_slug, name });
        }
      });
    }

    if (profile?.sub_category && Array.isArray(profile.sub_category) && allExams) {
      profile.sub_category.forEach((subCat) => {
        const matched = allExams.find(
          (e) => e.slug === subCat || e.name.toLowerCase() === subCat.toLowerCase() || e.id === subCat
        );
        if (matched && !seenIds.has(matched.id)) {
          seenIds.add(matched.id);
          list.push({ id: matched.id, slug: matched.slug, name: matched.name });
        }
      });
    }

    return list;
  }, [enrollments, profile?.sub_category, allExams]);

  // Selected Exam State for Multi-Exam Switcher
  const [selectedExamId, setSelectedExamId] = useState<string | null>(null);

  // Active Selected Exam (default to first enrolled exam or selection)
  const activeEnrollment = useMemo<{ id: string; slug: string; name: string } | null>(() => {
    if (userExamsList.length === 0) {
      if (enrollments && enrollments.length > 0) {
        const en = enrollments[0];
        const matched = allExams?.find((e) => e.id === en.exam_id || e.slug === en.exam_slug);
        return {
          id: en.exam_id,
          slug: en.exam_slug,
          name: matched?.name || en.exam_slug.toUpperCase().replace(/-/g, ' '),
        };
      }
      return null;
    }
    if (selectedExamId) {
      const found = userExamsList.find((e) => e.id === selectedExamId);
      if (found) return found;
    }
    return userExamsList[0];
  }, [userExamsList, selectedExamId, enrollments, allExams]);

  // Subjects corresponding to the active chosen exam
  const { data: examSubjects } = useExamSubjects(activeEnrollment?.id);

  // Quiz Configuration State
  const [pyqOnly, setPyqOnly] = useState<boolean>(true);
  const [selectedYear, setSelectedYear] = useState<number | null>(null);
  const [selectedDifficulties, setSelectedDifficulties] = useState<QuestionDifficulty[]>([
    'easy',
    'medium',
    'hard',
  ]);
  const [selectedSubject, setSelectedSubject] = useState<{ id: string | null; name: string } | null>(null);
  const [questionCount, setQuestionCount] = useState<QuestionCountOption>(10);
  const [durationMinutes] = useState<number | null>(null);

  const availableYears = [2024, 2023, 2022, 2021, 2020, 2019, 2018, 2017, 2016, 2015, 2014, 2013, 2012, 2011, 2010];

  const startQuizMutation = useStartQuizMutation();
  const loadReviewMutation = useLoadQuizAttemptReviewMutation();
  const [loadingAttemptId, setLoadingAttemptId] = useState<string | null>(null);
  const { data: recentAttempts } = useQuizHistory(activeEnrollment?.id);

  const handleOpenAttemptReview = async (attempt: any) => {
    if (attempt.status !== 'completed' && attempt.status !== 'expired') {
      Alert.alert('Review Unavailable', 'Only completed or expired quiz attempts can be reviewed.');
      return;
    }
    try {
      Haptics.selectionAsync().catch(() => {});
      setLoadingAttemptId(attempt.id);
      await loadReviewMutation.mutateAsync(attempt.id);
      router.push('/quiz/review');
    } catch (err: any) {
      Alert.alert('Unable to Load Review', err?.message || 'Could not load solutions for this attempt.');
    } finally {
      setLoadingAttemptId(null);
    }
  };

  // Computed practice summary metrics
  const practiceSummary = useMemo(() => {
    if (!recentAttempts || recentAttempts.length === 0) {
      return { totalAttempts: 0, avgAccuracy: 0, totalXp: 0 };
    }
    const completed = recentAttempts.filter((a: any) => a.status === 'completed');
    const totalAttempts = completed.length;
    const avgAccuracy =
      totalAttempts > 0
        ? Math.round(completed.reduce((acc: number, a: any) => acc + (a.accuracy_percentage || 0), 0) / totalAttempts)
        : 0;
    const totalXp = completed.reduce((acc: number, a: any) => acc + (a.xp_awarded || 0), 0);
    return { totalAttempts, avgAccuracy, totalXp };
  }, [recentAttempts]);

  // Subject options with IDs extracted from master exam subjects or grouped syllabus (Strictly deduplicated)
  const subjectsList = useMemo(() => {
    const rawList: { id: string | null; name: string }[] = [];

    if (examSubjects && examSubjects.length > 0) {
      examSubjects.forEach((s) => {
        if (s.name && s.name.trim()) {
          rawList.push({
            id: s.subject_id,
            name: s.name.trim(),
          });
        }
      });
    } else if (syllabus) {
      Object.keys(syllabus).forEach((name) => {
        if (name && name.trim()) {
          rawList.push({
            id: null,
            name: name.trim(),
          });
        }
      });
    }

    // Deduplicate and canonicalize subject names
    const uniqueMap = new Map<string, { id: string | null; name: string }>();
    rawList.forEach((item) => {
      let cleanName = item.name.trim();
      if (cleanName.toLowerCase().includes('biology')) {
        cleanName = 'Biology';
      }
      const lower = cleanName.toLowerCase();
      if (!uniqueMap.has(lower)) {
        uniqueMap.set(lower, { id: item.id, name: cleanName });
      } else if (!uniqueMap.get(lower)?.id && item.id) {
        uniqueMap.set(lower, { id: item.id, name: cleanName });
      }
    });

    return Array.from(uniqueMap.values());
  }, [examSubjects, syllabus]);

  // Difficulty Toggle Handler
  const toggleDifficulty = (diff: QuestionDifficulty) => {
    Haptics.selectionAsync().catch(() => {});
    if (selectedDifficulties.includes(diff)) {
      if (selectedDifficulties.length === 1) {
        Alert.alert('Selection Required', 'At least one difficulty level must remain selected.');
        return;
      }
      setSelectedDifficulties(selectedDifficulties.filter((d) => d !== diff));
    } else {
      setSelectedDifficulties([...selectedDifficulties, diff]);
    }
  };

  // Launch Quiz Session Handler
  const handleStartQuiz = async () => {
    const targetExamId = activeEnrollment?.id;
    if (!targetExamId) {
      Alert.alert('Exam Required', 'Please enroll in an examination before starting practice.');
      return;
    }

    Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Medium).catch(() => {});

    try {
      let targetSubjectId: string | null = selectedSubject?.id || null;

      if (!targetSubjectId && selectedSubject?.name) {
        const matched = examSubjects?.find(
          (s) => s.name.toLowerCase().trim() === selectedSubject.name.toLowerCase().trim()
        );
        if (matched?.subject_id) {
          targetSubjectId = matched.subject_id;
        } else {
          try {
            const { data: subData } = await supabase
              .from('subjects')
              .select('id')
              .ilike('name', selectedSubject.name.trim())
              .limit(1)
              .maybeSingle();
            if (subData?.id) {
              targetSubjectId = subData.id;
            }
          } catch {
            // ignore network fallback error
          }
        }
      }

      await startQuizMutation.mutateAsync({
        examId: targetExamId,
        examSlug: activeEnrollment?.slug || null,
        subjectId: targetSubjectId,
        subjectName: selectedSubject?.name || null,
        difficulties: selectedDifficulties,
        pyqOnly,
        pyqYear: pyqOnly ? selectedYear : null,
        questionCount,
        durationMinutes,
      });

      router.push('/quiz/active');
    } catch (err: any) {
      const errMsg = err?.message || '';
      if (errMsg.includes('INSUFFICIENT_QUESTIONS')) {
        Alert.alert(
          'Questions Unavailable',
          'Selected exam / chapter me abhi questions upload ho rahe hain. Kripya question count kam karein (5 questions) ya filters relax karein.'
        );
      } else {
        Alert.alert(
          'Unable to Start Quiz',
          errMsg || 'Could not find enough matching questions. Please try relaxing difficulty filters.'
        );
      }
    }
  };

  const examCategoryBadge = useMemo(() => {
    const slug = (activeEnrollment?.slug || '').toLowerCase();
    if (slug.includes('neet') || slug.includes('aiims') || slug.includes('medical')) {
      return { label: 'Medical Entrance', color: '#10B981', IconComponent: Target };
    }
    if (slug.includes('jee') || slug.includes('gate') || slug.includes('engineering') || slug.includes('bitsat')) {
      return { label: 'Engineering Entrance', color: '#6366F1', IconComponent: GraduationCap };
    }
    if (slug.includes('upsc') || slug.includes('ssc') || slug.includes('railway') || slug.includes('defence') || slug.includes('banking')) {
      return { label: 'Govt & Sarkari Exam', color: '#F59E0B', IconComponent: Building2 };
    }
    if (slug.includes('board') || slug.includes('class') || slug.includes('10th') || slug.includes('12th')) {
      return { label: 'Board Curriculum', color: '#EC4899', IconComponent: BookOpen };
    }
    return { label: 'Competitive Exam', color: '#8B5CF6', IconComponent: Award };
  }, [activeEnrollment]);

  const activeExamName = useMemo(() => {
    if (!activeEnrollment) return '';
    if ((activeEnrollment as any).name) return (activeEnrollment as any).name;
    const slug = (activeEnrollment as any).slug || (activeEnrollment as any).exam_slug || '';
    return slug.toUpperCase().replace(/-/g, ' ');
  }, [activeEnrollment]);

  const Wrapper = embedded ? View : SafeAreaView;

  if (isEnrollmentsLoading) {
    return (
      <Wrapper style={styles.container}>
        <View style={styles.centerContainer}>
          <ActivityIndicator size="large" color={COLORS.violet} />
          <Text style={styles.loadingText}>Loading exam curriculum...</Text>
        </View>
      </Wrapper>
    );
  }

  if (!activeEnrollment) {
    return (
      <Wrapper style={styles.container}>
        {!embedded && (
          <View style={styles.header}>
            <TouchableOpacity onPress={() => router.back()} style={styles.backButton}>
              <ArrowLeft size={22} color={COLORS.t1} />
            </TouchableOpacity>
            <Text style={styles.headerTitle}>Quiz Hub</Text>
          </View>
        )}
        <View style={styles.centerContainer}>
          <View style={styles.emptyIconCircle}>
            <Target size={40} color={COLORS.violet} />
          </View>
          <Text style={styles.emptyTitle}>No Target Exam Selected</Text>
          <Text style={styles.emptySubtitle}>
            Select your competitive exam in the Syllabus tab to unlock official 15-year PYQs and timed assessments.
          </Text>
          {!embedded && (
            <TouchableOpacity
              style={styles.primaryButton}
              onPress={() => router.replace('/(tabs)/learn')}
              activeOpacity={0.85}
            >
              <Text style={styles.primaryButtonText}>Go to Syllabus</Text>
            </TouchableOpacity>
          )}
        </View>
      </Wrapper>
    );
  }

  return (
    <Wrapper style={styles.container}>
      {/* Top Header (only shown when standalone route) */}
      {!embedded && (
        <View style={styles.header}>
          <TouchableOpacity onPress={() => router.back()} style={styles.backButton} activeOpacity={0.7}>
            <ArrowLeft size={20} color="#17172A" />
          </TouchableOpacity>
          <View style={styles.headerTitleWrap}>
            <Text style={styles.headerTitle}>Quiz Hub</Text>
            <Text style={styles.headerSubtitle}>{activeExamName.toUpperCase()} ASSESSMENT</Text>
          </View>
          <View style={{ width: 40 }} />
        </View>
      )}

      <ScrollView
        contentContainerStyle={[
          styles.scrollContent,
          embedded && { paddingTop: 4, paddingBottom: 120 },
        ]}
        showsVerticalScrollIndicator={false}
      >
        {/* MULTI-EXAM SELECTOR SWITCHER (When user has 2+ target exams) */}
        {userExamsList.length > 1 && (
          <View style={styles.examPickerSection}>
            <View style={styles.examPickerHeaderRow}>
              <View style={styles.examPickerTitleRow}>
                <Layers size={14} color="#5B4FE8" />
                <Text style={styles.examPickerTitle}>TARGET EXAMINATION</Text>
              </View>
              <View style={styles.examPickerCountBadge}>
                <Text style={styles.examPickerCountText}>{userExamsList.length} ENROLLED</Text>
              </View>
            </View>

            <ScrollView
              horizontal
              showsHorizontalScrollIndicator={false}
              contentContainerStyle={styles.examPickerScrollContent}
            >
              {userExamsList.map((examItem) => {
                const isSelected = activeEnrollment?.id === examItem.id;
                return (
                  <TouchableOpacity
                    key={examItem.id}
                    style={[
                      styles.examPickerTab,
                      isSelected && styles.examPickerTabActive,
                    ]}
                    onPress={() => {
                      if (!isSelected) {
                        Haptics.selectionAsync().catch(() => {});
                        setSelectedExamId(examItem.id);
                        setSelectedSubject(null);
                      }
                    }}
                    activeOpacity={0.75}
                  >
                    <View
                      style={[
                        styles.examPickerDot,
                        isSelected && styles.examPickerDotActive,
                      ]}
                    />
                    <Text
                      style={[
                        styles.examPickerTabText,
                        isSelected && styles.examPickerTabTextActive,
                      ]}
                    >
                      {examItem.name}
                    </Text>
                    {isSelected && (
                      <View style={styles.activeCheckPill}>
                        <Check size={11} color="#FFFFFF" strokeWidth={3} />
                      </View>
                    )}
                  </TouchableOpacity>
                );
              })}
            </ScrollView>
          </View>
        )}

        {/* PRACTICE SUMMARY METRICS STRIP */}
        <View style={styles.statsStripContainer}>
          <View style={styles.statBox}>
            <Text style={styles.statNumber}>
              {practiceSummary.totalAttempts > 0 ? practiceSummary.totalAttempts : '0'}
            </Text>
            <Text style={styles.statLabel}>Tests Taken</Text>
          </View>

          <View style={styles.statDivider} />

          <View style={styles.statBox}>
            <Text style={[styles.statNumber, { color: '#059669' }]}>
              {practiceSummary.totalAttempts > 0 ? `${practiceSummary.avgAccuracy}%` : '100%'}
            </Text>
            <Text style={styles.statLabel}>Avg Accuracy</Text>
          </View>

          <View style={styles.statDivider} />

          <View style={styles.statBox}>
            <Text style={[styles.statNumber, { color: '#B45309' }]}>
              {practiceSummary.totalAttempts > 0 ? `+${practiceSummary.totalXp}` : '+50'}
            </Text>
            <Text style={styles.statLabel}>XP Earned</Text>
          </View>
        </View>

        {/* SECTION: EXAMINATION YEAR SELECTOR (When PYQ mode is ON) */}
        {pyqOnly && (
          <View style={styles.filterSection}>
            <View style={styles.sectionHeaderRow}>
              <Text style={styles.sectionTitle}>EXAMINATION YEAR</Text>
            </View>

            <ScrollView
              horizontal
              showsHorizontalScrollIndicator={false}
              contentContainerStyle={styles.horizontalScrollContent}
            >
              <TouchableOpacity
                style={[styles.yearChip, selectedYear === null && styles.yearChipActive]}
                onPress={() => {
                  Haptics.selectionAsync().catch(() => {});
                  setSelectedYear(null);
                }}
                activeOpacity={0.7}
              >
                <Text style={[styles.yearChipText, selectedYear === null && styles.yearChipTextActive]}>
                  All 15 Years
                </Text>
              </TouchableOpacity>

              {availableYears.map((yr) => {
                const isSelected = selectedYear === yr;
                return (
                  <TouchableOpacity
                    key={yr}
                    style={[styles.yearChip, isSelected && styles.yearChipActive]}
                    onPress={() => {
                      Haptics.selectionAsync().catch(() => {});
                      setSelectedYear(yr);
                    }}
                    activeOpacity={0.7}
                  >
                    <Text style={[styles.yearChipText, isSelected && styles.yearChipTextActive]}>
                      {yr} Paper
                    </Text>
                  </TouchableOpacity>
                );
              })}
            </ScrollView>
          </View>
        )}

        {/* SECTION: DIFFICULTY LEVELS MULTI-SELECT */}
        <View style={styles.filterSection}>
          <View style={styles.sectionHeaderRow}>
            <Text style={styles.sectionTitle}>DIFFICULTY LEVELS</Text>
          </View>

          <View style={styles.difficultyRow}>
            {(['easy', 'medium', 'hard'] as QuestionDifficulty[]).map((diff) => {
              const isSelected = selectedDifficulties.includes(diff);
              const cfg = DIFFICULTY_CONFIG[diff];

              return (
                <TouchableOpacity
                  key={diff}
                  style={[
                    styles.difficultyCard,
                    isSelected && {
                      backgroundColor: cfg.activeBg,
                      borderColor: cfg.activeBorder,
                      shadowColor: cfg.color,
                      shadowOpacity: 0.18,
                    },
                  ]}
                  onPress={() => toggleDifficulty(diff)}
                  activeOpacity={0.75}
                >
                  <View style={styles.difficultyTopRow}>
                    <Text
                      style={[
                        styles.difficultyTitle,
                        isSelected && { color: cfg.activeText, fontWeight: '700' },
                      ]}
                    >
                      {cfg.label}
                    </Text>
                    {isSelected && (
                      <CheckCircle2 size={14} color={cfg.color} strokeWidth={2.4} />
                    )}
                  </View>
                  <Text style={styles.difficultySubtitle}>{cfg.subLabel}</Text>
                </TouchableOpacity>
              );
            })}
          </View>
        </View>

        {/* SECTION: SUBJECT FOCUS FILTER */}
        {subjectsList.length > 0 && (
          <View style={styles.filterSection}>
            <View style={styles.sectionHeaderRow}>
              <Text style={styles.sectionTitle}>SUBJECT FOCUS</Text>
            </View>

            <ScrollView
              horizontal
              showsHorizontalScrollIndicator={false}
              contentContainerStyle={styles.horizontalScrollContent}
            >
              <TouchableOpacity
                style={[styles.subjectChip, selectedSubject === null && styles.subjectChipActive]}
                onPress={() => {
                  Haptics.selectionAsync().catch(() => {});
                  setSelectedSubject(null);
                }}
                activeOpacity={0.7}
              >
                <Text style={[styles.subjectChipText, selectedSubject === null && styles.subjectChipTextActive]}>
                  All Subjects
                </Text>
              </TouchableOpacity>

              {subjectsList.map((subj, index) => {
                const isSelected = selectedSubject?.name === subj.name;
                return (
                  <TouchableOpacity
                    key={`subj_${subj.id || subj.name}_${index}`}
                    style={[styles.subjectChip, isSelected && styles.subjectChipActive]}
                    onPress={() => {
                      Haptics.selectionAsync().catch(() => {});
                      setSelectedSubject(subj);
                    }}
                    activeOpacity={0.7}
                  >
                    <Text style={[styles.subjectChipText, isSelected && styles.subjectChipTextActive]}>
                      {subj.name}
                    </Text>
                  </TouchableOpacity>
                );
              })}
            </ScrollView>
          </View>
        )}

        {/* SECTION: NUMBER OF QUESTIONS */}
        <View style={styles.filterSection}>
          <View style={styles.sectionHeaderRow}>
            <Text style={styles.sectionTitle}>SESSION LENGTH</Text>
          </View>

          <View style={styles.countCardsGrid}>
            {QUESTION_COUNT_OPTIONS.map((item) => {
              const isSelected = questionCount === item.count;
              return (
                <TouchableOpacity
                  key={item.count}
                  style={[styles.countCard, isSelected && styles.countCardActive]}
                  onPress={() => {
                    Haptics.selectionAsync().catch(() => {});
                    setQuestionCount(item.count);
                  }}
                  activeOpacity={0.8}
                >
                  {item.badge && (
                    <View style={[styles.countBadge, isSelected && styles.countBadgeActive]}>
                      <Text style={[styles.countBadgeText, isSelected && styles.countBadgeTextActive]}>
                        {item.badge}
                      </Text>
                    </View>
                  )}
                  <Text style={[styles.countCardNumber, isSelected && styles.countCardNumberActive]}>
                    {item.count}
                  </Text>
                  <Text style={[styles.countCardLabel, isSelected && styles.countCardLabelActive]}>
                    {item.label}
                  </Text>
                  <Text style={[styles.countCardDuration, isSelected && styles.countCardDurationActive]}>
                    {item.duration}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>
        </View>

        {/* SECTION: TIMED ASSESSMENT & MARKING SCHEME CARD */}
        <View style={styles.rulesCard}>
          <View style={styles.rulesTopRow}>
            <View style={styles.rulesIconBadge}>
              <Clock size={18} color="#5B4FE8" />
            </View>
            <View style={styles.rulesTextCol}>
              <Text style={styles.rulesTitle}>
                {durationMinutes
                  ? `${durationMinutes} Minutes`
                  : `${Math.round(questionCount * 1.5)} Minutes (${Math.round(questionCount * 1.5 * 60 / questionCount)}s / q)`}
              </Text>
              <Text style={styles.rulesSubtitle}>Server-authoritative auto-submitting timer</Text>
            </View>
            <View style={styles.timedBadgePill}>
              <Text style={styles.timedBadgeText}>SCORED</Text>
            </View>
          </View>

          <View style={styles.rulesDivider} />

          <View style={styles.markingSchemeRow}>
            <View style={styles.markingItem}>
              <View style={[styles.markingDot, { backgroundColor: '#10B981' }]} />
              <Text style={styles.markingText}>Correct: <Text style={styles.markingBold}>+4</Text></Text>
            </View>
            <View style={styles.markingItem}>
              <View style={[styles.markingDot, { backgroundColor: '#EF4444' }]} />
              <Text style={styles.markingText}>Incorrect: <Text style={[styles.markingBold, { color: '#EF4444' }]}>-1</Text></Text>
            </View>
            <View style={styles.markingItem}>
              <View style={[styles.markingDot, { backgroundColor: '#94A3B8' }]} />
              <Text style={styles.markingText}>Skipped: <Text style={styles.markingBold}>0</Text></Text>
            </View>
          </View>
        </View>

        {/* PRIMARY CTA: START ASSESSMENT BUTTON */}
        <TouchableOpacity
          style={[styles.primaryButton, startQuizMutation.isPending && styles.buttonDisabled]}
          onPress={handleStartQuiz}
          disabled={startQuizMutation.isPending}
          activeOpacity={0.88}
        >
          {startQuizMutation.isPending ? (
            <ActivityIndicator size="small" color="#FFFFFF" />
          ) : (
            <View style={styles.primaryButtonContent}>
              <Text style={styles.primaryButtonText}>Start Practice Assessment</Text>
              <ArrowRight size={18} color="#FFFFFF" strokeWidth={2.4} />
            </View>
          )}
        </TouchableOpacity>

        {/* SECTION: RECENT QUIZ ATTEMPTS HISTORY */}
        {recentAttempts && recentAttempts.length > 0 && (
          <View style={styles.historySection}>
            <View style={styles.historySectionHeader}>
              <View style={styles.sectionHeaderRow}>
                <Award size={15} color="#5B4FE8" />
                <Text style={styles.sectionTitle}>RECENT QUIZ ATTEMPTS</Text>
              </View>
              <Text style={styles.historyCountText}>{recentAttempts.length} total</Text>
            </View>

            {recentAttempts.slice(0, 5).map((attempt: any) => {
              const accuracy = Math.round(attempt.accuracy_percentage || 0);
              const isGood = accuracy >= 70;
              const isAvg = accuracy >= 40 && accuracy < 70;
              const accuracyColor = isGood ? '#10B981' : isAvg ? '#F59E0B' : '#EF4444';
              const accuracyBg = isGood ? '#ECFDF5' : isAvg ? '#FFFBEB' : '#FEF2F2';
              const isReviewable = attempt.status === 'completed' || attempt.status === 'expired';
              const isLoadingThis = loadingAttemptId === attempt.id;

              return (
                <TouchableOpacity
                  key={attempt.id}
                  style={styles.historyCard}
                  onPress={() => handleOpenAttemptReview(attempt)}
                  disabled={!isReviewable || isLoadingThis}
                  activeOpacity={0.75}
                >
                  <View style={styles.historyCardLeft}>
                    <View style={[styles.historyBadge, { backgroundColor: accuracyBg, borderColor: `${accuracyColor}40` }]}>
                      <Text style={[styles.historyBadgeText, { color: accuracyColor }]}>
                        {accuracy}%
                      </Text>
                    </View>
                    <View style={styles.historyInfoCol}>
                      <Text style={styles.historyExamName} numberOfLines={1}>
                        {activeExamName} Drill
                      </Text>
                      <Text style={styles.historyDate}>
                        {new Date(attempt.created_at).toLocaleDateString('en-IN', {
                          day: 'numeric',
                          month: 'short',
                          hour: '2-digit',
                          minute: '2-digit',
                        })}
                        {isReviewable ? ' · Tap to review' : ''}
                      </Text>
                    </View>
                  </View>

                  <View style={styles.historyCardRight}>
                    <View style={styles.historyXpPill}>
                      {isLoadingThis ? (
                        <ActivityIndicator size="small" color="#5B4FE8" />
                      ) : (
                        <Text style={styles.historyXpText}>+{attempt.xp_awarded || 0} XP</Text>
                      )}
                    </View>
                    <Text
                      style={[
                        styles.historyStatusText,
                        attempt.status === 'completed' ? styles.statusCompleted : styles.statusExpired,
                      ]}
                    >
                      {attempt.status === 'completed' ? 'Score: ' + Math.round(attempt.total_score || 0) : 'ABANDONED'}
                    </Text>
                  </View>
                </TouchableOpacity>
              );
            })}
          </View>
        )}
      </ScrollView>
    </Wrapper>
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
    padding: SPACING.xxl,
  },
  emptyIconCircle: {
    width: 80,
    height: 80,
    borderRadius: 40,
    backgroundColor: '#EAE8FD',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 16,
  },
  loadingText: {
    marginTop: SPACING.md,
    fontSize: TYPOGRAPHY.sizes.sm,
    color: COLORS.t2,
    fontFamily: 'DMSans-Medium',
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
  scrollContent: {
    paddingHorizontal: 20,
    paddingBottom: 48,
  },

  // MULTI-EXAM SELECTOR SWITCHER
  examPickerSection: {
    marginBottom: 16,
  },
  examPickerHeaderRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 10,
    paddingHorizontal: 2,
  },
  examPickerTitleRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  examPickerTitle: {
    fontSize: 11,
    fontFamily: 'DMSans-Bold',
    color: '#5C5C70',
    letterSpacing: 0.9,
    fontWeight: '700',
  },
  examPickerCountBadge: {
    backgroundColor: '#EAE8FD',
    paddingHorizontal: 7,
    paddingVertical: 2,
    borderRadius: 6,
  },
  examPickerCountText: {
    fontSize: 9.5,
    fontFamily: 'DMMono-Medium',
    fontWeight: '700',
    color: '#5B4FE8',
  },
  examPickerScrollContent: {
    gap: 8,
    paddingVertical: 2,
  },
  examPickerTab: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 7,
    paddingHorizontal: 15,
    paddingVertical: 10,
    borderRadius: 18,
    backgroundColor: '#FFFFFF',
    borderWidth: 1.5,
    borderColor: '#E8E7E3',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.04,
    shadowRadius: 5,
    elevation: 1,
  },
  examPickerTabActive: {
    backgroundColor: '#1E1B4B',
    borderColor: '#1E1B4B',
    shadowColor: '#1E1B4B',
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.25,
    shadowRadius: 6,
    elevation: 3,
  },
  examPickerDot: {
    width: 7,
    height: 7,
    borderRadius: 3.5,
    backgroundColor: '#94A3B8',
  },
  examPickerDotActive: {
    backgroundColor: '#34D399',
  },
  examPickerTabText: {
    fontSize: 13,
    fontFamily: 'DMSans-Medium',
    color: '#334155',
    fontWeight: '600',
  },
  examPickerTabTextActive: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
  },
  activeCheckPill: {
    width: 16,
    height: 16,
    borderRadius: 8,
    backgroundColor: '#5B4FE8',
    alignItems: 'center',
    justifyContent: 'center',
    marginLeft: 2,
  },

  // HERO CARD (Ultra-Premium Midnight Navy & Violet Aura)
  heroCard: {
    backgroundColor: '#0F1026',
    borderRadius: 26,
    padding: 22,
    marginBottom: 16,
    borderWidth: 1,
    borderColor: 'rgba(139, 92, 246, 0.22)',
    overflow: 'hidden',
    position: 'relative',
    shadowColor: '#0F1026',
    shadowOffset: { width: 0, height: 10 },
    shadowOpacity: 0.35,
    shadowRadius: 20,
    elevation: 8,
  },
  heroGlowTop: {
    position: 'absolute',
    top: -60,
    right: -40,
    width: 220,
    height: 220,
    borderRadius: 110,
    backgroundColor: 'rgba(91, 79, 232, 0.28)',
  },
  heroGlowBottom: {
    position: 'absolute',
    bottom: -40,
    left: -30,
    width: 160,
    height: 160,
    borderRadius: 80,
    backgroundColor: 'rgba(139, 92, 246, 0.16)',
  },
  heroTopRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 12,
    zIndex: 2,
  },
  liveEnginePill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: 'rgba(16, 185, 129, 0.12)',
    borderWidth: 1,
    borderColor: 'rgba(16, 185, 129, 0.35)',
    paddingHorizontal: 9,
    paddingVertical: 4,
    borderRadius: 12,
  },
  pulseDot: {
    width: 6,
    height: 6,
    borderRadius: 3,
    backgroundColor: '#10B981',
  },
  liveEngineText: {
    fontFamily: 'DMMono-Medium',
    fontSize: 10,
    color: '#34D399',
    letterSpacing: 0.8,
    fontWeight: '700',
  },
  examCategoryPill: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'rgba(255, 255, 255, 0.08)',
    borderWidth: 1,
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: 12,
  },
  examCategoryText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 11,
    fontWeight: '700',
  },
  heroExamTitle: {
    color: '#FFFFFF',
    fontSize: 23,
    fontFamily: 'Outfit-Bold',
    fontWeight: 'bold',
    letterSpacing: -0.5,
    marginBottom: 6,
    zIndex: 2,
  },
  heroSubtitle: {
    color: '#94A3B8',
    fontSize: 13,
    lineHeight: 19,
    fontFamily: 'DMSans',
    marginBottom: 16,
    zIndex: 2,
  },
  heroFeatureRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    zIndex: 2,
  },
  heroFeatureChip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: 'rgba(255, 255, 255, 0.08)',
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.12)',
    borderRadius: 14,
    paddingHorizontal: 10,
    paddingVertical: 5,
  },
  heroFeatureText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#E2E8F0',
    fontWeight: '600',
  },

  // STATS STRIP CONTAINER
  statsStripContainer: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#FFFFFF',
    borderRadius: 16,
    paddingVertical: 10,
    paddingHorizontal: 10,
    marginBottom: 14,
    borderWidth: 1,
    borderColor: '#EAE8E3',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.04,
    shadowRadius: 6,
    elevation: 2,
  },
  statBox: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  statIconWrap: {
    width: 24,
    height: 24,
    borderRadius: 12,
    backgroundColor: '#EAE8FD',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 3,
  },
  statNumber: {
    fontFamily: 'Outfit-Bold',
    fontSize: 15,
    color: '#17172A',
    fontWeight: '700',
  },
  statLabel: {
    fontFamily: 'DMSans-Medium',
    fontSize: 10.5,
    color: '#7E8098',
    marginTop: 1,
  },
  statDivider: {
    width: 1,
    height: 26,
    backgroundColor: '#EAE8E3',
  },

  // SECTION TITLES WITH ICONS
  sectionHeaderRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginBottom: 8,
    marginTop: 2,
  },
  sectionTitle: {
    fontSize: 11.5,
    color: '#5C5C70',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
    letterSpacing: 1.1,
    textTransform: 'uppercase',
  },

  // MODE SEGMENT SWITCHER
  modeSegmentContainer: {
    flexDirection: 'row',
    backgroundColor: '#FFFFFF',
    borderRadius: 18,
    padding: 5,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    marginBottom: 18,
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.03,
    shadowRadius: 6,
    elevation: 1,
  },
  modeSegmentBtn: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 12,
    borderRadius: 14,
    gap: 8,
    backgroundColor: 'transparent',
  },
  modeSegmentBtnActive: {
    backgroundColor: '#5B4FE8',
    shadowColor: '#5B4FE8',
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.3,
    shadowRadius: 8,
    elevation: 3,
  },
  modeSegmentText: {
    fontSize: 13.5,
    color: '#475569',
    fontFamily: 'DMSans-Medium',
    fontWeight: '600',
  },
  modeSegmentTextActive: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
  },
  modeMicroBadge: {
    backgroundColor: '#F1F5F9',
    paddingHorizontal: 6,
    paddingVertical: 2,
    borderRadius: 6,
  },
  modeMicroBadgeActive: {
    backgroundColor: 'rgba(255, 255, 255, 0.22)',
  },
  modeMicroBadgeText: {
    fontSize: 9.5,
    fontFamily: 'DMMono-Medium',
    color: '#64748B',
    fontWeight: '700',
  },
  modeMicroBadgeTextActive: {
    color: '#FFFFFF',
  },

  filterSection: {
    marginBottom: 14,
  },

  // HORIZONTAL SCROLL CHIPS (Years / Subjects)
  horizontalScrollContent: {
    paddingVertical: 2,
    gap: 8,
  },
  yearChip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    paddingHorizontal: 13,
    paddingVertical: 7,
    backgroundColor: '#FFFFFF',
    borderRadius: 14,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.03,
    shadowRadius: 4,
    elevation: 1,
  },
  yearChipActive: {
    backgroundColor: '#5B4FE8',
    borderColor: '#5B4FE8',
    shadowColor: '#5B4FE8',
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.28,
    shadowRadius: 6,
    elevation: 3,
  },
  yearChipText: {
    fontSize: 13,
    fontFamily: 'DMSans-Medium',
    color: '#475569',
    fontWeight: '600',
  },
  yearChipTextActive: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
  },
  subjectChip: {
    paddingHorizontal: 14,
    paddingVertical: 7,
    backgroundColor: '#FFFFFF',
    borderRadius: 14,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.03,
    shadowRadius: 4,
    elevation: 1,
  },
  subjectChipActive: {
    backgroundColor: '#5B4FE8',
    borderColor: '#5B4FE8',
    shadowColor: '#5B4FE8',
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.28,
    shadowRadius: 6,
    elevation: 3,
  },
  subjectChipText: {
    fontSize: 13,
    fontFamily: 'DMSans-Medium',
    color: '#475569',
    fontWeight: '600',
  },
  subjectChipTextActive: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
  },

  // DIFFICULTY CARDS ROW (Vector Icons, Zero Emojis)
  difficultyRow: {
    flexDirection: 'row',
    gap: 8,
  },
  difficultyCard: {
    flex: 1,
    backgroundColor: '#FFFFFF',
    borderRadius: 14,
    paddingVertical: 9,
    paddingHorizontal: 9,
    borderWidth: 1.5,
    borderColor: '#EAE8E3',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.04,
    shadowRadius: 5,
    elevation: 1,
  },
  difficultyTopRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 4,
  },
  difficultyIconCircle: {
    width: 22,
    height: 22,
    borderRadius: 11,
    alignItems: 'center',
    justifyContent: 'center',
  },
  difficultyTitle: {
    fontSize: 12.5,
    fontFamily: 'DMSans-Bold',
    color: '#1E293B',
    fontWeight: '700',
  },
  difficultySubtitle: {
    fontSize: 9.5,
    fontFamily: 'DMSans-Medium',
    color: '#94A3B8',
    marginTop: 1,
  },

  // COUNT CARDS GRID
  countCardsGrid: {
    flexDirection: 'row',
    gap: 8,
  },
  countCard: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 9,
    paddingHorizontal: 4,
    backgroundColor: '#FFFFFF',
    borderRadius: 14,
    borderWidth: 1.5,
    borderColor: '#EAE8E3',
    position: 'relative',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.04,
    shadowRadius: 5,
    elevation: 1,
  },
  countCardActive: {
    backgroundColor: '#5B4FE8',
    borderColor: '#5B4FE8',
    shadowColor: '#5B4FE8',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 8,
    elevation: 4,
  },
  countBadge: {
    position: 'absolute',
    top: -8,
    backgroundColor: '#F1F5F9',
    paddingHorizontal: 5,
    paddingVertical: 2,
    borderRadius: 6,
    borderWidth: 1,
    borderColor: '#E2E8F0',
  },
  countBadgeActive: {
    backgroundColor: '#FDE047',
    borderColor: '#FDE047',
  },
  countBadgeText: {
    fontSize: 8.5,
    fontFamily: 'DMMono-Medium',
    fontWeight: '800',
    color: '#475569',
  },
  countBadgeTextActive: {
    color: '#78350F',
  },
  countCardNumber: {
    fontSize: 20,
    fontFamily: 'Outfit-Bold',
    color: '#1E293B',
    marginTop: 4,
  },
  countCardNumberActive: {
    color: '#FFFFFF',
  },
  countCardLabel: {
    fontSize: 10,
    fontFamily: 'DMSans-Bold',
    color: '#64748B',
    marginTop: 1,
    fontWeight: '700',
  },
  countCardLabelActive: {
    color: 'rgba(255, 255, 255, 0.9)',
  },
  countCardDuration: {
    fontSize: 9.5,
    fontFamily: 'DMMono-Medium',
    color: '#94A3B8',
    marginTop: 2,
  },
  countCardDurationActive: {
    color: 'rgba(255, 255, 255, 0.75)',
  },

  // RULES & MARKING SCHEME CARD
  rulesCard: {
    backgroundColor: '#FFFFFF',
    borderRadius: 16,
    padding: 12,
    borderWidth: 1,
    borderColor: '#EAE8FD',
    marginBottom: 16,
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.04,
    shadowRadius: 6,
    elevation: 2,
  },
  rulesTopRow: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  rulesIconBadge: {
    width: 36,
    height: 36,
    borderRadius: 12,
    backgroundColor: '#EAE8FD',
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 12,
  },
  rulesTextCol: {
    flex: 1,
  },
  rulesTitle: {
    fontSize: 14.5,
    fontFamily: 'Outfit-Bold',
    color: '#17172A',
  },
  rulesSubtitle: {
    fontSize: 11.5,
    fontFamily: 'DMSans',
    color: '#64748B',
    marginTop: 2,
  },
  timedBadgePill: {
    backgroundColor: '#F1F5F9',
    paddingHorizontal: 8,
    paddingVertical: 4,
    borderRadius: 8,
    borderWidth: 1,
    borderColor: '#E2E8F0',
  },
  timedBadgeText: {
    fontSize: 10,
    fontFamily: 'DMMono-Medium',
    color: '#5B4FE8',
    fontWeight: '800',
    letterSpacing: 0.5,
  },
  rulesDivider: {
    height: 1,
    backgroundColor: '#F1F5F9',
    marginVertical: 12,
  },
  markingSchemeRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 4,
  },
  markingItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  markingDot: {
    width: 7,
    height: 7,
    borderRadius: 3.5,
  },
  markingText: {
    fontSize: 11.5,
    fontFamily: 'DMSans-Medium',
    color: '#64748B',
  },
  markingBold: {
    fontFamily: 'DMMono-Medium',
    fontWeight: '700',
    color: '#1E293B',
  },

  // PRIMARY LAUNCH BUTTON
  primaryButton: {
    backgroundColor: '#5B4FE8',
    paddingVertical: 17,
    borderRadius: 20,
    alignItems: 'center',
    justifyContent: 'center',
    shadowColor: '#5B4FE8',
    shadowOffset: { width: 0, height: 8 },
    shadowOpacity: 0.38,
    shadowRadius: 16,
    elevation: 7,
  },
  primaryButtonContent: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 8,
  },
  buttonDisabled: {
    opacity: 0.65,
  },
  primaryButtonText: {
    fontSize: 15.5,
    fontFamily: 'DMSans-Bold',
    color: '#FFFFFF',
    fontWeight: '700',
    letterSpacing: 0.3,
  },

  // RECENT ATTEMPTS HISTORY
  historySection: {
    marginTop: 28,
  },
  historySectionHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 10,
  },
  historyCountText: {
    fontSize: 11,
    fontFamily: 'DMMono-Medium',
    color: '#94A3B8',
  },
  historyCard: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#FFFFFF',
    borderRadius: 18,
    padding: 14,
    borderWidth: 1,
    borderColor: '#EAE8E3',
    marginBottom: 10,
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.03,
    shadowRadius: 6,
    elevation: 1,
  },
  historyCardLeft: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
    flex: 1,
  },
  historyBadge: {
    width: 44,
    height: 44,
    borderRadius: 14,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  historyBadgeText: {
    fontFamily: 'Outfit-Bold',
    fontSize: 14,
    fontWeight: 'bold',
  },
  historyInfoCol: {
    flex: 1,
  },
  historyExamName: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13.5,
    color: '#1E293B',
    fontWeight: '700',
  },
  historyDate: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#94A3B8',
    marginTop: 2,
  },
  historyCardRight: {
    alignItems: 'flex-end',
    gap: 4,
  },
  historyXpPill: {
    backgroundColor: '#FEF3C7',
    paddingHorizontal: 8,
    paddingVertical: 3,
    borderRadius: 8,
  },
  historyXpText: {
    fontFamily: 'DMMono-Medium',
    fontSize: 11,
    color: '#B45309',
    fontWeight: '700',
  },
  historyStatusText: {
    fontSize: 11,
    fontFamily: 'DMMono-Medium',
    fontWeight: '600',
  },
  statusCompleted: {
    color: '#059669',
  },
  statusExpired: {
    color: '#EF4444',
  },
  emptyTitle: {
    fontSize: 18,
    fontFamily: 'Outfit-Bold',
    color: '#17172A',
    marginTop: SPACING.md,
  },
  emptySubtitle: {
    fontSize: 13,
    fontFamily: 'DMSans',
    color: '#64748B',
    textAlign: 'center',
    marginTop: 6,
    marginBottom: SPACING.lg,
    lineHeight: 18,
  },
});
