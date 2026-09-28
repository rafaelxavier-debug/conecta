import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { colors, text } from '../theme';

// Bloco de data de ticket: dia em numeral Display + mês em micro caps.
export function DateBlock({ day, month, weekday }: { day: string; month: string; weekday?: string }) {
	return (
		<View style={styles.block}>
			<Text style={[text.numeral, { color: colors.text }]}>{day}</Text>
			<Text style={[text.micro, { color: colors.text3, letterSpacing: 0.8 }]}>{month.toUpperCase()}</Text>
			{weekday ? <Text style={[text.micro, { color: colors.text3 }]}>{weekday}</Text> : null}
		</View>
	);
}

const styles = StyleSheet.create({
	block: { width: 44, alignItems: 'center' },
});
