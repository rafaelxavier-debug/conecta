// MotoChefe Premium System — Visual Direction 02 (Premium+).
// Escada de superfície neutra levemente aquecida (1–2% para o matiz do
// amarelo — mata o cinza Tailwind frio sem sair do Urban Black). O amarelo
// #FFD400 é a única cor quente e aparece no máximo 3 vezes por tela:
// CTA primário, estado/etapa ativa e um indicador "ao vivo".
export const colors = {
	// Escada de superfície
	bg0: '#060605', // canvas
	bg1: '#0B0B0A', // seção / sheet
	s1: '#131311', // card padrão
	s2: '#1A1A17', // topo do gradiente de Surface / card elevado
	s3: '#212120', // slab, input, chip inativo, thumb
	s4: '#292927', // pressed
	s5: '#313130', // borda forte / desabilitado

	line1: 'rgba(255,255,255,0.06)', // hairline de lista
	line2: 'rgba(255,255,255,0.10)', // borda de card / input
	line3: 'rgba(255,255,255,0.16)', // foco / ring "hoje"
	rim: 'rgba(255,255,255,0.12)', // edge light 1px no topo de Surface
	rimHero: 'rgba(255,255,255,0.18)',

	text: '#F5F5F2',
	text2: '#A09E95',
	text3: '#7C7A72',
	text4: '#4A4944',

	// Amarelo — acento = estado
	yellow: '#FFD400',
	yellowInk: '#141200',
	yellowA10: 'rgba(255,212,0,0.10)',
	yellowA24: 'rgba(255,212,0,0.24)',
	yellowA40: 'rgba(255,212,0,0.40)',

	// Estado (fill 10% / borda 24% / texto na cor)
	success: '#3ECF8E',
	attention: '#FF9F1C',
	danger: '#F0564A',
	info: '#4DA3FF',

	// ---- Aliases de compatibilidade (Direction 01) ----
	bg: '#060605',
	surface: '#131311',
	surface2: '#212120',
	border: 'rgba(255,255,255,0.10)',
	primary: '#FFD400',
	primaryDark: '#8A6D00',
	onPrimary: '#141200',
	primarySoft: 'rgba(255,212,0,0.10)',
	primaryBorder: 'rgba(255,212,0,0.24)',
	heroTop: '#1A1A17',
	heroBottom: '#0B0B0A',
	onHero: '#F5F5F2',
	onHeroMuted: '#A09E95',
	textSecondary: '#A09E95',
	textTertiary: '#7C7A72',
	successSoft: 'rgba(62,207,142,0.10)',
	successBorder: 'rgba(62,207,142,0.24)',
	dangerSoft: 'rgba(240,86,74,0.10)',
	dangerBorder: 'rgba(240,86,74,0.24)',
	blue: '#4DA3FF',
	tabBar: 'rgba(14,14,13,0.96)',
	tabItem: 'transparent',
	tabIcon: '#A09E95',
} as const;

export type AppColor = keyof typeof colors;

/** Fill/borda tonais de um estado (10% / 24%). */
export function tonal(hex: string) {
	const r = parseInt(hex.slice(1, 3), 16);
	const g = parseInt(hex.slice(3, 5), 16);
	const b = parseInt(hex.slice(5, 7), 16);
	return {
		fill: `rgba(${r},${g},${b},0.10)`,
		border: `rgba(${r},${g},${b},0.24)`,
	};
}
