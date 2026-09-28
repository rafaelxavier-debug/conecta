import { LinearGradient } from 'expo-linear-gradient';
import React, { useEffect, useRef } from 'react';
import { Animated, StyleSheet, Text, View } from 'react-native';
import { colors, radius, text } from '../theme';

export type StepState = 'done' | 'current' | 'upcoming';

type Step = { label: string; state: StepState };

type Props = {
	steps: Step[];
	onLight?: boolean; // compat
	/** Mostra a linha "Etapa 2 de 4 · Em execução" abaixo do trilho. */
	caption?: boolean;
};

// Trilho de 2px (Apple Fitness): feito em amarelo, restante no mesmo matiz
// apagado (18%). Nós 8px; o atual é um anel de 14px com halo e pulso. Um
// único rótulo abaixo, em vez de quatro micro-caps.
export function ProgressSteps({ steps, caption = true }: Props) {
	const n = steps.length;
	const currentIdx = Math.max(0, steps.findIndex((s) => s.state === 'current'));
	const doneFrac = n > 1 ? currentIdx / (n - 1) : 0;
	const fill = useRef(new Animated.Value(0)).current;
	const pulse = useRef(new Animated.Value(0)).current;

	useEffect(() => {
		Animated.timing(fill, { toValue: 1, duration: 600, useNativeDriver: false }).start();
		const loop = Animated.loop(
			Animated.sequence([
				Animated.timing(pulse, { toValue: 1, duration: 800, useNativeDriver: true }),
				Animated.timing(pulse, { toValue: 0, duration: 800, useNativeDriver: true }),
			]),
		);
		loop.start();
		return () => loop.stop();
	}, [fill, pulse]);

	const current = steps[currentIdx];

	return (
		<View>
			<View style={styles.rail}>
				<View style={styles.track} />
				<Animated.View
					style={[
						styles.fillBox,
						{
							width: fill.interpolate({
								inputRange: [0, 1],
								outputRange: ['0%', `${doneFrac * 100}%`],
							}),
						},
					]}
				>
					<LinearGradient
						colors={[colors.yellow, '#FFB800']}
						start={{ x: 0, y: 0 }}
						end={{ x: 1, y: 0 }}
						style={StyleSheet.absoluteFill}
					/>
				</Animated.View>
				<View style={styles.nodes}>
					{steps.map((s, i) => (
						<View key={s.label} style={styles.nodeSlot}>
							{s.state === 'current' ? (
								<View style={styles.currentBox}>
									<Animated.View
										style={[
											styles.pulseRing,
											{
												opacity: pulse.interpolate({ inputRange: [0, 1], outputRange: [0.35, 0] }),
												transform: [
													{ scale: pulse.interpolate({ inputRange: [0, 1], outputRange: [1, 2.1] }) },
												],
											},
										]}
									/>
									<View style={styles.current} />
								</View>
							) : (
								<View
									style={[
										styles.node,
										{ backgroundColor: i < currentIdx ? colors.yellow : colors.s5 },
									]}
								/>
							)}
						</View>
					))}
				</View>
			</View>
			{caption && current ? (
				<Text style={[text.micro, styles.caption]}>
					Etapa {currentIdx + 1} de {n} ·{' '}
					<Text style={{ color: colors.text }}>{current.label}</Text>
				</Text>
			) : null}
		</View>
	);
}

const styles = StyleSheet.create({
	rail: { height: 20, justifyContent: 'center' },
	track: { position: 'absolute', left: 4, right: 4, height: 2, backgroundColor: 'rgba(255,212,0,0.18)' },
	fillBox: { position: 'absolute', left: 4, height: 2, overflow: 'hidden' },
	nodes: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
	nodeSlot: { width: 20, height: 20, alignItems: 'center', justifyContent: 'center' },
	node: { width: 8, height: 8, borderRadius: radius.pill },
	currentBox: { width: 20, height: 20, alignItems: 'center', justifyContent: 'center' },
	pulseRing: {
		position: 'absolute',
		width: 14,
		height: 14,
		borderRadius: radius.pill,
		backgroundColor: colors.yellow,
	},
	current: {
		width: 14,
		height: 14,
		borderRadius: radius.pill,
		borderWidth: 3,
		borderColor: colors.yellow,
		backgroundColor: colors.s1,
	},
	caption: { color: colors.text2, marginTop: 10 },
});
