import type { ComponentProps } from 'react';
import { View, Pressable, Text, StyleSheet, useWindowDimensions } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import {
  IconLayoutDashboard,
  IconTargetArrow,
  IconSchool,
  IconActivity,
  IconStopwatch,
} from '@tabler/icons-react-native';
import { Tabs } from 'expo-router';

type BottomTabBarProps = Parameters<NonNullable<ComponentProps<typeof Tabs>['tabBar']>>[0];

const PRIMARY = '#4F46E5';
const INACTIVE = '#8E8EA0';

const TABS: Record<string, { label: string; Icon: any }> = {
  index: { label: 'Home', Icon: IconLayoutDashboard },
  goals: { label: 'Goals', Icon: IconTargetArrow },
  learn: { label: 'Syllabus', Icon: IconSchool },
  stats: { label: 'Stats', Icon: IconActivity },
};
const FOCUS_ROUTE = 'focus';

export default function FloatingTabBar({ state, navigation }: BottomTabBarProps) {
  const insets = useSafeAreaInsets();
  const { width } = useWindowDimensions();
  const currentRoute = state.routes[state.index];

  if (currentRoute?.name === FOCUS_ROUTE) {
    return null;
  }

  // Responsive sizing for compact/medium screens (360–400dp) vs larger screens
  const isCompactOrMedium = width <= 400;
  const horizontalMargin = isCompactOrMedium ? 14 : 16;
  const fabSize = isCompactOrMedium ? 54 : 60;
  const tabIconSize = isCompactOrMedium ? 20 : 22;
  const fabIconSize = isCompactOrMedium ? 25 : 28;
  const bottomPad = insets.bottom > 0 ? insets.bottom + 4 : 12;

  const go = (route: any, focused: boolean) => {
    const e = navigation.emit({ type: 'tabPress', target: route.key, canPreventDefault: true });
    if (!focused && !e.defaultPrevented) navigation.navigate(route.name);
  };

  return (
    <View
      pointerEvents="box-none"
      style={[
        s.wrap,
        {
          left: horizontalMargin,
          right: horizontalMargin,
          paddingBottom: bottomPad,
          gap: isCompactOrMedium ? 10 : 12,
        },
      ]}
    >
      <View
        style={[
          s.pill,
          {
            padding: isCompactOrMedium ? 4 : 5,
            borderRadius: isCompactOrMedium ? 28 : 30,
          },
        ]}
      >
        {state.routes.map((route, i) => {
          const t = TABS[route.name];
          if (!t) return null;
          const focused = state.index === i;
          const color = focused ? PRIMARY : INACTIVE;
          return (
            <Pressable
              key={route.key}
              onPress={() => go(route, focused)}
              style={[
                s.tab,
                {
                  paddingVertical: isCompactOrMedium ? 6 : 8,
                  borderRadius: isCompactOrMedium ? 24 : 26,
                },
                focused && s.tabActive,
              ]}
            >
              <t.Icon size={tabIconSize} color={color} strokeWidth={1.85} />
              <Text
                numberOfLines={1}
                adjustsFontSizeToFit
                minimumFontScale={0.85}
                style={[
                  s.label,
                  { color, fontSize: isCompactOrMedium ? 10.5 : 11 },
                  focused && { fontWeight: '600' },
                ]}
              >
                {t.label}
              </Text>
            </Pressable>
          );
        })}
      </View>

      {state.routes.map((route, i) =>
        route.name === FOCUS_ROUTE ? (
          <Pressable
            key={route.key}
            onPress={() => go(route, state.index === i)}
            style={[
              s.focusBtn,
              {
                width: fabSize,
                height: fabSize,
                borderRadius: fabSize / 2,
              },
              state.index === i && s.focusActive,
            ]}
          >
            <IconStopwatch size={fabIconSize} color="#fff" strokeWidth={1.85} />
          </Pressable>
        ) : null
      )}
    </View>
  );
}

const s = StyleSheet.create({
  wrap: {
    position: 'absolute',
    left: 12,
    right: 12,
    bottom: 0,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
  },
  pill: {
    flex: 1,
    flexDirection: 'row',
    backgroundColor: '#fff',
    borderRadius: 32,
    padding: 6,
    borderWidth: 0.5,
    borderColor: '#DADCE8',
    elevation: 6,
    shadowColor: '#000',
    shadowOpacity: 0.1,
    shadowRadius: 12,
    shadowOffset: { width: 0, height: 4 },
  },
  tab: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 8,
    borderRadius: 26,
  },
  tabActive: { backgroundColor: '#EEF0FF' },
  label: { fontSize: 11, marginTop: 2 },
  focusBtn: {
    width: 64,
    height: 64,
    borderRadius: 32,
    backgroundColor: PRIMARY,
    alignItems: 'center',
    justifyContent: 'center',
    elevation: 6,
    shadowColor: PRIMARY,
    shadowOpacity: 0.3,
    shadowRadius: 12,
    shadowOffset: { width: 0, height: 4 },
  },
  focusActive: {
    backgroundColor: '#3730A3',
    borderWidth: 3,
    borderColor: '#C7CAF5',
  },
});
