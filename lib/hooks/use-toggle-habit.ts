import { useCallback } from 'react';
import * as Haptics from 'expo-haptics';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { supabase } from '@/lib/supabase/client';
import { getTodayLocal } from '@/lib/utils/date';
import { handleSupabaseError } from '@/lib/utils/handle-error';
import { trackEvent } from '@/lib/posthog';
import { useNotificationStore } from '@/lib/store/notification.store';

export const OFFLINE_HABIT_QUEUE_KEY = 'offline_habit_mutation_queue';

export interface QueuedHabitMutation {
  habitId: string;
  userId: string;
  date: string;
  done: boolean;
  timestamp: number;
}

export async function queueOfflineHabitToggle(mutation: QueuedHabitMutation): Promise<void> {
  try {
    const existing = await AsyncStorage.getItem(OFFLINE_HABIT_QUEUE_KEY);
    const queue: QueuedHabitMutation[] = existing ? JSON.parse(existing) : [];
    const filtered = queue.filter(
      (m) => !(m.habitId === mutation.habitId && m.date === mutation.date)
    );
    filtered.push(mutation);
    await AsyncStorage.setItem(OFFLINE_HABIT_QUEUE_KEY, JSON.stringify(filtered));
  } catch (err) {
    if (__DEV__) console.warn('Failed recording offline habit toggle:', err);
  }
}

export async function toggleHabit(
  habitId: string,
  currentlyDone: boolean,
  onOptimisticUpdate: (done: boolean) => void,
  date?: string
): Promise<boolean> {
  const newDone = !currentlyDone;
  
  // 1. Optimistic update immediately
  onOptimisticUpdate(newDone);

  // 2. Haptic feedback immediately (non-blocking)
  Haptics.impactAsync(
    Haptics.ImpactFeedbackStyle.Light
  ).catch(() => {});

  // 3. Get user from local session first to avoid extra network latency before DB upsert
  let user = (await supabase.auth.getSession()).data.session?.user ?? null;
  let authError: any = null;
  if (!user) {
    const res = await supabase.auth.getUser();
    user = res.data.user;
    authError = res.error;
  }
  if (!user || authError) {
    // Rollback
    onOptimisticUpdate(currentlyDone);
    handleSupabaseError(authError || new Error('No user in toggleHabit'), 'habit_toggle_auth');
    return false;
  }
  
  const targetDate = date || getTodayLocal();
  
  // 4. Upsert to database with comprehensive rollback and offline recording
  try {
    const { error } = await supabase
      .from('habit_logs')
      .upsert(
        {
          habit_id: habitId,
          user_id: user.id,
          date: targetDate,
          done: newDone,
        },
        { onConflict: 'habit_id,date' }
      );
    
    // 5. Rollback on error
    if (error) {
      onOptimisticUpdate(currentlyDone); // revert
      handleSupabaseError(error, 'habit_toggle');
      await queueOfflineHabitToggle({
        habitId,
        userId: user.id,
        date: targetDate,
        done: newDone,
        timestamp: Date.now(),
      });
      return false;
    } else {
      trackEvent('habit_toggled', {
        habit_id: habitId,
        done: newDone,
        date: targetDate,
      });

      if (newDone) {
        useNotificationStore.getState().addNotification({
          type: 'habit',
          title: 'Habit Completed!',
          body: 'Great job maintaining consistency today. Keep up your momentum!',
          time: 'Just now',
          targetScreen: '/habits',
          actionText: 'View Habit Streaks',
        });
      }
      return true;
    }
  } catch (err: any) {
    // Clean rollback on unhandled network exceptions
    onOptimisticUpdate(currentlyDone);
    handleSupabaseError(err, 'habit_toggle_network');
    await queueOfflineHabitToggle({
      habitId,
      userId: user.id,
      date: targetDate,
      done: newDone,
      timestamp: Date.now(),
    });
    return false;
  }
}

interface ToggleHabitParams {
  habitId: string;
  date?: string;
  completedToday: boolean;
  onOptimisticUpdate: (newValue: boolean) => void;
}

export function useToggleHabit() {
  const toggle = useCallback(async ({
    habitId,
    date,
    completedToday,
    onOptimisticUpdate,
  }: ToggleHabitParams): Promise<boolean> => {
    return toggleHabit(habitId, completedToday, onOptimisticUpdate, date);
  }, []);

  return { toggleHabit: toggle };
}
