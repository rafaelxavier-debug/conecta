import React from 'react';
import { StyleSheet, View, ViewStyle } from 'react-native';
import { colors, radius, spacing } from '../theme';

// Painel que NASCE do mapa (Uber/Bolt, mas sem sombra): sobe 28px por cima do
// degradê inferior, cantos 24, hairline de topo e o rim light de 1px da
// receita do `Surface`. Fundo bg0 — o mapa apaga por baixo, não é um card
// flutuando.
export function MapSheet({ children, style }: { children: React.ReactNode; style?: ViewStyle }) {
	return (
		<View style={[styles.sheet, style]}>
			<View style={styles.rim} pointerEvents="none" />
			{children}
		</View>
	);
}

const styles = StyleSheet.create({
	sheet: {
		marginTop: -28,
		backgroundColor: colors.bg0,
		borderTopLeftRadius: radius.panel,
		borderTopRightRadius: radius.panel,
		borderTopWidth: StyleSheet.hairlineWidth,
		borderColor: colors.line2,
		paddingHorizontal: spacing.l,
		paddingTop: spacing.xl,
	},
	rim: { position: 'absolute', top: 0, left: 32, right: 32, height: 1, backgroundColor: colors.rim },
});
