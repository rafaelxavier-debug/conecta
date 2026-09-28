import * as Haptics from 'expo-haptics';
import { useRouter } from 'expo-router';
import { Camera, CircleCheck, Delete } from 'lucide-react-native';
import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Animated, Modal, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { FreteMap } from '../../../components/FreteMap';
import { MapSheet } from '../../../components/MapSheet';
import { MechanicRow } from '../../../components/MechanicRow';
import type { StepState } from '../../../components/ProgressSteps';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Kicker } from '../../../components/StatusWord';
import { Surface } from '../../../components/Surface';
import { Timeline } from '../../../components/Timeline';
import { FRETE } from '../../../data/frete';
import { colors, fonts, radius, spacing, text } from '../../../theme';

type Fase = { key: string; frase: string; sub: string; cta: string; progress: number };

// A entrega inteira em uma tela só: o que muda é a FASE, não a navegação.
// O entregador está dirigindo — ele nunca procura onde tocar.
const FASES: Fase[] = [
	{
		key: 'coleta',
		frase: 'A caminho da coleta',
		sub: `${FRETE.ateColeta} · ${FRETE.loja}`,
		cta: 'Cheguei na coleta',
		progress: 0.14,
	},
	{
		key: 'naColeta',
		frase: 'Na coleta',
		sub: 'Fotografe a moto amarrada antes de sair',
		cta: 'Confirmar carregamento',
		progress: 0.28,
	},
	{
		key: 'carregada',
		frase: 'Moto carregada',
		sub: `${FRETE.carga} · rampa + 4 cintas`,
		cta: 'Iniciar rota',
		progress: 0.31,
	},
	{
		key: 'rota',
		frase: 'Em rota para a entrega',
		sub: `${FRETE.rotaTotal} · chega às ${FRETE.chegada}`,
		cta: 'Cheguei no destino',
		progress: 0.86,
	},
	{
		key: 'destino',
		frase: 'No destino',
		sub: `${FRETE.cliente} · peça o PIN de 4 dígitos`,
		cta: 'Confirmar entrega',
		progress: 1,
	},
];

const ETAPAS = [
	{ title: 'Saída para a coleta', time: '14:02', caption: FRETE.lojaEndereco },
	{ title: 'Carregamento na loja', time: '14:14', caption: `${FRETE.cargaCurta} · rampa + 4 cintas` },
	{ title: 'Em rota para Jacareí', time: '14:19', caption: FRETE.rotaTotal },
	{ title: 'Entrega ao cliente', time: FRETE.chegada, caption: `${FRETE.cliente} · PIN de 4 dígitos` },
];

// Qual nó da Timeline está vivo em cada fase (carregar e confirmar carga são
// a mesma etapa aos olhos do cliente).
const NO_ATUAL = [0, 1, 1, 2, 3];

const TECLAS = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', 'del'];

