import React from 'react';
import { ScrollView, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import Svg, { Line, Rect } from 'react-native-svg';
import { Enter } from '../../../components/Enter';
import { ListRow } from '../../../components/ListRow';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Kicker } from '../../../components/StatusWord';
import { FRETE, FRETES_RECENTES, REPASSES, SEMANA } from '../../../data/frete';
import { colors, fonts, spacing, text } from '../../../theme';

const ALTURA = 118;
const TOPO = 24; // espaço para o rótulo do dia de hoje sobre a barra

// E6 · Ganhos.
//
// Premium+: um herói (a semana), um gráfico sem eixo, sem grade e sem legenda
// — só as barras, a linha de base em hairline e o dia de hoje em amarelo. Os
// outros seis dias são `s3`: a cor não decora, ela aponta. Tudo tabular.
export default function Ganhos() {
	const { width } = useWindowDimensions();
	const larguraGrafico = width - spacing.l * 2;
	const colunas = SEMANA.dias.length;
	const colW = larguraGrafico / colunas;
	const barW = Math.min(30, colW - 14);
	const maximo = Math.max(...SEMANA.dias.map((d) => d.valor));

	return (
		<Screen edges={['top', 'bottom']}>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader kicker="Conecta Fretes" title="Ganhos" />

				<Enter index={0}>
					<Text style={styles.hero}>{SEMANA.total}</Text>
					<Text style={[text.caption, styles.mut]}>{SEMANA.periodo}</Text>
				</Enter>

				<Enter index={1} style={styles.grafico}>
					<View>
						<Svg width={larguraGrafico} height={TOPO + ALTURA + 1}>
							{SEMANA.dias.map((d, i) => {
								const h = d.valor === 0 ? 3 : Math.max(6, (d.valor / maximo) * ALTURA);
								const hoje = i === SEMANA.hoje;
								return (
									<Rect
										key={`${d.dia}${i}`}
										x={i * colW + (colW - barW) / 2}
										y={TOPO + ALTURA - h}
										width={barW}
										height={h}
										rx={6}
										fill={hoje ? colors.yellow : colors.s3}
									/>
								);
							})}
							<Line
								x1={0}
								y1={TOPO + ALTURA + 0.5}
								x2={larguraGrafico}
								y2={TOPO + ALTURA + 0.5}
								stroke={colors.line1}
								strokeWidth={1}
							/>
						</Svg>
						<Text
							numberOfLines={1}
							style={[text.micro, styles.hojeLabel, { left: SEMANA.hoje * colW, width: colW }]}
						>
							{SEMANA.hojeLabel}
						</Text>
					</View>
					<View style={styles.dias}>
						{SEMANA.dias.map((d, i) => (
							<Text
								key={`l${d.dia}${i}`}
								style={[
									text.micro,
									{ width: colW, textAlign: 'center', color: i === SEMANA.hoje ? colors.text : colors.text3 },
								]}
							>
								{d.dia}
							</Text>
						))}
					</View>
				</Enter>

				<Enter index={2} style={styles.bloco}>
					<Kicker style={styles.kicker}>Fretes recentes</Kicker>
					{FRETES_RECENTES.map((f, i) => (
						<ListRow
							key={f.codigo}
							title={f.rota}
							subtitle={`${f.codigo} · ${f.quando}`}
							trailing={<Text style={[text.numeralSm, styles.valor]}>{f.valor}</Text>}
							last={i === FRETES_RECENTES.length - 1}
						/>
					))}
				</Enter>

				<Enter index={3} style={styles.bloco}>
					<Kicker style={styles.kicker}>Repasses</Kicker>
					<ListRow
						title="Próximo repasse"
						subtitle={`${FRETE.repasseDia} · ${FRETE.pix}`}
						trailing={<Text style={[text.numeralSm, styles.valor]}>{SEMANA.total}</Text>}
					/>
					{REPASSES.map((r, i) => (
						<ListRow
							key={r.dia}
							title={r.dia}
							subtitle={r.detalhe}
							trailing={<Text style={[text.numeralSm, styles.valorPago]}>{r.valor}</Text>}
							last={i === REPASSES.length - 1}
						/>
					))}
				</Enter>
			</ScrollView>
		</Screen>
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
	grafico: { marginTop: spacing.xl },
	hojeLabel: { position: 'absolute', top: 2, textAlign: 'center', color: colors.text },
	dias: { flexDirection: 'row', marginTop: spacing.s },
	bloco: { marginTop: spacing.xxl },
	kicker: { marginBottom: spacing.s },
	valor: { color: colors.text },
	valorPago: { color: colors.text2 },
});
