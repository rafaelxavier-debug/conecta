import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { colors, radius, text } from '../theme';

type Stat = {
	label: string;
	value: string;
	unit?: string;
	/** 0–1: desenha a mini-barra (só a bateria é amarela). */
	bar?: number;
};

// Três colunas separadas por hairline vertical — não são tiles. Numeral
// Display tabular + unidade na baseline + kicker abaixo.
export function StatRow({ stats }: { stats: Stat[] }) {
	return (
		<View style={styles.row}>
			{stats.map((s, i) => (
				<View key={s.label} style={[styles.col, i > 0 && styles.colDivider]}>
					<View style={styles.valueRow}>
						<Text style={[text.numeral, { color: colors.text }]}>{s.value}</Text>
						{s.unit ? <Text style={[text.micro, styles.unit]}>{s.unit}</Text> : null}
					</View>
					{s.bar !== undefined ? (
						<View style={styles.barTrack}>
							<View style={[styles.barFill, { width: `${Math.round(s.bar * 100)}%` }]} />
						</View>
					) : null}
					<Text style={[text.kicker, styles.label]}>{s.label}</Text>
				</View>
			))}
		</View>
	);
}

const styles = StyleSheet.create({
	row: { flexDirection: 'row' },
	col: { flex: 1, paddingRight: 12 },
	colDivider: { borderLeftWidth: StyleSheet.hairlineWidth, borderLeftColor: colors.line2, paddingLeft: 14 },
	valueRow: { flexDirection: 'row', alignItems: 'baseline', gap: 3 },
	unit: { color: colors.text2 },
	barTrack: { height: 2, backgroundColor: 'rgba(255,212,0,0.18)', borderRadius: radius.pill, marginTop: 8, overflow: 'hidden' },
	barFill: { height: 2, backgroundColor: colors.yellow },
	label: { color: colors.text3, marginTop: 8, fontSize: 10 },
});
