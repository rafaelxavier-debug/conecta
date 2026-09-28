import * as Haptics from 'expo-haptics';
import { useRouter } from 'expo-router';
import { CircleCheck } from 'lucide-react-native';
import React, { useEffect, useMemo, useState } from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import Svg, { Rect } from 'react-native-svg';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { LiveTag } from '../../../components/LiveCard';
import { StatusPill } from '../../../components/StatusPill';
import { Kicker } from '../../../components/StatusWord';
import { Screen } from '../../../components/Screen';
import { Surface } from '../../../components/Surface';
import { Timeline } from '../../../components/Timeline';
import { SEGURADORA, ultimoPedido } from '../../../data/loja';
import { colors, fonts, radius, spacing, text } from '../../../theme';

// L5 · Sucesso. Pix mostra o QR e confirma SOZINHO em 2,5 s — a demo é viva,
// como a oferta do Fretes que chega em 4 s. Cartão cai direto na confirmação.
// Sem header: pagamento feito não tem "voltar"; a saída é o Concluir (branco —
// sem urgência, regra 1). O amarelo MIGRA: LiveTag na espera, nó da Timeline
// na confirmação — nunca os dois.
export default function Sucesso() {
	const router = useRouter();
	const pedido = ultimoPedido;
	const pix = pedido.pagamento === 'pix';
	const ehPedido = pedido.tipo === 'pecas';
	const [confirmado, setConfirmado] = useState(!pix);

	useEffect(() => {
		if (confirmado) return;
		const t = setTimeout(() => {
			Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
			setConfirmado(true);
		}, 2500);
		return () => clearTimeout(t);
	}, [confirmado]);

	const concluir = () => {
		Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
		// Volta ao topo da Stack do módulo; o fallback cobre deep link sem pilha.
		if (router.canDismiss()) router.dismissAll();
		else router.replace('/(app)/loja');
	};

	return (
		<Screen edges={['top', 'bottom']}>
			<View style={styles.fill}>
				<ScrollView
					style={styles.fill}
					contentContainerStyle={styles.content}
					showsVerticalScrollIndicator={false}
				>
					{/* `key` por fase: crossfade de mudança de estado do §4.5, de graça. */}
					{confirmado ? (
						<Enter key="ok" index={0}>
							<CircleCheck color={colors.success} size={48} strokeWidth={1.5} />
							<Text style={[text.displayXL, styles.heroi]}>
								{ehPedido ? 'Pedido confirmado' : 'Apólice em emissão'}
							</Text>
							<Text style={[text.caption, styles.mut]}>
								{ehPedido
									? `${pedido.numero} · ${pedido.entrega}`
									: `Plano ${pedido.plano} · ${SEGURADORA.nome}`}
							</Text>

							{ehPedido ? (
								<View style={styles.bloco}>
									<Timeline
										items={[
											{ title: 'Pedido confirmado', time: '15:04', caption: 'Pagamento aprovado', state: 'done' },
											{ title: 'Em separação', caption: 'MotoChefe SJC', state: 'current' },
											{ title: 'A caminho', caption: pedido.entrega, state: 'upcoming' },
											{ title: 'Entregue', state: 'upcoming' },
										]}
									/>
								</View>
							) : (
								<View style={styles.bloco}>
									<StatusPill kind="pending" label="Em emissão" />
									<Text style={[text.caption, styles.mut, styles.apolice]}>
										{`${pedido.numero} · vigência 25 ago 2026 – 24 ago 2027`}
									</Text>
									<Text style={[text.caption, styles.mut]}>
										{`Apólice por e-mail em até 24 h · ${SEGURADORA.nome}`}
									</Text>
								</View>
							)}

							<View style={styles.bloco}>
								<Surface padding={0}>
									{pedido.linhas.map((l) => (
										<View key={l.label} style={[styles.linha, styles.linhaSep]}>
											<View style={styles.linhaTextos}>
												<Text style={[text.bodyMedium, { color: colors.text }]}>{l.label}</Text>
												{l.detail ? <Text style={[text.caption, styles.mut]}>{l.detail}</Text> : null}
											</View>
											<Text style={[text.numeralSm, styles.valor, l.muted && { color: colors.text3 }]}>
												{l.value}
											</Text>
										</View>
									))}
									<View style={styles.linha}>
										<Text style={[text.bodyMedium, { color: colors.text2, flex: 1 }]}>
											{ehPedido ? 'Total' : 'Hoje'}
										</Text>
										<Text style={[text.title, { color: colors.text }]}>{pedido.total}</Text>
									</View>
								</Surface>
							</View>
						</Enter>
					) : (
						<Enter key="qr" index={0}>
							<Kicker>{pedido.numero}</Kicker>
							<Text style={styles.heroValor}>{pedido.total}</Text>
							<Text style={[text.caption, styles.mut]}>Pix · aprovação na hora</Text>

							<View style={styles.qrBloco}>
								<LiveTag label="Aguardando Pix" />
								<View style={styles.qrTile}>
									<PixQR />
								</View>
								<Text style={[text.micro, styles.copiaCola]} numberOfLines={1}>
									00020126360014BR.GOV.BCB.PIX0114conecta-loja-4171 · copia e cola
								</Text>
							</View>
						</Enter>
					)}
				</ScrollView>

				{confirmado ? (
					<View style={styles.footer}>
						<Button variant="neutral" label="Concluir" onPress={concluir} />
					</View>
				) : null}
			</View>
		</Screen>
	);
}

