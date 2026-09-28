// Raio é hierarquia (Direction 02): chip 8 · input 12 · tile 14 · card 20 ·
// panel 24 · pill. Elemento interno = externo − padding.
export const radius = {
	chip: 8,
	input: 12,
	tile: 14,
	card: 20,
	panel: 24,
	pill: 999,
	// compat D01
	sm: 12,
	md: 14,
	lg: 20,
	xl: 24,
	hero: 24,
} as const;
