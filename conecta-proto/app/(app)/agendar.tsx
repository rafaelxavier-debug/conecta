import * as Haptics from 'expo-haptics';
import { Check } from 'lucide-react-native';
import React, { useState } from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Button } from '../../components/Button';
import { Screen } from '../../components/Screen';
import { ScreenHeader } from '../../components/ScreenHeader';
import { Kicker } from '../../components/StatusWord';
import { colors, fonts, radius, spacing, text } from '../../theme';

// Datas reais: hoje = quarta 14/05/2025.
const BASE = new Date(2025, 4, 14);
const W = ['dom', 'seg', 'ter', 'qua', 'qui', 'sex', 'sáb'];
const WEEKDAY = ['domingo', 'segunda', 'terça', 'quarta', 'quinta', 'sexta', 'sábado'];
const DAYS = Array.from({ length: 14 }, (_, i) => {
	const dt = new Date(BASE);
	dt.setDate(12 + i);
	return { d: dt.getDate(), wi: dt.getDay(), past: dt < BASE, today: i === 2 };
});
const MANHA = [
	{ h: '08:00', vagas: 3 },
	{ h: '09:00', vagas: 1 },
	{ h: '10:00', vagas: 0 },
	{ h: '11:00', vagas: 2 },
];
const TARDE = [
	{ h: '14:00', vagas: 2 },
	{ h: '15:00', vagas: 4 },
	{ h: '16:00', vagas: 1 },
	{ h: '17:00', vagas: 0 },
];

// Agendar: herói = a data escolhida; fita de dias (seleção branca, Resy);
// horários em linhas com vagas; barra inferior com o único amarelo.
export default function Agendar() {
	const insets = useSafeAreaInsets();
	const [day, setDay] = useState(DAYS[2]);
	const [slot, setSlot] = useState('14:00');

	const pick = (fn: () => void) => {
		Haptics.selectionAsync().catch(() => {});
		fn();
	};

	return (
		<Screen edges={['top', 'bottom']}>
			<ScrollView
				contentContainerStyle={[styles.content, { paddingBottom: 120 + insets.bottom }]}
				showsVerticalScrollIndicator={false}
			>
				<ScreenHeader kicker="MotoChefe SJC · Box 03" title="Agendar serviço" />

				<View style={styles.hero}>
					<Text style={[text.hero, { color: colors.text }]}>{day.d}</Text>
					<Text style={styles.heroCap}>{WEEKDAY[day.wi]} · maio</Text>
				</View>

				<ScrollView
					horizontal
					showsHorizontalScrollIndicator={false}
					contentContainerStyle={styles.strip}
					style={styles.stripWrap}
					snapToInterval={64}
					decelerationRate="fast"
				>
					{DAYS.map((it) => {
						const selected = it.d === day.d;
						return (
							<Pressable
								key={it.d}
								disabled={it.past}
								onPress={() => pick(() => setDay(it))}
								style={[
									styles.dayTile,
									it.past && styles.dayPast,
									it.today && !selected && styles.dayToday,
									selected && styles.daySelected,
								]}
							>
								<Text style={[text.micro, { color: selected ? '#0A0A0A' : it.past ? colors.text3 : colors.text2 }]}>
									{W[it.wi]}
								</Text>
								<Text
									style={[
										text.numeral,
										{ color: selected ? '#0A0A0A' : it.past ? colors.text3 : colors.text, fontSize: 20 },
									]}
								>
									{it.d}
								</Text>
								{!it.past ? (
									<View style={[styles.dot, { backgroundColor: selected ? '#0A0A0A' : colors.text3 }]} />
								) : null}
							</Pressable>
						);
					})}
				</ScrollView>

				<SlotGroup title="Manhã" slots={MANHA} value={slot} onPick={(h) => pick(() => setSlot(h))} />
				<SlotGroup title="Tarde" slots={TARDE} value={slot} onPick={(h) => pick(() => setSlot(h))} />
			</ScrollView>

			<View style={styles.bar}>
				<View style={{ flex: 1 }}>
					<Text style={[text.bodyMedium, { color: colors.text, fontVariant: ['tabular-nums'] }]}>
						{W[day.wi]} {day.d} mai · {slot}
					</Text>
					<Text style={[text.caption, { color: colors.text2 }]}>Revisão geral · MotoChefe SJC</Text>
				</View>
				<Button label="Solicitar" style={{ height: 52, minWidth: 148 }} />
			</View>
		</Screen>
	);
}

function SlotGroup({
	title,
	slots,
	value,
	onPick,
}: {
	title: string;
	slots: { h: string; vagas: number }[];
	value: string;
	onPick: (h: string) => void;
}) {
	return (
		<View>
			<Kicker style={{ marginBottom: 4 }}>{title}</Kicker>
			{slots.map((s, i) => {
				const selected = s.h === value;
				const full = s.vagas === 0;
				return (
					<Pressable
						key={s.h}
						disabled={full}
						onPress={() => onPick(s.h)}
						style={[styles.slot, selected && styles.slotSelected]}
					>
						<View style={[styles.slotInner, i < slots.length - 1 && !selected && styles.slotSep]}>
							<Text style={[text.heading, { color: full ? colors.text3 : colors.text, width: 64, fontVariant: ['tabular-nums'] }]}>
								{s.h}
							</Text>
							<Text style={[text.caption, { color: full ? colors.text3 : colors.text2, flex: 1 }]}>
								{full ? 'Lotado' : `${s.vagas} ${s.vagas === 1 ? 'vaga' : 'vagas'} · 45 min`}
							</Text>
							{selected ? <Check color={colors.text} size={16} strokeWidth={2} /> : null}
						</View>
					</Pressable>
				);
			})}
		</View>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, gap: spacing.l },
	hero: { flexDirection: 'row', alignItems: 'baseline', gap: 12, marginTop: -spacing.s },
	heroCap: { fontFamily: fonts.dMedium, fontSize: 20, lineHeight: 24, color: colors.text2 },
	stripWrap: { marginHorizontal: -spacing.l },
	strip: { paddingHorizontal: spacing.l, gap: 8 },
	dayTile: {
		width: 56,
		height: 76,
		borderRadius: radius.tile,
		backgroundColor: 'rgba(255,255,255,0.04)',
		alignItems: 'center',
		justifyContent: 'center',
		gap: 2,
	},
	dayPast: { backgroundColor: 'transparent', borderWidth: 1, borderColor: colors.line1 },
	dayToday: { borderWidth: 1, borderColor: colors.line3 },
	daySelected: { backgroundColor: '#F5F5F2' },
	dot: { width: 4, height: 4, borderRadius: radius.pill, marginTop: 2 },
	slot: { marginHorizontal: -spacing.l, paddingHorizontal: spacing.l, borderRadius: radius.input },
	slotSelected: { backgroundColor: 'rgba(255,255,255,0.05)' },
	slotInner: { flexDirection: 'row', alignItems: 'center', height: 52, gap: spacing.m },
	slotSep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	bar: {
		position: 'absolute',
		left: 0,
		right: 0,
		bottom: 0,
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.m,
		paddingHorizontal: spacing.l,
		paddingVertical: spacing.m,
		backgroundColor: 'rgba(6,6,5,0.84)',
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
});
