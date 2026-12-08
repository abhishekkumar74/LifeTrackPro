import {
  calculateFocusLevel,
  calculateSessionXP,
  SOUND_REWARD_LEVELS,
  isSoundUnlocked,
  STREAK_SHIELD_XP_COST,
  MAX_STREAK_SHIELDS,
} from '../../lib/utils/focus-rewards';

describe('Focus Rewards & Strict Anti-Inflationary XP Economy', () => {
  describe('Streak Shield Configuration', () => {
    test('requires 600 XP to forge a streak shield', () => {
      expect(STREAK_SHIELD_XP_COST).toBe(600);
      expect(MAX_STREAK_SHIELDS).toBe(3);
    });
  });

  describe('Focus Level Progression (Deflationary Tier Thresholds)', () => {
    test('Level 1: Focus Novice (0 - 499 XP)', () => {
      const at0 = calculateFocusLevel(0);
      expect(at0).toEqual({ level: 1, title: 'Focus Novice', nextXp: 500, prevXp: 0 });

      const at499 = calculateFocusLevel(499);
      expect(at499).toEqual({ level: 1, title: 'Focus Novice', nextXp: 500, prevXp: 0 });
    });

    test('Level 2: Steady Achiever (500 - 1,499 XP)', () => {
      const at500 = calculateFocusLevel(500);
      expect(at500).toEqual({ level: 2, title: 'Steady Achiever', nextXp: 1500, prevXp: 500 });

      const at1499 = calculateFocusLevel(1499);
      expect(at1499).toEqual({ level: 2, title: 'Steady Achiever', nextXp: 1500, prevXp: 500 });
    });

    test('Level 3: Flow Specialist (1,500 - 3,499 XP)', () => {
      const at1500 = calculateFocusLevel(1500);
      expect(at1500).toEqual({ level: 3, title: 'Flow Specialist', nextXp: 3500, prevXp: 1500 });

      const at3499 = calculateFocusLevel(3499);
      expect(at3499).toEqual({ level: 3, title: 'Flow Specialist', nextXp: 3500, prevXp: 1500 });
    });

    test('Level 4: Deep Worker (3,500 - 6,999 XP)', () => {
      const at3500 = calculateFocusLevel(3500);
      expect(at3500).toEqual({ level: 4, title: 'Deep Worker', nextXp: 7000, prevXp: 3500 });

      const at6999 = calculateFocusLevel(6999);
      expect(at6999).toEqual({ level: 4, title: 'Deep Worker', nextXp: 7000, prevXp: 3500 });
    });

    test('Level 5: Master of Flow (7,000 - 14,999 XP)', () => {
      const at7000 = calculateFocusLevel(7000);
      expect(at7000).toEqual({ level: 5, title: 'Master of Flow', nextXp: 15000, prevXp: 7000 });

      const at14999 = calculateFocusLevel(14999);
      expect(at14999).toEqual({ level: 5, title: 'Master of Flow', nextXp: 15000, prevXp: 7000 });
    });

    test('Level 6: Focus Virtuoso (15,000 - 29,999 XP)', () => {
      const at15000 = calculateFocusLevel(15000);
      expect(at15000).toEqual({ level: 6, title: 'Focus Virtuoso', nextXp: 30000, prevXp: 15000 });

      const at29999 = calculateFocusLevel(29999);
      expect(at29999).toEqual({ level: 6, title: 'Focus Virtuoso', nextXp: 30000, prevXp: 15000 });
    });

    test('Level 7: Grandmaster (30,000+ XP)', () => {
      const at30000 = calculateFocusLevel(30000);
      expect(at30000).toEqual({ level: 7, title: 'Grandmaster', nextXp: null, prevXp: 30000 });

      const at75000 = calculateFocusLevel(75000);
      expect(at75000).toEqual({ level: 7, title: 'Grandmaster', nextXp: null, prevXp: 30000 });
    });
  });

  describe('Session XP Calculation (Strict Disciplined Formula)', () => {
    test('1-minute quick session awards minimum 1 XP', () => {
      const xp = calculateSessionXP({ durationMinutes: 1 });
      expect(xp).toBe(1);
    });

    test('5-minute short session awards 1 XP', () => {
      const xp = calculateSessionXP({ durationMinutes: 5 });
      expect(xp).toBe(1);
    });

    test('10-minute session awards 3 XP (2 base + 1 milestone)', () => {
      const xp = calculateSessionXP({ durationMinutes: 10 });
      expect(xp).toBe(3);
    });

    test('25-minute standard Pomodoro: standard vs strict mode', () => {
      // Standard without strict mode (5 base + 2 milestone + 1 accuracy) = 8 XP
      const normalXp = calculateSessionXP({
        durationMinutes: 25,
        isStrictMode: false,
        accuracy: 'fully_focused',
      });
      expect(normalXp).toBe(8);

      // Strict mode with no violation (5 base + 2 milestone + 2 strict + 1 accuracy) = 10 XP
      const strictXp = calculateSessionXP({
        durationMinutes: 25,
        isStrictMode: true,
        hasViolation: false,
        accuracy: 'fully_focused',
      });
      expect(strictXp).toBe(10);

      // Strict mode with violation: loses strict bonus (5 base + 2 milestone + 0 strict + 0 accuracy) = 7 XP
      const violatedXp = calculateSessionXP({
        durationMinutes: 25,
        isStrictMode: true,
        hasViolation: true,
        accuracy: 'off_track',
      });
      expect(violatedXp).toBe(7);
    });

    test('45-minute deep focus awards 15 XP in strict mode', () => {
      // 9 base + 3 milestone + 2 strict + 1 accuracy = 15 XP
      const xp = calculateSessionXP({
        durationMinutes: 45,
        isStrictMode: true,
        hasViolation: false,
        accuracy: 'fully_focused',
      });
      expect(xp).toBe(15);
    });

    test('60-minute hour session awards 18 XP in strict mode', () => {
      // 12 base + 3 milestone + 2 strict + 1 accuracy = 18 XP
      const xp = calculateSessionXP({
        durationMinutes: 60,
        isStrictMode: true,
        hasViolation: false,
        accuracy: 'fully_focused',
      });
      expect(xp).toBe(18);
    });

    test('90-minute marathon awards 25 XP in strict mode', () => {
      // 18 base + 4 milestone + 2 strict + 1 accuracy = 25 XP
      const xp = calculateSessionXP({
        durationMinutes: 90,
        isStrictMode: true,
        hasViolation: false,
        accuracy: 'fully_focused',
      });
      expect(xp).toBe(25);
    });
  });

  describe('Soundscape Rewards & Level Gating', () => {
    test('verifies soundscape unlock thresholds', () => {
      const rain = SOUND_REWARD_LEVELS.find((s) => s.key === 'rain');
      const ocean = SOUND_REWARD_LEVELS.find((s) => s.key === 'ocean');
      const cafe = SOUND_REWARD_LEVELS.find((s) => s.key === 'cafe');
      const lofi = SOUND_REWARD_LEVELS.find((s) => s.key === 'lofi');
      const brownNoise = SOUND_REWARD_LEVELS.find((s) => s.key === 'brown_noise');

      expect(rain).toEqual({ key: 'rain', label: 'Rain Drops', requiredLevel: 1, requiredXp: 0, isFree: true });
      expect(ocean).toEqual({ key: 'ocean', label: 'Ocean Waves', requiredLevel: 2, requiredXp: 500, isFree: false });
      expect(cafe).toEqual({ key: 'cafe', label: 'Café Ambience', requiredLevel: 3, requiredXp: 1500, isFree: false });
      expect(lofi).toEqual({ key: 'lofi', label: 'Lo-Fi Chill', requiredLevel: 4, requiredXp: 3500, isFree: false });
      expect(brownNoise).toEqual({ key: 'brown_noise', label: 'Deep Noise', requiredLevel: 5, requiredXp: 7000, isFree: false });
    });

    test('isSoundUnlocked correctly enforces XP and level gating for free users', () => {
      // Rain is free
      expect(isSoundUnlocked('rain', false, 1, 0)).toBe(true);

      // Ocean requires 500 XP / Level 2
      expect(isSoundUnlocked('ocean', false, 1, 450)).toBe(false);
      expect(isSoundUnlocked('ocean', false, 2, 450)).toBe(true);
      expect(isSoundUnlocked('ocean', false, 1, 500)).toBe(true);

      // Deep Noise requires 7,000 XP / Level 5
      expect(isSoundUnlocked('brown_noise', false, 4, 6900)).toBe(false);
      expect(isSoundUnlocked('brown_noise', false, 5, 5000)).toBe(true);
      expect(isSoundUnlocked('brown_noise', false, 4, 7000)).toBe(true);
    });

    test('isSoundUnlocked unlocks all soundscapes for premium users', () => {
      expect(isSoundUnlocked('rain', true, 1, 0)).toBe(true);
      expect(isSoundUnlocked('ocean', true, 1, 0)).toBe(true);
      expect(isSoundUnlocked('cafe', true, 1, 0)).toBe(true);
      expect(isSoundUnlocked('lofi', true, 1, 0)).toBe(true);
      expect(isSoundUnlocked('brown_noise', true, 1, 0)).toBe(true);
    });
  });
});
