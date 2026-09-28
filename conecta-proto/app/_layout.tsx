import {
	Inter_400Regular,
	Inter_500Medium,
	Inter_600SemiBold,
	Inter_700Bold,
	Inter_800ExtraBold,
	Inter_900Black,
	useFonts,
} from '@expo-google-fonts/inter';
import { Stack } from 'expo-router';
import * as SplashScreen from 'expo-splash-screen';
import { StatusBar } from 'expo-status-bar';
import React, { useEffect } from 'react';
import { colors } from '../theme';

SplashScreen.preventAutoHideAsync();

export default function RootLayout() {
	const [loaded] = useFonts({
		Inter_400Regular,
		Inter_500Medium,
		Inter_600SemiBold,
		Inter_700Bold,
		Inter_800ExtraBold,
		Inter_900Black,
		// Inter Display (opsz 32) para tudo >= 20px — numerais e títulos.
		'InterDisplay-Light': require('../assets/fonts/InterDisplay-Light.ttf'),
		'InterDisplay-Regular': require('../assets/fonts/InterDisplay-Regular.ttf'),
		'InterDisplay-Medium': require('../assets/fonts/InterDisplay-Medium.ttf'),
		'InterDisplay-SemiBold': require('../assets/fonts/InterDisplay-SemiBold.ttf'),
		'InterDisplay-Bold': require('../assets/fonts/InterDisplay-Bold.ttf'),
		'InterDisplay-ExtraBold': require('../assets/fonts/InterDisplay-ExtraBold.ttf'),
		'InterDisplay-Black': require('../assets/fonts/InterDisplay-Black.ttf'),
	});

	useEffect(() => {
		if (loaded) SplashScreen.hideAsync();
	}, [loaded]);

	if (!loaded) return null;

	return (
		<>
			<StatusBar style="light" />
			<Stack
				screenOptions={{
					headerShown: false,
					contentStyle: { backgroundColor: colors.bg0 },
				}}
			/>
		</>
	);
}
