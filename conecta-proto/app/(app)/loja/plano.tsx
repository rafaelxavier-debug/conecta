import { useLocalSearchParams, useRouter } from 'expo-router';
import { Check, Minus } from 'lucide-react-native';
import React, { useState } from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Segmented } from '../../../components/Segmented';
import { Kicker } from '../../../components/StatusWord';
import { Timeline } from '../../../components/Timeline';
import { brl, PLANOS, SEGURADORA } from '../../../data/loja';
import { colors, spacing, text } from '../../../theme';

// L7 · Detalhe do plano (GoPay Coverage/Exception/Claim): coberturas em
// linhas hairline com check verde, franquia em valores tabulares e o
// acionamento como Timeline — o sinistro contado como uma jornada. Amarelos:
// CTA (+ o nó da Timeline quando a aba Acionamento está visível).
export default function PlanoDetalhe() {
	const router = useRouter();
	const params = useLocalSearchParams<{ id?: string }>();
	const [aba, setAba] = useState('Coberturas');

	const plano = PLANOS.find((p) => p.id === String(params.id ?? ''));

	if (!plano) {
		return (
			<Screen>
				<View style={styles.content}>
					<ScreenHeader compact />
					<Text style={[text.body, { color: colors.text2 }]}>Plano não encontrado.</Text>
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
					<ScreenHeader compact />

					<Enter index={0}>
						<Kicker>{SEGURADORA.nome}</Kicker>
						<Text style={[text.display, styles.nome]}>{`Plano ${plano.nome}`}</Text>
						<View style={styles.precoRow}>
							<Text style={[text.numeral, { color: colors.text }]}>{brl(plano.preco)}</Text>
							<Text style={[text.caption, { color: colors.text2 }]}>/mês · vigência de 12 meses</Text>
						</View>
					</Enter>

					<Enter index={1} style={styles.abas}>
						<Segmented
							options={['Coberturas', 'Franquia', 'Acionamento']}
							value={aba}
							onChange={setAba}
						/>
					</Enter>

					<Enter key={aba} index={0} style={styles.corpo}>
						{aba === 'Coberturas' ? (
							<>
								{plano.coberturas.map((c, i) => (
									<View
										key={c.label}
										style={[styles.linha, i < plano.coberturas.length - 1 && styles.sep]}
									>
										<Check color={colors.success} size={16} strokeWidth={2.25} />
										<View style={styles.linhaTextos}>
											<Text style={[text.bodyMedium, { color: colors.text }]}>{c.label}</Text>
											{c.detail ? <Text style={[text.caption, styles.mut]}>{c.detail}</Text> : null}
										</View>
									</View>
								))}
								<Kicker style={styles.naoCobre}>Não cobre</Kicker>
								{plano.excecoes.map((e, i) => (
									<View key={e} style={[styles.linha, i < plano.excecoes.length - 1 && styles.sep]}>
										<Minus color={colors.text3} size={16} strokeWidth={2} />
										<Text style={[text.body, { color: colors.text2, flex: 1 }]}>{e}</Text>
									</View>
								))}
							</>
						) : aba === 'Franquia' ? (
							plano.franquia.map((f, i) => (
								<View key={f.label} style={[styles.linha, i < plano.franquia.length - 1 && styles.sep]}>
									<Text style={[text.bodyMedium, { color: colors.text, flex: 1 }]}>{f.label}</Text>
									<Text style={[text.numeralSm, { color: colors.text }]}>{f.value}</Text>
								</View>
							))
						) : (
							<Timeline
								items={plano.acionamento.map((a, i) => ({
									title: a.title,
									caption: a.caption,
									state: i === 0 ? 'current' : 'upcoming',
								}))}
							/>
						)}
					</Enter>

					<Enter index={2} style={styles.susep}>
						<Text style={[text.micro, { color: colors.text3 }]}>
							{`${SEGURADORA.nome} · ${SEGURADORA.susep}`}
						</Text>
					</Enter>
				</ScrollView>

				<View style={styles.footer}>
					<Button
						label={`Contratar · ${brl(plano.preco)}/mês`}
						onPress={() => router.push(`/(app)/loja/checkout?plano=${plano.id}`)}
					/>
				</View>
			</View>
		</Screen>
	);
}

const styles = StyleSheet.create({
	fill: { flex: 1 },
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.l },
	nome: { color: colors.text, marginTop: 6 },
	precoRow: { flexDirection: 'row', alignItems: 'baseline', gap: 6, marginTop: spacing.s },
	abas: { marginTop: spacing.l },
	corpo: { marginTop: spacing.m },
	linha: { flexDirection: 'row', alignItems: 'center', gap: spacing.m, paddingVertical: spacing.m },
	linhaTextos: { flex: 1, gap: 1 },
	sep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	mut: { color: colors.text2, marginTop: 1, fontVariant: ['tabular-nums'] },
	naoCobre: { marginTop: spacing.l, marginBottom: 2 },
	susep: { marginTop: spacing.xl },
	footer: {
		paddingHorizontal: spacing.l,
		paddingTop: spacing.m,
		paddingBottom: spacing.s,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
});
