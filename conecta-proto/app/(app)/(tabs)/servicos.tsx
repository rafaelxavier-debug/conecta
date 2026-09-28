import { useRouter } from 'expo-router';
import {
	CalendarCheck,
	CalendarDays,
	FileSignature,
	History,
	ShieldCheck,
	ShoppingBag,
	Truck,
} from 'lucide-react-native';
import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { ListRow } from '../../../components/ListRow';
import { Screen } from '../../../components/Screen';
import { Kicker } from '../../../components/StatusWord';
import { StatusPill } from '../../../components/StatusPill';
import { colors, spacing, text } from '../../../theme';

// Serviços: índice do módulo em lista editorial (sem cards).
export default function Servicos() {
	const router = useRouter();
	const insets = useSafeAreaInsets();

	return (
		<Screen>
			<ScrollView
				contentContainerStyle={[styles.content, { paddingBottom: 104 + insets.bottom }]}
				showsVerticalScrollIndicator={false}
			>
				<Kicker>MotoChefe SJC</Kicker>
				<Text style={[text.display, styles.title]}>Serviços</Text>

				<ListRow
					icon={<FileSignature color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Orçamento #1043"
					subtitle="R$ 480,00 · válido até 13 mai"
					trailing={<StatusPill label="Aprovar" kind="live" />}
					onPress={() => router.push('/(app)/orcamento')}
				/>
				<ListRow
					icon={<CalendarDays color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Agendar serviço"
					subtitle="Escolha data e horário"
					onPress={() => router.push('/(app)/agendar')}
				/>
				<ListRow
					icon={<CalendarCheck color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Meus agendamentos"
					subtitle="Próximo: sex 23 mai · 09:00"
					onPress={() => router.push('/(app)/agendamentos')}
				/>
				<ListRow
					icon={<History color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Histórico de serviços"
					subtitle="4 serviços · R$ 1.230 em 2025"
					onPress={() => router.push('/(app)/historico')}
				/>
				<ListRow
					icon={<ShoppingBag color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Loja de peças e acessórios"
					subtitle="Originais CPx · capacetes e brindes"
					onPress={() => router.push('/(app)/loja')}
				/>
				<ListRow
					icon={<ShieldCheck color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Seguro MotoChefe"
					subtitle="Planos a partir de R$ 29,90/mês"
					onPress={() => router.push('/(app)/loja/seguro')}
				/>
				<ListRow
					icon={<Truck color={colors.text2} size={20} strokeWidth={1.5} />}
					title="Fretes"
					subtitle="Transporte motos com seu utilitário"
					onPress={() => router.push('/(app)/entregas')}
					last
				/>
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l, paddingTop: spacing.xl },
	title: { color: colors.text, marginTop: 6, marginBottom: spacing.l },
});
