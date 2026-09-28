import { Image } from 'expo-image';
import { LinearGradient } from 'expo-linear-gradient';
import React from 'react';
import { StyleSheet, View, ViewStyle } from 'react-native';
import Svg, { Defs, Ellipse, RadialGradient, Stop } from 'react-native-svg';
import { colors } from '../theme';

// Renders tratados (scripts/grade-render.py): 576×388, sem piso, decalques
// em grafite.
const RENDERS = {
	black: require('../assets/cpx-black.png'),
	white: require('../assets/cpx-white.png'),
	red: require('../assets/cpx-red.png'),
} as const;

export const STAGE_ASPECT = 388 / 576;

type Props = {
	/** Largura do palco em px. */
	width: number;
	variant?: keyof typeof RENDERS;
	/** A luz MotoChefe: glow amarelo sob as rodas + linha de chão. Só em estado vivo. */
	glow?: boolean;
	/** compat */
	live?: boolean;
	/** Luz de estúdio (key light branca) atrás da silhueta. */
	keyLight?: boolean;
	style?: ViewStyle;
	opacity?: number;
};

// Palco do veículo (Tesla/Polestar): render real pousado direto no canvas,
// key light branca por trás da silhueta, sombra de contato sob as rodas e —
// só em estado vivo — a luz amarela de chão, a luz da MotoChefe.
export function VehicleStage({
	width,
	variant = 'black',
	glow,
	live,
	keyLight = true,
	style,
	opacity = 1,
}: Props) {
	const lit = glow ?? live ?? false;
	const height = Math.round(width * STAGE_ASPECT);
	const groundY = height * 0.975;

	return (
		<View style={[{ width, height }, style]}>
			<Svg width={width} height={height} style={StyleSheet.absoluteFill}>
				<Defs>
					<RadialGradient id="studioKey" cx="50%" cy="42%" rx="52%" ry="48%">
						<Stop offset="0" stopColor="#FFFFFF" stopOpacity={keyLight ? 0.07 : 0} />
						<Stop offset="0.6" stopColor="#FFFFFF" stopOpacity={keyLight ? 0.02 : 0} />
						<Stop offset="1" stopColor="#FFFFFF" stopOpacity={0} />
					</RadialGradient>
					<RadialGradient id="groundGlow" cx="50%" cy="50%" rx="50%" ry="50%">
						<Stop offset="0" stopColor="#FFE14D" stopOpacity={lit ? 0.22 : 0} />
						<Stop offset="0.55" stopColor={colors.yellow} stopOpacity={lit ? 0.07 : 0} />
						<Stop offset="1" stopColor={colors.yellow} stopOpacity={0} />
					</RadialGradient>
					<RadialGradient id="contactShadow" cx="50%" cy="50%" rx="50%" ry="50%">
						<Stop offset="0" stopColor="#000000" stopOpacity={0.7} />
						<Stop offset="0.6" stopColor="#000000" stopOpacity={0.35} />
						<Stop offset="1" stopColor="#000000" stopOpacity={0} />
					</RadialGradient>
				</Defs>
				<Ellipse cx={width * 0.5} cy={height * 0.44} rx={width * 0.52} ry={height * 0.52} fill="url(#studioKey)" />
				{lit ? (
					<Ellipse
						cx={width * 0.5}
						cy={groundY + height * 0.02}
						rx={width * 0.44}
						ry={height * 0.11}
						fill="url(#groundGlow)"
					/>
				) : null}
				<Ellipse
					cx={width * 0.5}
					cy={groundY + height * 0.01}
					rx={width * 0.33}
					ry={height * 0.045}
					fill="url(#contactShadow)"
				/>
			</Svg>
			<Image
				source={RENDERS[variant]}
				contentFit="contain"
				transition={300}
				cachePolicy="memory-disk"
				style={{ width, height, opacity }}
			/>
			{lit ? (
				<LinearGradient
					colors={['transparent', 'rgba(255,212,0,0.62)', 'transparent']}
					start={{ x: 0, y: 0 }}
					end={{ x: 1, y: 0 }}
					style={[styles.groundLine, { top: groundY + height * 0.02, left: width * 0.1, right: width * 0.1 }]}
				/>
			) : null}
		</View>
	);
}

const styles = StyleSheet.create({
	groundLine: { position: 'absolute', height: 2 },
});
