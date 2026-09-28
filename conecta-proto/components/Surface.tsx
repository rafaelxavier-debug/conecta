import { LinearGradient } from 'expo-linear-gradient';
import React from 'react';
import { StyleSheet, View, ViewStyle } from 'react-native';
import Svg, { Defs, Ellipse, RadialGradient, Stop } from 'react-native-svg';
import { colors, radius } from '../theme';

export type SurfaceGlow = 'none' | 'received' | 'live' | 'ready' | 'done';

type Props = {
	children: React.ReactNode;
	style?: ViewStyle;
	/** Painel hero: raio 24, rim mais forte, padding 20. */
	panel?: boolean;
	/** Item vivo: fita amarela de 3px na esquerda (um sinal só). */
	accent?: boolean;
	/** Luz interna dirigida por estado — nasce no canto inferior direito. */
	glow?: SurfaceGlow;
	/** Superfície chapada — reservada a stat tiles. */
	flat?: boolean;
	padding?: number;
	radiusOverride?: number;
};

const GLOW: Record<SurfaceGlow, { color: string; a: number } | null> = {
	none: null,
	received: { color: '#FFFFFF', a: 0.06 },
	live: { color: '#FFE14D', a: 0.16 },
	ready: { color: '#FFE14D', a: 0.24 },
	done: { color: colors.success, a: 0.08 },
};

let glowSeq = 0;

// Material do Premium+ (Grok/Linear): corpo s2→s1, borda line2 e um rim light
// de 1px no topo. Zero drop-shadow — a profundidade vem da escada de cinzas.
export function Surface({
	children,
	style,
	panel,
	accent,
	glow = 'none',
	flat,
	padding,
	radiusOverride,
}: Props) {
	const r = radiusOverride ?? (panel ? radius.panel : radius.card);
	const pad = padding ?? (panel ? 20 : 18);
	const g = GLOW[glow];
	const gid = React.useMemo(() => `sg${++glowSeq}`, []);

	return (
		<View style={[styles.box, { borderRadius: r }, style]}>
			{!flat ? (
				<LinearGradient
					colors={[colors.s2, colors.s1]}
					start={{ x: 0, y: 0 }}
					end={{ x: 0, y: 1 }}
					style={StyleSheet.absoluteFill}
				/>
			) : null}
			{g ? (
				<View style={StyleSheet.absoluteFill} pointerEvents="none">
					<Svg width="100%" height="100%">
						<Defs>
							<RadialGradient id={gid} cx="90%" cy="102%" rx="60%" ry="60%">
								<Stop offset="0" stopColor={g.color} stopOpacity={g.a} />
								<Stop offset="0.45" stopColor={g.color} stopOpacity={g.a * 0.35} />
								<Stop offset="1" stopColor={g.color} stopOpacity={0} />
							</RadialGradient>
						</Defs>
						<Ellipse cx="90%" cy="102%" rx="65%" ry="65%" fill={`url(#${gid})`} />
					</Svg>
				</View>
			) : null}
			<LinearGradient
				colors={['transparent', panel ? colors.rimHero : colors.rim, 'transparent']}
				start={{ x: 0, y: 0 }}
				end={{ x: 1, y: 0 }}
				style={[styles.rim, { left: r * 0.6, right: r * 0.6 }]}
			/>
			{accent ? <View style={styles.accentBar} /> : null}
			<View style={{ padding: pad }}>{children}</View>
		</View>
	);
}

const styles = StyleSheet.create({
	box: { borderWidth: 1, borderColor: colors.line2, overflow: 'hidden', backgroundColor: colors.s1 },
	rim: { position: 'absolute', top: 0, height: 1 },
	accentBar: { position: 'absolute', left: 0, top: 0, bottom: 0, width: 3, backgroundColor: colors.yellow },
});
