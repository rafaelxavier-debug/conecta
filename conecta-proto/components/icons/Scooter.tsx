import React from 'react';
import Svg, { Circle, Path } from 'react-native-svg';

// Glifo próprio de scooter (24px, stroke 1.75) — a marca é de scooters, não de
// bicicletas.
export function Scooter({ color, size = 22, strokeWidth = 1.75 }: { color: string; size?: number; strokeWidth?: number }) {
	return (
		<Svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth={strokeWidth} strokeLinecap="round" strokeLinejoin="round">
			<Circle cx="6" cy="17" r="3" />
			<Circle cx="18" cy="17" r="3" />
			<Path d="M9 17h6l3-8h3" />
			<Path d="M4 9h6l2 8" />
		</Svg>
	);
}
