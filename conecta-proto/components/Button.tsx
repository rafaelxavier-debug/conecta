import * as Haptics from 'expo-haptics';
import React from 'react';
import {
	ActivityIndicator,
	Pressable,
	StyleSheet,
	Text,
	View,
	ViewStyle,
} from 'react-native';
import { colors, fonts, radius, spacing, text } from '../theme';

type Variant =
	| 'primary'
	| 'neutral'
	| 'ghost'
	| 'text'
	| 'secondary'
	| 'dangerOutline'
	| 'ghostDanger';

type Props = {
	label: string;
	onPress?: () => void;
	variant?: Variant;
	icon?: React.ReactNode;
	loading?: boolean;
	small?: boolean;
	style?: ViewStyle;
};

// Botões do Premium+: `primary` = o único amarelo de superfície da tela
// (fill chapado #FFD400, pill, 56px); `neutral` = branco (ação principal sem
// urgência); `ghost` = hairline; `text` = só rótulo. Press 0.97 + haptic.
export function Button({
	label,
	onPress,
	variant = 'primary',
	icon,
	loading,
	small,
	style,
}: Props) {
	const v: Variant = variant === 'secondary' ? 'ghost' : variant;
	const labelColor =
		v === 'primary'
			? colors.yellowInk
			: v === 'neutral'
				? '#0A0A0A'
				: v === 'text'
					? colors.text2
					: v === 'dangerOutline' || v === 'ghostDanger'
						? colors.danger
						: colors.text;

	const press = () => {
		Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
		onPress?.();
	};

	return (
		<Pressable
			onPress={press}
			style={({ pressed }) => [
				styles.base,
				v === 'text' ? styles.textBtn : small ? styles.small : styles.regular,
				variantStyles[v],
				pressed && styles.pressed,
				style,
			]}
		>
			{loading ? (
				<ActivityIndicator color={labelColor} />
			) : (
				<View style={styles.content}>
					<Text
						style={[v === 'text' ? styles.textLabel : styles.label, { color: labelColor }]}
					>
						{label}
					</Text>
					{icon}
				</View>
			)}
		</Pressable>
	);
}

// Botão circular (quick actions, controles): `filled` amarelo ou `outline`.
export function CircleButton({
	icon,
	label,
	onPress,
	filled,
	size = 56,
}: {
	icon: React.ReactNode;
	label?: string;
	onPress?: () => void;
	filled?: boolean;
	size?: number;
}) {
	const press = () => {
		Haptics.selectionAsync().catch(() => {});
		onPress?.();
	};
	return (
		<View style={styles.circleWrap}>
			<Pressable
				onPress={press}
				style={({ pressed }) => [
					styles.circle,
					{ width: size, height: size },
					filled ? styles.circleFilled : styles.circleOutline,
					pressed && styles.pressed,
				]}
			>
				{icon}
			</Pressable>
			{label ? (
				<Text style={[text.captionMedium, { color: colors.text, marginTop: 8 }]}>{label}</Text>
			) : null}
		</View>
	);
}

const variantStyles: Record<Variant, ViewStyle> = {
	primary: { backgroundColor: colors.yellow },
	neutral: { backgroundColor: '#F5F5F2' },
	ghost: {
		backgroundColor: 'rgba(255,255,255,0.04)',
		borderWidth: 1,
		borderColor: colors.line2,
	},
	secondary: {},
	text: { backgroundColor: 'transparent' },
	dangerOutline: {
		backgroundColor: 'transparent',
		borderWidth: 1,
		borderColor: colors.dangerBorder,
	},
	ghostDanger: { backgroundColor: 'transparent' },
};

const styles = StyleSheet.create({
	base: { borderRadius: radius.pill, alignItems: 'center', justifyContent: 'center' },
	regular: { height: 56, paddingHorizontal: spacing.xl },
	small: { height: 44, paddingHorizontal: spacing.l },
	textBtn: { height: 44, paddingHorizontal: spacing.m },
	content: { flexDirection: 'row', alignItems: 'center', gap: spacing.s },
	label: { fontFamily: fonts.bold, fontSize: 15, letterSpacing: -0.15 },
	textLabel: { fontFamily: fonts.semibold, fontSize: 13 },
	pressed: { transform: [{ scale: 0.97 }], opacity: 0.92 },
	circleWrap: { alignItems: 'center' },
	circle: { borderRadius: radius.pill, alignItems: 'center', justifyContent: 'center' },
	circleFilled: { backgroundColor: colors.yellow },
	circleOutline: {
		borderWidth: 1,
		borderColor: colors.line2,
		backgroundColor: 'rgba(255,255,255,0.03)',
	},
});
