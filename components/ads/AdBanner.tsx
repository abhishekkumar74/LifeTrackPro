import React, { useState, useCallback } from 'react';
import { View, Text, StyleSheet, ViewStyle, Platform } from 'react-native';
import { getAdUnitId, isTestAdEnabled } from '@/lib/config/ads';
import { AdManager } from './AdManager';

interface AdBannerProps {
  size?: any;
  style?: ViewStyle;
}

const AD_REQUEST_OPTIONS = {
  requestNonPersonalizedAdsOnly: false,
};

let CachedBannerAd: any = null;
let CachedBannerAdSize: any = null;

if (Platform.OS !== 'web') {
  try {
    const mobileAdsModule = require('react-native-google-mobile-ads');
    CachedBannerAd = mobileAdsModule.BannerAd;
    CachedBannerAdSize = mobileAdsModule.BannerAdSize;
  } catch {
    CachedBannerAd = null;
    CachedBannerAdSize = null;
  }
}

export const AdBanner: React.FC<AdBannerProps> = React.memo(({
  size,
  style,
}) => {
  const [hasError, setHasError] = useState(false);
  const [isLoaded, setIsLoaded] = useState(false);

  const handleAdLoaded = useCallback(() => {
    setIsLoaded(true);
    setHasError(false);
    if (__DEV__) {
      console.log('[AdBanner] Banner ad loaded successfully.');
    }
  }, []);

  const handleAdFailedToLoad = useCallback((error: any) => {
    setHasError(true);
    setIsLoaded(false);
    if (__DEV__) {
      console.warn('[AdBanner] Banner failed to load silently:', error?.message || error);
    }
  }, []);

  // If web, or ads suppressed, or failed to load, render nothing
  if (Platform.OS === 'web' || !AdManager.canShowAds() || hasError || !CachedBannerAd) {
    return null;
  }

  const BannerAd = CachedBannerAd;
  const adSize = size || (CachedBannerAdSize ? CachedBannerAdSize.BANNER : 'BANNER');
  const unitId = getAdUnitId('banner');

  return (
    <View style={[styles.container, style]} pointerEvents="box-none">
      {isTestAdEnabled && isLoaded && (
        <View style={styles.testBadge} pointerEvents="none">
          <Text style={styles.testBadgeText}>TEST AD</Text>
        </View>
      )}

      <BannerAd
        unitId={unitId}
        size={adSize}
        requestOptions={AD_REQUEST_OPTIONS}
        onAdLoaded={handleAdLoaded}
        onAdFailedToLoad={handleAdFailedToLoad}
      />
    </View>
  );
});

const styles = StyleSheet.create({
  container: {
    alignItems: 'center',
    justifyContent: 'center',
    marginVertical: 8,
    width: '100%',
  },
  testBadge: {
    position: 'absolute',
    top: -6,
    right: 12,
    backgroundColor: '#FF9500',
    paddingHorizontal: 6,
    paddingVertical: 2,
    borderRadius: 4,
    zIndex: 10,
  },
  testBadgeText: {
    color: '#FFFFFF',
    fontSize: 9,
    fontFamily: 'DMMono',
    fontWeight: 'bold',
  },
});
