import * as Haptics from 'expo-haptics';
import { useRouter } from 'expo-router';
import React, { useCallback, useEffect, useRef, useState } from 'react';
import { Animated, Easing, ScrollView, StyleSheet, Text, View } from 'react-native';
import Svg, { Circle } from 'react-native-svg';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { FreteMap } from '../../../components/FreteMap';
import { MapSheet } from '../../../components/MapSheet';
import { Screen } from '../../../components/Screen';
import { FRETE } from '../../../data/frete';
import { colors, fonts, spacing, text } from '../../../theme';

const SEGUNDOS = 20;
const RING = 64;
const RAIO = 27;
const VOLTA = 2 * Math.PI * RAIO;
const AnimatedCircle = Animated.createAnimatedComponent(Circle);

// E3 · Oferta (20 s).
//
// Premium+: a oferta é uma decisão de 3 segundos, então o herói é o dinheiro
// que entra no bolso — o repasse em display 40pt, tabular, uma vez só. O
// P11: o entregador vê SÓ o repasse — nunca o total da loja nem a % da plataforma
// fazer conta. Os dados vêm em pares label/valor com hairline, na mesma
// gramática do Orçamento. Amarelos: o anel e o "Aceitar". O mapa fica
// escurecido a 55% e com a rota apagada — ele é contexto, não protagonista.
export default function Oferta() {
	const router = useRouter();
	const [expirada, setExpirada] = useState(false);

	const expirar = useCallback(() => setExpirada(true), []);

	// Expirou: um aviso curto e a tela se retira sozinha — sem diálogo, sem
	// botão para dispensar o que já passou.
	useEffect(() => {
		if (!expirada) return;
		Haptics.notificationAsync(Haptics.NotificationFeedbackType.Warning).catch(() => {});
		const t = setTimeout(() => router.back(), 1100);
		return () => clearTimeout(t);
	}, [expirada, router]);

	const aceitar = () => {
		Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
		router.replace('/(app)/entregas/ativo');
	};

	return (
		<Screen edges={['top', 'bottom']}>
			<View style={styles.fill}>
				<FreteMap height={200} progress={0} dim={0.55} fadeTop />

				<MapSheet style={styles.sheet}>
					<ScrollView
						style={styles.rolagem}
						showsVerticalScrollIndicator={false}
						contentContainerStyle={styles.scroll}
					>
						<Enter index={0} style={styles.head}>
							<View style={{ flex: 1 }}>
								<Text style={[text.kicker, styles.kicker]}>
									{expirada ? 'Oferta expirada' : 'Nova oferta'}
								</Text>
								<Text style={[text.title, styles.loja]}>{FRETE.loja}</Text>
								<Text style={[text.caption, styles.mut]}>Jd. Esplanada · coleta imediata</Text>
							</View>
							<Anel segundos={SEGUNDOS} onExpirar={expirar} parado={expirada} />
						</Enter>

						<Enter index={1} style={styles.hero}>
							<Text style={[styles.repasse, expirada && styles.apagado]}>{FRETE.repasse}</Text>
							<Text style={[text.caption, styles.mut]}>
								seu repasse · cai na próxima terça
							</Text>
						</Enter>

						<Enter index={2} style={styles.bloco}>
							<Linha label="Até a coleta" value={FRETE.ateColeta} />
							<Linha label="Rota total" value={FRETE.rotaTotal} />
							<Linha label="Coleta" value={FRETE.loja} detail={FRETE.lojaEndereco} />
							<Linha label="Entrega" value={FRETE.cliente} detail={FRETE.clienteEndereco} />
							<Linha
								label="Carga"
								value={FRETE.cargaCurta}
								detail={`valor declarado ${FRETE.valorDeclarado}`}
								last
							/>
						</Enter>
					</ScrollView>

					<View style={styles.footer}>
						{expirada ? (
							<Text style={[text.captionMedium, styles.expirou]}>
								Oferta expirada · voltando para o modo online
							</Text>
						) : (
							<>
								<Button label="Aceitar" style={{ flex: 1 }} onPress={aceitar} />
								<Button variant="text" label="Recusar" onPress={() => router.back()} />
							</>
						)}
					</View>
				</MapSheet>
			</View>
		</Screen>
	);
}

