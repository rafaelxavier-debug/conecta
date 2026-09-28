import { Clock } from 'lucide-react-native';
import React, { useState } from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { Button } from '../../components/Button';
import { DateBlock } from '../../components/DateBlock';
import { Screen } from '../../components/Screen';
import { ScreenHeader } from '../../components/ScreenHeader';
import { Segmented } from '../../components/Segmented';
import { StatusPill } from '../../components/StatusPill';
import { Kicker } from '../../components/StatusWord';
import { Surface } from '../../components/Surface';
import { colors, spacing, text } from '../../theme';

const UPCOMING = [
	{ d: '23', m: 'mai', w: 'sex', h: '09:00', store: 'MotoChefe SJC', service: 'Revisão geral', status: 'Confirmado' },
	{ d: '06', m: 'jun', w: 'sex', h: '10:00', store: 'MotoChefe SJC', service: 'Diagnóstico bateria', status: 'Aguardando' },
	{ d: '19', m: 'jun', w: 'qui', h: '14:00', store: 'MotoChefe SJC', service: 'Revisão geral', status: 'Aguardando' },
];

// Agendamentos: segmented sem amarelo; a proposta é o item vivo (fita +
// glow + Aceitar amarelo); lista de tickets sem cards. Pendente é silencioso
// (só o dot laranja), confirmado tem cor.
export default function Agendamentos() {
	const [tab, setTab] = useState('Próximos');

	return (
		<Screen>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader title="Agendamentos" tight />
				<Segmented options={['Próximos', 'Passados']} value={tab} onChange={setTab} />

				<Surface accent glow="live" style={{ marginTop: spacing.l }}>
					<View style={styles.propHead}>
						<Clock color={colors.text2} size={12} strokeWidth={2} />
						<Kicker>Novo horário proposto</Kicker>
					</View>
					<Text style={[text.title, styles.propWhen]}>Qua 14 mai · 14:00</Text>
					<Text style={[text.caption, { color: colors.text2 }]}>Proposto pela MotoChefe SJC</Text>
					<Text style={[text.captionMedium, { color: colors.attention, marginTop: 2 }]}>
						Responda até 13 mai · 18:00
					</Text>
					<View style={styles.propActions}>
						<Button label="Aceitar" style={{ flex: 1, height: 48 }} />
						<Button variant="text" label="Recusar" />
					</View>
				</Surface>

				<View style={{ marginTop: spacing.s }}>
					{UPCOMING.map((item, i) => (
						<View key={item.d + item.m} style={[styles.ticket, i < UPCOMING.length - 1 && styles.ticketSep]}>
							<DateBlock day={item.d} month={item.m} />
							<View style={styles.vline} />
							<View style={{ flex: 1 }}>
								<Text style={[text.bodyMedium, { color: colors.text }]}>{item.service}</Text>
								<Text style={[text.caption, { color: colors.text2, fontVariant: ['tabular-nums'] }]}>
									{item.store} · {item.w} {item.h}
								</Text>
							</View>
							<StatusPill label={item.status} kind={item.status === 'Confirmado' ? 'success' : 'attention'} />
						</View>
					))}
				</View>
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.xxl },
	propHead: { flexDirection: 'row', alignItems: 'center', gap: 6 },
	propWhen: { color: colors.text, marginTop: spacing.s, fontVariant: ['tabular-nums'] },
	propActions: { flexDirection: 'row', alignItems: 'center', gap: spacing.s, marginTop: spacing.l },
	ticket: { flexDirection: 'row', alignItems: 'center', gap: spacing.m, paddingVertical: spacing.m, minHeight: 72 },
	ticketSep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	vline: { width: StyleSheet.hairlineWidth, alignSelf: 'stretch', backgroundColor: colors.line2 },
});
