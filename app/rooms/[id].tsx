import { Skeleton } from '@/components/shared/Skeleton';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { useAndroidBackHandler } from '@/lib/hooks/use-android-back';
import {
  ChatMessage,
  RoomMember,
  useEndRoom,
  useKickMember,
  useRoomChat,
  useRoomPresence,
  useToggleCoHost,
} from '@/lib/hooks/use-study-rooms';
import { useAuthStore } from '@/lib/store/auth.store';
import { useUiStore } from '@/lib/store/ui.store';
import { supabase } from '@/lib/supabase/client';
import { StudyRoom } from '@/types/app.types';
import { CONFIG } from '@/constants/config';
import { shareReferralLink, getReferralUrl } from '@/lib/utils/referral';
import { calculateFocusLevel } from '@/lib/utils/focus-rewards';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import * as Haptics from 'expo-haptics';
import { Href, router, useLocalSearchParams } from 'expo-router';
import {
  ArrowLeft,
  Music,
  Pause,
  Play,
  Send,
  Share2,
  Smile,
  Volume2,
  VolumeX,
  Target,
  MessageSquare,
  LayoutGrid,
  Plus,
  X,
  Lock,
  Globe,
  Users,
  Headphones,
  BookOpen,
  CloudRain,
  Coffee,
  Waves,
  Ellipsis,
  Check,
  LogOut,
  ChevronDown,
  Copy,
  UserPlus,
  Crown,
  Shield,
  ShieldCheck,
  UserX,
  Sparkles,
  User,
  AlertCircle,
} from 'lucide-react-native';
import { parseRoomSubject } from '@/lib/utils/room-visibility';
import { RoomVolumeSlider } from '@/components/community/RoomVolumeSlider';
import React, { useCallback, useEffect, useRef, useState, useMemo } from 'react';
import {
  Alert,
  AppState,
  AppStateStatus,
  Dimensions,
  FlatList,
  Image,
  ImageBackground,
  Keyboard,
  KeyboardAvoidingView,
  Modal,
  Platform,
  ScrollView,
  Share,
  StatusBar,
  StyleSheet,
  Text,
  TextInput,
  TouchableOpacity,
  useWindowDimensions,
  View,
} from 'react-native';
import Animated, {
  runOnJS,
  useAnimatedStyle,
  useSharedValue,
  withTiming,
} from 'react-native-reanimated';
import { SafeAreaView, useSafeAreaInsets } from 'react-native-safe-area-context';
import Svg, { Circle, Defs, LinearGradient, Rect, Stop } from 'react-native-svg';

const cozyHeader = require('../../assets/images/study-room-cozy-header.webp');

interface MusicStation {
  id: string;
  name: string;
  asset: any;
  genre: string;
  icon: string;
}

const STATIONS: MusicStation[] = [
  { id: 'lofi', name: 'Lo-fi Beats', asset: require('../../assets/sounds/lofi.mp3'), genre: 'Chill Beats', icon: 'music' },
  { id: 'ocean', name: 'Ocean Waves', asset: require('../../assets/sounds/ocean.mp3'), genre: 'Relaxing Waves', icon: 'ocean' },
  { id: 'rain', name: 'Rainy Cafe', asset: require('../../assets/sounds/rain.mp3'), genre: 'Study Rain', icon: 'rain' },
  { id: 'cafe', name: 'Quiet Cafe', asset: require('../../assets/sounds/cafe.mp3'), genre: 'Cafe Ambience', icon: 'cafe' },
  { id: 'brown_noise', name: 'Brown Noise', asset: require('../../assets/sounds/brown_noise.mp3'), genre: 'Deep Noise', icon: 'noise' },
];

const SOUND_ICONS: Record<string, any> = {
  lofi: Music,
  ocean: Waves,
  rain: CloudRain,
  cafe: Coffee,
  brown_noise: Ellipsis,
};

const MEMBER_COLORS = ['#7C5CFC', '#00B894', '#E8A020', '#E85858', '#8B6FE8', '#0EA5E9'];

function getColorForUser(userId: string): string {
  let hash = 0;
  for (let i = 0; i < userId.length; i++) {
    hash = userId.charCodeAt(i) + ((hash << 5) - hash);
  }
  const index = Math.abs(hash) % MEMBER_COLORS.length;
  return MEMBER_COLORS[index];
}

const { width } = Dimensions.get('window');

interface FloatingEmojiData {
  id: string;
  emoji: string;
  randomX: number;
}

const FloatingEmoji = React.memo<{ emoji: string; randomX: number; onComplete: () => void }>(({
  emoji,
  randomX,
  onComplete,
}) => {
  const animatedY = useSharedValue(0);
  const opacity = useSharedValue(1);

  useEffect(() => {
    animatedY.value = withTiming(-350, { duration: 2500 });
    opacity.value = withTiming(0, { duration: 2500 }, () => {
      runOnJS(onComplete)();
    });
  }, [animatedY, opacity, onComplete]);

  const animatedStyle = useAnimatedStyle(() => ({
    transform: [{ translateY: animatedY.value }],
    opacity: opacity.value,
  }));

  return (
    <Animated.View
      style={[
        {
          position: 'absolute',
          bottom: 100,
          left: randomX,
          zIndex: 9999,
          pointerEvents: 'none',
        },
        animatedStyle,
      ]}
    >
      <Text style={{ fontSize: 32 }}>{emoji}</Text>
    </Animated.View>
  );
});

