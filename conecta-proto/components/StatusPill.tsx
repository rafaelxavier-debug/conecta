import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { colors, fonts, radius, tonal } from '../theme';

type Kind = 'live' | 'success' | 'attention' | 'danger' | 'neutral' | 'pending' | 'active';

const FG: Record<Kind, string> = {
	live: colors.yellow,
	active: colors.yellow,
	success: colors.success,
	attention: colors.attention,
	pending: colors.attention,
	danger: colors.danger,
	neutral: colors.text2,
};

// Badge tonal: fill 10% / borda 24% / texto na cor / dot de LED. Pendente é
// silencioso (neutro) — só o dot laranja avisa; o confirmado tem cor.
export function StatusPill({ label, kind }: { label: string; kind: Kind }) {
	const fg = FG[kind];
	const quiet = kind === 'neutral' || kind === 'attention' || kind === 'pending';
	const t = quiet ? { fill: 'rgba(255,255,255,0.05)', border: colors.line2 } : tonal(fg);
	const labelColor = quiet ? colors.text2 : fg;

	return (
		<View style={[styles.pill, { backgroundColor: t.fill, borderColor: t.border }]}>
			{kind !== 'neutral' ? (
				<View style={[styles.dot, { backgroundColor: fg, shadowColor: fg }]} />
			) : null}
			<Text style={[styles.label, { color: labelColor }]}>{label}</Text>
		</View>
	);
}

const styles = StyleSheet.create({
	pill: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: 6,
		borderRadius: radius.pill,
		borderWidth: 1,
		paddingHorizontal: 11,
		paddingVertical: 6,
		alignSelf: 'flex-start',
	},
	dot: { width: 6, height: 6, borderRadius: radius.pill, shadowOpacity: 0.8, shadowRadius: 4 },
	label: { fontFamily: fonts.semibold, fontSize: 12, letterSpacing: 0.2 },
});
