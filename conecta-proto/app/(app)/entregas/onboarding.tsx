import {
	CreditCard,
	FileText,
	IdCard,
	ScanFace,
	ShieldCheck,
	Truck,
} from 'lucide-react-native';
import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { ListRow } from '../../../components/ListRow';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { StatRow } from '../../../components/StatRow';
import { StatusPill } from '../../../components/StatusPill';
import { Kicker, StatusWord } from '../../../components/StatusWord';
import { Surface } from '../../../components/Surface';
import { ENTREGADOR } from '../../../data/frete';
import { colors, spacing, text } from '../../../theme';

// E1 · Onboarding do entregador (e, na prática, a tela de documentos do E7).
//
// Premium+: "nada amarelo até o CTA" — e aqui não há CTA de urgência, então a
// tela inteira roda em ZERO amarelo. O estado do cadastro é uma FRASE ao final
// (Polestar "All good."), não um badge no topo; os documentos são linhas com
// hairline e um `StatusPill` cada, sem card por item. O veículo ganha o único
// container porque é o que separa este entregador de um motoboy.
export default function Onboarding() {
	return (
		<Screen edges={['top', 'bottom']}>
			<ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
				<ScreenHeader kicker="Conecta Fretes" title="Transporte motos com seu utilitário" />

				<Enter index={0}>
					<Text style={[text.body, styles.intro]}>
						As lojas parceiras chamam você para levar a moto do cliente. Você carrega com rampa e
						cintas, entrega com PIN e recebe o repasse direto na conta — cai toda terça.
					</Text>
				</Enter>

				<Enter index={1} style={styles.stats}>
					<StatRow
						stats={[
							{ label: 'Repasse', value: 'toda terça' },
							{ label: 'Frete médio', value: 'R$ 89' },
							{ label: 'Por semana', value: 'R$ 612' },
						]}
					/>
				</Enter>

				<Enter index={2} style={styles.bloco}>
					<Kicker style={styles.kicker}>Seus documentos</Kicker>
					<ListRow
						icon={<IdCard color={colors.text2} size={20} strokeWidth={1.5} />}
						title="CPF"
						subtitle="123.***.***-09 · verificado na Receita"
						trailing={<StatusPill label="Aprovado" kind="success" />}
					/>
					<ListRow
						icon={<CreditCard color={colors.text2} size={20} strokeWidth={1.5} />}
						title="CNH categoria B+"
						subtitle="frente e verso · válida até 03/2029"
						trailing={<StatusPill label="Aprovado" kind="success" />}
					/>
					<ListRow
						icon={<ScanFace color={colors.text2} size={20} strokeWidth={1.5} />}
						title="Selfie com a CNH"
						subtitle="reconhecimento facial conferido"
						trailing={<StatusPill label="Aprovado" kind="success" />}
					/>
					<ListRow
						icon={<FileText color={colors.text2} size={20} strokeWidth={1.5} />}
						title="CRLV do utilitário"
						subtitle="2026 · enviado há 2 dias"
						trailing={<StatusPill label="Em análise" kind="attention" />}
					/>
					<ListRow
						icon={<ShieldCheck color={colors.text2} size={20} strokeWidth={1.5} />}
						title="RNTRC / ANTT"
						subtitle="só para frete profissional acima de 3 t"
						trailing={<StatusPill label="Opcional" kind="neutral" />}
						last
					/>
				</Enter>

				<Enter index={3} style={styles.bloco}>
					<Kicker style={styles.kicker}>Veículo de carga</Kicker>
					<Surface>
						<View style={styles.veiculoTopo}>
							<Truck color={colors.text2} size={20} strokeWidth={1.5} />
							<View style={{ flex: 1 }}>
								<Text style={[text.heading, { color: colors.text }]}>{ENTREGADOR.veiculo}</Text>
								<Text style={[text.caption, styles.mut]}>
									placa {ENTREGADOR.placa} · utilitário
								</Text>
							</View>
						</View>
						<View style={styles.specs}>
							<Spec label="Capacidade" value="2 motos" />
							<Spec label="Rampa de embarque" value="Sim" />
							<Spec label="Amarração" value="4 cintas catraca" last />
						</View>
					</Surface>
				</Enter>

				<Enter index={4} style={styles.bloco}>
					<Kicker style={styles.kicker}>Para receber</Kicker>
					<ListRow
						icon={<CreditCard color={colors.text2} size={20} strokeWidth={1.5} />}
						title="Conta de repasse"
						subtitle="Pix · celular ···9021 · Nubank"
						last
					/>
				</Enter>

				<Enter index={5} style={styles.status}>
					<StatusWord
						big
						title="Em análise."
						caption="CRLV 2026 enviado há 2 dias · você continua rodando com o documento anterior. Resposta em até 24 h."
					/>
					<Button variant="ghost" small label="Enviar outro documento" style={styles.acao} />
				</Enter>
			</ScrollView>
		</Screen>
	);
}

function Spec({ label, value, last }: { label: string; value: string; last?: boolean }) {
	return (
		<View style={[styles.spec, !last && styles.specSep]}>
			<Text style={[text.caption, { color: colors.text2, flex: 1 }]}>{label}</Text>
			<Text style={[text.captionMedium, { color: colors.text }]}>{value}</Text>
		</View>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingBottom: spacing.xxl },
	intro: { color: colors.text2, marginTop: -spacing.s },
	stats: { marginTop: spacing.xl },
	bloco: { marginTop: spacing.xxl },
	kicker: { marginBottom: spacing.s },
	mut: { color: colors.text2, marginTop: 2 },
	veiculoTopo: { flexDirection: 'row', alignItems: 'center', gap: spacing.m },
	specs: { marginTop: spacing.l },
	spec: { flexDirection: 'row', alignItems: 'center', paddingVertical: 11 },
	specSep: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
	status: { marginTop: spacing.xxl },
	acao: { alignSelf: 'flex-start', marginTop: spacing.l },
});
