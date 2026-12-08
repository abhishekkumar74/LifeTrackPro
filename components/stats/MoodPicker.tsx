import React, { useState, useEffect } from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import Animated, {
  useSharedValue,
  useAnimatedStyle,
  withSpring,
  withTiming,
} from 'react-native-reanimated';
import * as Haptics from 'expo-haptics';
import { Frown, Meh, Smile, SmilePlus, Zap, LucideIcon } from 'lucide-react-native';
import { DailyCheckin } from '@/types/app.types';

interface MoodPickerProps {
  todayCheckin: DailyCheckin | null;
  onLog: (mood: number, energy: number) => void;
  isLoading: boolean;
}

const MOOD_DATA = [
  { val: 1, label: 'Rough', Icon: Frown, color: '#E53E3E' },
  { val: 2, label: 'Down', Icon: Meh, color: '#DD6B20' },
  { val: 3, label: 'Okay', Icon: Smile, color: '#D69E2E' },
  { val: 4, label: 'Good', Icon: SmilePlus, color: '#00B894' },
  { val: 5, label: 'Peak', Icon: Zap, color: '#5B4FE8' },
];

export const MoodPicker: React.FC<MoodPickerProps> = ({
  todayCheckin,
  onLog,
  isLoading,
}) => {
  const [selectedMood, setSelectedMood] = useState<number | null>(null);
  const [selectedEnergy, setSelectedEnergy] = useState<number | null>(null);
  const [justLogged, setJustLogged] = useState(false);

  // Animation opacity for energy selection row
  const energyOpacity = useSharedValue(0);

  useEffect(() => {
    if (selectedMood !== null) {
      energyOpacity.value = withTiming(1, { duration: 250 });
    } else {
      energyOpacity.value = 0;
    }
  }, [selectedMood]);

  const energyAnimatedStyle = useAnimatedStyle(() => ({
    opacity: energyOpacity.value,
  }));

  // Sync state when checkin arrives
  useEffect(() => {
    if (todayCheckin) {
      setSelectedMood(todayCheckin.mood);
      setSelectedEnergy(todayCheckin.energy);
    } else {
      setSelectedMood(null);
      setSelectedEnergy(null);
      setJustLogged(false);
    }
  }, [todayCheckin]);

  const handleMoodSelect = (mood: number) => {
    Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
    setSelectedMood(mood);
    setJustLogged(false);
  };

  const handleEnergySelect = (energy: number) => {
    if (selectedMood === null) return;
    Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
    setSelectedEnergy(energy);
    onLog(selectedMood, energy);
    setJustLogged(true);
  };

  const renderEnergyPillBar = (energyVal: number) => {
    return (
      <View style={styles.energyIndicatorRow}>
        {Array.from({ length: 5 }).map((_, idx) => (
          <View
            key={idx}
            style={[
              styles.indicatorBar,
              {
                height: 5 + idx * 3,
                backgroundColor: idx < energyVal ? '#5B4FE8' : '#CBD5E1',
              },
            ]}
          />
        ))}
      </View>
    );
  };

  // State 1: Already Logged for Today (No update button - finalized checkin)
  if (todayCheckin) {
    const moodIdx = Math.max(0, Math.min(4, todayCheckin.mood - 1));
    const moodItem = MOOD_DATA[moodIdx];
    const MoodIcon = moodItem.Icon;

    return (
      <View style={styles.loggedContainer}>
        <View style={styles.loggedRow}>
          <View style={[styles.loggedMoodBadge, { backgroundColor: `${moodItem.color}15` }]}>
            <MoodIcon size={18} color={moodItem.color} />
            <Text style={[styles.loggedMoodText, { color: moodItem.color }]}>{moodItem.label}</Text>
          </View>
          <View style={styles.loggedDivider} />
          <View style={styles.loggedEnergyGroup}>
            <Zap size={14} color="#5B4FE8" fill="#5B4FE8" />
            <Text style={styles.loggedEnergyText}>Energy: {todayCheckin.energy}/5</Text>
            {renderEnergyPillBar(todayCheckin.energy)}
          </View>
        </View>
      </View>
    );
  }

  // State 2: Unlogged - Clean responsive picker optimized for medium screens
  return (
    <View style={styles.container}>
      <Text style={styles.heading}>
        {justLogged ? 'Saved for today ✓' : 'How was your day?'}
      </Text>

      {/* Mood Selector Row - Full width with flexible distribution */}
      <View style={styles.emojisRow}>
        {MOOD_DATA.map((item) => {
          const isSelected = selectedMood === item.val;
          const Icon = item.Icon;
          return (
            <TouchableOpacity
              key={item.val}
              onPress={() => handleMoodSelect(item.val)}
              activeOpacity={0.7}
              style={[
                styles.emojiBtn,
                isSelected && {
                  backgroundColor: `${item.color}15`,
                  borderColor: item.color,
                  borderWidth: 1.5,
                },
              ]}
              hitSlop={{ top: 8, bottom: 8, left: 4, right: 4 }}
            >
              <Icon size={22} color={isSelected ? item.color : '#64748B'} />
              <Text
                style={[
                  styles.moodSubLabel,
                  isSelected && { color: item.color, fontWeight: '700' },
                ]}
              >
                {item.label}
              </Text>
            </TouchableOpacity>
          );
        })}
      </View>

      {/* Energy Level Selector (Fades in smoothly after mood selected) */}
      {selectedMood !== null && (
        <Animated.View style={[styles.energySection, energyAnimatedStyle]}>
          <View style={styles.energyHeaderRow}>
            <Text style={styles.energyLabel}>Energy level</Text>
            <Text style={styles.energyHint}>
              {selectedEnergy
                ? `${selectedEnergy}/5 ${selectedEnergy >= 4 ? '• High' : selectedEnergy <= 2 ? '• Low' : '• Steady'}`
                : 'Tap to select'}
            </Text>
          </View>

          {/* Generous touch targets for energy bars (48px high, responsive width) */}
          <View style={styles.energyBlocksRow}>
            {[1, 2, 3, 4, 5].map((level) => {
              const isFilled = selectedEnergy !== null && level <= selectedEnergy;
              const isTarget = selectedEnergy === level;

              return (
                <TouchableOpacity
                  key={level}
                  activeOpacity={0.65}
                  onPress={() => handleEnergySelect(level)}
                  style={[
                    styles.energyBlockTouch,
                    isFilled && styles.energyBlockTouchFilled,
                    isTarget && styles.energyBlockTouchActive,
                  ]}
                  hitSlop={{ top: 8, bottom: 8, left: 2, right: 2 }}
                >
                  <View
                    style={[
                      styles.energyBlockBar,
                      {
                        height: 8 + level * 5, // 13, 18, 23, 28, 33
                        backgroundColor: isFilled ? '#5B4FE8' : '#CBD5E1',
                      },
                    ]}
                  />
                  <Text
                    style={[
                      styles.energyBlockNumber,
                      isFilled && styles.energyBlockNumberFilled,
                    ]}
                  >
                    {level}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>
        </Animated.View>
      )}
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    width: '100%',
    paddingVertical: 2,
  },
  heading: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#1E293B',
    fontWeight: '600',
    marginBottom: 10,
  },
  emojisRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    width: '100%',
    gap: 6,
  },
  emojiBtn: {
    flex: 1,
    height: 52,
    borderRadius: 12,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#F8FAFC',
    borderWidth: 1,
    borderColor: '#E2E8F0',
    gap: 3,
  },
  moodSubLabel: {
    fontFamily: 'DMSans',
    fontSize: 9.5,
    color: '#64748B',
    fontWeight: '500',
  },
  energySection: {
    marginTop: 12,
    borderTopWidth: 1,
    borderTopColor: '#F1F5F9',
    paddingTop: 10,
  },
  energyHeaderRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 8,
  },
  energyLabel: {
    fontFamily: 'DMSans-Medium',
    fontSize: 12,
    color: '#1E293B',
    fontWeight: '600',
  },
  energyHint: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#64748B',
  },
  energyBlocksRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    width: '100%',
    gap: 6,
  },
  energyBlockTouch: {
    flex: 1,
    height: 48,
    borderRadius: 10,
    backgroundColor: '#F8FAFC',
    borderWidth: 1,
    borderColor: '#E2E8F0',
    alignItems: 'center',
    justifyContent: 'flex-end',
    paddingBottom: 5,
    gap: 3,
  },
  energyBlockTouchFilled: {
    backgroundColor: '#EEF2FF',
    borderColor: '#C7D2FE',
  },
  energyBlockTouchActive: {
    borderColor: '#5B4FE8',
    borderWidth: 1.5,
  },
  energyBlockBar: {
    width: 12,
    borderRadius: 3,
  },
  energyBlockNumber: {
    fontFamily: 'DMMono',
    fontSize: 10,
    color: '#94A3B8',
    fontWeight: '600',
  },
  energyBlockNumberFilled: {
    color: '#5B4FE8',
    fontWeight: '700',
  },
  loggedContainer: {
    width: '100%',
    paddingVertical: 2,
  },
  loggedRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    width: '100%',
    flexWrap: 'wrap',
    gap: 10,
  },
  loggedMoodBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    paddingHorizontal: 10,
    paddingVertical: 6,
    borderRadius: 10,
  },
  loggedMoodText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    fontWeight: '600',
  },
  loggedDivider: {
    width: 1,
    height: 20,
    backgroundColor: '#E2E8F0',
  },
  loggedEnergyGroup: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  loggedEnergyText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 12,
    color: '#475569',
    fontWeight: '600',
  },
  energyIndicatorRow: {
    flexDirection: 'row',
    alignItems: 'flex-end',
    gap: 3,
  },
  indicatorBar: {
    width: 4,
    borderRadius: 1.5,
  },
});
