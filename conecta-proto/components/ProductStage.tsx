import { Image } from 'expo-image';
import { LinearGradient } from 'expo-linear-gradient';
import type { LucideIcon } from 'lucide-react-native';
import React from 'react';
import { StyleSheet, View, ViewStyle } from 'react-native';
import Svg, { Defs, Ellipse, RadialGradient, Stop } from 'react-native-svg';
import { colors } from '../theme';

type Props = {
	/** PNG transparente do produto (require) — null cai no ícone fallback. */
	source: number | null;
	width: number;
	/** Proporção altura/largura do palco (produtos são 1:1 por padrão). */
	aspect?: number;
	/** A luz MotoChefe: glow amarelo + linha de chão. Só no item em destaque. */
	glow?: boolean;
	/** Fallback lucide enquanto o render do produto não existe. */
	Fallback?: LucideIcon;
	style?: ViewStyle;
};

// Palco de produto — a mesma receita do VehicleStage (regra 3 da D02: o render
// pousa direto no canvas, sem container): key light branca atrás, sombra de
// contato elíptica na base e, só em destaque, a luz amarela de chão.
export function ProductStage({ source, width, aspect = 1, glow, Fallback, style }: Props) {
	const height = Math.round(width * aspect);
	const groundY = height * 0.9;

	return (
		<View style={[{ width, height }, style]}>
			<Svg width={width} height={height} style={StyleSheet.absoluteFill}>
				<Defs>
					<RadialGradient id="psKey" cx="50%" cy="42%" rx="52%" ry="48%">
						<Stop offset="0" stopColor="#FFFFFF" stopOpacity={0.07} />
						<Stop offset="0.6" stopColor="#FFFFFF" stopOpacity={0.02} />
						<Stop offset="1" stopColor="#FFFFFF" stopOpacity={0} />
					</RadialGradient>
					<RadialGradient id="psGlow" cx="50%" cy="50%" rx="50%" ry="50%">
						<Stop offset="0" stopColor="#FFE14D" stopOpacity={glow ? 0.22 : 0} />
						<Stop offset="0.55" stopColor={colors.yellow} stopOpacity={glow ? 0.07 : 0} />
						<Stop offset="1" stopColor={colors.yellow} stopOpacity={0} />
					</RadialGradient>
					<RadialGradient id="psShadow" cx="50%" cy="50%" rx="50%" ry="50%">
						<Stop offset="0" stopColor="#000000" stopOpacity={0.7} />
						<Stop offset="0.6" stopColor="#000000" stopOpacity={0.35} />
						<Stop offset="1" stopColor="#000000" stopOpacity={0} />
					</RadialGradient>
				</Defs>
				<Ellipse cx={width * 0.5} cy={height * 0.42} rx={width * 0.52} ry={height * 0.5} fill="url(#psKey)" />
				{glow ? (
					<Ellipse
						cx={width * 0.5}
						cy={groundY + height * 0.02}
						rx={width * 0.4}
						ry={height * 0.09}
						fill="url(#psGlow)"
					/>
				) : null}
				<Ellipse
					cx={width * 0.5}
					cy={groundY + height * 0.01}
					rx={width * 0.3}
					ry={height * 0.038}
					fill="url(#psShadow)"
				/>
			</Svg>
			{source != null ? (
				<Image
					source={source}
					contentFit="contain"
					transition={300}
					cachePolicy="memory-disk"
					style={{ width, height: height * 0.88 }}
				/>
			) : Fallback ? (
				<View style={[styles.fallback, { width, height: height * 0.88 }]}>
					<Fallback color={colors.text3} size={Math.max(40, width * 0.18)} strokeWidth={1.25} />
				</View>
			) : null}
			{glow ? (
				<LinearGradient
					colors={['transparent', 'rgba(255,212,0,0.62)', 'transparent']}
					start={{ x: 0, y: 0 }}
					end={{ x: 1, y: 0 }}
					style={[styles.groundLine, { top: groundY + height * 0.02, left: width * 0.14, right: width * 0.14 }]}
				/>
			) : null}
		</View>
	);
}

const styles = StyleSheet.create({
	fallback: { alignItems: 'center', justifyContent: 'center' },
	groundLine: { position: 'absolute', height: 2 },
});
