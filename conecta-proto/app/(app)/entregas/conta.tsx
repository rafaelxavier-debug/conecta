import { useRouter } from 'expo-router';
import { FileText, Pause, Star, Wallet } from 'lucide-react-native';
import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { Enter } from '../../../components/Enter';
import { ListRow } from '../../../components/ListRow';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { StatRow } from '../../../components/StatRow';
import { StatusPill } from '../../../components/StatusPill';
import { Kicker } from '../../../components/StatusWord';
import { ENTREGADOR, FRETE } from '../../../data/frete';
import { colors, radius, spacing, text } from '../../../theme';

// E7 · Conta do entregador.
//
// Premium+: enxuta de propósito — identidade, três números e linhas com
// hairline. Os documentos moram no onboarding (uma tela por assunto, não duas
// meia-boca). Zero amarelo: nada aqui está vivo.
export default function ContaEntregador() {
	const router = useRouter();
	const iniciais = ENTREGADOR.nome
		.split(' ')
		.slice(0, 2)
		.map((p) => p[0])
		.join('');

	return (
		<Screen edges={['top', 'bottom']}>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader kicker="Conecta Fretes" title="Sua conta" />

				<Enter index={0} style={styles.perfil}>
					<View style={styles.avatar}>
						<Text style={[text.title, { color: colors.text }]}>{iniciais}</Text>
					</View>
					<View style={{ flex: 1 }}>
						<Text style={[text.title, { color: colors.text }]}>{ENTREGADOR.nome}</Text>
						<View style={styles.nota}>
							<Star color={colors.text2} size={12} strokeWidth={2} fill={colors.text2} />
							<Text style={[text.caption, styles.mut]}>
								{ENTREGADOR.nota} · {ENTREGADOR.fretes} fretes
							</Text>
						</View>
					</View>
					<StatusPill label="Aprovado" kind="success" />
				</Enter>

				<Enter index={1}>
					<Text style={[text.caption, styles.veiculo]}>
						{ENTREGADOR.veiculo} · {ENTREGADOR.placa} · {ENTREGADOR.capacidade} · rampa + cintas
					</Text>
				</Enter>

				<Enter index={2} style={styles.stats}>
					<StatRow
						stats={[
							{ label: 'Avaliação', value: ENTREGADOR.nota },
							{ label: 'Fretes', value: ENTREGADOR.fretes },
							{ label: 'Aceite', value: ENTREGADOR.aceite },
						]}
					/>
				</Enter>

				<Enter index={3} style={styles.bloco}>
					<Kicker style={styles.kicker}>Cadastro</Kicker>
					<ListRow
						icon={<FileText color={colors.text2} size={20} strokeWidth={1.5} />}
						title="Documentos"
						subtitle="1 em análise · CRLV 2026"
						onPress={() => router.push('/(app)/entregas/onboarding')}
					/>
					<ListRow
						icon={<Wallet color={colors.text2} size={20} strokeWidth={1.5} />}
						title="Dados de repasse"
						subtitle={`${FRETE.pix} · toda terça`}
					/>
					<ListRow
						icon={<Pause color={colors.text2} size={20} strokeWidth={1.5} />}
						title="Pausar minha conta"
						subtitle="Você para de receber ofertas até reativar"
						last
					/>
				</Enter>
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.xxl },
	perfil: { flexDirection: 'row', alignItems: 'center', gap: spacing.m, marginTop: -spacing.s },
	avatar: {
		width: 56,
		height: 56,
		borderRadius: radius.tile,
		backgroundColor: colors.s3,
		alignItems: 'center',
		justifyContent: 'center',
	},
	nota: { flexDirection: 'row', alignItems: 'center', gap: 5, marginTop: 3 },
	mut: { color: colors.text2, fontVariant: ['tabular-nums'] },
	veiculo: { color: colors.text2, marginTop: spacing.l },
	stats: { marginTop: spacing.xl },
	bloco: { marginTop: spacing.xxl },
	kicker: { marginBottom: spacing.s },
});
