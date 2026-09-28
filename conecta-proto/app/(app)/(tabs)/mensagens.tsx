import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { colors, spacing, text } from '../../../theme';

export default function Mensagens() {
	return (
		<SafeAreaView style={styles.safe}>
			<View style={styles.center}>
				<Text style={[text.title, { color: colors.textSecondary }]}>
					Mensagens
				</Text>
				<Text style={[text.caption, styles.hint]}>
					Tela existente do app Conecta (fora deste protótipo)
				</Text>
			</View>
		</SafeAreaView>
	);
}

const styles = StyleSheet.create({
	safe: { flex: 1, backgroundColor: colors.bg },
	center: {
		flex: 1,
		alignItems: 'center',
		justifyContent: 'center',
		gap: spacing.s,
		padding: spacing.l,
	},
	hint: { color: colors.textTertiary, textAlign: 'center' },
});
