import React, { useState } from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import Animated, {
  useSharedValue,
  useAnimatedStyle,
  withTiming,
  runOnJS,
} from 'react-native-reanimated';
import { useQueryClient } from '@tanstack/react-query';
import * as Haptics from 'expo-haptics';

import { Frown, Meh, Smile, SmilePlus, Zap } from 'lucide-react-native';
import { COLORS, TYPOGRAPHY } from '@/constants/theme';
import { useTodayCheckin, useLogCheckin } from '@/lib/hooks/use-stats';

const MOODS = [
  { val: 1, Icon: Frown, color: '#E53E3E' },
  { val: 2, Icon: Meh, color: '#DD6B20' },
  { val: 3, Icon: Smile, color: '#D69E2E' },
  { val: 4, Icon: SmilePlus, color: '#38A169' },
  { val: 5, Icon: Zap, color: '#5B4FE8' },
];

export const DailyCheckinCard: React.FC = () => {
  const queryClient = useQueryClient();
  const { data: todayCheckin, isLoading } = useTodayCheckin();
  const logCheckinMutation = useLogCheckin();

  const [selectedMood, setSelectedMood] = useState<number | null>(null);
  const [selectedEnergy, setSelectedEnergy] = useState<number | null>(null);
  const [isLogged, setIsLogged] = useState(false);

  // Animation values
  const opacity = useSharedValue(1);
  const translateY = useSharedValue(0);
  const height = useSharedValue(120); // typical height

  const animatedStyle = useAnimatedStyle(() => ({
    opacity: opacity.value,
    transform: [{ translateY: translateY.value }],
  }));

  const handleSelectMood = (val: number) => {
    setSelectedMood(val);
    Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
  };

  const handleSelectEnergy = (energyVal: number) => {
    setSelectedEnergy(energyVal);
    setIsLogged(true);
    Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});

    // Slide up and fade out animation
    opacity.value = withTiming(0, { duration: 400 });
    translateY.value = withTiming(-40, { duration: 400 });

    setTimeout(() => {
      if (selectedMood) {
        logCheckinMutation.mutate(
          { mood: selectedMood, energy: energyVal },
          {
            onSuccess: () => {
              // Invalidate query to sync across app and cause unmounting
              queryClient.invalidateQueries({ queryKey: ['stats', 'today-checkin'] });
              queryClient.invalidateQueries({ queryKey: ['stats', 'mood-history'] });
            },
          }
        );
      }
    }, 600);
  };

  if (isLoading || todayCheckin) {
    return null;
  }

  return (
    <Animated.View style={[styles.container, animatedStyle]}>
      {isLogged ? (
        <View style={styles.loggedContainer}>
          <Text style={styles.loggedText}>Logged ✓</Text>
        </View>
      ) : (
        <View>
          <Text style={styles.heading}>How's your day going?</Text>

          {/* Mood Row */}
          <View style={styles.moodRow}>
            {MOODS.map((item) => {
              const isChosen = selectedMood === item.val;
              const MoodIcon = item.Icon;
              return (
                <TouchableOpacity
                  key={item.val}
                  style={[
                    styles.emojiBtn,
                    isChosen && styles.emojiBtnSelected,
                  ]}
                  onPress={() => handleSelectMood(item.val)}
                  activeOpacity={0.7}
                >
                  <MoodIcon
                    size={22}
                    color={isChosen ? '#E8A020' : '#5C5C70'}
                  />
                </TouchableOpacity>
              );
            })}
          </View>

          {/* Energy Row (only displays after mood selected) */}
          {selectedMood !== null && (
            <View style={styles.energySection}>
              <View style={styles.energyHeaderRow}>
                <Text style={styles.energyLabel}>Energy level</Text>
                <Text style={styles.energyHint}>Tap to select</Text>
              </View>
              <View style={styles.energyBlocksRow}>
                {[1, 2, 3, 4, 5].map((level) => {
                  const isFilled = selectedEnergy !== null && level <= selectedEnergy;
                  return (
                    <TouchableOpacity
                      key={level}
                      style={[
                        styles.energyBlockTouch,
                        isFilled && styles.energyBlockTouchFilled,
                      ]}
                      onPress={() => handleSelectEnergy(level)}
                      activeOpacity={0.65}
                      hitSlop={{ top: 8, bottom: 8, left: 2, right: 2 }}
                    >
                      <View
                        style={[
                          styles.energyBlockBar,
                          {
                            height: 8 + level * 5,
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
            </View>
          )}
        </View>
      )}
    </Animated.View>
  );
};

const styles = StyleSheet.create({
  container: {
    backgroundColor: '#FFFFFF',
    borderLeftWidth: 3,
    borderColor: '#E8A020', // amber
    borderRadius: 14,
    padding: 16,
    marginBottom: 16,
    width: '100%',
    shadowColor: '#17172A',
    shadowOffset: { width: 0, height: 1 },
    shadowOpacity: 0.04,
    shadowRadius: 2,
    elevation: 1,
  },
  heading: {
    fontFamily: TYPOGRAPHY.fonts.sans,
    fontSize: 14,
    color: '#17172A',
    fontWeight: '600',
    marginBottom: 12,
  },
  moodRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    width: '100%',
    gap: 8,
    marginBottom: 6,
  },
  emojiBtn: {
    flex: 1,
    height: 46,
    borderRadius: 14,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#F8FAFC',
    borderWidth: 1,
    borderColor: '#E2E8F0',
  },
  emojiBtnSelected: {
    backgroundColor: '#FEF3DC', // amberSoft
    borderWidth: 1.5,
    borderColor: '#E8A020',
  },
  emojiText: {
    fontSize: 26,
  },
  emojiTextSelected: {
    transform: [{ scale: 1.25 }],
  },
  energySection: {
    marginTop: 12,
    borderTopWidth: 1,
    borderColor: '#F2F1EE',
    paddingTop: 10,
  },
  energyHeaderRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 8,
  },
  energyLabel: {
    fontFamily: TYPOGRAPHY.fonts.sans,
    fontSize: 12,
    color: '#1E293B',
    fontWeight: '600',
  },
  energyHint: {
    fontFamily: TYPOGRAPHY.fonts.sans,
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
    height: 46,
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
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 10,
  },
  loggedText: {
    fontFamily: TYPOGRAPHY.fonts.sans,
    fontSize: 15,
    color: '#00B894', // mint
    fontWeight: 'bold',
  },
});
