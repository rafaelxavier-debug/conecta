import React, { useEffect, useRef } from 'react';
import { Animated, StyleSheet, Text, View, ViewStyle } from 'react-native';
import { colors, radius, text } from '../theme';
import { StatusPill } from './StatusPill';
import { Surface, SurfaceGlow } from './Surface';

// Painel do Live Stage: Surface panel com glow dirigido por estado.
export function LiveCard({
	children,
	style,
	glow = 'live',
}: {
	children: React.ReactNode;
	style?: ViewStyle;
	glow?: SurfaceGlow;
}) {
	return (
		<Surface panel glow={glow} style={style}>
			{children}
		</Surface>
	);
}

// Kicker "ao vivo": o único indicador pulsante da tela.
export function LiveTag({ label, pulse = true }: { label: string; pulse?: boolean }) {
	const anim = useRef(new Animated.Value(0)).current;

	useEffect(() => {
		if (!pulse) return;
		const loop = Animated.loop(
			Animated.sequence([
				Animated.timing(anim, { toValue: 1, duration: 800, useNativeDriver: true }),
				Animated.timing(anim, { toValue: 0, duration: 800, useNativeDriver: true }),
			]),
		);
		loop.start();
		return () => loop.stop();
	}, [anim, pulse]);

	return (
		<View style={styles.tagRow}>
			{pulse ? (
				<View style={styles.pulseBox}>
					<Animated.View
						style={[
							styles.pulseRing,
							{
								opacity: anim.interpolate({ inputRange: [0, 1], outputRange: [0.35, 0.05] }),
								transform: [
									{ scale: anim.interpolate({ inputRange: [0, 1], outputRange: [1, 1.9] }) },
								],
							},
						]}
					/>
					<View style={styles.pulseDot} />
				</View>
			) : null}
			<Text style={[text.kicker, { color: colors.text2 }]}>{label}</Text>
		</View>
	);
}

export function LiveBadge({ label }: { label: string }) {
	return <StatusPill label={label} kind="live" />;
}

const styles = StyleSheet.create({
	tagRow: { flexDirection: 'row', alignItems: 'center', gap: 8 },
	pulseBox: { width: 14, height: 14, alignItems: 'center', justifyContent: 'center' },
	pulseRing: {
		position: 'absolute',
		width: 14,
		height: 14,
		borderRadius: radius.pill,
		backgroundColor: colors.yellow,
	},
	pulseDot: { width: 6, height: 6, borderRadius: radius.pill, backgroundColor: colors.yellow },
});
