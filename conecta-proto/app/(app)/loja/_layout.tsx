import { Stack } from 'expo-router';
import React from 'react';
import { colors } from '../../../theme';

// Módulo Loja (peças, acessórios, brindes e seguro). Vive na própria Stack —
// não entra na pill de navegação; as portas são duas linhas na aba Serviços.
export default function LojaLayout() {
	return (
		<Stack
			screenOptions={{
				headerShown: false,
				contentStyle: { backgroundColor: colors.bg0 },
				animation: 'slide_from_right',
			}}
		>
			{/* A sacola sobe como uma folha, não como navegação. */}
			<Stack.Screen name="sacola" options={{ animation: 'fade_from_bottom' }} />
			{/* Pagamento feito não volta por gesto — o caminho de saída é "Concluir". */}
			<Stack.Screen name="sucesso" options={{ animation: 'fade_from_bottom', gestureEnabled: false }} />
		</Stack>
	);
}
