import React from 'react';
import { StyleSheet, View, ViewStyle } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { colors } from '../theme';

// Canvas chapado bg0 — sem gradiente de tela (banding em OLED, ganho zero).
export function Screen({
	children,
	style,
	edges = ['top'],
}: {
	children: React.ReactNode;
	style?: ViewStyle;
	edges?: ('top' | 'bottom' | 'left' | 'right')[];
}) {
	return (
		<SafeAreaView style={[styles.safe, style]} edges={edges}>
			<View style={styles.fill}>{children}</View>
		</SafeAreaView>
	);
}

const styles = StyleSheet.create({
	safe: { flex: 1, backgroundColor: colors.bg0 },
	fill: { flex: 1 },
});
