import * as Haptics from 'expo-haptics';
import { ChevronRight } from 'lucide-react-native';
import React from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { colors, text } from '../theme';

type Props = {
	icon?: React.ReactNode;
	title: string;
	subtitle?: string;
	onPress?: () => void;
	trailing?: React.ReactNode; // substitui o chevron (ex.: valor, StatusPill)
	/** Última linha do grupo: sem separador. */
	last?: boolean;
};

// Linha de lista do Premium+ (Tesla/Linear): sem card — 60px, ícone text2
// sem slab, separador hairline inset alinhado ao texto, press sutil.
export function ListRow({ icon, title, subtitle, onPress, trailing, last }: Props) {
	const press = () => {
		Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
		onPress?.();
	};

	return (
		<Pressable
			onPress={press}
			style={({ pressed }) => [styles.row, pressed && styles.pressed]}
		>
			{icon ? <View style={styles.icon}>{icon}</View> : null}
			<View style={[styles.texts, !last && styles.separator, !icon && styles.textsNoIcon]}>
				<View style={styles.textCol}>
					<Text style={[text.bodyMedium, { color: colors.text }]} numberOfLines={1}>
						{title}
					</Text>
					{subtitle ? (
						<Text style={[text.caption, { color: colors.text2 }]} numberOfLines={1}>
							{subtitle}
						</Text>
					) : null}
				</View>
				{trailing ?? <ChevronRight color={colors.text3} size={18} strokeWidth={1.75} />}
			</View>
		</Pressable>
	);
}

const styles = StyleSheet.create({
	row: { flexDirection: 'row', alignItems: 'stretch', minHeight: 60 },
	pressed: { backgroundColor: 'rgba(255,255,255,0.03)', transform: [{ scale: 0.985 }] },
	icon: { width: 48, alignItems: 'flex-start', justifyContent: 'center', paddingLeft: 2 },
	texts: {
		flex: 1,
		flexDirection: 'row',
		alignItems: 'center',
		gap: 12,
		paddingVertical: 12,
	},
	textsNoIcon: {},
	textCol: { flex: 1, gap: 2 },
	separator: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1 },
});
