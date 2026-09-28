import * as Haptics from 'expo-haptics';
import { useLocalSearchParams, useRouter } from 'expo-router';
import { CreditCard } from 'lucide-react-native';
import React, { useState } from 'react';
import {
	KeyboardAvoidingView,
	Platform,
	Pressable,
	ScrollView,
	StyleSheet,
	Text,
	TextInput,
	View,
} from 'react-native';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Segmented } from '../../../components/Segmented';
import { StatusPill } from '../../../components/StatusPill';
import { Kicker } from '../../../components/StatusWord';
import { Surface } from '../../../components/Surface';
import {
	brl,
	CARTAO,
	ENDERECO,
	ENTREGAS,
	EntregaId,
	LinhaResumo,
	MOTO,
	PLANOS,
	qtdTotal,
	sacola,
	seguro,
	subtotal,
	ultimoPedido,
	VENDEDORES,
} from '../../../data/loja';
import { colors, radius, spacing, text } from '../../../theme';

// L4 · Checkout (GOAT Order Review): a compra INTEIRA revisada em uma tela —
// sem wizard. A mesma tela fecha peças e seguro (param `plano`); muda o bloco
// do topo e o resumo, nunca a espinha (pagamento, código do vendedor, CTA).
//
// O código do vendedor é a atribuição de comissão: valida contra a lista mock
// e confirma o NOME — quem vendeu leva. Amarelos: radio da entrega + CTA.
export default function Checkout() {
	const router = useRouter();
	const params = useLocalSearchParams<{ plano?: string }>();

	const plano = PLANOS.find((p) => p.id === String(params.plano ?? ''));
	const modoSeguro = plano != null;

	const [entregaId, setEntregaId] = useState<EntregaId>('padrao');
	const [pagamento, setPagamento] = useState('Pix');
	const [codigo, setCodigo] = useState('');
	const [vendedor, setVendedor] = useState<(typeof VENDEDORES)[number] | null>(null);
	const [codigoErro, setCodigoErro] = useState(false);
	const [pagando, setPagando] = useState(false);

	const opcao = ENTREGAS.find((e) => e.id === entregaId)!;
	const itens = qtdTotal();
	const sub = subtotal();
	const total = modoSeguro ? plano.preco : sub + opcao.preco;

	// Deep link com sacola vazia: não há o que revisar.
	if (!modoSeguro && itens === 0) {
		return (
			<Screen>
				<View style={styles.content}>
					<ScreenHeader kicker="Checkout" title="Revise seu pedido" />
					<Text style={[text.body, { color: colors.text2 }]}>Sua sacola está vazia.</Text>
				</View>
			</Screen>
		);
	}

	const linhas: LinhaResumo[] = modoSeguro
		? [
				{ label: 'Mensalidade', detail: `Plano ${plano.nome}`, value: brl(plano.preco) },
				{ label: 'Vigência', detail: 'renovação mensal automática', value: '12 meses', muted: true },
			]
		: [
				{ label: 'Subtotal', detail: `${itens} ${itens > 1 ? 'itens' : 'item'}`, value: brl(sub) },
				{ label: 'Entrega', detail: `${opcao.label} · ${opcao.prazo}`, value: brl(opcao.preco) },
			];
	const totalLabel = modoSeguro ? 'Hoje' : 'Total';

	const aplicarCodigo = () => {
		const v = VENDEDORES.find((x) => x.codigo === codigo.trim().toUpperCase());
		if (v) {
			Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
			setVendedor(v);
			setCodigoErro(false);
		} else {
			Haptics.notificationAsync(Haptics.NotificationFeedbackType.Error).catch(() => {});
			setCodigoErro(true);
		}
	};

	const pagar = () => {
		if (pagando) return;
		setPagando(true);
		setTimeout(() => {
			ultimoPedido.tipo = modoSeguro ? 'seguro' : 'pecas';
			ultimoPedido.numero = modoSeguro ? 'Proposta 8821-4' : 'Pedido MC-2608-113';
			ultimoPedido.pagamento = pagamento === 'Pix' ? 'pix' : 'cartao';
			ultimoPedido.linhas = vendedor
				? [
						...linhas,
						{
							label: 'Comissão da venda',
							detail: `${vendedor.nome} · ${vendedor.loja}`,
							value: 'creditada',
							muted: true,
						},
					]
				: linhas;
			ultimoPedido.total = brl(total);
			ultimoPedido.vendedor = vendedor?.nome ?? '';
			ultimoPedido.entrega = modoSeguro ? '' : `${opcao.label} · ${opcao.prazo}`;
			ultimoPedido.plano = plano?.nome ?? '';
			if (modoSeguro) seguro.contratado = plano.id;
			else sacola.itens = [];
			router.replace('/(app)/loja/sucesso');
		}, 1000);
	};

	return (
		<Screen edges={['top', 'bottom']}>
			<KeyboardAvoidingView
				style={styles.fill}
				behavior={Platform.OS === 'ios' ? 'padding' : undefined}
			>
				<ScrollView
					style={styles.fill}
					contentContainerStyle={styles.content}
					showsVerticalScrollIndicator={false}
					keyboardShouldPersistTaps="handled"
				>
					<ScreenHeader
						kicker={modoSeguro ? 'Seguro MotoChefe' : 'Checkout'}
						title={modoSeguro ? 'Revise sua contratação' : 'Revise seu pedido'}
					/>

					{modoSeguro ? (
						<Enter index={0}>
							<Kicker>Sua contratação</Kicker>
							<View style={[styles.linhaInfo, styles.sep]}>
								<View style={styles.linhaTextos}>
									<Text style={[text.bodyMedium, { color: colors.text }]}>{MOTO.nome}</Text>
									<Text style={[text.caption, styles.mut]}>{`Placa ${MOTO.placa} · FIPE ${MOTO.fipe}`}</Text>
								</View>
							</View>
							<View style={styles.linhaInfo}>
								<View style={styles.linhaTextos}>
									<Text style={[text.bodyMedium, { color: colors.text }]}>{`Plano ${plano.nome}`}</Text>
									<Text style={[text.caption, styles.mut]}>{plano.resumo}</Text>
								</View>
								<Text style={[text.numeralSm, { color: colors.text }]}>{`${brl(plano.preco)}/mês`}</Text>
							</View>
						</Enter>
					) : (
						<>
							<Enter index={0}>
								<Kicker>Entrega em</Kicker>
								<View style={styles.linhaInfo}>
									<View style={styles.linhaTextos}>
										<Text style={[text.bodyMedium, { color: colors.text }]}>{ENDERECO.nome}</Text>
										<Text style={[text.caption, styles.mut]}>{ENDERECO.linha1}</Text>
										<Text style={[text.caption, styles.mut]}>{`${ENDERECO.linha2} · ${ENDERECO.cep}`}</Text>
									</View>
								</View>
							</Enter>

							<Enter index={1} style={styles.bloco}>
								<Kicker>Opções de entrega</Kicker>
								<View style={styles.opcoes}>
									{ENTREGAS.map((e) => {
										const on = e.id === entregaId;
										return (
											<Pressable
												key={e.id}
												onPress={() => {
													Haptics.selectionAsync().catch(() => {});
													setEntregaId(e.id);
												}}
												style={[styles.opcao, on && styles.opcaoOn]}
											>
												<View style={[styles.radio, on && styles.radioOn]}>
													{on ? <View style={styles.radioDot} /> : null}
												</View>
												<View style={styles.linhaTextos}>
													<Text style={[text.bodyMedium, { color: colors.text }]}>{e.label}</Text>
													<Text style={[text.caption, styles.mut]}>{e.prazo}</Text>
												</View>
												<Text style={[text.numeralSm, { color: colors.text }]}>{brl(e.preco)}</Text>
											</Pressable>
										);
									})}
								</View>
							</Enter>
						</>
					)}

					<Enter index={2} style={styles.bloco}>
						<Kicker>Pagamento</Kicker>
						<View style={styles.segmented}>
							<Segmented options={['Pix', 'Cartão']} value={pagamento} onChange={setPagamento} />
						</View>
						{pagamento === 'Pix' ? (
							<Text style={[text.caption, styles.mut]}>
								{modoSeguro
									? '1ª mensalidade na hora · QR na próxima tela'
									: 'Aprovação na hora · QR na próxima tela'}
							</Text>
						) : (
							<View style={styles.cartaoRow}>
								<CreditCard color={colors.text2} size={16} strokeWidth={1.75} />
								<Text style={[text.caption, styles.mut]}>
									{`${CARTAO} · ${modoSeguro ? 'cobrança mensal' : '10x sem juros'}`}
								</Text>
							</View>
						)}
					</Enter>

					<Enter index={3} style={styles.bloco}>
						<Kicker>Código do vendedor</Kicker>
						{vendedor ? (
							<View style={styles.vendedorOk}>
								<View style={styles.vendedorPill}>
									<StatusPill kind="success" label={vendedor.nome} />
									<Button variant="text" label="Trocar" onPress={() => setVendedor(null)} />
								</View>
								<Text style={[text.caption, styles.mut]}>
									{`${vendedor.loja} · a comissão desta venda vai para ${vendedor.nome.split(' ')[0]}`}
								</Text>
							</View>
						) : (
							<>
								<Text style={[text.caption, styles.mut]}>
									Comprou com um vendedor MotoChefe? Informe o código dele — a comissão vai para ele.
								</Text>
								<View style={styles.codigoRow}>
									<TextInput
										value={codigo}
										onChangeText={(v) => {
											setCodigo(v);
											setCodigoErro(false);
										}}
										placeholder="EX.: DANI10"
										placeholderTextColor={colors.text3}
										autoCapitalize="characters"
										autoCorrect={false}
										maxLength={6}
										style={styles.codigoInput}
										onSubmitEditing={aplicarCodigo}
									/>
									<Button variant="ghost" small label="Aplicar" onPress={aplicarCodigo} />
								</View>
								{codigoErro ? (
									<Text style={[text.caption, styles.erro]}>
										Código não encontrado — confira com o vendedor.
									</Text>
								) : null}
							</>
						)}
					</Enter>

					<Enter index={4} style={styles.bloco}>
						<Kicker>Resumo</Kicker>
						<View style={styles.resumo}>
							<Surface padding={0}>
								{linhas.map((l) => (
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
									<Text style={[text.bodyMedium, { color: colors.text2, flex: 1 }]}>{totalLabel}</Text>
									<Text style={[text.title, { color: colors.text }]}>{brl(total)}</Text>
								</View>
							</Surface>
						</View>
					</Enter>
				</ScrollView>

				<View style={styles.footer}>
					<Button
						label={modoSeguro ? `Contratar · ${brl(total)}/mês` : `Pagar ${brl(total)}`}
						loading={pagando}
						onPress={pagar}
					/>
				</View>
			</KeyboardAvoidingView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	fill: { flex: 1 },
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.l },
	bloco: { marginTop: spacing.xl },
	mut: { color: colors.text2, marginTop: 2, fontVariant: ['tabular-nums'] },
	erro: { color: colors.danger, marginTop: spacing.s },
	linhaInfo: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.m,
		paddingVertical: spacing.m,
	},
	linhaTextos: { flex: 1, gap: 1 },
	sep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	opcoes: { gap: spacing.s, marginTop: spacing.m },
	opcao: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.m,
		minHeight: 64,
		paddingHorizontal: spacing.l,
		paddingVertical: spacing.m,
		borderRadius: radius.tile,
		borderWidth: 1,
		borderColor: colors.line2,
	},
	opcaoOn: { borderColor: colors.line3, backgroundColor: 'rgba(255,255,255,0.06)' },
	radio: {
		width: 18,
		height: 18,
		borderRadius: radius.pill,
		borderWidth: 1.5,
		borderColor: colors.s5,
		alignItems: 'center',
		justifyContent: 'center',
	},
	radioOn: { borderColor: colors.line3 },
	radioDot: { width: 8, height: 8, borderRadius: radius.pill, backgroundColor: colors.yellow },
	segmented: { marginTop: spacing.m, marginBottom: spacing.s },
	cartaoRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.s },
	vendedorOk: { marginTop: spacing.s },
	vendedorPill: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
	codigoRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.m, marginTop: spacing.m },
	codigoInput: {
		flex: 1,
		height: 44,
		paddingHorizontal: 14,
		paddingVertical: 0,
		borderRadius: radius.input,
		borderWidth: 1,
		borderColor: colors.line1,
		backgroundColor: 'rgba(255,255,255,0.05)',
		color: colors.text,
		...text.numeralSm,
	},
	resumo: { marginTop: spacing.m },
	linha: { flexDirection: 'row', alignItems: 'center', paddingVertical: 13, paddingHorizontal: 18 },
	linhaSep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	valor: { color: colors.text, width: 104, textAlign: 'right' },
	footer: {
		paddingHorizontal: spacing.l,
		paddingTop: spacing.m,
		paddingBottom: spacing.s,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderTopColor: colors.line2,
	},
});
