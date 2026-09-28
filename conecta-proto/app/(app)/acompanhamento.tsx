import React from 'react';
import { ScrollView, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import { Button } from '../../components/Button';
import { LiveTag } from '../../components/LiveCard';
import { MechanicRow } from '../../components/MechanicRow';
import { Screen } from '../../components/Screen';
import { ScreenHeader } from '../../components/ScreenHeader';
import { Kicker, StatusWord } from '../../components/StatusWord';
import { Surface } from '../../components/Surface';
import { Timeline } from '../../components/Timeline';
import { VehicleStage } from '../../components/VehicleStage';
import { colors, spacing, text } from '../../theme';

// Acompanhamento: o herói é o ESTADO — frase em displayXL sobre o palco da
// moto (com a luz de chão); painel de ETA; técnico; a Timeline é o progresso
// (sem segundo indicador). Amarelos: dot, luz de chão, anel atual.
export default function Acompanhamento() {
	const { width } = useWindowDimensions();
	const stageW = Math.round(width * 0.98);

	return (
		<Screen>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader compact trailing={<LiveTag label="Serviço #10432" />} />

				<View style={styles.stageWrap}>
					<VehicleStage width={stageW} glow style={{ alignSelf: 'center' }} />
				</View>
				<StatusWord
					big
					title={'Sua moto está\nem execução.'}
					caption="desde 10:30 · há 2h14 · atualizado pela oficina há 12 min"
					style={styles.status}
				/>

				<Surface panel glow="live" style={{ marginTop: spacing.l }}>
					<Text style={[text.title, { color: colors.text }]}>Pronta em ~3h 20min</Text>
					<Text style={[text.caption, { color: colors.text2, marginTop: 2, fontVariant: ['tabular-nums'] }]}>
						entre 17:30 e 18:00 · tolerância 30 min
					</Text>
				</Surface>

				<Surface style={{ marginTop: spacing.m }}>
					<MechanicRow name="Carlos Mendes" role="Mecânico · Box 03" />
				</Surface>

				<View style={{ marginTop: spacing.xl }}>
					<Kicker style={{ marginBottom: spacing.m }}>Atualizações</Kicker>
					<Timeline
						items={[
							{ title: 'Moto recebida', time: '09:10', caption: 'Check-in na unidade SJC · Box 03', state: 'done' },
							{ title: 'Diagnóstico concluído', time: '10:05', caption: 'Orçamento enviado e aprovado', state: 'done' },
							{ title: 'Em execução', time: '10:30', caption: 'Pneu traseiro trocado · pastilhas em andamento', state: 'current' },
							{ title: 'Testes finais e retirada', state: 'upcoming' },
						]}
					/>
				</View>

				<View style={styles.footer}>
					<Button variant="neutral" label="Falar com a oficina" />
					<Button variant="text" label="Ver fotos (3)" />
				</View>
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.xxl },
	stageWrap: { marginHorizontal: -spacing.l, overflow: 'hidden', marginTop: -spacing.l },
	status: { marginTop: spacing.s },
	footer: { gap: spacing.xs, marginTop: spacing.l },
});
