import React, { useState, useRef, useEffect, useCallback, useMemo } from 'react';
import { View, StyleSheet, ScrollView, RefreshControl, StatusBar, Text, TouchableOpacity, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter, useFocusEffect } from 'expo-router';
import { Flame, Timer, AlertCircle, AlertTriangle, Check, ChevronDown, ChevronUp } from 'lucide-react-native';
import { tabScrollRefs } from '@/lib/utils/tab-scroll';
import { useAndroidBackHandler } from '@/lib/hooks/use-android-back';

import { useAuthStore } from '@/lib/store/auth.store';
import { useTodayStats } from '@/lib/hooks/use-today-stats';
import { toggleHabit } from '@/lib/hooks/use-toggle-habit';
import { queryClient } from '@/lib/query-client';
import { useSyllabus } from '@/lib/hooks/use-syllabus';
import { useCompleteTask } from '@/lib/hooks/use-tasks';
import { getSubjectColor } from '@/lib/utils/subject-colors';
import { ScheduleBlock, ScheduleSkipEntry, ScheduleLog } from '@/types/app.types';
import { getTodayLocal } from '@/lib/utils/date';
import { supabase } from '@/lib/supabase/client';

// Import Home Dashboard Components
import { HomeHeader } from '@/components/home/HomeHeader';
import { TodayFocusCard, FocusStartPayload } from '@/components/home/TodayFocusCard';
import { QuickStats } from '@/components/home/QuickStats';
import { LiveStudyRoomCard } from '@/components/home/LiveStudyRoomCard';
import { AnnouncementBanner } from '@/components/home/AnnouncementBanner';
import { ScheduleStrip } from '@/components/home/ScheduleStrip';
import { HabitRow } from '@/components/home/HabitRow';
import { GoalBar } from '@/components/home/GoalBar';
import { DailyCheckinCard } from '@/components/home/DailyCheckinCard';
import { useGoals, AssembledGoal } from '@/lib/hooks/use-goals';

// Quick Add Sheets
import { QuickAddTaskSheet } from '@/components/home/QuickAddTaskSheet';
import { QuickAddScheduleSheet } from '@/components/home/QuickAddScheduleSheet';
import { StreakModal } from '@/components/shared/StreakModal';
import { NotificationSheet } from '@/components/shared/NotificationSheet';
import AsyncStorage from '@react-native-async-storage/async-storage';

// Constants
const BG_COLOR = '#F7F6F3';
const STATUS_BAR_STYLE = 'dark';

