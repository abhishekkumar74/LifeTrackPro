import AsyncStorage from '@react-native-async-storage/async-storage';

export const FOCUS_STREAK_SHIELDS_KEY = 'focus_streak_shields_count';
export const MAX_STREAK_SHIELDS = 3;
export const STREAK_SHIELD_XP_COST = 600; // Requires ~1-2 weeks of honest, disciplined daily focus

/**
 * Focus Levels & XP thresholds (Calibrated for multi-month retention)
 * Deflationary progression ensures ranks and unlockables remain deeply rewarding:
 * - Level 1: 0 XP (Focus Novice)
 * - Level 2: 500 XP (Steady Achiever) ~ 2-3 weeks of study
 * - Level 3: 1,500 XP (Flow Specialist) ~ 1-2 months
 * - Level 4: 3,500 XP (Deep Worker) ~ 3-4 months
 * - Level 5: 7,000 XP (Master of Flow) ~ 6-8 months
 * - Level 6: 15,000 XP (Focus Virtuoso) ~ 1 year
 * - Level 7: 30,000 XP (Grandmaster) ~ 2 years
 */
export interface FocusLevelInfo {
  level: number;
  title: string;
  nextXp: number | null;
  prevXp: number;
}

export const calculateFocusLevel = (xp: number): FocusLevelInfo => {
  if (xp >= 30000) return { level: 7, title: 'Grandmaster', nextXp: null, prevXp: 30000 };
  if (xp >= 15000) return { level: 6, title: 'Focus Virtuoso', nextXp: 30000, prevXp: 15000 };
  if (xp >= 7000) return { level: 5, title: 'Master of Flow', nextXp: 15000, prevXp: 7000 };
  if (xp >= 3500) return { level: 4, title: 'Deep Worker', nextXp: 7000, prevXp: 3500 };
  if (xp >= 1500) return { level: 3, title: 'Flow Specialist', nextXp: 3500, prevXp: 1500 };
  if (xp >= 500) return { level: 2, title: 'Steady Achiever', nextXp: 1500, prevXp: 500 };
  return { level: 1, title: 'Focus Novice', nextXp: 500, prevXp: 0 };
};

/**
 * Disciplined XP Calculation Formula (Strict & Anti-Inflationary)
 * Prevents rapid inflation while rewarding honest study:
 * - 1-5 min test session: 1 XP
 * - 10 min session: 3 XP
 * - 25 min standard session: ~7-9 XP
 * - 45 min deep work: ~12-15 XP
 * - 60 min master session: ~16-18 XP
 * - 90 min marathon: ~22-25 XP
 */
export interface CalculateXpParams {
  durationMinutes: number;
  isStrictMode?: boolean;
  hasViolation?: boolean;
  accuracy?: 'fully_focused' | 'partially_distracted' | 'off_track' | null;
}

export const calculateSessionXP = ({
  durationMinutes,
  isStrictMode = false,
  hasViolation = false,
  accuracy = 'fully_focused',
}: CalculateXpParams): number => {
  const duration = Math.max(1, Math.floor(durationMinutes));

  // 1. Duration XP: 0.2 XP per focused minute (1 XP per 5 min study)
  const durationXP = Math.max(1, Math.floor(duration * 0.2));

  // 2. Completion Milestone Bonus (Graduated, disciplined scale)
  let milestoneBonus = 0;
  if (duration >= 90) {
    milestoneBonus = 4;
  } else if (duration >= 45) {
    milestoneBonus = 3;
  } else if (duration >= 25) {
    milestoneBonus = 2;
  } else if (duration >= 10) {
    milestoneBonus = 1;
  } else {
    milestoneBonus = 0;
  }

  // 3. Strict Mode Accountability Bonus
  let strictBonus = 0;
  if (isStrictMode && !hasViolation) {
    if (duration >= 25) {
      strictBonus = 2;
    } else if (duration >= 10) {
      strictBonus = 1;
    } else {
      strictBonus = 0;
    }
  }

  // 4. Mindfulness & Focus Accuracy Bonus
  let reflectionBonus = 0;
  if (accuracy === 'fully_focused' && duration >= 25) {
    reflectionBonus = 1;
  }

  return durationXP + milestoneBonus + strictBonus + reflectionBonus;
};

/**
 * Ambient Soundscape XP Unlock Levels (Strict & Earned)
 */
export const SOUND_REWARD_LEVELS = [
  { key: 'rain', label: 'Rain Drops', requiredLevel: 1, requiredXp: 0, isFree: true },
  { key: 'ocean', label: 'Ocean Waves', requiredLevel: 2, requiredXp: 500, isFree: false },
  { key: 'cafe', label: 'Café Ambience', requiredLevel: 3, requiredXp: 1500, isFree: false },
  { key: 'lofi', label: 'Lo-Fi Chill', requiredLevel: 4, requiredXp: 3500, isFree: false },
  { key: 'brown_noise', label: 'Deep Noise', requiredLevel: 5, requiredXp: 7000, isFree: false },
] as const;

export const isSoundUnlocked = (
  soundKey: string | null,
  isPremium: boolean,
  userLevel: number = 1,
  userXp: number = 0
): boolean => {
  if (!soundKey || soundKey === 'rain') return true;
  if (isPremium) return true;
  const config = SOUND_REWARD_LEVELS.find((s) => s.key === soundKey);
  if (!config) return true;
  return userLevel >= config.requiredLevel || userXp >= config.requiredXp;
};

/**
 * Streak Shields Storage Helper
 */
export const getStreakShieldCount = async (): Promise<number> => {
  try {
    const val = await AsyncStorage.getItem(FOCUS_STREAK_SHIELDS_KEY);
    return val !== null ? Math.min(MAX_STREAK_SHIELDS, Math.max(0, parseInt(val, 10) || 0)) : 1; // 1 free starter shield
  } catch {
    return 1;
  }
};

export const setStreakShieldCount = async (count: number): Promise<void> => {
  try {
    const safeCount = Math.min(MAX_STREAK_SHIELDS, Math.max(0, count));
    await AsyncStorage.setItem(FOCUS_STREAK_SHIELDS_KEY, safeCount.toString());
  } catch {}
};