// E4 · Frete ativo.
//
// Premium+: o herói é a frase de estado (24pt, Polestar) e o mapa acompanha
// com a rota preenchendo em amarelo — rota e entregador são UM sinal só, a
// ponta viva. Fora deles, o amarelo aparece exatamente duas vezes: o CTA da
// fase e o nó atual da Timeline. A confirmação de entrega é por PIN em teclado
// próprio: quem está com luva não abre teclado de sistema.
export default function FreteAtivo() {
	const router = useRouter();
	const [idx, setIdx] = useState(0);
	const [foto, setFoto] = useState(false);
	const [sheet, setSheet] = useState(false);
	const fase = FASES[idx];

	const alerta = useShake();

	// A rota preenche em 600 ms a cada fase — o mapa conta a mesma história do
	// painel, no mesmo tempo.
	const progRef = useRef(FASES[0].progress);
	const [prog, setProg] = useState(FASES[0].progress);
	useEffect(() => {
		const alvo = FASES[idx].progress;
		const de = progRef.current;
		const inicio = Date.now();
		let raf = 0;
		const passo = () => {
			const t = Math.min(1, (Date.now() - inicio) / 600);
			const v = de + (alvo - de) * (1 - Math.pow(1 - t, 3));
			progRef.current = v;
			setProg(v);
			if (t < 1) raf = requestAnimationFrame(passo);
		};
		raf = requestAnimationFrame(passo);
		return () => cancelAnimationFrame(raf);
	}, [idx]);

	const avancar = () => {
		if (fase.key === 'naColeta' && !foto) {
			Haptics.notificationAsync(Haptics.NotificationFeedbackType.Warning).catch(() => {});
			alerta.shake();
			return;
		}
		if (fase.key === 'destino') {
			setSheet(true);
			return;
		}
		setIdx((i) => Math.min(i + 1, FASES.length - 1));
	};

	const entregue = useCallback(() => {
		setSheet(false);
		router.replace('/(app)/entregas/recibo');
	}, [router]);

	const naEntrega = idx >= 3;

	return (
		<Screen edges={['top', 'bottom']}>
			<View style={styles.fill}>
				<View>
					<FreteMap height={236} progress={prog} fadeTop />
					<View style={styles.nav}>
						<ScreenHeader compact />
					</View>
				</View>

				<MapSheet style={styles.sheet}>
					<ScrollView
						style={styles.rolagem}
						showsVerticalScrollIndicator={false}
						contentContainerStyle={styles.scroll}
					>
						{/* `key` por fase: a frase de estado remonta e entra de novo — é o
						    crossfade de mudança de estado do §4.5, de graça. */}
						<Enter key={fase.key} index={0}>
							<Kicker>{`Frete ${FRETE.codigo}`}</Kicker>
							<Text style={styles.frase}>{fase.frase}</Text>
							<Text style={[text.caption, styles.mut]}>{fase.sub}</Text>
						</Enter>

						<Enter key={naEntrega ? 'cliente' : 'loja'} index={1} style={styles.contato}>
							<Surface>
								<MechanicRow
									name={naEntrega ? FRETE.cliente : FRETE.loja}
									role={naEntrega ? `Entrega · ${FRETE.clienteEndereco}` : `Coleta · ${FRETE.lojaEndereco}`}
								/>
							</Surface>
						</Enter>

						<Enter index={2} style={styles.linha}>
							<Timeline
								items={ETAPAS.map((e, i) => ({ ...e, state: estado(i, NO_ATUAL[idx]) }))}
							/>
						</Enter>
					</ScrollView>

					<View style={styles.footer}>
						{fase.key === 'naColeta' ? (
							foto ? (
								<View style={styles.fotoOk}>
									<CircleCheck color={colors.success} size={16} strokeWidth={2} />
									<Text style={[text.caption, styles.mut]}>
										Foto da carga enviada · amarração conferida
									</Text>
								</View>
							) : (
								<Animated.View style={{ transform: [{ translateX: alerta.x }] }}>
									<Button
										variant="ghost"
										small
										label="Fotografar carga"
										icon={<Camera color={colors.text} size={16} strokeWidth={1.75} />}
										onPress={() => {
											Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
											setFoto(true);
										}}
										style={styles.fotoBtn}
									/>
								</Animated.View>
							)
						) : null}
						<Button label={fase.cta} onPress={avancar} />
					</View>
				</MapSheet>
			</View>

			<PinSheet visible={sheet} onClose={() => setSheet(false)} onOk={entregue} />
		</Screen>
	);
}

// Confirmação de entrega: quatro caixas e um teclado próprio. PIN errado dá
// um tranco lateral e um haptic de erro — o feedback é físico, não um alerta.
function PinSheet({
	visible,
	onClose,
	onOk,
}: {
	visible: boolean;
	onClose: () => void;
	onOk: () => void;
}) {
	const insets = useSafeAreaInsets();
	const [pin, setPin] = useState('');
	const [erro, setErro] = useState(false);
	const tranco = useShake();

	useEffect(() => {
		if (!visible) {
			setPin('');
			setErro(false);
		}
	}, [visible]);

	useEffect(() => {
		if (pin.length < 4) return;
		if (pin === FRETE.pin) {
			Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
			onOk();
			return;
		}
		Haptics.notificationAsync(Haptics.NotificationFeedbackType.Error).catch(() => {});
		tranco.shake();
		setErro(true);
		const t = setTimeout(() => setPin(''), 280);
		return () => clearTimeout(t);
	}, [pin, onOk, tranco]);

	const digitar = (k: string) => {
		Haptics.selectionAsync().catch(() => {});
		setErro(false);
		if (k === 'del') {
			setPin((p) => p.slice(0, -1));
			return;
		}
		setPin((p) => (p.length >= 4 ? p : p + k));
	};

	return (
		<Modal visible={visible} transparent animationType="slide" onRequestClose={onClose}>
			<Pressable style={styles.backdrop} onPress={onClose} />
			<View style={[styles.pinSheet, { paddingBottom: insets.bottom + spacing.l }]}>
				<View style={styles.grabber} />
				<Text style={[text.title, { color: colors.text }]}>Confirme a entrega</Text>
				<Text style={[text.caption, styles.mut]}>
					Peça a {FRETE.cliente} o PIN de 4 dígitos do frete {FRETE.codigo}.
				</Text>

				<Animated.View style={[styles.caixas, { transform: [{ translateX: tranco.x }] }]}>
					{[0, 1, 2, 3].map((i) => (
						<View
							key={i}
							style={[
								styles.caixa,
								i === pin.length && styles.caixaAtiva,
								erro && styles.caixaErro,
							]}
						>
							<Text style={styles.digito}>{pin[i] ?? ''}</Text>
						</View>
					))}
				</Animated.View>

				<Text style={[text.caption, styles.dica, erro && styles.dicaErro]}>
					{erro ? 'PIN incorreto · confira com o cliente' : 'O cliente recebeu o PIN por WhatsApp'}
				</Text>

				<View style={styles.teclado}>
					{TECLAS.map((k, i) =>
						k === '' ? (
							<View key={`v${i}`} style={styles.tecla} />
						) : (
							<Pressable
								key={k}
								onPress={() => digitar(k)}
								style={({ pressed }) => [styles.tecla, styles.teclaAtiva, pressed && styles.teclaPress]}
							>
								{k === 'del' ? (
									<Delete color={colors.text2} size={20} strokeWidth={1.75} />
								) : (
									<Text style={styles.teclaLabel}>{k}</Text>
								)}
							</Pressable>
						),
					)}
				</View>
			</View>
		</Modal>
	);
}