export default function ActiveRoomScreen(): React.JSX.Element {
  const insets = useSafeAreaInsets();
  const { width: windowWidth } = useWindowDimensions();
  const { id } = useLocalSearchParams<{ id: string }>();
  const shortCode = typeof id === 'string' ? id.replace(/-/g, '').slice(0, 6).toUpperCase() : '';
  const { user, profile } = useAuthStore();
  const [authUserId, setAuthUserId] = useState<string>(() => profile?.id || user?.id || '');

  useEffect(() => {
    const uid = profile?.id || user?.id;
    if (uid) {
      setAuthUserId(uid);
    } else {
      supabase.auth.getSession().then(({ data }) => {
        if (data?.session?.user?.id) {
          setAuthUserId(data.session.user.id);
        }
      }).catch(() => {});
    }
  }, [profile?.id, user?.id]);

  const currentUserId = profile?.id || user?.id || authUserId;

  // Fetch Room Info
  const { data: room, isLoading: isRoomLoading, error: roomError } = useQuery<StudyRoom>({
    queryKey: ['room', id],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('study_rooms')
        .select('*')
        .eq('id', id)
        .single();
      if (error) throw error;
      return data as StudyRoom;
    },
    enabled: !!id,
  });

  // Fetch Host Profile
  const { data: hostProfile } = useQuery({
    queryKey: ['hostProfile', room?.host_id],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('profiles')
        .select('is_premium')
        .eq('id', room!.host_id)
        .single();
      if (error) throw error;
      return data;
    },
    enabled: !!room?.host_id,
  });

  // Hooks for Presence & Chat
  const queryClient = useQueryClient();
  const { members, memberCount, updatePresenceStatus, leaveRoom, broadcastKick } = useRoomPresence(id || '');
  const {
    messages,
    sendMessage,
    sendSystemEvent,
    bannedUserIds: chatBannedIds,
    coHostIds: chatCoHostIds,
  } = useRoomChat(id || '');
  const endRoomMutation = useEndRoom();
  const kickMemberMutation = useKickMember();
  const toggleCoHostMutation = useToggleCoHost();
  const hasExpiredRef = useRef(false);

  // Local real-time role & banned states (syncs via Realtime Broadcast + DB)
  const [liveCoHostIds, setLiveCoHostIds] = useState<string[]>([]);
  const [liveBannedIds, setLiveBannedIds] = useState<string[]>([]);

  // Reconnect Realtime channel when returning from background (NET-02)
  useEffect(() => {
    if (!id) return;

    const subscription = AppState.addEventListener('change', (nextAppState: AppStateStatus) => {
      if (nextAppState === 'active') {
        const presenceTopic = `realtime:room_presence:${id}`;
        const chatTopic = `realtime:room_chat:${id}`;
        const activeChannels = supabase.getChannels();

        const presenceChannel = activeChannels.find((c) => c.topic === presenceTopic);
        if (presenceChannel && presenceChannel.state !== 'joined') {
          presenceChannel.subscribe();
        }

        const chatChannel = activeChannels.find((c) => c.topic === chatTopic);
        if (chatChannel && chatChannel.state !== 'joined') {
          chatChannel.subscribe();
        }

        // Reconcile room details and participants
        queryClient.invalidateQueries({ queryKey: ['studyRoom', id] });
      }
    });

    return () => {
      subscription.remove();
    };
  }, [id, queryClient]);

  useEffect(() => {
    let isMounted = true;
    const loadBanned = async () => {
      try {
        const key = `@lifetrack_room_banned_${id}`;
        const raw = await AsyncStorage.getItem(key);
        if (raw && isMounted) {
          const storedBanned = JSON.parse(raw);
          if (Array.isArray(storedBanned)) {
            setLiveBannedIds((prev) => Array.from(new Set([...prev, ...storedBanned])));
          }
        }
      } catch (e) {}
    };
    loadBanned();
    return () => {
      isMounted = false;
    };
  }, [id]);

  useEffect(() => {
    if (room?.co_host_ids && Array.isArray(room.co_host_ids)) {
      setLiveCoHostIds((prev) => Array.from(new Set([...prev, ...room.co_host_ids!])));
    }
    if (room?.banned_user_ids && Array.isArray(room.banned_user_ids)) {
      setLiveBannedIds((prev) => Array.from(new Set([...prev, ...room.banned_user_ids!])));
    }
  }, [room?.co_host_ids, room?.banned_user_ids]);

  // Combined real-time lists from DB, Realtime, Chat System Events, and local storage
  const allBannedIds = useMemo(() => {
    const set = new Set<string>();
    liveBannedIds.forEach((uid) => set.add(uid));
    chatBannedIds.forEach((uid) => set.add(uid));
    if (Array.isArray(room?.banned_user_ids)) {
      room.banned_user_ids.forEach((uid) => set.add(uid));
    }
    return Array.from(set);
  }, [liveBannedIds, chatBannedIds, room?.banned_user_ids]);

  const allCoHostIds = useMemo(() => {
    const set = new Set<string>();
    liveCoHostIds.forEach((uid) => set.add(uid));
    chatCoHostIds.forEach((uid) => set.add(uid));
    if (Array.isArray(room?.co_host_ids)) {
      room.co_host_ids.forEach((uid) => set.add(uid));
    }
    return Array.from(set);
  }, [liveCoHostIds, chatCoHostIds, room?.co_host_ids]);

  // Active filtered members (excludes anyone who has been removed/banned)
  const activeMembers = useMemo(() => {
    return members.filter((m) => !allBannedIds.includes(m.userId));
  }, [members, allBannedIds]);

  // Role Resolution (Case-insensitive matching to ensure 100% reliable Admin detection)
  const isHost = Boolean(
    room?.host_id &&
    currentUserId &&
    room.host_id.toLowerCase() === currentUserId.toLowerCase()
  );
  const isCoHost = Boolean(
    currentUserId &&
    allCoHostIds.some((id) => id.toLowerCase() === currentUserId.toLowerCase())
  );
  const canManageRoom = isHost || isCoHost;

  // Selected Member for Moderation Sheet
  const [selectedMember, setSelectedMember] = useState<RoomMember | null>(null);

  // Individual Device Audio Mute & Volume State
  const [isLocallyMuted, setIsLocallyMuted] = useState(false);
  const isLocallyMutedRef = useRef(false);
  isLocallyMutedRef.current = isLocallyMuted;

  // Room State
  const [activeTab, setActiveTab] = useState<'lounge' | 'chat'>('lounge');
  const [timerText, setTimerText] = useState('00:00');
  const [timerProgress, setTimerProgress] = useState(1);
  const [showCheckinModal, setShowCheckinModal] = useState(false);
  const [checkinNoteInput, setCheckinNoteInput] = useState('');
  const [selectedCheckin, setSelectedCheckin] = useState<string>('');
  const [showMoreModal, setShowMoreModal] = useState(false);
  const [showSoundModal, setShowSoundModal] = useState(false);
  // Dynamic header measurement for accurate KeyboardAvoidingView offset across screen sizes
  const [topHeaderHeight, setTopHeaderHeight] = useState(116);

  // Memoized reversed message history to prevent re-reversing on every render
  const reversedMessages = useMemo(() => [...messages].reverse(), [messages]);

  const activeMembersRef = useRef(activeMembers);
  activeMembersRef.current = activeMembers;

  const handleMemberPress = useCallback((member: RoomMember) => {
    setSelectedMember(member);
  }, []);

  const handleMemberPressByUserId = useCallback((userId: string) => {
    const found = activeMembersRef.current.find((m) => m.userId === userId);
    if (found) {
      setSelectedMember(found);
    }
  }, []);

  const coHostSet = useMemo(() => new Set(allCoHostIds.map((id) => id.toLowerCase())), [allCoHostIds]);
  const roomHostId = room?.host_id || '';

  const renderMessageItem = useCallback(
    ({ item }: { item: ChatMessage }) => {
      const isHostUser = Boolean(roomHostId && item.userId && roomHostId.toLowerCase() === item.userId.toLowerCase());
      const isCoHostUser = Boolean(item.userId && coHostSet.has(item.userId.toLowerCase()));
      return (
        <MessageRow
          message={item}
          isMe={Boolean(currentUserId && item.userId && currentUserId.toLowerCase() === item.userId.toLowerCase())}
          isHostUser={isHostUser}
          isCoHostUser={isCoHostUser}
          onPressAvatar={handleMemberPressByUserId}
        />
      );
    },
    [roomHostId, coHostSet, currentUserId, handleMemberPressByUserId]
  );

  // Session tracking in room
  const userJoinedTimeRef = useRef<number>(Date.now());
  const hasRecordedSessionRef = useRef<boolean>(false);

  const recordRoomStudySession = useCallback(async () => {
    if (hasRecordedSessionRef.current) return;
    const durationSecs = Math.floor((Date.now() - userJoinedTimeRef.current) / 1000);
    if (durationSecs >= 60 && currentUserId) {
      hasRecordedSessionRef.current = true;
      try {
        const durationMin = Math.max(1, Math.round(durationSecs / 60));
        await supabase.from('focus_sessions').insert({
          user_id: currentUserId,
          session_goal: `Study Room: ${room?.name || 'Group Focus'}`,
          duration_min: durationMin,
          subject: room?.subject || null,
          sound_used: null,
          mood: null,
          started_at: new Date(userJoinedTimeRef.current).toISOString(),
          ended_at: new Date().toISOString(),
          status: 'completed',
        });

        // Disciplined XP: ~3 XP per 10m, capped strictly at 25 XP per room session
        const earnedXp = Math.min(25, Math.max(2, Math.floor(durationMin / 10) * 3));
        const currentXp = profile?.xp_points || 0;
        const newXp = currentXp + earnedXp;
        const newLevel = calculateFocusLevel(newXp).level;
        await supabase
          .from('profiles')
          .update({ xp_points: newXp, level: newLevel })
          .eq('id', currentUserId);
      } catch (e) {
        if (__DEV__) console.warn('Failed to save in-room study session:', e);
      }
    }
  }, [currentUserId, room?.name, room?.subject, profile?.xp_points]);

  // Music State
  const [isPlayingMusic, setIsPlayingMusic] = useState(false);
  const [currentStation, setCurrentStation] = useState<MusicStation>(STATIONS[0]);
  const soundInstanceRef = useRef<any>(null);
  const loadingSoundIdRef = useRef<string | null>(null);
  const [musicVolume, setMusicVolume] = useState(0.5);
  const [activeReactions, setActiveReactions] = useState<FloatingEmojiData[]>([]);
  const reactionChannelRef = useRef<any>(null);

  const safeGoBack = useCallback(() => {
    recordRoomStudySession();
    try {
      if (router.canGoBack()) {
        router.back();
      } else {
        router.replace('/rooms' as Href);
      }
    } catch {
      router.replace('/rooms' as Href);
    }
  }, [recordRoomStudySession]);

  useAndroidBackHandler(() => {
    if (showSoundModal) {
      setShowSoundModal(false);
      return true;
    }
    if (showCheckinModal) {
      setShowCheckinModal(false);
      return true;
    }
    if (showMoreModal) {
      setShowMoreModal(false);
      return true;
    }
    safeGoBack();
    return true;
  });

  const playStation = useCallback(async (station: MusicStation, volume: number) => {
    const loadId = Math.random().toString();
    loadingSoundIdRef.current = loadId;

    try {
      if (soundInstanceRef.current) {
        try {
          soundInstanceRef.current.pause?.();
          soundInstanceRef.current.currentTime = 0;
          soundInstanceRef.current.release?.();
          soundInstanceRef.current.remove?.();
        } catch (e) {}
        soundInstanceRef.current = null;
      }

      // Web / HTML5 Audio fallback
      if (Platform.OS === 'web' && typeof window !== 'undefined' && (window as any).Audio) {
        try {
          const resolved = Image.resolveAssetSource(station.asset);
          const uri = resolved?.uri;
          if (uri) {
            const webAudio = new (window as any).Audio(uri);
            webAudio.loop = true;
            webAudio.volume = isLocallyMutedRef.current ? 0 : Math.min(1, Math.max(0, volume));
            await webAudio.play();
            if (loadingSoundIdRef.current !== loadId) {
              webAudio.pause();
              return;
            }
            soundInstanceRef.current = webAudio;
            setIsPlayingMusic(true);
            return;
          }
        } catch (webErr) {
          if (__DEV__) console.warn('Web Audio player failed:', webErr);
        }
      }

      // Native Expo Audio
      try {
        const { createAudioPlayer, setAudioModeAsync } = require('expo-audio');
        if (typeof setAudioModeAsync === 'function') {
          await setAudioModeAsync({
            playsInSilentMode: true,
            shouldPlayInBackground: true,
          }).catch(() => {});
        }

        if (typeof createAudioPlayer === 'function') {
          const player = createAudioPlayer(station.asset);
          if (player) {
            player.loop = true;
            player.volume = isLocallyMutedRef.current ? 0 : Math.min(1, Math.max(0, volume));
            player.play?.();
            if (loadingSoundIdRef.current !== loadId) {
              player.pause?.();
              return;
            }
            soundInstanceRef.current = player;
            setIsPlayingMusic(true);
            return;
          }
        }
      } catch (nativeErr) {
        if (__DEV__) console.warn('Native Expo Audio failed:', nativeErr);
        setIsPlayingMusic(false);
      }
    } catch (err) {
      if (__DEV__) console.warn('Failed to play station stream:', err);
      if (loadingSoundIdRef.current === loadId) {
        setIsPlayingMusic(false);
      }
    }
  }, []);

  const stopMusic = useCallback(async () => {
    loadingSoundIdRef.current = null;
    try {
      if (soundInstanceRef.current) {
        soundInstanceRef.current.pause?.();
        soundInstanceRef.current.currentTime = 0;
        soundInstanceRef.current.release?.();
        soundInstanceRef.current.remove?.();
        soundInstanceRef.current = null;
      }
    } catch (e) {}
    setIsPlayingMusic(false);
  }, []);

  const changeVolume = useCallback(async (vol: number) => {
    setMusicVolume(vol);
    if (vol > 0 && isLocallyMutedRef.current) {
      setIsLocallyMuted(false);
      isLocallyMutedRef.current = false;
    }
    try {
      if (soundInstanceRef.current) {
        soundInstanceRef.current.volume = isLocallyMutedRef.current ? 0 : Math.min(1, Math.max(0, vol));
      } else if (vol > 0 && isPlayingMusic) {
        playStation(currentStation, vol);
      }
    } catch (e) {}
  }, [isPlayingMusic, currentStation, playStation]);

  const toggleLocalMute = useCallback(() => {
    setIsLocallyMuted((prev) => {
      const next = !prev;
      isLocallyMutedRef.current = next;
      try {
        if (soundInstanceRef.current) {
          soundInstanceRef.current.volume = next ? 0 : Math.min(1, Math.max(0, musicVolume));
        } else if (!next && isPlayingMusic) {
          playStation(currentStation, musicVolume);
        }
      } catch (e) {}
      return next;
    });
  }, [musicVolume, isPlayingMusic, currentStation, playStation]);

  const handleHostSelectStation = useCallback((station: MusicStation) => {
    if (!canManageRoom) {
      useUiStore.getState().showToast('Only room host or co-host can broadcast music for the room.', 'info');
      return;
    }
    setCurrentStation(station);
    setIsPlayingMusic(true);
    setIsLocallyMuted(false);
    isLocallyMutedRef.current = false;
    playStation(station, musicVolume);

    updatePresenceStatus({
      musicStationId: station.id,
      isPlayingMusic: true,
    });

    if (reactionChannelRef.current) {
      reactionChannelRef.current.send({
        type: 'broadcast',
        event: 'music',
        payload: {
          stationId: station.id,
          isPlaying: true,
          senderId: currentUserId,
        },
      });
    }
  }, [canManageRoom, musicVolume, playStation, currentUserId, updatePresenceStatus]);

  const handleTogglePlay = useCallback(() => {
    if (!canManageRoom) {
      useUiStore.getState().showToast('Only room host or co-host can control room audio. Adjust device volume below.', 'info');
      return;
    }
    const nextPlaying = !isPlayingMusic;
    setIsPlayingMusic(nextPlaying);
    if (nextPlaying) {
      setIsLocallyMuted(false);
      isLocallyMutedRef.current = false;
      playStation(currentStation, musicVolume);
    } else {
      stopMusic();
    }

    updatePresenceStatus({
      musicStationId: currentStation.id,
      isPlayingMusic: nextPlaying,
    });

    if (reactionChannelRef.current) {
      reactionChannelRef.current.send({
        type: 'broadcast',
        event: 'music',
        payload: {
          stationId: currentStation.id,
          isPlaying: nextPlaying,
          senderId: currentUserId,
        },
      });
    }
  }, [canManageRoom, isPlayingMusic, currentStation, musicVolume, playStation, stopMusic, currentUserId, updatePresenceStatus]);

  const handleHostTogglePlay = handleTogglePlay;
  const handleMemberTogglePlay = handleTogglePlay;

  // Auto-start ambient station if room type is 'music' (host only broadcasts initial music)
  const hasAutoStartedRef = useRef(false);
  useEffect(() => {
    if (!room || hasAutoStartedRef.current) return;
    if (room.room_type === 'music') {
      hasAutoStartedRef.current = true;
      if (isHost) {
        setIsPlayingMusic(true);
        playStation(currentStation, musicVolume);
        updatePresenceStatus({
          musicStationId: currentStation.id,
          isPlayingMusic: true,
        });
        if (reactionChannelRef.current) {
          reactionChannelRef.current.send({
            type: 'broadcast',
            event: 'music',
            payload: {
              stationId: currentStation.id,
              isPlaying: true,
              senderId: currentUserId,
            },
          });
        }
      }
    }
  }, [room, isHost, currentStation, musicVolume, playStation, currentUserId, updatePresenceStatus]);

  // Clean up sound on unmount
  useEffect(() => {
    return () => {
      loadingSoundIdRef.current = null;
      if (soundInstanceRef.current) {
        try {
          soundInstanceRef.current.pause?.();
          soundInstanceRef.current.currentTime = 0;
          soundInstanceRef.current.release?.();
          soundInstanceRef.current.remove?.();
        } catch (e) {}
        soundInstanceRef.current = null;
      }
    };
  }, []);

  const hostIsPremium = hostProfile?.is_premium || false;

  // Immediate eviction helper for banned users
  const ejectCurrentBannedUser = useCallback(
    async (reason?: string) => {
      stopMusic();
      leaveRoom();
      try {
        await AsyncStorage.setItem(`@lifetrack_banned_room_${id}`, 'true');
      } catch (e) {}
      router.replace('/rooms' as Href);
      useUiStore.getState().showToast(
        reason || 'You have been removed from this study room by the host and cannot re-enter.',
        'error'
      );
    },
    [id, stopMusic, leaveRoom]
  );

  // Check if current user is banned from this room
  const isCurrentBanned = useMemo(() => {
    if (!currentUserId) return false;
    return allBannedIds.includes(currentUserId);
  }, [currentUserId, allBannedIds]);

  // 1. Instant ejection if current user is identified as banned
  useEffect(() => {
    if (isCurrentBanned) {
      ejectCurrentBannedUser();
    }
  }, [isCurrentBanned, ejectCurrentBannedUser]);

  // 2. Initial check of local AsyncStorage on mount
  useEffect(() => {
    if (!id || !currentUserId) return;
    let isMounted = true;
    const checkBannedStatus = async () => {
      try {
        const locallyBanned = await AsyncStorage.getItem(`@lifetrack_banned_room_${id}`);
        if (locallyBanned === 'true' && isMounted) {
          ejectCurrentBannedUser();
        }
      } catch (e) {}
    };
    checkBannedStatus();
    return () => {
      isMounted = false;
    };
  }, [id, currentUserId, ejectCurrentBannedUser]);

  // 3. Active Auto-Bouncer: Host & Co-Admins automatically boot any banned user who attempts to join presence
  useEffect(() => {
    if (!canManageRoom) return;
    const trespassers = members.filter((m) => allBannedIds.includes(m.userId));
    if (trespassers.length > 0) {
      trespassers.forEach((m) => {
        broadcastKick(m.userId, 'You have been removed from this room by the host.');
        if (reactionChannelRef.current) {
          reactionChannelRef.current.send({
            type: 'broadcast',
            event: 'kick_member',
            payload: {
              targetUserId: m.userId,
              reason: 'You have been removed from this room by the host.',
            },
          });
        }
      });
    }
  }, [canManageRoom, members, allBannedIds, broadcastKick]);

  useEffect(() => {
    if (isRoomLoading || !room) return;
    if (!isHost && !hostIsPremium && memberCount >= 4) {
      Alert.alert(
        'Study Room Full',
        'Free hosted study rooms are limited to maximum 4 concurrent members. Host must upgrade to Gold to unlock mega rooms!',
        [{ text: 'OK', onPress: () => safeGoBack() }],
        { cancelable: false }
      );
    }
  }, [isRoomLoading, room, isHost, hostIsPremium, memberCount, safeGoBack]);

  const handleRoomExpired = useCallback(async () => {
    if (hasExpiredRef.current) return;
    hasExpiredRef.current = true;

    recordRoomStudySession();
    stopMusic();

    try {
      await endRoomMutation.mutateAsync(id || '');
    } catch (e) {}

    if (reactionChannelRef.current) {
      try {
        reactionChannelRef.current.send({
          type: 'broadcast',
          event: 'room_ended',
          payload: {},
        });
      } catch (e) {}
    }

    useUiStore.getState().showToast('Study session ended! Great job studying together.', 'success');
    safeGoBack();
  }, [id, endRoomMutation, stopMusic, safeGoBack]);

  // Monitor room status & automatically dismiss if expired upon opening
  useEffect(() => {
    if (!room) return;
    if (room.is_active === false) {
      handleRoomExpired();
      return;
    }
    const createdAt = new Date(room.created_at).getTime();
    const durationMs = (room.timer_minutes || 25) * 60 * 1000;
    if (Date.now() >= createdAt + durationMs) {
      handleRoomExpired();
    }
  }, [room, handleRoomExpired]);

  const musicVolumeRef = useRef(musicVolume);
  musicVolumeRef.current = musicVolume;
  const playStationRef = useRef(playStation);
  playStationRef.current = playStation;
  const stopMusicRef = useRef(stopMusic);
  stopMusicRef.current = stopMusic;
  const handleRoomExpiredRef = useRef(handleRoomExpired);
  handleRoomExpiredRef.current = handleRoomExpired;
  const currentStationRef = useRef(currentStation);
  currentStationRef.current = currentStation;
  const isPlayingMusicRef = useRef(isPlayingMusic);
  isPlayingMusicRef.current = isPlayingMusic;
  const canManageRoomRef = useRef(canManageRoom);
  canManageRoomRef.current = canManageRoom;

  useEffect(() => {
    if (!id) return;

    const topic = `room_reactions:${id}`;
    const existing = supabase.getChannels().find((c) => c.topic === `realtime:${topic}` || c.topic === topic);
    if (existing) {
      supabase.removeChannel(existing);
    }

    const channel = supabase.channel(topic, {
      config: { broadcast: { self: true } },
    });

    channel
      .on('broadcast', { event: 'reaction' }, ({ payload }) => {
        const randomX = Math.random() * (width - 100) + 30;
        setActiveReactions((prev) => [
          ...prev,
          { id: Math.random().toString(), emoji: payload.emoji, randomX },
        ]);
      })
      .on('broadcast', { event: 'cheer' }, ({ payload }) => {
        if (payload.targetUserId === currentUserId) {
          try {
            Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success);
          } catch (e) {}

          useUiStore.getState().showToast(
            `${payload.senderName} sent you a ${payload.type === 'cheer' ? 'Cheer' : 'Nudge'}!`,
            'success'
          );

          const randomX = Math.random() * (width - 100) + 30;
          setActiveReactions((prev) => [
            ...prev,
            { id: Math.random().toString(), emoji: payload.type === 'cheer' ? 'Cheer' : 'Focus', randomX },
          ]);
        }
      })
      .on('broadcast', { event: 'music' }, ({ payload }) => {
        if (payload?.senderId && payload.senderId === currentUserId) {
          // Skip echo of own broadcast to prevent duplicate audio reload race
          return;
        }

        // STRICT SECURITY: Only accept room audio changes from Host or Co-Host!
        const isSenderHost = Boolean(
          room?.host_id &&
          payload?.senderId &&
          room.host_id.toLowerCase() === payload.senderId.toLowerCase()
        );
        const isSenderCoHost = Boolean(
          payload?.senderId &&
          allCoHostIds.some((id) => id.toLowerCase() === payload.senderId.toLowerCase())
        );
        if (!isSenderHost && !isSenderCoHost) {
          if (__DEV__) console.warn('Ignored unauthorized music change broadcast from user:', payload?.senderId);
          return;
        }

        const station = STATIONS.find((s) => s.id === payload.stationId) || STATIONS[0];
        setCurrentStation(station);
        setIsPlayingMusic(payload.isPlaying);
        if (payload.isPlaying) {
          playStationRef.current(station, isLocallyMutedRef.current ? 0 : musicVolumeRef.current);
        } else {
          stopMusicRef.current();
        }
      })
      .on('broadcast', { event: 'request_music_state' }, () => {
        if (canManageRoomRef.current && reactionChannelRef.current) {
          reactionChannelRef.current.send({
            type: 'broadcast',
            event: 'music',
            payload: {
              stationId: currentStationRef.current.id,
              isPlaying: isPlayingMusicRef.current,
              senderId: currentUserId,
            },
          });
        }
      })
      .on('broadcast', { event: 'kick_member' }, async ({ payload }) => {
        if (payload?.targetUserId) {
          setLiveBannedIds((prev) => Array.from(new Set([...prev, payload.targetUserId])));
          setLiveCoHostIds((prev) => prev.filter((uid) => uid !== payload.targetUserId));
        }
        if (payload?.targetUserId === currentUserId) {
          try {
            Haptics.notificationAsync(Haptics.NotificationFeedbackType.Warning);
          } catch (e) {}

          // 1. Immediately stop audio
          stopMusicRef.current();

          // 2. Persist local ban for this room so user cannot re-enter
          try {
            await AsyncStorage.setItem(`@lifetrack_banned_room_${id}`, 'true');
          } catch (e) {}

          // 3. Immediately untrack from presence
          leaveRoom();

          // 4. Immediately boot the user out of the room to /rooms list
          router.replace('/rooms' as Href);

          // 5. Show toast notice
          useUiStore.getState().showToast(
            payload?.reason || 'You were removed from this study room by the host.',
            'error'
          );
        }
      })
      .on('broadcast', { event: 'role_updated' }, ({ payload }) => {
        if (payload?.co_host_ids && Array.isArray(payload.co_host_ids)) {
          setLiveCoHostIds(payload.co_host_ids);
        }
        queryClient.invalidateQueries({ queryKey: ['room', id] });
      })
      .on('broadcast', { event: 'room_ended' }, () => {
        handleRoomExpiredRef.current();
      })
      .subscribe((status) => {
        if (status === 'SUBSCRIBED') {
          if (!canManageRoomRef.current) {
            channel.send({
              type: 'broadcast',
              event: 'request_music_state',
              payload: { requesterId: currentUserId },
            });
          }
        }
      });

    reactionChannelRef.current = channel;

    return () => {
      supabase.removeChannel(channel).catch(() => {});
      reactionChannelRef.current = null;
    };
  }, [id, currentUserId]);

  // Presence-based fallback for music synchronization across room members
  useEffect(() => {
    if (canManageRoom || !room?.host_id) return;
    const hostMember = members.find((m) => m.userId === room.host_id);
    if (!hostMember) return;

    if (hostMember.musicStationId && hostMember.musicStationId !== currentStationRef.current.id) {
      const station = STATIONS.find((s) => s.id === hostMember.musicStationId) || STATIONS[0];
      setCurrentStation(station);
      if (hostMember.isPlayingMusic) {
        setIsPlayingMusic(true);
        playStation(station, isLocallyMutedRef.current ? 0 : musicVolume);
      }
    }

    if (hostMember.isPlayingMusic !== undefined && hostMember.isPlayingMusic !== isPlayingMusicRef.current) {
      setIsPlayingMusic(hostMember.isPlayingMusic);
      if (hostMember.isPlayingMusic) {
        playStation(currentStationRef.current, isLocallyMutedRef.current ? 0 : musicVolume);
      } else {
        stopMusic();
      }
    }
  }, [members, room?.host_id, canManageRoom, musicVolume, playStation, stopMusic]);

  const sendCheerOrNudge = (targetUserId: string, type: 'cheer' | 'nudge') => {
    if (reactionChannelRef.current) {
      try {
        Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Medium);
      } catch (e) {}

      reactionChannelRef.current.send({
        type: 'broadcast',
        event: 'cheer',
        payload: {
          targetUserId,
          senderName: profile?.name || 'A Friend',
          type,
        },
      });

      useUiStore.getState().showToast(`Sent ${type === 'cheer' ? 'Cheer' : 'Nudge'}!`, 'success');
    }
  };

  const sendReaction = (emoji: string) => {
    if (reactionChannelRef.current) {
      try {
        Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light);
      } catch (e) {}
      reactionChannelRef.current.send({
        type: 'broadcast',
        event: 'reaction',
        payload: { emoji },
      });
    }
  };

  const handleShare = async () => {
    if (!room) return;
    try {
      Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Medium).catch(() => {});
      const shareUrl = getReferralUrl({
        source: 'study_room',
        medium: 'room_invite',
        campaign: 'study_sprint',
        roomCode: shortCode,
      });
      const shareMessage = `Join my live study room on LifeTrack Pro: "${room.name}"\nDuration: ${room.timer_minutes} mins\nRoom Code: #${shortCode}\n\nJoin here:\n${shareUrl}\n\n(Open the app and enter the Room Code under Study Rooms!)`;
      await shareReferralLink({
        source: 'study_room',
        medium: 'room_invite',
        campaign: 'study_sprint',
        roomCode: shortCode,
        customMessage: shareMessage,
        title: `Study with me on LifeTrack Pro: ${room.name}`,
      });
    } catch (error) {
      if (__DEV__) console.warn('Share error:', error);
    }
  };

  // Shared Group Countdown Timer
  useEffect(() => {
    if (!room || !room.created_at) return;

    const createdAt = new Date(room.created_at).getTime();
    const durationMs = room.timer_minutes * 60 * 1000;
    const expiresAt = createdAt + durationMs;
    const totalSecs = Math.max(1, room.timer_minutes * 60);

    const updateTimer = () => {
      const now = Date.now();
      const remainingSecs = Math.max(0, Math.floor((expiresAt - now) / 1000));
      const prog = Math.min(1, Math.max(0, remainingSecs / totalSecs));
      setTimerProgress(prog);

      const hrs = Math.floor(remainingSecs / 3600);
      const mins = Math.floor((remainingSecs % 3600) / 60);
      const secs = remainingSecs % 60;
      const pad = (n: number) => String(n).padStart(2, '0');

      if (hrs > 0) {
        setTimerText(`${pad(hrs)}:${pad(mins)}:${pad(secs)}`);
      } else {
        setTimerText(`${pad(mins)}:${pad(secs)}`);
      }

      if (remainingSecs <= 0) {
        handleRoomExpired();
      }
    };

    updateTimer();
    const interval = setInterval(updateTimer, 1000);
    return () => clearInterval(interval);
  }, [room, handleRoomExpired]);

  // Sync active study presence
  useEffect(() => {
    updatePresenceStatus({ isFocusing: true });
  }, [updatePresenceStatus]);

  useEffect(() => {
    return () => {
      recordRoomStudySession();
    };
  }, [recordRoomStudySession]);

  const handleCloseCheckinModal = useCallback(() => {
    Keyboard.dismiss();
    setShowCheckinModal(false);
  }, []);

  const handleProgressCheckinSubmit = async () => {
    if (!checkinNoteInput.trim()) return;
    const note = checkinNoteInput.trim();

    Keyboard.dismiss();
    Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});

    updatePresenceStatus({
      lastCheckinNote: note,
      checkinTime: new Date().toISOString(),
    });

    sendMessage(`[CHECK-IN] ${profile?.name || 'Member'}: ${note}`);
    setSelectedCheckin(note);

    if (reactionChannelRef.current) {
      reactionChannelRef.current.send({
        type: 'broadcast',
        event: 'reaction',
        payload: { emoji: 'Check' },
      });
    }

    setCheckinNoteInput('');
    setShowCheckinModal(false);
    useUiStore.getState().showToast(`Check-in updated: ${note}`, 'success');
  };

  const handleSelectCheckinChip = (preset: string) => {
    Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
    setSelectedCheckin(preset);

    updatePresenceStatus({
      lastCheckinNote: preset,
      checkinTime: new Date().toISOString(),
    });

    sendMessage(`[CHECK-IN] ${profile?.name || 'Member'}: ${preset}`);

    if (reactionChannelRef.current) {
      reactionChannelRef.current.send({
        type: 'broadcast',
        event: 'reaction',
        payload: { emoji: 'Check' },
      });
    }

    useUiStore.getState().showToast(`Working on: ${preset}`, 'success');
  };

  const handleLeave = () => {
    if (isHost) {
      Alert.alert(
        'Leave Study Room',
        'You are the host. Would you like to end the session for everyone or keep it running?',
        [
          {
            text: 'End Room for Everyone',
            style: 'destructive',
            onPress: async () => {
              try {
                await endRoomMutation.mutateAsync(id || '');
                safeGoBack();
              } catch (e) {
                safeGoBack();
              }
            },
          },
          {
            text: 'Keep Room Running',
            onPress: () => safeGoBack(),
          },
          { text: 'Cancel', style: 'cancel' },
        ]
      );
    } else {
      safeGoBack();
    }
  };

  const handleKickMember = useCallback(
    (target: RoomMember) => {
      Alert.alert(
        'Remove Member',
        `Are you sure you want to remove ${target.name} from this study room? They will not be able to re-enter.`,
        [
          { text: 'Cancel', style: 'cancel' },
          {
            text: 'Remove',
            style: 'destructive',
            onPress: async () => {
              try {
                setSelectedMember(null);

                // 1. Immediately update local banned & co-host lists (0ms UI disappearance)
                setLiveBannedIds((prev) => Array.from(new Set([...prev, target.userId])));
                setLiveCoHostIds((prev) => prev.filter((uid) => uid !== target.userId));

                // 2. Persist locally on host device so banned state survives
                try {
                  const key = `@lifetrack_room_banned_${id}`;
                  const raw = await AsyncStorage.getItem(key);
                  const existing: string[] = raw ? JSON.parse(raw) : [];
                  await AsyncStorage.setItem(key, JSON.stringify(Array.from(new Set([...existing, target.userId]))));
                } catch (e) {}

                // 3. Send broadcast kick event on BOTH channels for 100% instant delivery
                const kickPayload = {
                  targetUserId: target.userId,
                  reason: `You were removed from this room by ${profile?.name || 'the room admin'}.`,
                };

                broadcastKick(target.userId, kickPayload.reason);

                if (reactionChannelRef.current) {
                  reactionChannelRef.current.send({
                    type: 'broadcast',
                    event: 'kick_member',
                    payload: kickPayload,
                  });
                }

                // 4. Send persistent system event via room_messages (persists across restarts and all devices)
                sendSystemEvent(`__SYS_EVENT__:BAN:${target.userId}`);

                useUiStore.getState().showToast(`${target.name} has been removed from the room.`, 'info');

                // 5. Persist to banned_user_ids in Supabase
                try {
                  await kickMemberMutation.mutateAsync({
                    roomId: id || '',
                    targetUserId: target.userId,
                  });
                } catch (err) {}
              } catch (err) {
                useUiStore.getState().showToast(`${target.name} has been removed from the room.`, 'info');
              }
            },
          },
        ]
      );
    },
    [id, profile?.name, broadcastKick, sendSystemEvent, kickMemberMutation]
  );

  const handleToggleCoHost = useCallback(
    (target: RoomMember) => {
      const isTargetCoHost = allCoHostIds.includes(target.userId);
      const actionTitle = isTargetCoHost ? 'Dismiss Co-Admin' : 'Make Co-Admin';
      const actionDesc = isTargetCoHost
        ? `Remove Co-Admin privileges from ${target.name}? They will become a regular member.`
        : `Promote ${target.name} to Co-Admin? They will be able to manage room audio and moderate members.`;

      Alert.alert(
        actionTitle,
        actionDesc,
        [
          { text: 'Cancel', style: 'cancel' },
          {
            text: isTargetCoHost ? 'Dismiss' : 'Make Co-Admin',
            style: isTargetCoHost ? 'destructive' : 'default',
            onPress: async () => {
              setSelectedMember(null);

              // 1. Immediately update local state for 0ms instant UI update
              const nextCoHosts = isTargetCoHost
                ? allCoHostIds.filter((uid) => uid !== target.userId)
                : Array.from(new Set([...allCoHostIds, target.userId]));
              setLiveCoHostIds(nextCoHosts);

              // 2. Broadcast role change to all users in the room
              if (reactionChannelRef.current) {
                reactionChannelRef.current.send({
                  type: 'broadcast',
                  event: 'role_updated',
                  payload: {
                    co_host_ids: nextCoHosts,
                    targetUserId: target.userId,
                  },
                });
              }

              // 3. Send persistent system event via room_messages
              sendSystemEvent(
                isTargetCoHost
                  ? `__SYS_EVENT__:COHOST_REMOVE:${target.userId}`
                  : `__SYS_EVENT__:COHOST_ADD:${target.userId}`
              );

              useUiStore.getState().showToast(
                isTargetCoHost
                  ? `${target.name} is no longer a Co-Admin.`
                  : `${target.name} is now a Co-Admin!`,
                'success'
              );

              // 4. Persist to DB
              try {
                await toggleCoHostMutation.mutateAsync({
                  roomId: id || '',
                  targetUserId: target.userId,
                  isCurrentlyCoHost: isTargetCoHost,
                });
              } catch (err) {}
            },
          },
        ]
      );
    },
    [id, allCoHostIds, toggleCoHostMutation, sendSystemEvent]
  );

  const formatTimeAgo = (joinedAtStr: string) => {
    const diffMs = Date.now() - new Date(joinedAtStr).getTime();
    const diffMins = Math.max(0, Math.floor(diffMs / 60000));
    if (diffMins === 0) return 'Just joined';
    return `${diffMins}m in room`;
  };

  if (isRoomLoading) {
    return (
      <SafeAreaView style={[styles.container, { paddingHorizontal: 16 }]} edges={['top', 'bottom']}>
        <StatusBar barStyle="light-content" backgroundColor="#0D0C1D" translucent={false} />
        <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', paddingVertical: 12 }}>
          <Skeleton width={70} height={30} borderRadius={8} />
          <Skeleton width={120} height={20} borderRadius={8} />
          <Skeleton width={80} height={24} borderRadius={12} />
        </View>
        <View style={{ alignItems: 'center', marginVertical: 32 }}>
          <Skeleton width={220} height={220} borderRadius={110} />
        </View>
        <View style={{ marginVertical: 16 }}>
          <Skeleton width={100} height={16} borderRadius={6} style={{ marginBottom: 12 }} />
          <View style={{ flexDirection: 'row', gap: 12 }}>
            {[1, 2, 3].map((i) => (
              <Skeleton key={i} width={70} height={70} borderRadius={16} />
            ))}
          </View>
        </View>
      </SafeAreaView>
    );
  }

  if (roomError || !room || !room.is_active) {
    return (
      <View style={styles.loadingContainer}>
        <StatusBar barStyle="light-content" backgroundColor="#0D0C1D" translucent={false} />
        <Text style={styles.errorText}>
          {!room || room.is_active ? 'Room not found' : 'This study room has ended'}
        </Text>
        <TouchableOpacity style={styles.leaveButton} onPress={handleLeave}>
          <Text style={styles.leaveButtonText}>Leave Room</Text>
        </TouchableOpacity>
      </View>
    );
  }

  const parsedSubject = parseRoomSubject(room.subject, room.is_public);
  const displaySubject = parsedSubject.displaySubject || 'General Skills';

  // Dynamic quick checkin chip list
  const quickCheckinPresets = [
    room.name.length > 16 ? room.name.slice(0, 16) + '...' : room.name,
    'Revision',
    'Practice',
  ];

  // Responsive circular timer geometry
  const circleSize = Math.min(216, Math.max(196, Math.round(windowWidth * 0.55)));
  const TIMER_VIEWBOX = 216;
  const TIMER_CENTER = TIMER_VIEWBOX / 2; // 108
  const RADIUS = 90;
  const CIRCUMFERENCE = 2 * Math.PI * RADIUS;
  const strokeDashoffset = CIRCUMFERENCE * (1 - timerProgress);
  const angle = (timerProgress * 360 - 90) * (Math.PI / 180);
  const dotX = TIMER_CENTER + RADIUS * Math.cos(angle);
  const dotY = TIMER_CENTER + RADIUS * Math.sin(angle);

  return (
    <SafeAreaView style={styles.container} edges={['top', 'left', 'right']}>
      <StatusBar barStyle="light-content" backgroundColor="#0D0C1D" translucent={false} />

      {/* TOP HEADER & TAB SWITCHER WRAPPER */}
      <View
        onLayout={(e) => {
          const h = e.nativeEvent.layout.height;
          if (h > 0 && Math.abs(h - topHeaderHeight) > 2) {
            setTopHeaderHeight(h);
          }
        }}
      >
        {/* TOP HEADER BAR */}
        <View style={styles.topBar}>
          <TouchableOpacity style={styles.iconCircleBtn} onPress={handleLeave} activeOpacity={0.7}>
            <ArrowLeft size={18} color="#FFFFFF" />
          </TouchableOpacity>

          {/* Room Title & Badges */}
          <View style={styles.headerTitleGroup}>
            <View style={styles.roomIconBox}>
              {room.room_type === 'music' ? (
                <Headphones size={18} color="#FFFFFF" />
              ) : room.room_type === 'silent' ? (
                <VolumeX size={18} color="#FFFFFF" />
              ) : (
                <BookOpen size={18} color="#FFFFFF" />
              )}
            </View>

            <View style={styles.titleInfoCol}>
              <Text style={styles.roomHeaderTitle} numberOfLines={1}>
                {room.name}
              </Text>
              <View style={styles.headerSubPillsRow}>
                <View style={styles.categoryPill}>
                  <Text style={styles.categoryPillText} numberOfLines={1}>
                    {displaySubject}
                  </Text>
                </View>
                <View style={styles.memberPill}>
                  <Users size={11} color="#A78BFA" />
                  <Text style={styles.memberPillText}>{activeMembers.length}</Text>
                </View>
              </View>
            </View>
          </View>

          {/* Right Actions: Share & Live Badge */}
          <View style={styles.headerRightRow}>
            <TouchableOpacity style={styles.iconCircleBtn} onPress={handleShare} activeOpacity={0.7}>
              <Share2 size={16} color="#FFFFFF" />
            </TouchableOpacity>

            <View style={styles.liveIndicatorBadge}>
              <View style={styles.liveIndicatorDot} />
              <Text style={styles.liveIndicatorText}>LIVE</Text>
            </View>
          </View>
        </View>

        {/* SEGMENTED TAB SWITCHER */}
        <View style={styles.tabSwitchContainer}>
          <TouchableOpacity
            style={[styles.tabSwitchBtn, activeTab === 'lounge' && styles.tabSwitchBtnActive]}
            onPress={() => {
              Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
              setActiveTab('lounge');
            }}
            activeOpacity={0.8}
          >
            <LayoutGrid size={15} color={activeTab === 'lounge' ? '#FFFFFF' : '#9D9AA8'} />
            <Text style={[styles.tabSwitchText, activeTab === 'lounge' && styles.tabSwitchTextActive]}>
              Room
            </Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={[styles.tabSwitchBtn, activeTab === 'chat' && styles.tabSwitchBtnActive]}
            onPress={() => {
              Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
              setActiveTab('chat');
            }}
            activeOpacity={0.8}
          >
            <MessageSquare size={15} color={activeTab === 'chat' ? '#FFFFFF' : '#9D9AA8'} />
            <Text style={[styles.tabSwitchText, activeTab === 'chat' && styles.tabSwitchTextActive]}>
              Chat & Feed
            </Text>
            {messages.length > 0 && <View style={styles.chatUnreadDot} />}
          </TouchableOpacity>
        </View>
      </View>

      {/* MAIN CONTENT AREA */}
      <View style={{ flex: 1 }}>
        {activeTab === 'lounge' ? (
          <View style={styles.fixedLoungeContainer}>
            {/* HERO ARTWORK (Full width edge-to-edge) + CIRCULAR COUNTDOWN TIMER */}
            <View style={styles.heroArtworkContainer}>
              <ImageBackground
                source={cozyHeader}
                style={styles.heroImageBg}
                resizeMode="cover"
              >
                {/* Vignette overlays for smooth edge fading into #0D0C1D */}
                <View style={StyleSheet.absoluteFill} pointerEvents="none">
                  <Svg width="100%" height="100%">
                    <Defs>
                      <LinearGradient id="heroLeftFade" x1="0%" y1="0%" x2="100%" y2="0%">
                        <Stop offset="0%" stopColor="#0D0C1D" stopOpacity="0.9" />
                        <Stop offset="100%" stopColor="#0D0C1D" stopOpacity="0" />
                      </LinearGradient>
                      <LinearGradient id="heroRightFade" x1="0%" y1="0%" x2="100%" y2="0%">
                        <Stop offset="0%" stopColor="#0D0C1D" stopOpacity="0" />
                        <Stop offset="100%" stopColor="#0D0C1D" stopOpacity="0.9" />
                      </LinearGradient>
                      <LinearGradient id="heroBottomFade" x1="0%" y1="0%" x2="0%" y2="100%">
                        <Stop offset="0%" stopColor="#0D0C1D" stopOpacity="0" />
                        <Stop offset="100%" stopColor="#0D0C1D" stopOpacity="0.95" />
                      </LinearGradient>
                    </Defs>
                    {/* Left edge fade */}
                    <Rect x="0" y="0" width="55" height="100%" fill="url(#heroLeftFade)" />
                    {/* Right edge fade */}
                    <Rect x="85%" y="0" width="15%" height="100%" fill="url(#heroRightFade)" />
                    {/* Bottom edge fade */}
                    <Rect x="0" y="65%" width="100%" height="35%" fill="url(#heroBottomFade)" />
                  </Svg>
                </View>

                {/* Dark scrim overlay for legibility */}
                <View style={styles.heroDarkOverlay}>
                  {/* Circular Timer SVG */}
                  <View style={[styles.circularTimerWrapper, { width: circleSize, height: circleSize }]}>
                    <Svg width={circleSize} height={circleSize} viewBox="0 0 216 216">
                      <Defs>
                        <LinearGradient id="timerGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                          <Stop offset="0%" stopColor="#C4B5FD" />
                          <Stop offset="100%" stopColor="#7C5CFC" />
                        </LinearGradient>
                      </Defs>
                      {/* Background track circle */}
                      <Circle
                        cx={TIMER_CENTER}
                        cy={TIMER_CENTER}
                        r={RADIUS}
                        stroke="rgba(255, 255, 255, 0.14)"
                        strokeWidth={6}
                        fill="rgba(13, 12, 29, 0.78)"
                      />
                      {/* Animated Progress circle */}
                      <Circle
                        cx={TIMER_CENTER}
                        cy={TIMER_CENTER}
                        r={RADIUS}
                        stroke="url(#timerGrad)"
                        strokeWidth={6}
                        strokeLinecap="round"
                        strokeDasharray={CIRCUMFERENCE}
                        strokeDashoffset={strokeDashoffset}
                        transform={`rotate(-90 ${TIMER_CENTER} ${TIMER_CENTER})`}
                      />
                      {/* Head glowing indicator dot */}
                      {timerProgress > 0 && (
                        <Circle
                          cx={dotX}
                          cy={dotY}
                          r={4.5}
                          fill="#FFFFFF"
                          stroke="#7C5CFC"
                          strokeWidth={2}
                        />
                      )}
                    </Svg>

                    {/* Inside Timer Center Details */}
                    <View style={[styles.timerCenterContent, { maxWidth: Math.round(circleSize * 0.76) }]}>
                      <Text
                        style={[
                          styles.timerDigitsText,
                          timerText.length >= 8
                            ? styles.timerDigitsLong
                            : timerText.length >= 6
                            ? styles.timerDigitsMedium
                            : styles.timerDigitsStandard,
                        ]}
                        numberOfLines={1}
                        adjustsFontSizeToFit={true}
                        minimumFontScale={0.7}
                      >
                        {timerText}
                      </Text>
                      <Text style={styles.timerMinutesSub} numberOfLines={1}>
                        {room.timer_minutes} min • Studying
                      </Text>
                    </View>
                  </View>
                </View>
              </ImageBackground>
            </View>

            {/* Padded Content Section Below Full-Bleed Artwork */}
            <View style={styles.contentPadding}>
              {/* AMBIENT SOUNDSCAPE STRIP */}
              <View style={styles.soundscapeBar}>
                <View style={styles.soundscapeIconsRow}>
                  {STATIONS.map((station) => {
                    const isCurrent = currentStation.id === station.id;
                    const IconComp = SOUND_ICONS[station.id] || Music;
                    return (
                      <TouchableOpacity
                        key={station.id}
                        style={[
                          styles.soundChipBtn,
                          isCurrent && styles.soundChipBtnActive,
                          !canManageRoom && !isCurrent && { opacity: 0.4 },
                        ]}
                        onPress={() => {
                          Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
                          if (!canManageRoom) {
                            useUiStore.getState().showToast('Only room admin can change room music.', 'info');
                            return;
                          }
                          if (isCurrent) {
                            handleTogglePlay();
                          } else {
                            handleHostSelectStation(station);
                          }
                        }}
                        activeOpacity={canManageRoom ? 0.7 : 1}
                      >
                        <IconComp
                          size={14}
                          color={isCurrent ? '#FFFFFF' : canManageRoom ? '#9D9AA8' : '#64748B'}
                        />
                      </TouchableOpacity>
                    );
                  })}
                </View>

                {/* Soundstation dropdown selector */}
                <TouchableOpacity
                  style={styles.soundDropdownBtn}
                  onPress={() => setShowSoundModal(true)}
                  activeOpacity={0.8}
                >
                  {isLocallyMuted ? (
                    <VolumeX size={12} color="#EF4444" />
                  ) : isPlayingMusic ? (
                    <Volume2 size={12} color="#A78BFA" />
                  ) : (
                    <VolumeX size={12} color="#9D9AA8" />
                  )}
                  <Text style={styles.soundDropdownText} numberOfLines={1}>
                    {isLocallyMuted ? 'Muted on Device' : isPlayingMusic ? currentStation.name : 'Audio Paused'}
                  </Text>
                  <ChevronDown size={11} color="#9D9AA8" />
                </TouchableOpacity>
              </View>

              {/* IN-ROOM AMBIENT VOLUME SLIDER */}
              <View style={styles.inlineVolumeSliderRow}>
                <RoomVolumeSlider
                  volume={isLocallyMuted ? 0 : musicVolume}
                  onVolumeChange={changeVolume}
                  accentColor={isLocallyMuted ? '#9D9AA8' : '#7C5CFC'}
                  trackHeight={28}
                />
              </View>

              {/* STUDYING NOW SECTION (Only Profile Avatars / Pics) */}
              <View style={styles.studyingNowSection}>
                <View style={styles.studyingNowHeader}>
                  <Users size={14} color="#A78BFA" />
                  <Text style={styles.studyingNowTitle}>Studying Now ({activeMembers.length})</Text>
                </View>

                <ScrollView
                  horizontal
                  showsHorizontalScrollIndicator={false}
                  contentContainerStyle={styles.studyingNowList}
                >
                  {activeMembers.map((member) => {
                    const isMemberHost = member.userId === room?.host_id;
                    const isMemberCoHost = allCoHostIds.includes(member.userId);
                    return (
                      <TouchableOpacity
                        key={member.userId}
                        style={styles.memberAvatarTouch}
                        onPress={() => handleMemberPress(member)}
                        activeOpacity={0.8}
                      >
                        <View style={styles.memberAvatarWrapper}>
                          {member.avatarUrl ? (
                            <Image source={{ uri: member.avatarUrl }} style={styles.memberAvatarImage} />
                          ) : (
                            <View style={[styles.memberAvatarFallback, { backgroundColor: getColorForUser(member.userId) }]}>
                              <Text style={styles.memberInitialsText}>{member.initials}</Text>
                            </View>
                          )}
                          {/* Active green status indicator dot */}
                          <View style={styles.memberActiveDot} />

                          {/* Role Badges */}
                          {isMemberHost && (
                            <View style={styles.avatarCrownBadge}>
                              <Crown size={8} color="#FFFFFF" />
                            </View>
                          )}
                          {!isMemberHost && isMemberCoHost && (
                            <View style={styles.avatarShieldBadge}>
                              <ShieldCheck size={8} color="#FFFFFF" />
                            </View>
                          )}
                        </View>
                      </TouchableOpacity>
                    );
                  })}

                  {/* + Invite Dashed Circle Button */}
                  <TouchableOpacity
                    style={styles.inviteDashedCard}
                    onPress={handleShare}
                    activeOpacity={0.75}
                  >
                    <View style={styles.inviteDashedCircle}>
                      <Plus size={16} color="#A78BFA" />
                    </View>
                    <Text style={styles.inviteDashedLabel}>Invite</Text>
                  </TouchableOpacity>
                </ScrollView>
              </View>

              {/* QUICK CHECK-IN CARD */}
              <View style={styles.checkinCard}>
                <View style={styles.checkinHeaderRow}>
                  <Target size={13} color="#A78BFA" />
                  <Text style={styles.checkinHeaderTag}>Quick Check-in</Text>
                </View>
                <Text style={styles.checkinQuestion}>What are you working on today?</Text>

                <View style={styles.checkinChipsContainer}>
                  {quickCheckinPresets.map((preset) => {
                    const isSelected = selectedCheckin === preset;
                    return (
                      <TouchableOpacity
                        key={preset}
                        style={[styles.checkinChip, isSelected && styles.checkinChipActive]}
                        onPress={() => handleSelectCheckinChip(preset)}
                        activeOpacity={0.8}
                      >
                        {isSelected && <Check size={12} color="#FFFFFF" strokeWidth={2.5} />}
                        <Text style={[styles.checkinChipText, isSelected && styles.checkinChipTextActive]} numberOfLines={1}>
                          {preset}
                        </Text>
                      </TouchableOpacity>
                    );
                  })}

                  {/* + Custom Chip */}
                  <TouchableOpacity
                    style={[
                      styles.checkinChip,
                      selectedCheckin && !quickCheckinPresets.includes(selectedCheckin) && styles.checkinChipActive,
                    ]}
                    onPress={() => setShowCheckinModal(true)}
                    activeOpacity={0.8}
                  >
                    {selectedCheckin && !quickCheckinPresets.includes(selectedCheckin) ? (
                      <>
                        <Check size={12} color="#FFFFFF" strokeWidth={2.5} />
                        <Text style={styles.checkinChipTextActive} numberOfLines={1}>
                          {selectedCheckin.length > 10 ? selectedCheckin.slice(0, 10) + '...' : selectedCheckin}
                        </Text>
                      </>
                    ) : (
                      <>
                        <Plus size={12} color="#A5A1B8" />
                        <Text style={styles.checkinChipText}>Custom</Text>
                      </>
                    )}
                  </TouchableOpacity>
                </View>
              </View>
            </View>
          </View>
        ) : (
          /* CHAT & FEED TAB */
          <KeyboardAvoidingView
            style={{ flex: 1, backgroundColor: '#0D0C1D' }}
            behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
            keyboardVerticalOffset={Platform.OS === 'ios' ? insets.top + topHeaderHeight : insets.top + topHeaderHeight}
          >
            {/* Sticky Mini Bar */}
            <View style={styles.stickyMiniBar}>
              <View style={styles.stickyMiniItem}>
                <Text style={styles.stickyMiniTimerText}>{timerText}</Text>
              </View>
              <TouchableOpacity
                style={styles.stickyMiniItem}
                onPress={() => {
                  if (!canManageRoom) {
                    useUiStore.getState().showToast('Room audio is controlled by Admin.', 'info');
                    return;
                  }
                  handleTogglePlay();
                }}
                activeOpacity={canManageRoom ? 0.7 : 1}
              >
                <Music size={13} color="#A78BFA" />
                <Text style={styles.stickyMiniMusicText} numberOfLines={1}>
                  {isPlayingMusic ? currentStation.name : 'Audio Paused'}
                </Text>
              </TouchableOpacity>
              <TouchableOpacity
                style={styles.checkinMiniBtn}
                onPress={() => setShowCheckinModal(true)}
                activeOpacity={0.8}
              >
                <Target size={12} color="#00B894" />
                <Text style={styles.checkinMiniBtnText}>Check-in</Text>
              </TouchableOpacity>
            </View>

            {/* Chat Messages List */}
            <FlatList
              data={reversedMessages}
              keyExtractor={(item) => item.id}
              inverted
              initialNumToRender={15}
              maxToRenderPerBatch={10}
              windowSize={5}
              removeClippedSubviews={Platform.OS === 'android'}
              renderItem={renderMessageItem}
              contentContainerStyle={styles.chatListContent}
              style={{ flex: 1 }}
              keyboardShouldPersistTaps="handled"
              keyboardDismissMode={Platform.OS === 'ios' ? 'interactive' : 'on-drag'}
            />

            {/* Optimized Lag-Free Chat Input Bar */}
            <ChatInputBar onSendMessage={sendMessage} insetsBottom={insets.bottom} />
          </KeyboardAvoidingView>
        )}
      </View>

      {/* BOTTOM FIXED ACTION BAR */}
      {activeTab === 'lounge' && (
        <View style={[styles.bottomActionBar, { paddingBottom: Math.max(12, insets.bottom + 4) }]}>
          <TouchableOpacity
            style={styles.bottomBarSecondaryBtn}
            onPress={handleShare}
            activeOpacity={0.8}
          >
            <UserPlus size={16} color="#FFFFFF" />
            <Text style={styles.bottomBarSecondaryText}>Invite</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.bottomBarLeaveBtn}
            onPress={handleLeave}
            activeOpacity={0.8}
          >
            <LogOut size={16} color="#FFFFFF" />
            <Text style={styles.bottomBarLeaveText}>Leave Room</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.bottomBarSecondaryBtn}
            onPress={() => setShowMoreModal(true)}
            activeOpacity={0.8}
          >
            <Ellipsis size={18} color="#FFFFFF" />
            <Text style={styles.bottomBarSecondaryText}>More</Text>
          </TouchableOpacity>
        </View>
      )}

      {/* FLOATING REACTIONS CANVAS */}
      {activeReactions.map((reaction) => (
        <FloatingEmoji
          key={reaction.id}
          emoji={reaction.emoji}
          randomX={reaction.randomX}
          onComplete={() => {
            setActiveReactions((prev) => prev.filter((r) => r.id !== reaction.id));
          }}
        />
      ))}

      {/* CUSTOM CHECK-IN MODAL */}
      <Modal
        visible={showCheckinModal}
        transparent
        animationType="slide"
        onRequestClose={handleCloseCheckinModal}
      >
        <KeyboardAvoidingView
          style={{ flex: 1 }}
          behavior={Platform.OS === 'ios' ? 'padding' : undefined}
        >
          <TouchableOpacity
            style={styles.modalOverlay}
            activeOpacity={1}
            onPress={handleCloseCheckinModal}
          >
            <TouchableOpacity
              style={styles.modalContent}
              activeOpacity={1}
              onPress={(e) => e.stopPropagation()}
            >
              <View style={styles.modalHeader}>
                <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
                  <Target size={18} color="#7C5CFC" />
                  <Text style={styles.modalTitle}>Set Custom Study Focus</Text>
                </View>
                <TouchableOpacity
                  onPress={handleCloseCheckinModal}
                  style={styles.modalCloseBtn}
                  hitSlop={{ top: 10, bottom: 10, left: 10, right: 10 }}
                >
                  <X size={18} color="#9D9AA8" />
                </TouchableOpacity>
              </View>

              <Text style={styles.modalSubtitle}>
                Tell your study room what topic, chapter, or goal you are working on:
              </Text>

              <TextInput
                style={styles.checkinInput}
                placeholder="e.g. Chapter Revision, Mock Test, Video Editing, Sprint..."
                placeholderTextColor="#64748B"
                value={checkinNoteInput}
                onChangeText={setCheckinNoteInput}
                multiline
                maxLength={120}
                textAlignVertical="top"
              />

              <View style={styles.modalActionsRow}>
                <TouchableOpacity
                  style={styles.modalCancelBtn}
                  onPress={handleCloseCheckinModal}
                >
                  <Text style={styles.modalCancelText}>Cancel</Text>
                </TouchableOpacity>

                <TouchableOpacity
                  style={[
                    styles.modalSubmitBtn,
                    !checkinNoteInput.trim() && styles.modalSubmitBtnDisabled,
                  ]}
                  onPress={handleProgressCheckinSubmit}
                  disabled={!checkinNoteInput.trim()}
                >
                  <Text style={styles.modalSubmitText}>Save Check-in</Text>
                </TouchableOpacity>
              </View>
            </TouchableOpacity>
          </TouchableOpacity>
        </KeyboardAvoidingView>
      </Modal>

      {/* SOUND CONTROL & STATION PICKER MODAL */}
      <Modal
        visible={showSoundModal}
        transparent
        animationType="fade"
        onRequestClose={() => setShowSoundModal(false)}
      >
        <TouchableOpacity
          style={styles.modalOverlay}
          activeOpacity={1}
          onPress={() => setShowSoundModal(false)}
        >
          <TouchableOpacity
            style={styles.soundModalContent}
            activeOpacity={1}
            onPress={(e) => e.stopPropagation()}
          >
            <View>
              <View style={styles.modalHeader}>
                <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
                  <Volume2 size={18} color="#7C5CFC" />
                  <View>
                    <Text style={styles.modalTitle}>Soundscape Stations</Text>
                    <Text style={styles.soundModalSubtitle}>
                      {canManageRoom
                        ? 'Admin Broadcast • Plays for all members'
                        : 'Room Audio • Controlled by Host'}
                    </Text>
                  </View>
                </View>
                <TouchableOpacity onPress={() => setShowSoundModal(false)}>
                  <X size={18} color="#9D9AA8" />
                </TouchableOpacity>
              </View>

              {/* Master Play/Pause Button / Member Audio Status */}
              {canManageRoom ? (
                <TouchableOpacity
                  style={[
                    styles.masterPlayBtn,
                    isPlayingMusic ? styles.masterPlayBtnPlaying : styles.masterPlayBtnPaused,
                  ]}
                  onPress={handleTogglePlay}
                  activeOpacity={0.8}
                >
                  {isPlayingMusic ? <Pause size={15} color="#FFFFFF" /> : <Play size={15} color="#FFFFFF" />}
                  <Text style={styles.masterPlayBtnText}>
                    {isPlayingMusic ? 'Pause Audio for Room' : 'Broadcast Audio to Room'}
                  </Text>
                </TouchableOpacity>
              ) : (
                <View style={styles.memberSoundStatusBanner}>
                  <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6 }}>
                    <Shield size={14} color="#A78BFA" />
                    <Text style={styles.memberSoundStatusText}>
                      {isPlayingMusic ? `Playing "${currentStation.name}" for room` : 'Room audio paused by Host'}
                    </Text>
                  </View>
                  <Text style={styles.memberSoundStatusSub}>Adjust personal volume or mute below</Text>
                </View>
              )}

              {/* Stations List */}
              <View style={styles.soundStationsList}>
                {STATIONS.map((station) => {
                  const isSelected = currentStation.id === station.id;
                  const IconComp = SOUND_ICONS[station.id] || Music;
                  return (
                    <TouchableOpacity
                      key={station.id}
                      style={[
                        styles.soundStationCard,
                        isSelected && styles.soundStationCardActive,
                        !canManageRoom && !isSelected && { opacity: 0.45 },
                      ]}
                      onPress={() => {
                        if (!canManageRoom) {
                          useUiStore.getState().showToast(
                            'Room audio is controlled by Admin. Use volume controls below.',
                            'info'
                          );
                          return;
                        }
                        Haptics.selectionAsync().catch(() => {});
                        handleHostSelectStation(station);
                      }}
                      activeOpacity={canManageRoom ? 0.8 : 1}
                    >
                      <View style={styles.stationInfoRow}>
                        <IconComp size={15} color={isSelected ? '#A78BFA' : '#9D9AA8'} />
                        <Text style={styles.stationNameText} numberOfLines={1}>
                          {station.name}
                        </Text>
                        <Text style={styles.stationGenreInlineText} numberOfLines={1}>
                          • {station.genre}
                        </Text>
                      </View>
                      {isSelected && (
                        <View style={styles.stationActivePill}>
                          <Text style={styles.stationActivePillText}>
                            {isPlayingMusic ? 'Playing' : 'Selected'}
                          </Text>
                        </View>
                      )}
                    </TouchableOpacity>
                  );
                })}
              </View>

              {/* Individual Device Volume Control */}
              <View style={styles.modalVolumeSection}>
                <View style={styles.modalVolumeHeader}>
                  <View>
                    <Text style={styles.volumeLabel}>Device Volume</Text>
                    <Text style={styles.volumeSubLabel}>Personal audio level on your phone</Text>
                  </View>
                  <TouchableOpacity
                    style={[styles.personalMuteBtn, isLocallyMuted && styles.personalMuteBtnActive]}
                    onPress={toggleLocalMute}
                    activeOpacity={0.7}
                  >
                    {isLocallyMuted ? (
                      <VolumeX size={14} color="#EF4444" />
                    ) : (
                      <Volume2 size={14} color="#7C5CFC" />
                    )}
                    <Text style={[styles.personalMuteBtnText, isLocallyMuted && { color: '#EF4444' }]}>
                      {isLocallyMuted ? 'Unmute' : 'Mute'}
                    </Text>
                  </TouchableOpacity>
                </View>
                <RoomVolumeSlider
                  volume={isLocallyMuted ? 0 : musicVolume}
                  onVolumeChange={changeVolume}
                  accentColor={isLocallyMuted ? '#9D9AA8' : '#7C5CFC'}
                  trackHeight={34}
                />
                {isLocallyMuted && (
                  <Text style={styles.mutedDisclaimerText}>
                    Audio is muted on your phone.
                  </Text>
                )}
              </View>
            </View>
          </TouchableOpacity>
        </TouchableOpacity>
      </Modal>

      {/* MORE OPTIONS SHEET */}
      <Modal
        visible={showMoreModal}
        transparent
        animationType="fade"
        onRequestClose={() => setShowMoreModal(false)}
      >
        <TouchableOpacity
          style={styles.modalOverlay}
          activeOpacity={1}
          onPress={() => setShowMoreModal(false)}
        >
          <TouchableOpacity
            style={styles.moreModalContent}
            activeOpacity={1}
            onPress={(e) => e.stopPropagation()}
          >
            <View style={styles.modalHeader}>
              <Text style={styles.modalTitle}>Room Options</Text>
              <TouchableOpacity onPress={() => setShowMoreModal(false)}>
                <X size={18} color="#9D9AA8" />
              </TouchableOpacity>
            </View>

            {/* Room Code Quick Copy */}
            <TouchableOpacity
              style={styles.moreActionRow}
              onPress={async () => {
                try {
                  Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
                  const clipboard = require('expo-clipboard');
                  if (clipboard?.setStringAsync) {
                    await clipboard.setStringAsync(shortCode);
                  }
                  Alert.alert('Room Code Copied!', `Code #${shortCode} copied to clipboard.`);
                  setShowMoreModal(false);
                } catch (e) {}
              }}
              activeOpacity={0.7}
            >
              <View style={styles.moreActionIcon}>
                <Copy size={16} color="#7C5CFC" />
              </View>
              <View style={{ flex: 1 }}>
                <Text style={styles.moreActionText}>Copy Room Code (#{shortCode})</Text>
                <Text style={styles.moreActionSub}>Share with friends to let them join</Text>
              </View>
            </TouchableOpacity>

            {/* Invite Friends */}
            <TouchableOpacity
              style={styles.moreActionRow}
              onPress={() => {
                setShowMoreModal(false);
                handleShare();
              }}
              activeOpacity={0.7}
            >
              <View style={styles.moreActionIcon}>
                <Share2 size={16} color="#00B894" />
              </View>
              <View style={{ flex: 1 }}>
                <Text style={styles.moreActionText}>Share Invite Link</Text>
                <Text style={styles.moreActionSub}>Invite via WhatsApp, Telegram, or message</Text>
              </View>
            </TouchableOpacity>

            {/* If Host: End Room */}
            {isHost && (
              <TouchableOpacity
                style={[styles.moreActionRow, { borderBottomWidth: 0 }]}
                onPress={() => {
                  setShowMoreModal(false);
                  handleLeave();
                }}
                activeOpacity={0.7}
              >
                <View style={[styles.moreActionIcon, { backgroundColor: 'rgba(239, 68, 68, 0.15)' }]}>
                  <LogOut size={16} color="#EF4444" />
                </View>
                <View style={{ flex: 1 }}>
                  <Text style={[styles.moreActionText, { color: '#EF4444' }]}>End Room for Everyone</Text>
                  <Text style={styles.moreActionSub}>Finish the study session as host</Text>
                </View>
              </TouchableOpacity>
            )}
          </TouchableOpacity>
        </TouchableOpacity>
      </Modal>

      {/* MEMBER MODERATION & DETAILS SHEET */}
      <Modal
        visible={!!selectedMember}
        transparent
        animationType="fade"
        onRequestClose={() => setSelectedMember(null)}
      >
        <TouchableOpacity
          style={styles.modalOverlay}
          activeOpacity={1}
          onPress={() => setSelectedMember(null)}
        >
          <TouchableOpacity
            style={styles.memberModalContent}
            activeOpacity={1}
            onPress={(e) => e.stopPropagation()}
          >
            {selectedMember && (() => {
              const isTargetHost = selectedMember.userId === room?.host_id;
              const isTargetCoHost = allCoHostIds.includes(selectedMember.userId);
              const isTargetMe = selectedMember.userId === currentUserId;

              const canKickTarget = !isTargetMe && (
                isHost || (isCoHost && !isTargetHost && !isTargetCoHost)
              );
              const canToggleCoHost = isHost && !isTargetMe;

              return (
                <View>
                  {/* Modal Header */}
                  <View style={styles.modalHeader}>
                    <Text style={styles.modalTitle}>Member Details</Text>
                    <TouchableOpacity onPress={() => setSelectedMember(null)}>
                      <X size={18} color="#9D9AA8" />
                    </TouchableOpacity>
                  </View>

                  {/* Profile Info Card */}
                  <View style={styles.memberProfileCard}>
                    <View style={styles.memberProfileAvatarWrap}>
                      {selectedMember.avatarUrl ? (
                        <Image source={{ uri: selectedMember.avatarUrl }} style={styles.memberProfileAvatar} />
                      ) : (
                        <View style={[styles.memberProfileAvatarFallback, { backgroundColor: getColorForUser(selectedMember.userId) }]}>
                          <Text style={styles.memberProfileInitials}>{selectedMember.initials}</Text>
                        </View>
                      )}
                      <View style={styles.memberProfileActiveDot} />
                    </View>

                    <View style={styles.memberProfileDetails}>
                      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6, flexWrap: 'wrap' }}>
                        <Text style={styles.memberProfileName}>{selectedMember.name}</Text>
                        {isTargetMe && (
                          <View style={styles.roleBadgeYou}>
                            <Text style={styles.roleBadgeYouText}>You</Text>
                          </View>
                        )}
                      </View>

                      {/* Role Pill */}
                      <View style={styles.rolePillRow}>
                        {isTargetHost ? (
                          <View style={styles.rolePillHost}>
                            <Crown size={12} color="#F59E0B" />
                            <Text style={styles.rolePillHostText}>Room Admin</Text>
                          </View>
                        ) : isTargetCoHost ? (
                          <View style={styles.rolePillCoHost}>
                            <ShieldCheck size={12} color="#A78BFA" />
                            <Text style={styles.rolePillCoHostText}>Co-Admin</Text>
                          </View>
                        ) : (
                          <View style={styles.rolePillMember}>
                            <User size={12} color="#9D9AA8" />
                            <Text style={styles.rolePillMemberText}>Student</Text>
                          </View>
                        )}

                        <Text style={styles.memberJoinedText}>
                          {formatTimeAgo(selectedMember.joinedAt)}
                        </Text>
                      </View>

                      {/* Subject or Check-in Goal */}
                      {selectedMember.checkinGoal ? (
                        <View style={styles.memberGoalBox}>
                          <Target size={12} color="#00B894" />
                          <Text style={styles.memberGoalText} numberOfLines={2}>
                            {selectedMember.checkinGoal}
                          </Text>
                        </View>
                      ) : selectedMember.currentSubject ? (
                        <Text style={styles.memberSubjectText}>
                          Studying: {selectedMember.currentSubject}
                        </Text>
                      ) : null}
                    </View>
                  </View>

                  {/* Actions Section */}
                  <View style={styles.memberActionsContainer}>
                    {/* Admin Power: Promote / Demote Co-Admin */}
                    {canToggleCoHost && (
                      <TouchableOpacity
                        style={styles.memberActionBtn}
                        onPress={() => handleToggleCoHost(selectedMember)}
                        activeOpacity={0.7}
                      >
                        <View
                          style={[
                            styles.memberActionIconWrap,
                            {
                              backgroundColor: isTargetCoHost
                                ? 'rgba(167, 139, 250, 0.15)'
                                : 'rgba(245, 158, 11, 0.15)',
                            },
                          ]}
                        >
                          {isTargetCoHost ? (
                            <Shield size={16} color="#A78BFA" />
                          ) : (
                            <Crown size={16} color="#F59E0B" />
                          )}
                        </View>
                        <View style={{ flex: 1 }}>
                          <Text style={styles.memberActionBtnTitle}>
                            {isTargetCoHost ? 'Dismiss Co-Admin' : 'Make Co-Admin'}
                          </Text>
                          <Text style={styles.memberActionBtnSub}>
                            {isTargetCoHost
                              ? 'Revert to regular student privileges'
                              : 'Grant audio control & member moderation'}
                          </Text>
                        </View>
                      </TouchableOpacity>
                    )}

                    {/* Admin / Co-Admin Power: Kick Member */}
                    {canKickTarget && (
                      <TouchableOpacity
                        style={[styles.memberActionBtn, styles.memberActionBtnDestructive]}
                        onPress={() => handleKickMember(selectedMember)}
                        activeOpacity={0.7}
                      >
                        <View style={[styles.memberActionIconWrap, { backgroundColor: 'rgba(239, 68, 68, 0.15)' }]}>
                          <UserX size={16} color="#EF4444" />
                        </View>
                        <View style={{ flex: 1 }}>
                          <Text style={[styles.memberActionBtnTitle, { color: '#EF4444' }]}>
                            Remove from Room
                          </Text>
                          <Text style={styles.memberActionBtnSub}>
                            Remove member and prevent re-joining
                          </Text>
                        </View>
                      </TouchableOpacity>
                    )}

                    {/* Social Support: Cheers & Nudges (for any peer except self) */}
                    {!isTargetMe && (
                      <View style={styles.socialButtonsRow}>
                        <TouchableOpacity
                          style={styles.cheerQuickBtn}
                          onPress={() => {
                            sendCheerOrNudge(selectedMember.userId, 'cheer');
                            setSelectedMember(null);
                          }}
                          activeOpacity={0.8}
                        >
                          <Sparkles size={14} color="#00B894" />
                          <Text style={styles.cheerQuickBtnText}>Send Cheer</Text>
                        </TouchableOpacity>

                        <TouchableOpacity
                          style={styles.nudgeQuickBtn}
                          onPress={() => {
                            sendCheerOrNudge(selectedMember.userId, 'nudge');
                            setSelectedMember(null);
                          }}
                          activeOpacity={0.8}
                        >
                          <Target size={14} color="#7C5CFC" />
                          <Text style={styles.nudgeQuickBtnText}>Nudge to Focus</Text>
                        </TouchableOpacity>
                      </View>
                    )}
                  </View>
                </View>
              );
            })()}
          </TouchableOpacity>
        </TouchableOpacity>
      </Modal>
    </SafeAreaView>
  );
}

