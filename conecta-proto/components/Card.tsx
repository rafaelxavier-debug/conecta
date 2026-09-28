import React from 'react';
import { ViewStyle } from 'react-native';
import { Surface } from './Surface';

type Props = {
	children: React.ReactNode;
	style?: ViewStyle;
	highlighted?: boolean; // item vivo → Surface accent
};

// Card = alias de Surface (chapado). Só para o item vivo, mecânico, proposta,
// bloco de itens do orçamento e stat tiles — listas não usam card.
export function Card({ children, style, highlighted }: Props) {
	return (
		<Surface style={style} accent={highlighted} glow={highlighted ? 'live' : 'none'}>
			{children}
		</Surface>
	);
}
