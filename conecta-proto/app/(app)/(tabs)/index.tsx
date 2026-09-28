import { useRouter } from 'expo-router';
import { ArrowRight, Bell, CalendarDays, MessageCircle, Navigation } from 'lucide-react-native';
import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Button, CircleButton } from '../../../components/Button';
import { ListRow } from '../../../components/ListRow';
import { LiveTag } from '../../../components/LiveCard';
import { ProgressSteps } from '../../../components/ProgressSteps';
import { Screen } from '../../../components/Screen';
import { Kicker, StatusWord } from '../../../components/StatusWord';
import { Surface } from '../../../components/Surface';
import { VehicleStage } from '../../../components/VehicleStage';
import { colors, radius, spacing, text } from '../../../theme';

// Home "Sua moto agora" (Direction 02): PALCO (moto pousada no canvas,
// sangrando à direita, com a luz de chão) → PAINEL (herói = ETA, estado em
// duas linhas, trilho) → PENDÊNCIA (única ação bloqueante) → quick actions →
// atalhos em lista. Amarelos: dot, nó atual, luz de chão (+ disco da nav).
export default function Home() {
	const router = useRouter();
	const { width } = useWindowDimensions();
	const insets = useSafeAreaInsets();
	const stageW = Math.round(width * 1.04);

	return (
		<Screen>
			<ScrollView
				contentContainerStyle={[styles.content, { paddingBottom: 104 + insets.bottom }]}
				showsVerticalScrollIndicator={false}
			>
				<View style={styles.topBar}>
					<View>
						<Text style={[text.title, { color: colors.text }]}>Olá, Rafael</Text>
						<Text style={[text.caption, { color: colors.text2, marginTop: 2 }]}>
							Super Soco CPx · ABC1D23
						</Text>
					</View>
					<Pressable hitSlop={12} style={styles.bell}>
						<Bell color={colors.text} size={18} strokeWidth={1.75} />
						<View style={styles.badge} />
					</Pressable>
				</View>

				{/* Palco */}
				<View style={styles.stageWrap}>
					<View style={styles.stageKicker}>
						<LiveTag label="Sua moto · agora" />
					</View>
					<VehicleStage width={stageW} glow style={{ marginLeft: spacing.s }} />
				</View>

				{/* Painel */}
				<Pressable onPress={() => router.push('/(app)/acompanhamento')} style={styles.panelPress}>
					<Surface panel glow="live">
						<View style={styles.panelTop}>
							<View>
								<Text style={[text.hero, { color: colors.text }]}>18:00</Text>
								<Text style={[text.micro, { color: colors.text2, marginTop: -2 }]}>previsão · hoje</Text>
							</View>
							<StatusWord title="Em execução" caption="desde 10:30 · há 2h14" align="right" />
						</View>
						<View style={styles.panelRail}>
							<ProgressSteps
								caption={false}
								steps={[
									{ label: 'Recebida', state: 'done' },
									{ label: 'Em execução', state: 'current' },
									{ label: 'Pronta', state: 'upcoming' },
									{ label: 'Entregue', state: 'upcoming' },
								]}
							/>
						</View>
						<View style={styles.panelFoot}>
							<Text style={[text.caption, styles.inline]}>Etapa 2 de 4 · OS #10432 · Box 03</Text>
							<View style={styles.linkRow}>
								<Text style={[text.captionMedium, { color: colors.text }]}>Acompanhar</Text>
								<ArrowRight color={colors.text} size={14} strokeWidth={2} />
							</View>
						</View>
					</Surface>
				</Pressable>

				{/* Pendência (única ação bloqueante) */}
				<Surface accent style={{ marginTop: 28 }}>
					<Kicker>Aguarda sua aprovação</Kicker>
					<View style={styles.pendRow}>
						<Text style={[text.heading, { color: colors.text }]}>Orçamento #1043</Text>
						<Text style={[text.numeral, { color: colors.text }]}>R$ 480,00</Text>
					</View>
					<Text style={[text.caption, { color: colors.text2, marginTop: 2 }]}>
						Pneu traseiro, pastilha, câmara · MotoChefe SJC
					</Text>
					<Button
						variant="neutral"
						small
						label="Ver e aprovar"
						onPress={() => router.push('/(app)/orcamento')}
						style={{ marginTop: spacing.l, alignSelf: 'flex-start' }}
					/>
				</Surface>

				{/* Quick actions */}
				<View style={styles.quick}>
					<CircleButton
						label="Agendar"
						icon={<CalendarDays color={colors.text} size={20} strokeWidth={1.75} />}
						onPress={() => router.push('/(app)/agendar')}
					/>
					<CircleButton label="Oficina" icon={<MessageCircle color={colors.text} size={20} strokeWidth={1.75} />} />
					<CircleButton label="Como chegar" icon={<Navigation color={colors.text} size={20} strokeWidth={1.75} />} />
				</View>

				{/* Atalhos */}
				<View style={{ marginTop: 32 }}>
					<Kicker style={{ marginBottom: 8 }}>Atalhos</Kicker>
					<ListRow
						title="Meus agendamentos"
						subtitle="Próximo: sex 23 mai · 09:00"
						onPress={() => router.push('/(app)/agendamentos')}
					/>
					<ListRow
						title="Histórico de serviços"
						subtitle="4 serviços · R$ 1.230 em 2025"
						onPress={() => router.push('/(app)/historico')}
					/>
					<ListRow title="Manual e garantia" subtitle="Válida até fev 2028" last />
				</View>
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingTop: spacing.s },
	topBar: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
	bell: {
		width: 40,
		height: 40,
		borderRadius: radius.pill,
		borderWidth: 1,
		borderColor: colors.line2,
		alignItems: 'center',
		justifyContent: 'center',
	},
	badge: {
		position: 'absolute',
		top: 8,
		right: 9,
		width: 6,
		height: 6,
		borderRadius: radius.pill,
		backgroundColor: '#F5F5F2',
		borderWidth: 1.5,
		borderColor: colors.bg0,
	},
	stageWrap: { marginHorizontal: -spacing.l, overflow: 'hidden', marginTop: spacing.l, marginBottom: -spacing.s },
	stageKicker: { paddingHorizontal: spacing.l, marginBottom: -spacing.m, zIndex: 2 },
	panelPress: { marginTop: 12 },
	panelTop: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'flex-end' },
	panelRail: { marginTop: spacing.l },
	panelFoot: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginTop: spacing.m },
	inline: { color: colors.text2, fontVariant: ['tabular-nums'] },
	linkRow: { flexDirection: 'row', alignItems: 'center', gap: 4 },
	quick: { flexDirection: 'row', justifyContent: 'space-around', marginTop: 28 },
	pendRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'baseline', marginTop: 8 },
});
