import * as Haptics from 'expo-haptics';
import { useRouter } from 'expo-router';
import { Star } from 'lucide-react-native';
import React, { useEffect, useState } from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import Svg, { Line } from 'react-native-svg';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Kicker } from '../../../components/StatusWord';
import { Surface } from '../../../components/Surface';
import { driver, FRETE, TARIFA } from '../../../data/frete';
import { colors, fonts, radius, spacing, text } from '../../../theme';

const TAGS = ['Carga pronta', 'Endereço certo'];

// E5 · Recibo.
//
// Premium+ (Posh "Total Due"): o número aparece UMA vez, grande — e o número
// que importa para o entregador é o repasse, não o total do frete. O bloco de
// tarifa fecha na conta exata e é serrilhado como um ticket: a régua tracejada
// com dois entalhes é a única "decoração" da tela, e ela existe para dizer
// "isto é um comprovante". Sem urgência → CTA branco; o amarelo fica todo nas
// estrelas, que são o único dado que o entregador ainda pode mudar.
export default function Recibo() {
	const router = useRouter();
	const [nota, setNota] = useState(5);
	const [tags, setTags] = useState<string[]>([TAGS[0]]);

	// Frete entregue: o entregador volta para o modo offline. Vale para o CTA e
	// para o gesto de voltar.
	useEffect(() => {
		driver.online = false;
	}, []);

	const alternar = (tag: string) => {
		Haptics.selectionAsync().catch(() => {});
		setTags((t) => (t.includes(tag) ? t.filter((x) => x !== tag) : [...t, tag]));
	};

	const concluir = () => {
		Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
		// Volta para o topo da Stack do módulo (o modo online). O fallback cobre
		// quem chegou aqui por deep link, sem pilha para desempilhar.
		if (router.canDismiss()) router.dismissAll();
		else router.replace('/(app)/entregas');
	};

	return (
		<Screen edges={['top', 'bottom']}>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader kicker={`Frete ${FRETE.codigo}`} title="Entrega concluída" />

				<Enter index={0}>
					<Text style={styles.hero}>{FRETE.repasse}</Text>
					<Text style={[text.caption, styles.mut]}>
						seu repasse · cai na sua conta {FRETE.repasseDia} · {FRETE.pix}
					</Text>
				</Enter>

				<Enter index={1} style={styles.bloco}>
					<Surface padding={0}>
						{TARIFA.map((l) => (
							<View key={l.label} style={[styles.linha, styles.sep]}>
								<View style={{ flex: 1 }}>
									<Text style={[text.bodyMedium, { color: colors.text }]}>{l.label}</Text>
									{l.detail ? (
										<Text style={[text.caption, styles.mut]}>{l.detail}</Text>
									) : null}
								</View>
								<Text
									style={[text.numeralSm, styles.valor, l.muted && { color: colors.text3 }]}
								>
									{l.value}
								</Text>
							</View>
						))}

						<Serrilha />

						<View style={styles.linha}>
							<Text style={[text.bodyMedium, { color: colors.text2, flex: 1 }]}>Total do frete</Text>
							<Text style={[text.numeralSm, styles.valor]}>{FRETE.total}</Text>
						</View>
						<View style={[styles.linha, styles.ultima]}>
							<Text style={[text.bodyMedium, { color: colors.text2, flex: 1 }]}>
								Taxa Conecta · 20%
							</Text>
							<Text style={[text.numeralSm, styles.valor, { color: colors.text3 }]}>
								− {FRETE.taxa}
							</Text>
						</View>
					</Surface>
				</Enter>

				<Enter index={2} style={styles.avaliar}>
					<Kicker>{`Como foi a ${FRETE.loja}?`}</Kicker>
					<View style={styles.estrelas}>
						{[1, 2, 3, 4, 5].map((n) => (
							<Pressable
								key={n}
								hitSlop={6}
								onPress={() => {
									Haptics.selectionAsync().catch(() => {});
									setNota(n);
								}}
							>
								<Star
									size={28}
									strokeWidth={1.5}
									color={n <= nota ? colors.yellow : colors.s5}
									fill={n <= nota ? colors.yellow : 'transparent'}
								/>
							</Pressable>
						))}
					</View>
					<View style={styles.tags}>
						{TAGS.map((tag) => {
							const on = tags.includes(tag);
							return (
								<Pressable
									key={tag}
									onPress={() => alternar(tag)}
									style={[styles.tag, on && styles.tagOn]}
								>
									<Text style={[text.captionMedium, { color: on ? colors.text : colors.text2 }]}>
										{tag}
									</Text>
								</Pressable>
							);
						})}
					</View>
				</Enter>

				<Enter index={3} style={styles.footer}>
					<Button variant="neutral" label="Concluir" onPress={concluir} />
				</Enter>
			</ScrollView>
		</Screen>
	);
}

// Régua serrilhada: os dois entalhes são círculos na cor do canvas mordendo a
// borda do `Surface` (que tem overflow hidden) — o corte de um comprovante.
function Serrilha() {
	return (
		<View style={styles.serrilha}>
			<View style={[styles.entalhe, { left: -9 }]} />
			<Svg width="100%" height={2}>
				<Line
					x1="0"
					y1="1"
					x2="100%"
					y2="1"
					stroke={colors.line3}
					strokeWidth={1}
					strokeDasharray="3 6"
				/>
			</Svg>
			<View style={[styles.entalhe, { right: -9 }]} />
		</View>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.xxl },
	hero: {
		fontFamily: fonts.dBold,
		fontSize: 40,
		lineHeight: 44,
		letterSpacing: -1.6,
		color: colors.text,
		fontVariant: ['tabular-nums'],
		marginTop: -spacing.s,
	},
	mut: { color: colors.text2, marginTop: 4, fontVariant: ['tabular-nums'] },
	bloco: { marginTop: spacing.xl },
	linha: { flexDirection: 'row', alignItems: 'center', paddingVertical: 13, paddingHorizontal: 18 },
	sep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	ultima: { paddingBottom: 16 },
	valor: { color: colors.text, width: 104, textAlign: 'right' },
	serrilha: { justifyContent: 'center', paddingHorizontal: 18, paddingVertical: 10 },
	entalhe: {
		position: 'absolute',
		top: 2, // altura da régua = 10 + 2 + 10 → centro em 11
		width: 18,
		height: 18,
		borderRadius: radius.pill,
		backgroundColor: colors.bg0,
	},
	avaliar: { marginTop: spacing.xxl },
	estrelas: { flexDirection: 'row', gap: spacing.m, marginTop: spacing.m },
	tags: { flexDirection: 'row', flexWrap: 'wrap', gap: spacing.s, marginTop: spacing.l },
	tag: {
		borderRadius: radius.pill,
		borderWidth: 1,
		borderColor: colors.line1,
		paddingHorizontal: 14,
		paddingVertical: 9,
	},
	tagOn: { borderColor: colors.line3, backgroundColor: 'rgba(255,255,255,0.06)' },
	footer: { marginTop: spacing.xxl },
});