export default function HomeDashboardScreen(): React.JSX.Element {
  const router = useRouter();
  const { profile, user } = useAuthStore();
  const stats = useTodayStats();
  const syllabusQuery = useSyllabus();
  const { data: activeGoals, isLoading: isGoalsLoading } = useGoals('active');

  const primaryGoal = useMemo(() => {
    return activeGoals?.find((g) => g.is_primary) || activeGoals?.[0] || (stats.primaryGoal as AssembledGoal | null);
  }, [activeGoals, stats.primaryGoal]);

  const pendingMilestone = useMemo(() => {
    return primaryGoal?.milestones?.find((m) => m.status !== 'completed')?.title || null;
  }, [primaryGoal]);

  const [taskSheetVisible, setTaskSheetVisible] = useState(false);
  const [scheduleSheetVisible, setScheduleSheetVisible] = useState(false);
  const [streakModalVisible, setStreakModalVisible] = useState(false);
  const [notificationSheetVisible, setNotificationSheetVisible] = useState(false);
  const [showCompletedTasks, setShowCompletedTasks] = useState(false);

  useAndroidBackHandler(() => {
    if (taskSheetVisible) {
      setTaskSheetVisible(false);
      return true;
    }
    if (scheduleSheetVisible) {
      setScheduleSheetVisible(false);
      return true;
    }
    if (streakModalVisible) {
      setStreakModalVisible(false);
      return true;
    }
    if (notificationSheetVisible) {
      setNotificationSheetVisible(false);
      return true;
    }
    return false;
  });

  const [editingScheduleBlock, setEditingScheduleBlock] = useState<ScheduleBlock | null>(null);
  const [todayScheduleSnapshot, setTodayScheduleSnapshot] = useState<ScheduleBlock[]>([]);
  const completeTaskMutation = useCompleteTask();

  const { doneBlockIds = [], skippedBlockIds = [], skipsLog = [] } = stats;

  // Synchronize missed routines for the last 3 days
  useEffect(() => {
    if (stats.isLoading || !user) return;

    const syncMissedRoutines = async () => {
      try {
        const todayObj = new Date();
        const datesToCheck = [];
        for (let i = 0; i < 3; i++) {
          const d = new Date(todayObj);
          d.setDate(todayObj.getDate() - i);
          const yyyy = d.getFullYear();
          const mm = String(d.getMonth() + 1).padStart(2, '0');
          const dd = String(d.getDate()).padStart(2, '0');
          datesToCheck.push(`${yyyy}-${mm}-${dd}`);
        }

        // Fetch all blocks
        const { data: blocks, error: blocksError } = await supabase
          .from('schedule_blocks')
          .select('*')
          .eq('user_id', user.id)
          .eq('is_active', true);

        if (blocksError) throw blocksError;
        if (!blocks || blocks.length === 0) return;

        // Fetch all logs for these 3 dates
        const { data: existingLogs, error: logsError } = await supabase
          .from('schedule_logs')
          .select('*')
          .eq('user_id', user.id)
          .in('date', datesToCheck);

        if (logsError) throw logsError;

        const logsMap = new Set(
          (existingLogs || []).map((l: any) => `${l.block_id}_${l.date}`)
        );

        const now = new Date();
        const currentMinutes = now.getHours() * 60 + now.getMinutes();

        const missedLogsToInsert = [];

        for (const dateStr of datesToCheck) {
          const isToday = dateStr === datesToCheck[0];
          const dateObj = new Date(dateStr);
          const dayOfWeek = dateObj.getDay();

          for (const block of blocks) {
            let isScheduled = false;
            if (block.specific_date) {
              isScheduled = block.specific_date === dateStr;
            } else if (block.days) {
              isScheduled = block.days.includes(dayOfWeek);
            }

            if (!isScheduled) continue;

            let isExpired = false;
            if (!isToday) {
              isExpired = true;
            } else {
              const eParts = block.end_time.split(':');
              const endMinutes = eParts.length >= 2 ? parseInt(eParts[0], 10) * 60 + parseInt(eParts[1], 10) : 0;
              isExpired = currentMinutes > endMinutes;
            }

            if (!isExpired) continue;

            const key = `${block.id}_${dateStr}`;
            if (!logsMap.has(key)) {
              missedLogsToInsert.push({
                user_id: user.id,
                block_id: block.id,
                date: dateStr,
                status: 'missed',
              });
            }
          }
        }

        if (missedLogsToInsert.length > 0) {
          console.log(`[SYNC MISSED] Inserting ${missedLogsToInsert.length} missed routine logs`);
          const { error: insertError } = await supabase
            .from('schedule_logs')
            .upsert(missedLogsToInsert, { onConflict: 'user_id,block_id,date' });

          if (insertError) {
            if (__DEV__) console.warn('Failed to sync missed routines:', insertError);
          } else {
            stats.refetch();
          }
        }
      } catch (err) {
        if (__DEV__) console.warn('Error syncing missed routines:', err);
      }
    };

    const timer = setTimeout(() => {
      syncMissedRoutines();
    }, 2000);

    return () => clearTimeout(timer);
  }, [stats.isLoading, user]);

  // Manage daily schedule snapshot and merge newly created routines
  useEffect(() => {
    if (stats.isLoading) return;

    const initializeAndMergeSnapshot = async () => {
      try {
        const todayStr = getTodayLocal();
        const snapshotKey = `schedule_snapshot_${user?.id || 'guest'}_${todayStr}`;
        const storedSnapshot = await AsyncStorage.getItem(snapshotKey);

        const currentRoutines = stats.nextBlocks || [];

        if (!storedSnapshot) {
          // No snapshot yet, capture today's active routines and save
          await AsyncStorage.setItem(snapshotKey, JSON.stringify(currentRoutines));
          setTodayScheduleSnapshot(currentRoutines);
        } else {
          // Snapshot exists, load and merge only brand-new routines
          const snapshotBlocks: ScheduleBlock[] = JSON.parse(storedSnapshot);
          const snapshotIds = new Set(snapshotBlocks.map((b) => b.id));

          const newRoutines = currentRoutines.filter((b) => !snapshotIds.has(b.id));

          if (newRoutines.length > 0) {
            const merged = [...snapshotBlocks, ...newRoutines].sort((a, b) =>
              a.start_time.localeCompare(b.start_time)
            );
            await AsyncStorage.setItem(snapshotKey, JSON.stringify(merged));
            setTodayScheduleSnapshot(merged);
          } else {
            setTodayScheduleSnapshot(snapshotBlocks);
          }
        }
      } catch (err) {
        if (__DEV__) console.warn('Failed to manage schedule daily snapshot', err);
      }
    };

    initializeAndMergeSnapshot();
  }, [stats.isLoading, stats.nextBlocks]);


  const handlePressScheduleBlock = useCallback((block: ScheduleBlock) => {
    router.push({
      pathname: '/focus',
      params: {
        suggestedSubject: block.subject || 'General',
        suggestedGoal: block.title,
        routineBlockId: block.id,
        routineStartTime: block.start_time,
        routineEndTime: block.end_time,
      }
    });
  }, [router]);

  useFocusEffect(
    useCallback(() => {
      stats.refetch();
    }, [stats.refetch])
  );

  const handleRefreshStats = useCallback(() => {
    stats.refetch();
    syllabusQuery.refetch();
  }, [stats, syllabusQuery]);

  const handleToggleTask = useCallback(async (taskId: string, isCompleted: boolean, milestoneId: string | null) => {
    completeTaskMutation.mutate({
      id: taskId,
      completed: !isCompleted,
      milestoneId: milestoneId,
    }, {
      onSuccess: () => {
        handleRefreshStats();
      }
    });
  }, [completeTaskMutation, handleRefreshStats]);

  const activeTodayTasks = useMemo(() => {
    return stats.todayTasks?.filter((t) => t.completed_at === null) || [];
  }, [stats.todayTasks]);

  const completedTodayTasks = useMemo(() => {
    return stats.todayTasks?.filter((t) => t.completed_at !== null) || [];
  }, [stats.todayTasks]);

  const renderTaskItem = useCallback((t: any) => {
    const isCompleted = t.completed_at !== null;
    const accentColor = t.subject ? getSubjectColor(t.subject) : '#9B9BAF';
    return (
      <TouchableOpacity
        key={t.id}
        style={[styles.taskItem, isCompleted && styles.taskItemCompleted]}
        onPress={() => handleToggleTask(t.id, isCompleted, t.milestone_id)}
        activeOpacity={0.8}
      >
        <View style={[styles.checkbox, isCompleted && styles.checkboxChecked]}>
          {isCompleted && <Check size={12} color="#FFFFFF" strokeWidth={3} />}
        </View>
        <View style={styles.taskTextContent}>
          <Text
            style={[styles.taskTitleText, isCompleted && styles.taskTitleTextCompleted]}
            numberOfLines={1}
          >
            {t.title}
          </Text>
          {t.subject && (
            <View style={styles.taskSubjectBadge}>
              <View style={[styles.subjectDot, { backgroundColor: accentColor }]} />
              <Text style={styles.taskSubjectText}>{t.subject}</Text>
            </View>
          )}
        </View>
        {t.priority === 'urgent' && <AlertCircle size={15} color="#E53E3E" style={{ marginLeft: 8 }} />}
        {t.priority === 'important' && <AlertTriangle size={15} color="#DD6B20" style={{ marginLeft: 8 }} />}
      </TouchableOpacity>
    );
  }, [handleToggleTask]);

  // Tab scroll registration
  const scrollRef = useRef<ScrollView>(null);
  useEffect(() => {
    tabScrollRefs['home'] = scrollRef;
    return () => {
      delete tabScrollRefs['home'];
    };
  }, []);

  // Combine auth profile name and default fallback
  const userName = profile?.name || 'Achiever';

  const isCse = profile?.category === 'cse_student';
  const subCategory = (profile?.sub_category || []).find((s) => s !== 'cse_student') || '';

  // Extract syllabus stats for CSE students
  const syllabusStats = useMemo(() => {
    if (!syllabusQuery.data) {
      return { totalTopics: 0, completedTopics: 0, firstIncompleteTopic: null };
    }
    let total = 0;
    let completed = 0;
    let firstIncomplete: any = null;

    const subjects = Object.keys(syllabusQuery.data).sort();
    for (const subject of subjects) {
      const subData = syllabusQuery.data[subject];
      total += subData.totalCount;
      completed += subData.doneCount;

      if (!firstIncomplete) {
        const chapters = Object.keys(subData.chapters).sort();
        for (const chapter of chapters) {
          const topics = subData.chapters[chapter];
          const incomplete = topics.find(t => t.status !== 'done');
          if (incomplete) {
            firstIncomplete = incomplete;
          }
        }
      }
    }

    return { totalTopics: total, completedTopics: completed, firstIncompleteTopic: firstIncomplete };
  }, [syllabusQuery.data]);

  const handleToggleHabit = useCallback(async (habitId: string) => {
    const habit = stats.habits.find((h) => h.id === habitId);
    if (!habit) return;

    const success = await toggleHabit(
      habitId,
      habit.completedToday,
      (newDone) => {
        stats.updateHabitCompletedToday(habitId, newDone);
        // Update React Query cache optimistically
        queryClient.setQueryData(
          ['todayStats', user?.id],
          (old: any) => ({
            ...old,
            habits: old?.habits?.map((h: any) =>
              h.id === habitId
                ? { ...h, completedToday: newDone }
                : h
            ) ?? []
          })
        );
      }
    );

    if (success) {
      queryClient.invalidateQueries({ queryKey: ['habits', user?.id] });
    }
  }, [stats.habits, user?.id]);

  // Find routine block active right now
  const activeRoutineBlock = useMemo(() => {
    if (!todayScheduleSnapshot || todayScheduleSnapshot.length === 0) return null;
    const now = new Date();
    const currentMinutes = now.getHours() * 60 + now.getMinutes();

    return todayScheduleSnapshot.find((block) => {
      if (doneBlockIds.includes(block.id) || skippedBlockIds.includes(block.id)) {
        return false;
      }
      const sParts = block.start_time.split(':');
      const eParts = block.end_time.split(':');
      if (sParts.length < 2 || eParts.length < 2) return false;
      const sMin = parseInt(sParts[0], 10) * 60 + parseInt(sParts[1], 10);
      const eMin = parseInt(eParts[0], 10) * 60 + parseInt(eParts[1], 10);
      return currentMinutes >= sMin && currentMinutes < eMin;
    }) || null;
  }, [todayScheduleSnapshot, doneBlockIds, skippedBlockIds]);

  const handleStartFocus = useCallback((target?: FocusStartPayload) => {
    if (target?.routineBlockId) {
      router.push({
        pathname: '/focus',
        params: {
          suggestedSubject: target.subject || 'General',
          suggestedGoal: target.goal || 'Routine Focus Session',
          routineBlockId: target.routineBlockId,
          routineStartTime: target.startTime,
          routineEndTime: target.endTime,
        }
      });
      return;
    }

    if (target?.goal) {
      router.push({
        pathname: '/focus',
        params: {
          suggestedSubject: target.subject || 'General',
          suggestedGoal: target.goal,
        }
      });
      return;
    }

    if (isCse) {
      const isInterviewPrep = !subCategory ||
        subCategory.includes('Amazon') ||
        subCategory.includes('Google') ||
        subCategory.includes('Microsoft') ||
        subCategory.includes('Meta') ||
        subCategory.includes('FAANG') ||
        subCategory.includes('SDE') ||
        subCategory.includes('SWE') ||
        subCategory.includes('Placement') ||
        subCategory.includes('GATE');

      let sub = 'Data Structures & Algorithms';
      let goalText = '2hr DSA practice';

      if (!isInterviewPrep) {
        sub = syllabusStats.firstIncompleteTopic?.subject || 'Backend Development';
        goalText = syllabusStats.firstIncompleteTopic
          ? `Practice: ${syllabusStats.firstIncompleteTopic.topic}`
          : '2hr Backend practice';
      }

      router.push({
        pathname: '/focus',
        params: {
          suggestedSubject: sub,
          suggestedGoal: goalText,
        }
      });
    } else {
      router.push('/focus');
    }
  }, [router, isCse, subCategory, syllabusStats]);

  const handleSeeAllSchedule = useCallback(() => {
    router.push('/routines');
  }, [router]);

  const handleEditHabits = useCallback(() => {
    router.push('/habits');
  }, [router]);

  const handlePressFocusCard = useCallback(() => {
    router.push('/(tabs)/goals');
  }, [router]);


  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <StatusBar barStyle="dark-content" backgroundColor="#F7F6F3" translucent={false} />

      {/* Sticky Home Header */}
      <HomeHeader
        name={userName}
        streakCount={stats.activeStreak}
        isStreakBroken={stats.isStreakBroken}
        isLoading={stats.isLoading}
        avatarUrl={profile?.avatar_url}
        onPressStreak={() => setStreakModalVisible(true)}
        onPressNotification={() => router.push('/notifications')}
      />

      {/* Scrollable Dashboard zones */}
      <ScrollView
        ref={scrollRef}
        style={styles.scrollView}
        showsVerticalScrollIndicator={false}
        contentContainerStyle={styles.scrollContent}
        keyboardShouldPersistTaps="handled"
        nestedScrollEnabled={true}
        refreshControl={
          <RefreshControl
            refreshing={stats.isLoading || syllabusQuery.isFetching}
            onRefresh={handleRefreshStats}
            tintColor="#5B4FE8"
            colors={['#5B4FE8']}
          />
        }
      >
        {/* Zone B — Focus Hero Card */}
        <TodayFocusCard
          task={stats.topTask}
          activeBlock={activeRoutineBlock}
          isLoading={stats.isLoading}
          onStartFocus={handleStartFocus}
          onAddTask={() => setTaskSheetVisible(true)}
          onPressCard={handlePressFocusCard}
          isCse={isCse}
          userGoal={subCategory}
          firstIncompleteTopic={syllabusStats.firstIncompleteTopic}
          category={profile?.category}
          primaryGoalMilestone={pendingMilestone}
        />

        {/* Zone C — Quick Stats Row (Animated count-up with 7-day sparklines) */}
        <View style={styles.statsWrapper}>
          <QuickStats
            focusMinutes={stats.focusMinutesToday}
            tasksTotal={stats.tasksTotal}
            tasksDone={stats.tasksDone}
            streakDays={stats.activeStreak}
            isStreakBroken={stats.isStreakBroken}
            isLoading={stats.isLoading}
            onPressStreak={() => setStreakModalVisible(true)}
            sparklines={stats.sparklines}
          />
        </View>

        {/* Remote In-App Announcement Banner */}
        <AnnouncementBanner />

        {/* Live Study Room 1-Tap Discovery Card */}
        <LiveStudyRoomCard />

        {/* To-Do List Section */}
        <View style={styles.sectionWrapper}>
          <View style={styles.sectionHeaderRow}>
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
              <Text style={styles.sectionHeaderTitle}>To-Do List</Text>
              {activeTodayTasks.length > 0 && (
                <View style={styles.tasksCountBadge}>
                  <Text style={styles.tasksCountBadgeText}>{activeTodayTasks.length}</Text>
                </View>
              )}
            </View>
            <TouchableOpacity onPress={() => setTaskSheetVisible(true)} activeOpacity={0.6}>
              <Text style={styles.seeAllText}>+ Add task</Text>
            </TouchableOpacity>
          </View>

          {activeTodayTasks.length > 0 ? (
            <View style={styles.tasksContainer}>
              {activeTodayTasks.map(renderTaskItem)}

              {completedTodayTasks.length > 0 && (
                <TouchableOpacity
                  style={styles.toggleCompletedRow}
                  onPress={() => setShowCompletedTasks(!showCompletedTasks)}
                  activeOpacity={0.7}
                >
                  <Text style={styles.toggleCompletedText}>
                    {showCompletedTasks ? 'Hide completed' : `Show completed (${completedTodayTasks.length})`}
                  </Text>
                  {showCompletedTasks ? (
                    <ChevronUp size={14} color="#9B9BAF" />
                  ) : (
                    <ChevronDown size={14} color="#9B9BAF" />
                  )}
                </TouchableOpacity>
              )}

              {showCompletedTasks && completedTodayTasks.map(renderTaskItem)}
            </View>
          ) : completedTodayTasks.length > 0 ? (
            <View style={styles.allDoneCard}>
              <View style={styles.allDoneHeaderRow}>
                <View style={styles.allDoneCheckCircle}>
                  <Check size={14} color="#FFFFFF" strokeWidth={3} />
                </View>
                <View style={{ flex: 1 }}>
                  <Text style={styles.allDoneTitle}>All caught up!</Text>
                  <Text style={styles.allDoneSubtitle}>
                    {completedTodayTasks.length === 1
                      ? 'Completed 1 task today'
                      : `Completed all ${completedTodayTasks.length} tasks today`}
                  </Text>
                </View>
                <TouchableOpacity
                  style={styles.allDoneViewBtn}
                  onPress={() => setShowCompletedTasks(!showCompletedTasks)}
                  activeOpacity={0.7}
                >
                  <Text style={styles.allDoneViewText}>
                    {showCompletedTasks ? 'Hide' : `View (${completedTodayTasks.length})`}
                  </Text>
                </TouchableOpacity>
              </View>
              {showCompletedTasks && (
                <View style={[styles.tasksContainer, { marginTop: 12 }]}>
                  {completedTodayTasks.map(renderTaskItem)}
                </View>
              )}
            </View>
          ) : (
            <View style={styles.emptyTasksCard}>
              <Text style={styles.emptyTasksText}>No tasks for today</Text>
              <TouchableOpacity onPress={() => setTaskSheetVisible(true)} activeOpacity={0.6}>
                <Text style={styles.emptyTasksLink}>+ Add a to-do to stay organized</Text>
              </TouchableOpacity>
            </View>
          )}
        </View>

        {/* Zone D — Schedule Strip */}
        <View style={styles.sectionWrapper}>
          <ScheduleStrip
            blocks={todayScheduleSnapshot}
            isLoading={stats.isLoading}
            onSeeAll={handleSeeAllSchedule}
            onAddSchedule={() => {
              setEditingScheduleBlock(null);
              setScheduleSheetVisible(true);
            }}
            onPressBlock={handlePressScheduleBlock}
            doneBlockIds={doneBlockIds}
            skippedBlockIds={skippedBlockIds}
            skipsLog={skipsLog}
          />
        </View>

        {/* Zone E — Habit Row */}
        <View style={styles.sectionWrapper}>
          <HabitRow
            habits={stats.habits}
            isLoading={stats.isLoading}
            onToggle={handleToggleHabit}
            onEdit={handleEditHabits}
          />
        </View>

        {/* Daily Check-in Card */}
        <View style={styles.sectionWrapper}>
          <DailyCheckinCard />
        </View>

        {/* Zone F — Goal Bar */}
        <View style={styles.goalWrapper}>
          <GoalBar
            goal={primaryGoal}
            isLoading={stats.isLoading || isGoalsLoading}
            isCse={isCse}
            subCategory={subCategory}
            totalTopics={syllabusStats.totalTopics}
            completedTopics={syllabusStats.completedTopics}
          />
        </View>
      </ScrollView>

      {/* Quick Add Task Bottom Sheet */}
      <QuickAddTaskSheet
        isVisible={taskSheetVisible}
        onClose={() => setTaskSheetVisible(false)}
        onSuccess={handleRefreshStats}
      />

      {/* Quick Add Schedule Block Bottom Sheet */}
      <QuickAddScheduleSheet
        isVisible={scheduleSheetVisible}
        onClose={() => {
          setScheduleSheetVisible(false);
          setEditingScheduleBlock(null);
        }}
        onSuccess={handleRefreshStats}
        editingBlock={editingScheduleBlock}
      />

      {/* Interactive Streak Modal */}
      <StreakModal
        isVisible={streakModalVisible}
        streakCount={stats.activeStreak}
        bestStreak={stats.bestStreak}
        isStreakBroken={stats.isStreakBroken}
        canRestoreYesterday={stats.canRestoreYesterday}
        previousStreak={stats.previousStreak}
        isTodayCompleted={stats.isTodayCompleted}
        onClose={() => setStreakModalVisible(false)}
        onRestored={handleRefreshStats}
      />

      {/* Interactive Notification Sheet */}
      <NotificationSheet
        isVisible={notificationSheetVisible}
        onClose={() => setNotificationSheetVisible(false)}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: BG_COLOR,
  },
  scrollView: {
    flex: 1,
  },
  scrollContent: {
    paddingHorizontal: 20,
    paddingBottom: 100, // extra padding to avoid overlapping the bottom tab bar
  },
  statsWrapper: {
    marginTop: 16,
    width: '100%',
  },
  summaryCard: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#FFFFFF',
    borderRadius: 14,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    paddingVertical: 12,
    paddingHorizontal: 16,
    marginTop: 16,
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.04,
    shadowRadius: 2,
    elevation: 1,
  },
  summaryCardLeft: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  summaryStreakText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#17172A',
    fontWeight: '600',
  },
  summaryDivider: {
    width: 1,
    height: 16,
    backgroundColor: '#E8E7E3',
    marginHorizontal: 12,
  },
  summaryCardRight: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  summaryFocusText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#5C5C70',
    fontWeight: '500',
  },
  arrowIcon: {
    fontSize: 16,
    color: '#9B9BAF',
    fontWeight: '600',
  },
  sectionWrapper: {
    marginTop: 28,
    width: '100%',
  },
  goalWrapper: {
    marginTop: 16,
    width: '100%',
  },
  sectionHeaderRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 12,
  },
  sectionHeaderTitle: {
    fontFamily: 'DMSans-Bold',
    fontSize: 16,
    color: '#17172A',
    fontWeight: '700',
    letterSpacing: -0.2,
  },
  seeAllText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#5B4FE8',
    fontWeight: '600',
  },
  tasksContainer: {
    width: '100%',
  },
  taskItem: {
    backgroundColor: '#FFFFFF',
    borderRadius: 12,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    padding: 14,
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: 8,
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.04,
    shadowRadius: 2,
    elevation: 1,
  },
  taskItemCompleted: {
    opacity: 0.65,
    backgroundColor: '#F8F8F7',
  },
  checkbox: {
    width: 20,
    height: 20,
    borderRadius: 6,
    borderWidth: 1.5,
    borderColor: '#9B9BAF',
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 12,
  },
  checkboxChecked: {
    backgroundColor: '#5B4FE8',
    borderColor: '#5B4FE8',
  },
  checkboxCheck: {
    color: '#FFFFFF',
    fontSize: 12,
    fontWeight: 'bold',
  },
  taskTextContent: {
    flex: 1,
  },
  taskTitleText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#17172A',
    fontWeight: '600',
  },
  taskTitleTextCompleted: {
    textDecorationLine: 'line-through',
    color: '#9B9BAF',
  },
  taskSubjectBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: 4,
  },
  subjectDot: {
    width: 6,
    height: 6,
    borderRadius: 3,
    marginRight: 6,
  },
  taskSubjectText: {
    fontFamily: 'DMSans',
    fontSize: 10,
    color: '#9B9BAF',
  },
  priorityEmoji: {
    fontSize: 12,
    marginLeft: 8,
  },
  emptyTasksCard: {
    backgroundColor: '#FFFFFF',
    borderRadius: 12,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    padding: 20,
    alignItems: 'center',
    justifyContent: 'center',
  },
  emptyTasksText: {
    fontFamily: 'DMSans',
    fontSize: 13,
    color: '#9B9BAF',
    marginBottom: 4,
  },
  emptyTasksLink: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#5B4FE8',
    fontWeight: '600',
  },
  tasksCountBadge: {
    backgroundColor: '#EAE8FD',
    paddingHorizontal: 7,
    paddingVertical: 2,
    borderRadius: 10,
  },
  tasksCountBadgeText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 11,
    color: '#5B4FE8',
    fontWeight: '700',
  },
  allDoneCard: {
    backgroundColor: '#FFFFFF',
    borderRadius: 14,
    borderWidth: 1,
    borderColor: '#E8E7E3',
    paddingHorizontal: 16,
    paddingVertical: 14,
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.04,
    shadowRadius: 2,
    elevation: 1,
  },
  allDoneHeaderRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
  },
  allDoneCheckCircle: {
    width: 28,
    height: 28,
    borderRadius: 14,
    backgroundColor: '#10B981',
    alignItems: 'center',
    justifyContent: 'center',
  },
  allDoneTitle: {
    fontFamily: 'DMSans-Bold',
    fontSize: 14,
    color: '#17172A',
    fontWeight: '700',
  },
  allDoneSubtitle: {
    fontFamily: 'DMSans',
    fontSize: 12,
    color: '#64748B',
    marginTop: 2,
  },
  allDoneViewBtn: {
    paddingHorizontal: 10,
    paddingVertical: 5,
    borderRadius: 8,
    backgroundColor: '#F1F5F9',
  },
  allDoneViewText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#64748B',
    fontWeight: '600',
  },
  toggleCompletedRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 4,
    paddingVertical: 8,
    marginTop: 4,
  },
  toggleCompletedText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 12,
    color: '#9B9BAF',
    fontWeight: '600',
  },
});