// QR de demonstração: grade determinística (seed fixa — mesma tela em todo
// build) com os três finders de um QR de verdade. Não codifica nada.
function PixQR() {
	const N = 21;
	const M = 7;
	const cells = useMemo(() => {
		let s = 42;
		const rand = () => {
			s = (s * 1103515245 + 12345) % 2147483648;
			return s / 2147483648;
		};
		const finder = (r: number, c: number) =>
			(r < 7 && c < 7) || (r < 7 && c >= N - 7) || (r >= N - 7 && c < 7);
		const grid: { r: number; c: number }[] = [];
		for (let r = 0; r < N; r++) {
			for (let c = 0; c < N; c++) {
				if (!finder(r, c) && rand() < 0.45) grid.push({ r, c });
			}
		}
		return grid;
	}, []);

	const size = N * M;
	const finders: [number, number][] = [
		[0, 0],
		[N - 7, 0],
		[0, N - 7],
	];

	return (
		<Svg width={size} height={size}>
			{finders.map(([c, r]) => (
				<React.Fragment key={`f${c}-${r}`}>
					<Rect x={c * M} y={r * M} width={7 * M} height={7 * M} fill="#0A0A0A" />
					<Rect x={(c + 1) * M} y={(r + 1) * M} width={5 * M} height={5 * M} fill="#F5F5F2" />
					<Rect x={(c + 2) * M} y={(r + 2) * M} width={3 * M} height={3 * M} fill="#0A0A0A" />
				</React.Fragment>
			))}
			{cells.map(({ r, c }) => (
				<Rect key={`${r}-${c}`} x={c * M} y={r * M} width={M} height={M} fill="#0A0A0A" />
			))}
		</Svg>
	);
}

const styles = StyleSheet.create({
	fill: { flex: 1 },
	content: { paddingHorizontal: spacing.l, paddingTop: spacing.xl, paddingBottom: spacing.l },
	heroi: { color: colors.text, marginTop: spacing.l },
	heroValor: {
		fontFamily: fonts.dBold,
		fontSize: 40,
		lineHeight: 44,
		letterSpacing: -1.6,
		color: colors.text,
		fontVariant: ['tabular-nums'],
		marginTop: spacing.m,
	},
	mut: { color: colors.text2, marginTop: 4, fontVariant: ['tabular-nums'] },
	bloco: { marginTop: spacing.xl },
	apolice: { marginTop: spacing.m },
	qrBloco: { alignItems: 'center', gap: spacing.l, marginTop: spacing.xxl },
	qrTile: {
		backgroundColor: '#F5F5F2',
		padding: 14,
		borderRadius: radius.tile,
	},
	copiaCola: { color: colors.text3, maxWidth: '86%' },
	linha: { flexDirection: 'row', alignItems: 'center', paddingVertical: 13, paddingHorizontal: 18 },
	linhaSep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	linhaTextos: { flex: 1, gap: 1 },
	valor: { color: colors.text, width: 104, textAlign: 'right' },
	footer: {
		paddingHorizontal: spacing.l,
		paddingTop: spacing.m,
		paddingBottom: spacing.s,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
});
