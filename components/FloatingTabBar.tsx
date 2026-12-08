import type { ComponentProps } from 'react';
import { View, Pressable, Text, StyleSheet } from 'react-native';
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
  const currentRoute = state.routes[state.index];

  if (currentRoute?.name === FOCUS_ROUTE) {
    return null;
  }

  const go = (route: any, focused: boolean) => {
    const e = navigation.emit({ type: 'tabPress', target: route.key, canPreventDefault: true });
    if (!focused && !e.defaultPrevented) navigation.navigate(route.name);
  };

  return (
    <View style={[s.wrap, { paddingBottom: Math.max(insets.bottom, 12) }]}>
      <View style={s.pill}>
        {state.routes.map((route, i) => {
          const t = TABS[route.name];
          if (!t) return null;
          const focused = state.index === i;
          const color = focused ? PRIMARY : INACTIVE;
          return (
            <Pressable
              key={route.key}
              onPress={() => go(route, focused)}
              style={[s.tab, focused && s.tabActive]}
            >
              <t.Icon size={22} color={color} strokeWidth={1.8} />
              <Text style={[s.label, { color }, focused && { fontWeight: '500' }]}>{t.label}</Text>
            </Pressable>
          );
        })}
      </View>

      {state.routes.map((route, i) =>
        route.name === FOCUS_ROUTE ? (
          <Pressable
            key={route.key}
            onPress={() => go(route, state.index === i)}
            style={[s.focusBtn, state.index === i && s.focusActive]}
          >
            <IconStopwatch size={30} color="#fff" strokeWidth={1.8} />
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
