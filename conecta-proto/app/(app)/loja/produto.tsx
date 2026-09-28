import * as Haptics from 'expo-haptics';
import { useLocalSearchParams, useRouter } from 'expo-router';
import { Check } from 'lucide-react-native';
import React, { useState } from 'react';
import { ScrollView, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { ProductStage } from '../../../components/ProductStage';
import { QtyStepper } from '../../../components/QtyStepper';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { StatRow } from '../../../components/StatRow';
import { Kicker } from '../../../components/StatusWord';
import { alterarQtd, brl, CATEGORIAS, IMAGENS, PRODUTOS, qtdTotal } from '../../../data/loja';
import { colors, spacing, text } from '../../../theme';

// L2 · PDP (GOAT): o render pousa no canvas, o nome é o herói, os dados de
// compra viram um StatRow (hairlines, não tiles) e o rodapé fixo faz a conta
// na frente do cliente. Um amarelo só — o CTA; depois do add, nenhum.
export default function ProdutoDetalhe() {
	const router = useRouter();
	const params = useLocalSearchParams<{ id?: string }>();
	const { width } = useWindowDimensions();

	const p = PRODUTOS.find((x) => x.id === String(params.id ?? ''));
	const [qtd, setQtdRaw] = useState(1);
	const [adicionado, setAdicionado] = useState(false);

	if (!p) {
		return (
			<Screen>
				<View style={styles.content}>
					<ScreenHeader compact />
					<Text style={[text.body, { color: colors.text2 }]}>Produto não encontrado.</Text>
				</View>
			</Screen>
		);
	}

	const categoria = CATEGORIAS.find((c) => c.id === p.categoria)?.label ?? '';
	const compat = p.compat.startsWith('CPx') ? 'Compatível com a sua CPx' : p.compat;

	const setQtd = (v: number) => {
		setQtdRaw(v);
		setAdicionado(false);
	};

	const adicionar = () => {
		alterarQtd(p.id, qtd);
		Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
		setAdicionado(true);
	};

	return (
		<Screen edges={['top', 'bottom']}>
			<View style={styles.fill}>
				<ScrollView
					style={styles.fill}
					contentContainerStyle={styles.content}
					showsVerticalScrollIndicator={false}
				>
					<ScreenHeader compact />

					<Enter index={0}>
						<ProductStage
							source={IMAGENS[p.id] ?? null}
							width={Math.round((width - spacing.l * 2) * 0.68)}
							Fallback={p.Icone}
							style={styles.stage}
						/>
					</Enter>

					<Enter index={1}>
						<Kicker>{`Loja · ${categoria}`}</Kicker>
						<Text style={[text.display, styles.nome]}>{p.nome}</Text>
						<View style={styles.compat}>
							<Check color={colors.success} size={16} strokeWidth={2.25} />
							<Text style={[text.captionMedium, { color: colors.success }]}>{compat}</Text>
						</View>
					</Enter>

					<Enter index={2} style={styles.preco}>
						<Text style={[text.numeral, { color: colors.text }]}>{brl(p.preco)}</Text>
						<Text style={[text.caption, styles.mut]}>{`10x de ${brl(p.preco / 10)} sem juros`}</Text>
					</Enter>

					<Enter index={3} style={styles.stats}>
						<StatRow
							stats={[
								{ label: 'Entrega', value: p.entrega },
								{ label: 'Estoque', value: p.estoque },
								{ label: 'Garantia', value: p.garantia },
							]}
						/>
					</Enter>

					<Enter index={4} style={styles.descricao}>
						<Text style={[text.body, { color: colors.text2 }]}>{p.descricao}</Text>
					</Enter>

					<Enter index={5} style={styles.qtd}>
						<Kicker>Quantidade</Kicker>
						<QtyStepper value={qtd} onChange={setQtd} />
					</Enter>
				</ScrollView>

				<View style={styles.footer}>
					<View>
						<Text style={[text.caption, { color: colors.text3 }]}>Total</Text>
						<Text style={[text.numeral, { color: colors.text }]}>{brl(p.preco * qtd)}</Text>
					</View>
					{adicionado ? (
						<Button
							variant="neutral"
							label={`Ver sacola · ${qtdTotal()}`}
							onPress={() => router.push('/(app)/loja/sacola')}
							style={styles.cta}
						/>
					) : (
						<Button label="Adicionar à sacola" onPress={adicionar} style={styles.cta} />
					)}
				</View>
			</View>
		</Screen>
	);
}

const styles = StyleSheet.create({
	fill: { flex: 1 },
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.l },
	stage: { alignSelf: 'center', marginBottom: spacing.s },
	nome: { color: colors.text, marginTop: 6 },
	compat: { flexDirection: 'row', alignItems: 'center', gap: 6, marginTop: spacing.s },
	preco: { marginTop: spacing.l },
	mut: { color: colors.text2, marginTop: 2, fontVariant: ['tabular-nums'] },
	stats: { marginTop: spacing.xl },
	descricao: { marginTop: spacing.xl },
	qtd: { marginTop: spacing.xl, gap: spacing.m },
	footer: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.l,
		paddingHorizontal: spacing.l,
		paddingTop: spacing.m,
		paddingBottom: spacing.s,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
	cta: { flex: 1 },
});
