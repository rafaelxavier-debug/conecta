import { TextStyle } from 'react-native';

// Três registros (Direction 02): kicker caps tracked · corpo Inter · numeral
// Inter Display. Tudo ≥ 20px em Inter Display (opsz 32); números e horas
// sempre em `tabular-nums`.
export const fonts = {
	regular: 'Inter_400Regular',
	medium: 'Inter_500Medium',
	semibold: 'Inter_600SemiBold',
	bold: 'Inter_700Bold',
	extrabold: 'Inter_800ExtraBold',
	black: 'Inter_900Black',
	dLight: 'InterDisplay-Light',
	dRegular: 'InterDisplay-Regular',
	dMedium: 'InterDisplay-Medium',
	dSemibold: 'InterDisplay-SemiBold',
	dBold: 'InterDisplay-Bold',
	dExtrabold: 'InterDisplay-ExtraBold',
	dBlack: 'InterDisplay-Black',
} as const;

const tab: TextStyle = { fontVariant: ['tabular-nums'] };

export const text = {
	// Herói numérico: "18:00", "87%", data escolhida
	hero: { fontFamily: fonts.dBold, fontSize: 64, lineHeight: 68, letterSpacing: -2.6, ...tab },
	heroSm: { fontFamily: fonts.dBold, fontSize: 48, lineHeight: 52, letterSpacing: -1.9, ...tab },
	// Estado / lockup
	displayXL: { fontFamily: fonts.dExtrabold, fontSize: 34, lineHeight: 38, letterSpacing: -1.0 },
	// Título de tela, mês
	display: { fontFamily: fonts.dBold, fontSize: 26, lineHeight: 30, letterSpacing: -0.65 },
	// Nome do modelo, total
	title: { fontFamily: fonts.dBold, fontSize: 20, lineHeight: 24, letterSpacing: -0.4 },
	heading: { fontFamily: fonts.semibold, fontSize: 17, lineHeight: 22, letterSpacing: -0.17 },
	body: { fontFamily: fonts.regular, fontSize: 15, lineHeight: 22 },
	bodyMedium: { fontFamily: fonts.medium, fontSize: 15, lineHeight: 22 },
	caption: { fontFamily: fonts.regular, fontSize: 13, lineHeight: 18 },
	captionMedium: { fontFamily: fonts.medium, fontSize: 13, lineHeight: 18 },
	// Um kicker por bloco
	kicker: {
		fontFamily: fonts.semibold,
		fontSize: 11,
		lineHeight: 14,
		letterSpacing: 1.1,
		textTransform: 'uppercase',
	},
	// Timestamps, unidades
	micro: { fontFamily: fonts.medium, fontSize: 11, lineHeight: 14, letterSpacing: 0.1, ...tab },
	// Stat row
	numeral: { fontFamily: fonts.dSemibold, fontSize: 22, lineHeight: 26, letterSpacing: -0.44, ...tab },
	numeralSm: { fontFamily: fonts.semibold, fontSize: 15, lineHeight: 20, ...tab },
} satisfies Record<string, TextStyle>;