// Chat message bubble subcomponent
const MessageRow = React.memo<{
  message: ChatMessage;
  isMe: boolean;
  isHostUser?: boolean;
  isCoHostUser?: boolean;
  onPressAvatar?: (userId: string) => void;
}>(({ message, isMe, isHostUser, isCoHostUser, onPressAvatar }) => {
  const avatarColor = useMemo(() => getColorForUser(message.userId), [message.userId]);

  const formattedTime = useMemo(() => {
    try {
      const date = new Date(message.sentAt);
      return date.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', hour12: true });
    } catch (e) {
      return '';
    }
  }, [message.sentAt]);

  const handleAvatarPress = useCallback(() => {
    onPressAvatar?.(message.userId);
  }, [onPressAvatar, message.userId]);

  return (
    <View style={[styles.messageRow, isMe && styles.messageRowOwn]}>
      {!isMe && (
        <TouchableOpacity
          style={[styles.msgAvatar, { backgroundColor: avatarColor }]}
          onPress={handleAvatarPress}
          activeOpacity={0.8}
        >
          {message.userAvatar ? (
            <Image source={{ uri: message.userAvatar }} style={styles.msgAvatarImage} />
          ) : (
            <Text style={styles.msgAvatarText}>{message.userInitials}</Text>
          )}
        </TouchableOpacity>
      )}

      <View style={[styles.messageBubbleColumn, isMe && styles.messageBubbleColumnOwn]}>
        {!isMe && (
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: 5, marginBottom: 2 }}>
            <Text style={styles.messageSenderName}>{message.userName}</Text>
            {isHostUser && (
              <View style={styles.chatCrownPill}>
                <Crown size={9} color="#F59E0B" />
                <Text style={styles.chatCrownPillText}>Admin</Text>
              </View>
            )}
            {!isHostUser && isCoHostUser && (
              <View style={styles.chatShieldPill}>
                <ShieldCheck size={9} color="#A78BFA" />
                <Text style={styles.chatShieldPillText}>Co-Admin</Text>
              </View>
            )}
          </View>
        )}
        <View style={[styles.messageBubble, isMe ? styles.messageBubbleOwn : styles.messageBubbleOther]}>
          <Text style={styles.messageText}>{message.text}</Text>
          <Text style={[styles.messageTimeText, isMe ? styles.messageTimeTextOwn : styles.messageTimeTextOther]}>
            {formattedTime}
          </Text>
        </View>
      </View>
    </View>
  );
});