// Anel de 20 s: o traço some no sentido horário (dashoffset) e o numeral cai
// de segundo em segundo. Duas fontes, um relógio só.
function Anel({
	segundos,
	onExpirar,
	parado,
}: {
	segundos: number;
	onExpirar: () => void;
	parado?: boolean;
}) {
	const [resta, setResta] = useState(segundos);
	const dash = useRef(new Animated.Value(0)).current;

	useEffect(() => {
		Animated.timing(dash, {
			toValue: VOLTA,
			duration: segundos * 1000,
			easing: Easing.linear,
			useNativeDriver: false,
		}).start();
		const tick = setInterval(() => setResta((s) => (s > 0 ? s - 1 : 0)), 1000);
		const fim = setTimeout(onExpirar, segundos * 1000);
		return () => {
			clearInterval(tick);
			clearTimeout(fim);
		};
	}, [dash, segundos, onExpirar]);

	return (
		<View style={{ width: RING, height: RING, opacity: parado ? 0.3 : 1 }}>
			<Svg width={RING} height={RING}>
				<Circle
					cx={RING / 2}
					cy={RING / 2}
					r={RAIO}
					stroke={colors.yellowA10}
					strokeWidth={3}
					fill="none"
				/>
				<AnimatedCircle
					cx={RING / 2}
					cy={RING / 2}
					r={RAIO}
					stroke={colors.yellow}
					strokeWidth={3}
					strokeLinecap="round"
					fill="none"
					rotation={-90}
					originX={RING / 2}
					originY={RING / 2}
					strokeDasharray={`${VOLTA} ${VOLTA}`}
					strokeDashoffset={dash}
				/>
			</Svg>
			<View style={[StyleSheet.absoluteFill, styles.anelCentro]}>
				<Text style={styles.anelNum}>{resta}</Text>
				<Text style={[text.micro, { color: colors.text3, marginTop: -3 }]}>s</Text>
			</View>
		</View>
	);
}

function Linha({
	label,
	value,
	detail,
	last,
}: {
	label: string;
	value: string;
	detail?: string;
	last?: boolean;
}) {
	return (
		<View style={[styles.linha, !last && styles.sep]}>
			<Text style={[text.caption, styles.linhaLabel]}>{label}</Text>
			<View style={styles.linhaCol}>
				<Text style={[text.bodyMedium, styles.linhaValor]}>{value}</Text>
				{detail ? <Text style={[text.caption, styles.mut]}>{detail}</Text> : null}
			</View>
		</View>
	);
}

const styles = StyleSheet.create({
	fill: { flex: 1 },
	sheet: { flex: 1, paddingTop: spacing.l },
	rolagem: { flex: 1 },
	scroll: { paddingBottom: spacing.l },
	head: { flexDirection: 'row', alignItems: 'center', gap: spacing.l },
	kicker: { color: colors.text2 },
	loja: { color: colors.text, marginTop: 6 },
	mut: { color: colors.text2, fontVariant: ['tabular-nums'] },
	anelCentro: { alignItems: 'center', justifyContent: 'center' },
	anelNum: {
		fontFamily: fonts.dSemibold,
		fontSize: 19,
		lineHeight: 22,
		color: colors.text,
		fontVariant: ['tabular-nums'],
	},
	hero: { marginTop: spacing.xl },
	repasse: {
		fontFamily: fonts.dBold,
		fontSize: 40,
		lineHeight: 44,
		letterSpacing: -1.6,
		color: colors.text,
		fontVariant: ['tabular-nums'],
	},
	apagado: { color: colors.text3 },
	bloco: { marginTop: spacing.xl },
	linha: { flexDirection: 'row', alignItems: 'flex-start', gap: spacing.l, paddingVertical: 13 },
	sep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	linhaLabel: { color: colors.text2, width: 96, paddingTop: 2 },
	linhaCol: { flex: 1, gap: 1 },
	linhaValor: { color: colors.text, fontVariant: ['tabular-nums'] },
	footer: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.s,
		paddingTop: spacing.m,
		paddingBottom: spacing.m,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
		minHeight: 56,
	},
	expirou: { color: colors.text2, flex: 1, textAlign: 'center' },
});
