import * as Haptics from 'expo-haptics';
import { Minus, Plus } from 'lucide-react-native';
import React from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { colors, radius, text } from '../theme';

type Props = {
	value: number;
	onChange: (v: number) => void;
	/** Piso do stepper. A sacola passa 0 e trata o zero como "remover". */
	min?: number;
	max?: number;
	small?: boolean;
};

// Stepper de quantidade (gramática do Button ghost): trilho pill hairline,
// três células, numeral tabular de largura fixa — o layout não pula quando o
// número muda. Zero amarelo; quantidade não é estado, é dado.
export function QtyStepper({ value, onChange, min = 1, max = 9, small }: Props) {
	const h = small ? 36 : 44;

	const mudar = (delta: number) => {
		const v = value + delta;
		if (v < min || v > max) return;
		Haptics.selectionAsync().catch(() => {});
		onChange(v);
	};

	return (
		<View style={[styles.track, { height: h }]}>
			<Cell onPress={() => mudar(-1)} disabled={value <= min}>
				<Minus color={value <= min ? colors.text4 : colors.text} size={16} strokeWidth={2} />
			</Cell>
			<Text style={[text.numeralSm, styles.value]}>{value}</Text>
			<Cell onPress={() => mudar(1)} disabled={value >= max}>
				<Plus color={value >= max ? colors.text4 : colors.text} size={16} strokeWidth={2} />
			</Cell>
		</View>
	);
}

function Cell({
	children,
	onPress,
	disabled,
}: {
	children: React.ReactNode;
	onPress: () => void;
	disabled?: boolean;
}) {
	return (
		<Pressable
			onPress={onPress}
			disabled={disabled}
			hitSlop={6}
			style={({ pressed }) => [styles.cell, pressed && !disabled && styles.pressed]}
		>
			{children}
		</Pressable>
	);
}

const styles = StyleSheet.create({
	track: {
		flexDirection: 'row',
		alignItems: 'center',
		alignSelf: 'flex-start',
		borderRadius: radius.pill,
		borderWidth: 1,
		borderColor: colors.line2,
		backgroundColor: 'rgba(255,255,255,0.04)',
	},
	cell: { width: 40, height: '100%', alignItems: 'center', justifyContent: 'center' },
	pressed: { opacity: 0.6, transform: [{ scale: 0.94 }] },
	value: { color: colors.text, width: 32, textAlign: 'center' },
});