// Optimized Isolated Chat Input Bar (Prevents Parent Screen Re-renders on Keystrokes)
interface ChatInputBarProps {
  onSendMessage: (text: string) => void;
  insetsBottom: number;
}

const ChatInputBar = React.memo<ChatInputBarProps>(({ onSendMessage, insetsBottom }) => {
  const [inputText, setInputText] = useState('');
  const [showEmojiPicker, setShowEmojiPicker] = useState(false);
  const [keyboardVisible, setKeyboardVisible] = useState(false);

  useEffect(() => {
    const showSub = Keyboard.addListener(
      Platform.OS === 'ios' ? 'keyboardWillShow' : 'keyboardDidShow',
      () => setKeyboardVisible(true)
    );
    const hideSub = Keyboard.addListener(
      Platform.OS === 'ios' ? 'keyboardWillHide' : 'keyboardDidHide',
      () => setKeyboardVisible(false)
    );
    return () => {
      showSub.remove();
      hideSub.remove();
    };
  }, []);

  const handleSend = useCallback(() => {
    const trimmed = inputText.trim();
    if (!trimmed) return;
    onSendMessage(trimmed);
    setInputText('');
  }, [inputText, onSendMessage]);

  const sendQuickReaction = useCallback(
    (reaction: string) => {
      onSendMessage(reaction);
      setShowEmojiPicker(false);
    },
    [onSendMessage]
  );

  return (
    <View style={{ backgroundColor: '#16142E' }}>
      {/* Quick Reaction Popup */}
      {showEmojiPicker && (
        <View style={styles.emojiPickerPopup}>
          {['Focus', 'Done', 'Sprint', 'Break', 'Ready', 'Goal'].map((reactionText) => (
            <TouchableOpacity
              key={reactionText}
              style={styles.emojiPickerButton}
              onPress={() => sendQuickReaction(reactionText)}
              activeOpacity={0.7}
            >
              <Text style={styles.emojiPickerText}>{reactionText}</Text>
            </TouchableOpacity>
          ))}
        </View>
      )}

      {/* Chat Input Row */}
      <View
        style={[
          styles.chatInputRow,
          { paddingBottom: keyboardVisible ? 8 : Math.max(8, insetsBottom + 2) },
        ]}
      >
        <TouchableOpacity
          style={styles.emojiTriggerButton}
          onPress={() => setShowEmojiPicker((prev) => !prev)}
          activeOpacity={0.8}
        >
          <Smile size={20} color={showEmojiPicker ? '#7C5CFC' : '#9D9AA8'} />
        </TouchableOpacity>

        <TextInput
          style={styles.chatTextInput}
          placeholder="Type a message or cheering thought..."
          placeholderTextColor="rgba(255, 255, 255, 0.35)"
          value={inputText}
          onChangeText={setInputText}
          maxLength={200}
          returnKeyType="send"
          onSubmitEditing={handleSend}
          blurOnSubmit={false}
        />

        <TouchableOpacity
          style={[styles.chatSendButton, !inputText.trim() && styles.chatSendButtonDisabled]}
          onPress={handleSend}
          activeOpacity={0.8}
          disabled={!inputText.trim()}
        >
          <Send size={15} color={inputText.trim() ? '#FFFFFF' : 'rgba(255, 255, 255, 0.4)'} />
        </TouchableOpacity>
      </View>
    </View>
  );
});

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#0D0C1D',
  },
  loadingContainer: {
    flex: 1,
    backgroundColor: '#0D0C1D',
    justifyContent: 'center',
    alignItems: 'center',
    paddingHorizontal: 24,
  },
  errorText: {
    color: '#EF4444',
    fontFamily: 'DMSans-Medium',
    fontSize: 16,
    marginBottom: 20,
    textAlign: 'center',
  },
  leaveButton: {
    backgroundColor: 'rgba(255, 255, 255, 0.12)',
    borderRadius: 14,
    paddingVertical: 12,
    paddingHorizontal: 24,
  },
  leaveButtonText: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontSize: 14,
  },

  // TOP BAR
  topBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 16,
    paddingVertical: 10,
    borderBottomWidth: 1,
    borderBottomColor: 'rgba(255, 255, 255, 0.06)',
    backgroundColor: '#0D0C1D',
  },
  iconCircleBtn: {
    width: 38,
    height: 38,
    borderRadius: 19,
    backgroundColor: '#1E1B38',
    justifyContent: 'center',
    alignItems: 'center',
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.08)',
  },
  headerTitleGroup: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    marginHorizontal: 10,
    gap: 10,
  },
  roomIconBox: {
    width: 38,
    height: 38,
    borderRadius: 12,
    backgroundColor: '#6D44DC',
    justifyContent: 'center',
    alignItems: 'center',
    shadowColor: '#6D44DC',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.35,
    shadowRadius: 5,
    elevation: 3,
  },
  titleInfoCol: {
    flex: 1,
  },
  roomHeaderTitle: {
    fontFamily: 'DMSans-Bold',
    fontSize: 15,
    color: '#FFFFFF',
    fontWeight: '700',
    letterSpacing: -0.2,
  },
  headerSubPillsRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginTop: 3,
  },
  categoryPill: {
    backgroundColor: '#231F44',
    paddingHorizontal: 7,
    paddingVertical: 2,
    borderRadius: 8,
    maxWidth: 105,
  },
  categoryPillText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 10,
    color: '#C4B5FD',
  },
  memberPill: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#231F44',
    paddingHorizontal: 6,
    paddingVertical: 2,
    borderRadius: 8,
    gap: 3,
  },
  memberPillText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 10,
    color: '#A78BFA',
  },
  headerRightRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  liveIndicatorBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'rgba(16, 185, 129, 0.16)',
    borderWidth: 1,
    borderColor: 'rgba(16, 185, 129, 0.35)',
    borderRadius: 14,
    paddingHorizontal: 9,
    paddingVertical: 5,
    gap: 5,
  },
  liveIndicatorDot: {
    width: 6,
    height: 6,
    borderRadius: 3,
    backgroundColor: '#10B981',
  },
  liveIndicatorText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 10.5,
    color: '#10B981',
    letterSpacing: 0.5,
  },

  // SEGMENTED SWITCHER
  tabSwitchContainer: {
    flexDirection: 'row',
    backgroundColor: '#191732',
    borderRadius: 16,
    padding: 4,
    marginHorizontal: 16,
    marginTop: 10,
    marginBottom: 8,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.05)',
  },
  tabSwitchBtn: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 8,
    borderRadius: 12,
    gap: 6,
  },
  tabSwitchBtnActive: {
    backgroundColor: '#7C5CFC',
    shadowColor: '#7C5CFC',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.35,
    shadowRadius: 6,
    elevation: 3,
  },
  tabSwitchText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 12.5,
    color: '#9D9AA8',
  },
  tabSwitchTextActive: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
    fontWeight: '700',
  },
  chatUnreadDot: {
    width: 6,
    height: 6,
    borderRadius: 3,
    backgroundColor: '#10B981',
  },

  // FIXED LOUNGE CONTAINER
  fixedLoungeContainer: {
    flex: 1,
    justifyContent: 'space-between',
  },
  contentPadding: {
    flex: 1,
    paddingHorizontal: 16,
    justifyContent: 'space-evenly',
    paddingBottom: 4,
  },

  // HERO ARTWORK & CIRCULAR TIMER
  heroArtworkContainer: {
    width: '100%',
    height: 250,
    position: 'relative',
    overflow: 'hidden',
    backgroundColor: '#0D0C1D',
  },
  heroImageBg: {
    width: '100%',
    height: '100%',
  },
  heroDarkOverlay: {
    flex: 1,
    backgroundColor: 'rgba(13, 12, 29, 0.22)',
    justifyContent: 'center',
    alignItems: 'center',
  },
  circularTimerWrapper: {
    justifyContent: 'center',
    alignItems: 'center',
    position: 'relative',
  },
  timerCenterContent: {
    position: 'absolute',
    alignItems: 'center',
    justifyContent: 'center',
    width: '100%',
    paddingHorizontal: 4,
  },
  timerDigitsText: {
    fontFamily: 'DMMono',
    fontWeight: '700',
    color: '#FFFFFF',
    textAlign: 'center',
    includeFontPadding: false,
    textAlignVertical: 'center',
  },
  timerDigitsLong: {
    // 8+ characters: e.g. "03:19:41"
    fontSize: Platform.OS === 'android' ? 24 : 25,
    letterSpacing: Platform.OS === 'android' ? 0.1 : 0.3,
  },
  timerDigitsMedium: {
    // 6-7 characters: e.g. "1:23:45"
    fontSize: Platform.OS === 'android' ? 27 : 28,
    letterSpacing: Platform.OS === 'android' ? 0.2 : 0.4,
  },
  timerDigitsStandard: {
    // 5 characters or less: e.g. "25:00", "09:41", "Ended"
    fontSize: Platform.OS === 'android' ? 33 : 34,
    letterSpacing: Platform.OS === 'android' ? 0.3 : 0.5,
  },
  timerMinutesSub: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: 'rgba(255, 255, 255, 0.75)',
    marginTop: 2,
    marginBottom: 6,
    textAlign: 'center',
    maxWidth: 140,
    includeFontPadding: false,
  },
  timerPlayPauseBtn: {
    width: 34,
    height: 34,
    borderRadius: 17,
    backgroundColor: '#7C5CFC',
    justifyContent: 'center',
    alignItems: 'center',
    shadowColor: '#7C5CFC',
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.45,
    shadowRadius: 6,
    elevation: 4,
  },

  // AMBIENT SOUNDSCAPE STRIP
  soundscapeBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#191732',
    borderRadius: 14,
    paddingVertical: 6,
    paddingHorizontal: 8,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.06)',
  },
  soundscapeIconsRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  soundChipBtn: {
    width: 32,
    height: 32,
    borderRadius: 10,
    backgroundColor: '#232042',
    justifyContent: 'center',
    alignItems: 'center',
  },
  soundChipBtnActive: {
    backgroundColor: '#7C5CFC',
  },
  soundDropdownBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#232042',
    paddingHorizontal: 8,
    paddingVertical: 6,
    borderRadius: 10,
    gap: 5,
    maxWidth: 120,
  },
  soundDropdownText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#FFFFFF',
    flexShrink: 1,
  },

  // STUDYING NOW SECTION
  studyingNowSection: {},
  studyingNowHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    marginBottom: 6,
  },
  studyingNowTitle: {
    fontFamily: 'DMSans-Bold',
    fontSize: 12,
    color: '#A5A1B8',
    letterSpacing: 0.3,
  },
  studyingNowList: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
  },
  memberAvatarTouch: {
    position: 'relative',
  },
  memberAvatarWrapper: {
    position: 'relative',
    width: 44,
    height: 44,
    borderRadius: 22,
  },
  memberAvatarImage: {
    width: 44,
    height: 44,
    borderRadius: 22,
  },
  memberAvatarFallback: {
    width: 44,
    height: 44,
    borderRadius: 22,
    justifyContent: 'center',
    alignItems: 'center',
  },
  memberInitialsText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 14,
    color: '#FFFFFF',
  },
  memberActiveDot: {
    position: 'absolute',
    bottom: 0,
    right: 0,
    width: 10,
    height: 10,
    borderRadius: 5,
    backgroundColor: '#10B981',
    borderWidth: 2,
    borderColor: '#0D0C1D',
  },
  inviteDashedCard: {
    alignItems: 'center',
    justifyContent: 'center',
    gap: 2,
    marginLeft: 2,
  },
  inviteDashedCircle: {
    width: 44,
    height: 44,
    borderRadius: 22,
    borderWidth: 1.5,
    borderStyle: 'dashed',
    borderColor: '#7C5CFC',
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: 'rgba(124, 92, 252, 0.08)',
  },
  inviteDashedLabel: {
    fontFamily: 'DMSans-Medium',
    fontSize: 9.5,
    color: '#A5A1B8',
  },

  // QUICK CHECK-IN CARD
  checkinCard: {
    backgroundColor: '#1A1736',
    borderRadius: 16,
    padding: 12,
    borderWidth: 1,
    borderColor: 'rgba(124, 92, 252, 0.22)',
  },
  checkinHeaderRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    marginBottom: 3,
  },
  checkinHeaderTag: {
    fontFamily: 'DMSans-Medium',
    fontSize: 10.5,
    color: '#C4B5FD',
  },
  checkinQuestion: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13.5,
    color: '#FFFFFF',
    marginBottom: 8,
  },
  checkinChipsContainer: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  checkinChip: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#252147',
    paddingVertical: 7,
    paddingHorizontal: 4,
    borderRadius: 10,
    gap: 4,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.08)',
  },
  checkinChipActive: {
    backgroundColor: '#7C5CFC',
    borderColor: '#7C5CFC',
  },
  checkinChipText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#C4B5FD',
    textAlign: 'center',
  },
  checkinChipTextActive: {
    color: '#FFFFFF',
    fontFamily: 'DMSans-Bold',
  },

  // BOTTOM ACTION BAR
  bottomActionBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#111024',
    paddingHorizontal: 16,
    paddingTop: 8,
    borderTopWidth: 1,
    borderTopColor: 'rgba(255, 255, 255, 0.08)',
    gap: 10,
  },
  bottomBarSecondaryBtn: {
    flex: 1,
    height: 44,
    borderRadius: 22,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#1F1B3C',
    gap: 6,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.08)',
  },
  bottomBarSecondaryText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 12.5,
    color: '#FFFFFF',
  },
  bottomBarLeaveBtn: {
    flex: 1.35,
    height: 44,
    borderRadius: 22,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#F43F5E',
    gap: 6,
    shadowColor: '#F43F5E',
    shadowOffset: { width: 0, height: 3 },
    shadowOpacity: 0.35,
    shadowRadius: 6,
    elevation: 4,
  },
  bottomBarLeaveText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13,
    color: '#FFFFFF',
  },

  // STICKY MINI BAR IN CHAT
  stickyMiniBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#16142E',
    paddingHorizontal: 16,
    paddingVertical: 8,
    borderBottomWidth: 1,
    borderBottomColor: 'rgba(255, 255, 255, 0.06)',
  },
  stickyMiniItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  stickyMiniTimerText: {
    fontFamily: 'DMMono',
    fontSize: 14,
    color: '#FFFFFF',
    fontWeight: '700',
  },
  stickyMiniMusicText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#C4B5FD',
    maxWidth: 120,
  },
  checkinMiniBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'rgba(0, 184, 148, 0.15)',
    paddingHorizontal: 8,
    paddingVertical: 4,
    borderRadius: 8,
    gap: 4,
  },
  checkinMiniBtnText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 11,
    color: '#00B894',
  },

  // CHAT LIST & MESSAGES
  chatListContent: {
    paddingHorizontal: 16,
    paddingVertical: 12,
  },
  messageRow: {
    flexDirection: 'row',
    marginVertical: 4,
    alignItems: 'flex-end',
    gap: 8,
  },
  messageRowOwn: {
    justifyContent: 'flex-end',
  },
  msgAvatar: {
    width: 28,
    height: 28,
    borderRadius: 14,
    justifyContent: 'center',
    alignItems: 'center',
  },
  msgAvatarImage: {
    width: 28,
    height: 28,
    borderRadius: 14,
  },
  msgAvatarText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 10,
    color: '#FFFFFF',
  },
  messageBubbleColumn: {
    maxWidth: '78%',
  },
  messageBubbleColumnOwn: {
    alignItems: 'flex-end',
  },
  messageSenderName: {
    fontFamily: 'DMSans-Medium',
    fontSize: 10.5,
    color: '#9D9AA8',
    marginBottom: 2,
    marginLeft: 4,
  },
  messageBubble: {
    borderRadius: 16,
    paddingHorizontal: 12,
    paddingVertical: 8,
  },
  messageBubbleOther: {
    backgroundColor: '#1E1B38',
    borderBottomLeftRadius: 4,
  },
  messageBubbleOwn: {
    backgroundColor: '#7C5CFC',
    borderBottomRightRadius: 4,
  },
  messageText: {
    fontFamily: 'DMSans',
    fontSize: 13,
    color: '#FFFFFF',
    lineHeight: 18,
  },
  messageTimeText: {
    fontFamily: 'DMSans',
    fontSize: 9.5,
    marginTop: 3,
    alignSelf: 'flex-end',
  },
  messageTimeTextOther: {
    color: '#9D9AA8',
  },
  messageTimeTextOwn: {
    color: 'rgba(255, 255, 255, 0.7)',
  },

  // CHAT INPUT ROW
  chatInputRow: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#16142E',
    paddingHorizontal: 12,
    paddingVertical: 8,
    gap: 8,
    borderTopWidth: 1,
    borderTopColor: 'rgba(255, 255, 255, 0.08)',
  },
  emojiTriggerButton: {
    padding: 6,
  },
  chatTextInput: {
    flex: 1,
    backgroundColor: '#201D3D',
    borderRadius: 20,
    paddingHorizontal: 14,
    paddingVertical: 8,
    color: '#FFFFFF',
    fontFamily: 'DMSans',
    fontSize: 13,
  },
  chatSendButton: {
    width: 36,
    height: 36,
    borderRadius: 18,
    backgroundColor: '#7C5CFC',
    justifyContent: 'center',
    alignItems: 'center',
  },
  chatSendButtonDisabled: {
    opacity: 0.45,
    backgroundColor: 'rgba(124, 92, 252, 0.4)',
  },
  emojiPickerPopup: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    backgroundColor: '#201D3D',
    padding: 8,
    gap: 6,
    marginHorizontal: 16,
    marginBottom: 6,
    borderRadius: 14,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.1)',
  },
  emojiPickerButton: {
    backgroundColor: '#2B274F',
    paddingHorizontal: 10,
    paddingVertical: 6,
    borderRadius: 10,
  },
  emojiPickerText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 12,
    color: '#FFFFFF',
  },

  // MODAL OVERLAYS & SHEETS
  modalOverlay: {
    flex: 1,
    backgroundColor: 'rgba(10, 9, 22, 0.75)',
    justifyContent: 'center',
    alignItems: 'center',
    paddingHorizontal: 20,
  },
  modalContent: {
    width: '100%',
    maxWidth: 380,
    backgroundColor: '#191736',
    borderRadius: 24,
    padding: 20,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.1)',
  },
  modalHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 10,
  },
  modalTitle: {
    fontFamily: 'DMSans-Bold',
    fontSize: 16,
    color: '#FFFFFF',
  },
  modalCloseBtn: {
    padding: 4,
  },
  modalSubtitle: {
    fontFamily: 'DMSans',
    fontSize: 13,
    color: '#9D9AA8',
    marginBottom: 14,
    lineHeight: 18,
  },
  checkinInput: {
    backgroundColor: '#231F44',
    borderRadius: 14,
    padding: 12,
    color: '#FFFFFF',
    fontFamily: 'DMSans',
    fontSize: 13,
    height: 80,
    marginBottom: 16,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.08)',
  },
  modalActionsRow: {
    flexDirection: 'row',
    justifyContent: 'flex-end',
    gap: 10,
  },
  modalCancelBtn: {
    paddingVertical: 10,
    paddingHorizontal: 16,
  },
  modalCancelText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 13,
    color: '#9D9AA8',
  },
  modalSubmitBtn: {
    backgroundColor: '#7C5CFC',
    borderRadius: 12,
    paddingVertical: 10,
    paddingHorizontal: 18,
  },
  modalSubmitBtnDisabled: {
    opacity: 0.5,
  },
  modalSubmitText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13,
    color: '#FFFFFF',
  },

  // SOUND MODAL
  soundModalContent: {
    width: '100%',
    maxWidth: 380,
    backgroundColor: '#191736',
    borderRadius: 24,
    padding: 20,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.1)',
  },
  soundStationsList: {
    gap: 6,
    marginVertical: 10,
  },
  soundStationCard: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#231F44',
    paddingVertical: 9,
    paddingHorizontal: 12,
    borderRadius: 10,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.06)',
  },
  soundStationCardActive: {
    borderColor: '#7C5CFC',
    backgroundColor: '#2B2456',
  },
  stationInfoRow: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    marginRight: 8,
  },
  stationNameText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13,
    color: '#FFFFFF',
  },
  stationGenreInlineText: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#9D9AA8',
  },
  stationActivePill: {
    backgroundColor: '#7C5CFC',
    paddingHorizontal: 8,
    paddingVertical: 3,
    borderRadius: 6,
  },
  stationActivePillText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 10,
    color: '#FFFFFF',
  },
  memberSoundStatusBanner: {
    backgroundColor: 'rgba(124, 92, 252, 0.08)',
    borderRadius: 10,
    borderWidth: 1,
    borderColor: 'rgba(124, 92, 252, 0.2)',
    paddingVertical: 8,
    paddingHorizontal: 12,
    alignItems: 'center',
    gap: 3,
    marginBottom: 4,
  },
  memberSoundStatusText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 12,
    color: '#FFFFFF',
  },
  memberSoundStatusSub: {
    fontFamily: 'DMSans',
    fontSize: 10.5,
    color: '#9D9AA8',
  },
  inlineVolumeSliderRow: {
    marginTop: 10,
    marginBottom: 6,
  },
  modalVolumeSection: {
    marginTop: 14,
    gap: 8,
  },
  modalVolumeHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  volumeLabel: {
    fontFamily: 'DMSans-Medium',
    fontSize: 12,
    color: '#9D9AA8',
  },

  // MORE MODAL
  moreModalContent: {
    width: '100%',
    maxWidth: 380,
    backgroundColor: '#191736',
    borderRadius: 24,
    padding: 20,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.1)',
  },
  moreActionRow: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingVertical: 12,
    borderBottomWidth: 1,
    borderBottomColor: 'rgba(255, 255, 255, 0.06)',
    gap: 12,
  },
  moreActionIcon: {
    width: 36,
    height: 36,
    borderRadius: 10,
    backgroundColor: '#231F44',
    justifyContent: 'center',
    alignItems: 'center',
  },
  moreActionText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13,
    color: '#FFFFFF',
  },
  moreActionSub: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#9D9AA8',
    marginTop: 2,
  },

  // Role Badges on Avatars
  avatarCrownBadge: {
    position: 'absolute',
    top: -2,
    right: -2,
    width: 14,
    height: 14,
    borderRadius: 7,
    backgroundColor: '#F59E0B',
    justifyContent: 'center',
    alignItems: 'center',
    borderWidth: 1.5,
    borderColor: '#0D0C1D',
  },
  avatarShieldBadge: {
    position: 'absolute',
    top: -2,
    right: -2,
    width: 14,
    height: 14,
    borderRadius: 7,
    backgroundColor: '#7C5CFC',
    justifyContent: 'center',
    alignItems: 'center',
    borderWidth: 1.5,
    borderColor: '#0D0C1D',
  },

  // Chat Role Pills
  chatCrownPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 3,
    backgroundColor: 'rgba(245, 158, 11, 0.15)',
    paddingHorizontal: 6,
    paddingVertical: 1,
    borderRadius: 6,
    borderWidth: 0.5,
    borderColor: 'rgba(245, 158, 11, 0.3)',
  },
  chatCrownPillText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 9,
    color: '#F59E0B',
  },
  chatShieldPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 3,
    backgroundColor: 'rgba(124, 92, 252, 0.15)',
    paddingHorizontal: 6,
    paddingVertical: 1,
    borderRadius: 6,
    borderWidth: 0.5,
    borderColor: 'rgba(124, 92, 252, 0.3)',
  },
  chatShieldPillText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 9,
    color: '#A78BFA',
  },

  // Sound Modal Extras
  soundModalSubtitle: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#9D9AA8',
    marginTop: 1,
  },
  masterPlayBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 10,
    borderRadius: 12,
    gap: 8,
    marginTop: 10,
    marginBottom: 4,
  },
  masterPlayBtnPlaying: {
    backgroundColor: 'rgba(239, 68, 68, 0.15)',
    borderWidth: 1,
    borderColor: 'rgba(239, 68, 68, 0.3)',
  },
  masterPlayBtnPaused: {
    backgroundColor: '#7C5CFC',
  },
  masterPlayBtnText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 12.5,
    color: '#FFFFFF',
  },
  soundStationCardActiveReadOnly: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#2B2456',
    padding: 14,
    borderRadius: 14,
    borderWidth: 1,
    borderColor: '#7C5CFC',
    marginVertical: 12,
  },
  soundLockNotice: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: 'rgba(255, 255, 255, 0.04)',
    paddingHorizontal: 12,
    paddingVertical: 8,
    borderRadius: 10,
    marginBottom: 8,
  },
  soundLockNoticeText: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#9D9AA8',
    flex: 1,
  },
  volumeSubLabel: {
    fontFamily: 'DMSans',
    fontSize: 10.5,
    color: '#6B6880',
    marginTop: 1,
  },
  personalMuteBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    paddingHorizontal: 10,
    paddingVertical: 5,
    borderRadius: 8,
    backgroundColor: 'rgba(124, 92, 252, 0.1)',
    borderWidth: 1,
    borderColor: 'rgba(124, 92, 252, 0.25)',
  },
  personalMuteBtnActive: {
    backgroundColor: 'rgba(239, 68, 68, 0.12)',
    borderColor: 'rgba(239, 68, 68, 0.3)',
  },
  personalMuteBtnText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 11,
    color: '#A78BFA',
  },
  mutedDisclaimerText: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#EF4444',
    marginTop: 4,
  },

  // Member Moderation Sheet Styles
  memberModalContent: {
    width: '100%',
    maxWidth: 380,
    backgroundColor: '#191736',
    borderRadius: 24,
    padding: 20,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.1)',
  },
  memberProfileCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#231F44',
    padding: 14,
    borderRadius: 16,
    marginVertical: 14,
    gap: 12,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.06)',
  },
  memberProfileAvatarWrap: {
    position: 'relative',
  },
  memberProfileAvatar: {
    width: 48,
    height: 48,
    borderRadius: 24,
  },
  memberProfileAvatarFallback: {
    width: 48,
    height: 48,
    borderRadius: 24,
    justifyContent: 'center',
    alignItems: 'center',
  },
  memberProfileInitials: {
    fontFamily: 'DMSans-Bold',
    fontSize: 18,
    color: '#FFFFFF',
  },
  memberProfileActiveDot: {
    position: 'absolute',
    bottom: 0,
    right: 0,
    width: 12,
    height: 12,
    borderRadius: 6,
    backgroundColor: '#00B894',
    borderWidth: 2,
    borderColor: '#231F44',
  },
  memberProfileDetails: {
    flex: 1,
    gap: 4,
  },
  memberProfileName: {
    fontFamily: 'DMSans-Bold',
    fontSize: 15,
    color: '#FFFFFF',
  },
  roleBadgeYou: {
    backgroundColor: 'rgba(255, 255, 255, 0.1)',
    paddingHorizontal: 6,
    paddingVertical: 1,
    borderRadius: 6,
  },
  roleBadgeYouText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 10,
    color: '#C4B5FD',
  },
  rolePillRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  rolePillHost: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: 'rgba(245, 158, 11, 0.15)',
    paddingHorizontal: 8,
    paddingVertical: 2,
    borderRadius: 8,
    borderWidth: 0.5,
    borderColor: 'rgba(245, 158, 11, 0.3)',
  },
  rolePillHostText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 11,
    color: '#F59E0B',
  },
  rolePillCoHost: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: 'rgba(124, 92, 252, 0.15)',
    paddingHorizontal: 8,
    paddingVertical: 2,
    borderRadius: 8,
    borderWidth: 0.5,
    borderColor: 'rgba(124, 92, 252, 0.3)',
  },
  rolePillCoHostText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 11,
    color: '#A78BFA',
  },
  rolePillMember: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: 'rgba(255, 255, 255, 0.06)',
    paddingHorizontal: 8,
    paddingVertical: 2,
    borderRadius: 8,
  },
  rolePillMemberText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#9D9AA8',
  },
  memberJoinedText: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#6B6880',
  },
  memberGoalBox: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: 'rgba(0, 184, 148, 0.08)',
    paddingHorizontal: 8,
    paddingVertical: 4,
    borderRadius: 8,
    marginTop: 2,
  },
  memberGoalText: {
    fontFamily: 'DMSans-Medium',
    fontSize: 11,
    color: '#00B894',
    flex: 1,
  },
  memberSubjectText: {
    fontFamily: 'DMSans',
    fontSize: 11,
    color: '#A78BFA',
  },
  memberActionsContainer: {
    gap: 8,
  },
  memberActionBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#231F44',
    padding: 12,
    borderRadius: 14,
    gap: 12,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.06)',
  },
  memberActionBtnDestructive: {
    backgroundColor: 'rgba(239, 68, 68, 0.08)',
    borderColor: 'rgba(239, 68, 68, 0.25)',
  },
  memberActionIconWrap: {
    width: 34,
    height: 34,
    borderRadius: 10,
    justifyContent: 'center',
    alignItems: 'center',
  },
  memberActionBtnTitle: {
    fontFamily: 'DMSans-Bold',
    fontSize: 13,
    color: '#FFFFFF',
  },
  memberActionBtnSub: {
    fontFamily: 'DMSans',
    fontSize: 10.5,
    color: '#9D9AA8',
    marginTop: 1,
  },
  socialButtonsRow: {
    flexDirection: 'row',
    gap: 10,
    marginTop: 4,
  },
  cheerQuickBtn: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
    backgroundColor: 'rgba(0, 184, 148, 0.12)',
    paddingVertical: 10,
    borderRadius: 12,
    borderWidth: 1,
    borderColor: 'rgba(0, 184, 148, 0.25)',
  },
  cheerQuickBtnText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 12,
    color: '#00B894',
  },
  nudgeQuickBtn: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
    backgroundColor: 'rgba(124, 92, 252, 0.12)',
    paddingVertical: 10,
    borderRadius: 12,
    borderWidth: 1,
    borderColor: 'rgba(124, 92, 252, 0.25)',
  },
  nudgeQuickBtnText: {
    fontFamily: 'DMSans-Bold',
    fontSize: 12,
    color: '#A78BFA',
  },
});