function useShake() {
	const x = useRef(new Animated.Value(0)).current;
	const shake = useCallback(() => {
		x.setValue(0);
		Animated.sequence([
			Animated.timing(x, { toValue: -9, duration: 55, useNativeDriver: true }),
			Animated.timing(x, { toValue: 9, duration: 55, useNativeDriver: true }),
			Animated.timing(x, { toValue: -6, duration: 55, useNativeDriver: true }),
			Animated.timing(x, { toValue: 0, duration: 70, useNativeDriver: true }),
		]).start();
	}, [x]);
	// Identidade estável: o objeto entra em deps de efeito (o PIN dispara o
	// tranco de dentro de um useEffect) e não pode mudar a cada render.
	return useMemo(() => ({ x, shake }), [x, shake]);
}

const estado = (i: number, atual: number): StepState =>
	i < atual ? 'done' : i === atual ? 'current' : 'upcoming';

const styles = StyleSheet.create({
	fill: { flex: 1 },
	nav: { position: 'absolute', left: 0, right: 0, top: 0, paddingHorizontal: spacing.l },
	sheet: { flex: 1, paddingTop: spacing.l },
	rolagem: { flex: 1 },
	scroll: { paddingBottom: spacing.l },
	frase: {
		fontFamily: fonts.dBold,
		fontSize: 24,
		lineHeight: 28,
		letterSpacing: -0.55,
		color: colors.text,
		marginTop: 8,
	},
	mut: { color: colors.text2, marginTop: 2, fontVariant: ['tabular-nums'] },
	contato: { marginTop: spacing.l },
	linha: { marginTop: spacing.xl },
	footer: {
		gap: spacing.m,
		paddingTop: spacing.m,
		paddingBottom: spacing.m,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
	fotoBtn: { alignSelf: 'stretch' },
	fotoOk: { flexDirection: 'row', alignItems: 'center', gap: spacing.s, paddingVertical: 2 },
	backdrop: { flex: 1, backgroundColor: 'rgba(0,0,0,0.62)' },
	pinSheet: {
		backgroundColor: colors.bg1,
		borderTopLeftRadius: radius.panel,
		borderTopRightRadius: radius.panel,
		borderTopWidth: 1,
		borderColor: colors.line2,
		paddingHorizontal: spacing.l,
		paddingTop: spacing.m,
	},
	grabber: {
		alignSelf: 'center',
		width: 36,
		height: 4,
		borderRadius: 2,
		backgroundColor: colors.s5,
		marginBottom: spacing.l,
	},
	caixas: { flexDirection: 'row', gap: spacing.m, marginTop: spacing.xl },
	caixa: {
		flex: 1,
		height: 68,
		borderRadius: radius.tile,
		borderWidth: 1,
		borderColor: colors.line2,
		backgroundColor: 'rgba(255,255,255,0.04)',
		alignItems: 'center',
		justifyContent: 'center',
	},
	caixaAtiva: { borderColor: colors.line3, backgroundColor: 'rgba(255,255,255,0.06)' },
	caixaErro: { borderColor: colors.dangerBorder },
	digito: {
		fontFamily: fonts.dSemibold,
		fontSize: 26,
		lineHeight: 30,
		color: colors.text,
		fontVariant: ['tabular-nums'],
	},
	dica: { color: colors.text2, marginTop: spacing.m, textAlign: 'center' },
	dicaErro: { color: colors.danger },
	teclado: {
		flexDirection: 'row',
		flexWrap: 'wrap',
		justifyContent: 'space-between',
		rowGap: spacing.s,
		marginTop: spacing.l,
	},
	tecla: { width: '32%', height: 52, alignItems: 'center', justifyContent: 'center' },
	teclaAtiva: {
		borderRadius: radius.input,
		borderWidth: 1,
		borderColor: colors.line1,
		backgroundColor: 'rgba(255,255,255,0.04)',
	},
	teclaPress: { backgroundColor: colors.s3, transform: [{ scale: 0.97 }] },
	teclaLabel: {
		fontFamily: fonts.dMedium,
		fontSize: 21,
		lineHeight: 25,
		color: colors.text,
		fontVariant: ['tabular-nums'],
	},
});
