import * as Haptics from 'expo-haptics';
import { Images, RotateCcw } from 'lucide-react-native';
import React, { useState } from 'react';
import { Modal, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import Svg, { Line, Path } from 'react-native-svg';
import { Button } from '../../components/Button';
import { ListRow } from '../../components/ListRow';
import { Screen } from '../../components/Screen';
import { ScreenHeader } from '../../components/ScreenHeader';
import { Kicker } from '../../components/StatusWord';
import { Surface } from '../../components/Surface';
import { colors, spacing, text } from '../../theme';

const SERVICOS = [{ nome: 'Mão de obra técnica', detalhe: 'Diagnóstico e reparo', valor: 'R$ 180,00' }];
const PECAS = [
	{ nome: 'Pneu traseiro 90/90', qtd: 1, valor: 'R$ 180,00' },
	{ nome: 'Pastilha de freio', qtd: 1, valor: 'R$ 70,00' },
	{ nome: 'Câmara de ar', qtd: 1, valor: 'R$ 50,00' },
];

// Orçamento como documento: herói = o total (uma vez), bloco de itens com
// hairlines, fotos, barra inferior com o único amarelo. A assinatura abre em
// sheet ao tocar "Aprovar e assinar" — um caminho só.
export default function Orcamento() {
	const insets = useSafeAreaInsets();
	const [sheet, setSheet] = useState(false);

	return (
		<Screen edges={['top', 'bottom']}>
			<ScrollView
				contentContainerStyle={[styles.content, { paddingBottom: 96 + insets.bottom }]}
				showsVerticalScrollIndicator={false}
			>
				<ScreenHeader kicker="Orçamento #1043 · MotoChefe SJC" title="Pneu traseiro e freios" />

				<View style={styles.hero}>
					<Text style={[text.heroSm, { color: colors.text }]}>R$ 480,00</Text>
					<Text style={[text.caption, styles.heroCap]}>válido até 13 mai · 18:00</Text>
				</View>

				<Kicker style={styles.kicker}>Itens</Kicker>
				<Surface padding={0}>
					{SERVICOS.map((s) => (
						<Row key={s.nome} label={s.nome} detail={s.detalhe} value={s.valor} />
					))}
					{PECAS.map((p) => (
						<Row key={p.nome} label={p.nome} qty={p.qtd} value={p.valor} />
					))}
					<View style={[styles.row, styles.total]}>
						<Text style={[text.bodyMedium, { color: colors.text2, flex: 1 }]}>Total</Text>
						<Text style={[text.numeralSm, { color: colors.text }]}>R$ 480,00</Text>
					</View>
				</Surface>

				<ListRow
					icon={<Images color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Fotos do diagnóstico"
					subtitle="3 fotos · enviadas às 15:12"
					last
				/>
			</ScrollView>

			<View style={styles.bar}>
				<Button label="Aprovar e assinar" style={{ flex: 1 }} onPress={() => setSheet(true)} />
				<Button variant="text" label="Recusar" />
			</View>

			<Modal visible={sheet} transparent animationType="slide" onRequestClose={() => setSheet(false)}>
				<Pressable style={styles.backdrop} onPress={() => setSheet(false)} />
				<View style={[styles.sheet, { paddingBottom: insets.bottom + 16 }]}>
					<View style={styles.grabber} />
					<Text style={[text.title, { color: colors.text }]}>Assine para aprovar</Text>
					<Text style={[text.caption, { color: colors.text2, marginTop: 2 }]}>
						Orçamento #1043 · R$ 480,00 · MotoChefe SJC
					</Text>
					<Surface panel padding={0} style={styles.pad}>
						<Svg width="100%" height="180" viewBox="0 0 320 180">
							<Line x1="28" y1="130" x2="292" y2="130" stroke={colors.line3} strokeWidth={1} strokeDasharray="4 6" />
							<Path
								d="M60 110 C 80 70, 100 130, 130 100 S 180 60, 200 102 S 240 128, 262 88"
								stroke={colors.yellow}
								strokeWidth={2.5}
								fill="none"
								strokeLinecap="round"
							/>
						</Svg>
					</Surface>
					<View style={styles.sheetActions}>
						<Button
							variant="text"
							label="Limpar"
							icon={<RotateCcw color={colors.text2} size={14} strokeWidth={1.75} />}
						/>
						<Button
							label="Confirmar aprovação"
							style={{ flex: 1 }}
							onPress={() => {
								Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
								setSheet(false);
							}}
						/>
					</View>
				</View>
			</Modal>
		</Screen>
	);
}

function Row({ label, detail, qty, value }: { label: string; detail?: string; qty?: number; value: string }) {
	return (
		<View style={[styles.row, styles.rowSep]}>
			<View style={{ flex: 1 }}>
				<Text style={[text.bodyMedium, { color: colors.text }]}>
					{qty ? <Text style={[text.caption, { color: colors.text2 }]}>{qty}× </Text> : null}
					{label}
				</Text>
				{detail ? <Text style={[text.caption, { color: colors.text2 }]}>{detail}</Text> : null}
			</View>
			<Text style={[text.numeralSm, styles.value]}>{value}</Text>
		</View>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, gap: spacing.l },
	hero: { marginTop: -spacing.s },
	heroCap: { color: colors.text2, marginTop: 4, fontVariant: ['tabular-nums'] },
	kicker: { marginBottom: -spacing.s },
	row: { flexDirection: 'row', alignItems: 'center', paddingVertical: 14, paddingHorizontal: 18 },
	rowSep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	total: { paddingVertical: 16 },
	value: { color: colors.text, width: 96, textAlign: 'right' },
	bar: {
		position: 'absolute',
		left: 0,
		right: 0,
		bottom: 0,
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.s,
		paddingHorizontal: spacing.l,
		paddingVertical: spacing.m,
		backgroundColor: 'rgba(6,6,5,0.84)',
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
	backdrop: { flex: 1, backgroundColor: 'rgba(0,0,0,0.6)' },
	sheet: {
		backgroundColor: colors.bg1,
		borderTopLeftRadius: 24,
		borderTopRightRadius: 24,
		borderTopWidth: 1,
		borderColor: colors.line2,
		paddingHorizontal: spacing.l,
		paddingTop: 12,
	},
	grabber: { alignSelf: 'center', width: 36, height: 4, borderRadius: 2, backgroundColor: colors.s5, marginBottom: 16 },
	pad: { marginTop: spacing.l, overflow: 'hidden' },
	sheetActions: { flexDirection: 'row', alignItems: 'center', gap: spacing.s, marginTop: spacing.l },
});
