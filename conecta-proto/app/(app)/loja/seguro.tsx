import { useFocusEffect, useRouter } from 'expo-router';
import { ChevronRight, Check, Shield } from 'lucide-react-native';
import React, { useCallback, useState } from 'react';
import {
	Pressable,
	ScrollView,
	StyleSheet,
	Text,
	useWindowDimensions,
	View,
} from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Segmented } from '../../../components/Segmented';
import { StatusPill } from '../../../components/StatusPill';
import { Surface } from '../../../components/Surface';
import { VehicleStage } from '../../../components/VehicleStage';
import { brl, PLANOS, Plano, SEGURADORA, seguro } from '../../../data/loja';
import { colors, spacing, text } from '../../../theme';

// L6 · Seguro (Grab Insurance): hub Explorar / Meus planos. O palco é a
// PRÓPRIA moto do cliente — segurar o que o app já conhece. Um amarelo: a
// fita accent do plano mais escolhido.
export default function SeguroHub() {
	const router = useRouter();
	const insets = useSafeAreaInsets();
	const { width } = useWindowDimensions();

	const [aba, setAba] = useState('Explorar');
	const [, setTick] = useState(0);

	// A contratação acontece no checkout — sincroniza "Meus planos" na volta.
	useFocusEffect(
		useCallback(() => {
			setTick((t) => t + 1);
		}, []),
	);

	const contratado = PLANOS.find((p) => p.id === seguro.contratado);
	const menor = Math.min(...PLANOS.map((p) => p.preco));

	return (
		<Screen>
			<ScrollView
				contentContainerStyle={[styles.content, { paddingBottom: spacing.xxl + insets.bottom }]}
				showsVerticalScrollIndicator={false}
			>
				<ScreenHeader tight kicker="MotoChefe Seguros" title="Seguro" />
				<Segmented options={['Explorar', 'Meus planos']} value={aba} onChange={setAba} />

				{aba === 'Explorar' ? (
					<>
						<Enter key="explorar" index={0}>
							<VehicleStage
								width={Math.round((width - spacing.l * 2) * 0.9)}
								style={styles.palco}
							/>
							<Text style={[text.heading, { color: colors.text }]}>Proteja sua CPx</Text>
							<Text style={[text.caption, styles.mut]}>
								{`Planos a partir de ${brl(menor)}/mês · ${SEGURADORA.nome}`}
							</Text>
						</Enter>

						{PLANOS.map((p, i) => (
							<Enter key={p.id} index={i + 1} style={styles.card}>
								<PlanoCard
									plano={p}
									onPress={() => router.push(`/(app)/loja/plano?id=${p.id}`)}
								/>
							</Enter>
						))}
					</>
				) : (
					<Enter key="meus" index={0} style={styles.card}>
						{contratado ? (
							<Surface>
								<View style={styles.meuTopo}>
									<Text style={[text.title, { color: colors.text }]}>{`Plano ${contratado.nome}`}</Text>
									<StatusPill kind="pending" label="Apólice em emissão" />
								</View>
								<Text style={[text.caption, styles.mut]}>Proposta 8821-4 · contratada hoje</Text>
								<Text style={[text.caption, styles.mut]}>
									{`${brl(contratado.preco)}/mês · ${SEGURADORA.nome}`}
								</Text>
							</Surface>
						) : (
							<View style={styles.vazio}>
								<Shield color={colors.text4} size={40} strokeWidth={1.25} />
								<Text style={[text.heading, styles.vazioTitulo]}>Nenhum plano ativo</Text>
								<Text style={[text.caption, { color: colors.text2 }]}>
									Sua CPx ainda roda sem proteção.
								</Text>
								<Button
									variant="ghost"
									small
									label="Explorar planos"
									onPress={() => setAba('Explorar')}
									style={styles.vazioBtn}
								/>
							</View>
						)}
					</Enter>
				)}
			</ScrollView>
		</Screen>
	);
}

function PlanoCard({ plano, onPress }: { plano: Plano; onPress: () => void }) {
	return (
		<Pressable onPress={onPress} style={({ pressed }) => [pressed && styles.pressed]}>
			<Surface accent={plano.destaque}>
				<View style={styles.cardTopo}>
					<Text style={[text.title, { color: colors.text }]}>{plano.nome}</Text>
					{plano.destaque ? <StatusPill kind="neutral" label="Mais escolhido" /> : null}
				</View>
				<View style={styles.precoRow}>
					<Text style={[text.numeral, { color: colors.text }]}>{brl(plano.preco)}</Text>
					<Text style={[text.micro, { color: colors.text2 }]}>/mês</Text>
				</View>
				<View style={styles.coberturas}>
					{plano.coberturas.slice(0, 3).map((c) => (
						<View key={c.label} style={styles.cobertura}>
							<Check color={colors.success} size={14} strokeWidth={2.25} />
							<Text style={[text.caption, { color: colors.text2, flex: 1 }]} numberOfLines={1}>
								{c.detail ? `${c.label} · ${c.detail}` : c.label}
							</Text>
						</View>
					))}
				</View>
				<View style={styles.cardRodape}>
					<Text style={[text.micro, { color: colors.text3, flex: 1 }]}>{SEGURADORA.nome}</Text>
					<ChevronRight color={colors.text3} size={16} strokeWidth={1.75} />
				</View>
			</Surface>
		</Pressable>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l },
	mut: { color: colors.text2, marginTop: 2, fontVariant: ['tabular-nums'] },
	palco: { alignSelf: 'center', marginTop: spacing.s, marginBottom: spacing.s },
	card: { marginTop: spacing.l },
	pressed: { opacity: 0.9, transform: [{ scale: 0.985 }] },
	cardTopo: {
		flexDirection: 'row',
		alignItems: 'center',
		justifyContent: 'space-between',
		gap: spacing.m,
	},
	precoRow: { flexDirection: 'row', alignItems: 'baseline', gap: 3, marginTop: spacing.s },
	coberturas: { gap: spacing.s, marginTop: spacing.m },
	cobertura: { flexDirection: 'row', alignItems: 'center', gap: spacing.s },
	cardRodape: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.s,
		marginTop: spacing.l,
		paddingTop: spacing.m,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line1,
	},
	meuTopo: {
		flexDirection: 'row',
		alignItems: 'center',
		justifyContent: 'space-between',
		gap: spacing.m,
		marginBottom: spacing.s,
	},
	vazio: { alignItems: 'center', gap: spacing.s, paddingVertical: spacing.xxl * 2 },
	vazioTitulo: { color: colors.text, marginTop: spacing.s },
	vazioBtn: { marginTop: spacing.l },
});
