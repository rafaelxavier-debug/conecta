import { useRouter } from 'expo-router';
import { ChevronLeft } from 'lucide-react-native';
import React from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { colors, spacing, text } from '../theme';
import { Kicker } from './StatusWord';

type Props = {
	title?: string;
	kicker?: string;
	trailing?: React.ReactNode;
	/** Só a linha de navegação (a tela tem herói próprio). */
	compact?: boolean;
	/** Seguido de um controle (Segmented): margem inferior curta. */
	tight?: boolean;
};

// Cabeçalho editorial alinhado à esquerda, na MESMA margem do conteúdo
// (o ScrollView já dá o padding horizontal — aqui não se repete).
export function ScreenHeader({ title, kicker, trailing, compact, tight }: Props) {
	const router = useRouter();

	return (
		<View style={[styles.wrap, { marginBottom: tight ? 12 : compact ? spacing.l : spacing.xl }]}>
			<View style={styles.nav}>
				<Pressable
					onPress={() => router.back()}
					hitSlop={12}
					style={({ pressed }) => [styles.back, pressed && styles.pressed]}
				>
					<ChevronLeft color={colors.text} size={24} strokeWidth={1.75} />
				</Pressable>
				<View style={styles.trailing}>{trailing}</View>
			</View>
			{!compact && (kicker || title) ? (
				<View style={styles.titles}>
					{kicker ? <Kicker>{kicker}</Kicker> : null}
					{title ? (
						<Text style={[text.display, styles.title, kicker ? { marginTop: 6 } : null]}>{title}</Text>
					) : null}
				</View>
			) : null}
		</View>
	);
}

const styles = StyleSheet.create({
	wrap: { paddingTop: spacing.s },
	nav: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', height: 44 },
	back: { width: 44, height: 44, justifyContent: 'center', marginLeft: -10 },
	pressed: { opacity: 0.6 },
	trailing: { minWidth: 44, alignItems: 'flex-end', justifyContent: 'center', marginRight: -4 },
	titles: { marginTop: spacing.m },
	title: { color: colors.text },
});
