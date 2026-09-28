import { Easing } from 'react-native';

// Timing do Premium System: preciso, rápido, mecânico.
export const motion = {
	pressIn: { duration: 120, scale: 0.97 },
	pressOut: { duration: 160 },
	enter: { duration: 260, stagger: 40, translateY: 8 },
	state: { duration: 400 },
	pulse: { period: 1600 },
	ease: Easing.bezier(0.23, 1, 0.32, 1),
	easeOut: Easing.out(Easing.cubic),
} as const;
