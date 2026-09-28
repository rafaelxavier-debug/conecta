import { ChevronDown, ChevronRight, FileDown } from 'lucide-react-native';
import React, { useState } from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { Button } from '../../components/Button';
import { DateBlock } from '../../components/DateBlock';
import { Screen } from '../../components/Screen';
import { ScreenHeader } from '../../components/ScreenHeader';
import { Kicker } from '../../components/StatusWord';
import { Surface } from '../../components/Surface';
import { colors, spacing, text } from '../../theme';

const ITEMS = [
	{ id: 1, d: '12', m: 'abr', service: 'Pneu traseiro + freios', done: 'Concluído · 12 abr · 16:40', value: 'R$ 480,00' },
	{ id: 2, d: '18', m: 'mar', service: 'Revisão geral', done: 'Concluído · 18 mar · 11:20', value: 'R$ 320,00' },
	{ id: 3, d: '10', m: 'fev', service: 'Troca de câmara', done: 'Concluído · 10 fev · 15:05', value: 'R$ 150,00' },
	{ id: 4, d: '15', m: 'jan', service: 'Diagnóstico elétrico', done: 'Concluído · 15 jan · 17:30', value: 'R$ 280,00' },
];

const DETAIL = [
	{ nome: 'Mão de obra técnica', valor: 'R$ 180,00' },
	{ nome: 'Pneu traseiro 90/90', valor: 'R$ 180,00' },
	{ nome: 'Pastilha de freio', valor: 'R$ 70,00' },
	{ nome: 'Câmara de ar', valor: 'R$ 50,00' },
];

// Histórico: 2 stat tiles, lista por ano com DateBlock (sem card), detalhe
// inline. Verde aparece uma vez, só no expandido. Amarelo: zero.
export default function Historico() {
	const [open, setOpen] = useState<number | null>(1);

	return (
		<Screen>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader title="Histórico" />

				<View style={styles.tiles}>
					<Surface flat radiusOverride={14} style={{ flex: 1 }} padding={16}>
						<Kicker>Serviços</Kicker>
						<Text style={[text.numeral, styles.tileValue]}>4</Text>
					</Surface>
					<Surface flat radiusOverride={14} style={{ flex: 1 }} padding={16}>
						<Kicker>Investido 2025</Kicker>
						<Text style={[text.numeral, styles.tileValue]}>R$ 1.230</Text>
					</Surface>
				</View>

				<Kicker style={{ marginBottom: 4, marginTop: spacing.xl }}>2025</Kicker>
				{ITEMS.map((it) => {
					const isOpen = open === it.id;
					return (
						<View key={it.id}>
							<Pressable onPress={() => setOpen(isOpen ? null : it.id)} style={styles.row}>
								<DateBlock day={it.d} month={it.m} />
								<View style={styles.vline} />
								<View style={{ flex: 1 }}>
									<Text style={[text.bodyMedium, { color: colors.text }]}>{it.service}</Text>
									<Text style={[text.caption, { color: colors.text2 }]}>MotoChefe SJC</Text>
								</View>
								<Text style={[text.numeralSm, styles.value]}>{it.value}</Text>
								<View style={styles.chev}>
									{isOpen ? (
										<ChevronDown color={colors.text3} size={18} strokeWidth={1.75} />
									) : (
										<ChevronRight color={colors.text3} size={18} strokeWidth={1.75} />
									)}
								</View>
							</Pressable>
							{isOpen ? (
								<View style={styles.detail}>
									<Text style={[text.caption, { color: colors.success, marginBottom: 6 }]}>{it.done}</Text>
									{DETAIL.map((d) => (
										<View key={d.nome} style={styles.detailRow}>
											<Text style={[text.body, { color: colors.text2, flex: 1 }]}>{d.nome}</Text>
											<Text style={[text.numeralSm, styles.value]}>{d.valor}</Text>
										</View>
									))}
									<Button
										variant="text"
										label="Baixar nota"
										icon={<FileDown color={colors.text2} size={14} strokeWidth={1.75} />}
										style={{ alignSelf: 'flex-start', marginLeft: -spacing.m }}
									/>
								</View>
							) : null}
						</View>
					);
				})}
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.xxl },
	tiles: { flexDirection: 'row', gap: spacing.m },
	tileValue: { color: colors.text, marginTop: 10 },
	row: { flexDirection: 'row', alignItems: 'center', gap: spacing.m, minHeight: 68, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1, paddingVertical: 10 },
	vline: { width: StyleSheet.hairlineWidth, alignSelf: 'stretch', backgroundColor: colors.line2 },
	value: { color: colors.text, width: 96, textAlign: 'right' },
	chev: { width: 20, alignItems: 'flex-end' },
	detail: { paddingLeft: 60, paddingRight: 36, paddingVertical: spacing.s, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	detailRow: { flexDirection: 'row', paddingVertical: 6 },
});
