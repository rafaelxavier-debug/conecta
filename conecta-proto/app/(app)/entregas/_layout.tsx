import { Stack } from 'expo-router';
import React from 'react';
import { colors } from '../../../theme';

// Módulo Entregas (lado do entregador). Vive na própria Stack — não entra na
// pill de navegação do cliente; a porta é uma linha na aba Serviços.
export default function EntregasLayout() {
	return (
		<Stack
			screenOptions={{
				headerShown: false,
				contentStyle: { backgroundColor: colors.bg0 },
				animation: 'slide_from_right',
			}}
		>
			{/* A oferta chega como um alerta, não como uma navegação. */}
			<Stack.Screen name="oferta" options={{ animation: 'fade_from_bottom' }} />
			<Stack.Screen name="recibo" options={{ animation: 'fade_from_bottom', gestureEnabled: false }} />
		</Stack>
	);
}
