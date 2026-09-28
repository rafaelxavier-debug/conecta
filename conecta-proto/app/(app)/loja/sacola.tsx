import { useFocusEffect, useRouter } from 'expo-router';
import { ShoppingBag } from 'lucide-react-native';
import { Image } from 'expo-image';
import React, { useCallback, useState } from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { QtyStepper } from '../../../components/QtyStepper';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { alterarQtd, brl, IMAGENS, PRODUTOS, sacola, subtotal } from '../../../data/loja';
import { colors, spacing, text } from '../../../theme';

// L3 · Sacola (folha): itens em linhas hairline — regra 5 da D02, nada de um
// card por item. A sacola vive fora do React (data/loja.ts); o tick local
// re-renderiza após cada mudança. Um amarelo — o CTA do checkout.
export default function Sacola() {
	const router = useRouter();
	const [, setTick] = useState(0);

	useFocusEffect(
		useCallback(() => {
			setTick((t) => t + 1);
		}, []),
	);

	const itens = sacola.itens
		.map((i) => ({ ...i, produto: PRODUTOS.find((p) => p.id === i.id) }))
		.filter((i) => i.produto != null);

	const mudar = (id: string, delta: number) => {
		alterarQtd(id, delta);
		setTick((t) => t + 1);
	};

	if (!itens.length) {
		return (
			<Screen edges={['top', 'bottom']}>
				<View style={styles.content}>
					<ScreenHeader kicker="MotoChefe SJC" title="Sacola" />
					<View style={styles.vazio}>
						<ShoppingBag color={colors.text4} size={40} strokeWidth={1.25} />
						<Text style={[text.heading, styles.vazioTitulo]}>Sua sacola está vazia</Text>
						<Text style={[text.caption, { color: colors.text2 }]}>
							As peças que você adicionar aparecem aqui.
						</Text>
						<Button variant="ghost" small label="Ver produtos" onPress={() => router.back()} style={styles.vazioBtn} />
					</View>
				</View>
			</Screen>
		);
	}

	return (
		<Screen edges={['top', 'bottom']}>
			<View style={styles.fill}>
				<ScrollView
					style={styles.fill}
					contentContainerStyle={styles.content}
					showsVerticalScrollIndicator={false}
				>
					<ScreenHeader kicker="MotoChefe SJC" title="Sacola" />

					<Enter index={0}>
						{itens.map((item, idx) => {
							const p = item.produto!;
							const img = IMAGENS[p.id];
							const Icone = p.Icone;
							return (
								<View key={p.id} style={[styles.item, idx < itens.length - 1 && styles.sep]}>
									<View style={styles.thumb}>
										{img != null ? (
											<Image source={img} contentFit="contain" style={styles.thumbImg} />
										) : (
											<Icone color={colors.text3} size={22} strokeWidth={1.25} />
										)}
									</View>
									<View style={styles.itemTextos}>
										<Text style={[text.bodyMedium, { color: colors.text }]} numberOfLines={1}>
											{p.nome}
										</Text>
										<Text style={[text.caption, styles.mut]}>{`${brl(p.preco)} · un`}</Text>
									</View>
									<QtyStepper
										small
										min={0}
										value={item.qtd}
										onChange={(v) => mudar(p.id, v - item.qtd)}
									/>
								</View>
							);
						})}
					</Enter>

					<Enter index={1} style={styles.subtotal}>
						<View style={styles.subtotalRow}>
							<Text style={[text.bodyMedium, { color: colors.text2 }]}>Subtotal</Text>
							<Text style={[text.numeralSm, { color: colors.text }]}>{brl(subtotal())}</Text>
						</View>
						<Text style={[text.caption, { color: colors.text3 }]}>
							Entrega calculada no checkout.
						</Text>
					</Enter>
				</ScrollView>

				<View style={styles.footer}>
					<View>
						<Text style={[text.caption, { color: colors.text3 }]}>Total parcial</Text>
						<Text style={[text.numeral, { color: colors.text }]}>{brl(subtotal())}</Text>
					</View>
					<Button
						label="Ir para o checkout"
						onPress={() => router.push('/(app)/loja/checkout')}
						style={styles.cta}
					/>
				</View>
			</View>
		</Screen>
	);
}

const styles = StyleSheet.create({
	fill: { flex: 1 },
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.l },
	vazio: { alignItems: 'center', gap: spacing.s, paddingVertical: spacing.xxl * 2 },
	vazioTitulo: { color: colors.text, marginTop: spacing.s },
	vazioBtn: { marginTop: spacing.l },
	item: { flexDirection: 'row', alignItems: 'center', gap: spacing.m, paddingVertical: spacing.m },
	sep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	thumb: {
		width: 56,
		height: 56,
		borderRadius: 8,
		backgroundColor: colors.s2,
		borderWidth: 1,
		borderColor: colors.line1,
		alignItems: 'center',
		justifyContent: 'center',
	},
	thumbImg: { width: '78%', height: '78%' },
	itemTextos: { flex: 1, gap: 2 },
	mut: { color: colors.text2, fontVariant: ['tabular-nums'] },
	subtotal: { marginTop: spacing.l, gap: 4 },
	subtotalRow: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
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
