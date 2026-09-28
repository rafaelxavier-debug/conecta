import React from 'react';
import { StyleSheet, Text, TextStyle, View, ViewStyle } from 'react-native';
import { colors, text } from '../theme';

// Par título/subtítulo em dois tons (Polestar): o estado é uma frase, não
// um badge. `big` = displayXL para o herói da tela.
export function StatusWord({
	title,
	caption,
	big,
	style,
	align = 'left',
}: {
	title: string;
	caption?: string;
	big?: boolean;
	style?: ViewStyle;
	align?: 'left' | 'right';
}) {
	return (
		<View style={[{ alignItems: align === 'right' ? 'flex-end' : 'flex-start' }, style]}>
			<Text style={[big ? text.displayXL : text.title, { color: colors.text }]}>{title}</Text>
			{caption ? (
				<Text style={[text.caption, styles.caption, { textAlign: align }]}>{caption}</Text>
			) : null}
		</View>
	);
}

// Kicker caps tracked — um por bloco, nunca amarelo.
export function Kicker({ children, style }: { children: string; style?: TextStyle }) {
	return <Text style={[text.kicker, { color: colors.text2 }, style]}>{children}</Text>;
}

const styles = StyleSheet.create({
	caption: { color: colors.text2, marginTop: 2, fontVariant: ['tabular-nums'] },
});
