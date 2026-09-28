import React, { useEffect, useRef } from 'react';
import { Animated, ViewStyle } from 'react-native';
import { motion } from '../theme';

// Entrada do Premium+ (§4.5): opacity 0→1 + translateY 8→0 em 260 ms, com
// stagger de 40 ms por índice. Um invólucro só — cada bloco da tela recebe
// seu `index` e a tela inteira monta em cascata, sem código de animação
// espalhado pelas telas.
export function Enter({
	children,
	index = 0,
	style,
}: {
	children: React.ReactNode;
	index?: number;
	style?: ViewStyle;
}) {
	const anim = useRef(new Animated.Value(0)).current;

	useEffect(() => {
		Animated.timing(anim, {
			toValue: 1,
			duration: motion.enter.duration,
			delay: index * motion.enter.stagger,
			easing: motion.easeOut,
			useNativeDriver: true,
		}).start();
	}, [anim, index]);

	return (
		<Animated.View
			style={[
				style,
				{
					opacity: anim,
					transform: [
						{
							translateY: anim.interpolate({
								inputRange: [0, 1],
								outputRange: [motion.enter.translateY, 0],
							}),
						},
					],
				},
			]}
		>
			{children}
		</Animated.View>
	);
}
