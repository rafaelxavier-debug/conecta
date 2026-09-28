import * as Haptics from 'expo-haptics';
import React from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { colors, fonts, radius } from '../theme';

type Props = {
	options: string[];
	value: string;
	onChange: (option: string) => void;
};

// Segmented sem amarelo (Linear): trilho 5% + hairline, thumb s3 com rim;
// texto ativo branco, inativo text2. Raio concêntrico (12 → 8).
export function Segmented({ options, value, onChange }: Props) {
	return (
		<View style={styles.track}>
			{options.map((option) => {
				const active = option === value;

				return (
					<Pressable
						key={option}
						onPress={() => {
							Haptics.selectionAsync().catch(() => {});
							onChange(option);
						}}
						style={[styles.tab, active && styles.tabActive]}
					>
						{active ? <View style={styles.rim} /> : null}
						<Text style={[styles.label, { color: active ? colors.text : colors.text2 }]}>
							{option}
						</Text>
					</Pressable>
				);
			})}
		</View>
	);
}

const styles = StyleSheet.create({
	track: {
		flexDirection: 'row',
		backgroundColor: 'rgba(255,255,255,0.05)',
		borderWidth: 1,
		borderColor: colors.line1,
		borderRadius: radius.input,
		padding: 4,
		height: 44,
	},
	tab: {
		flex: 1,
		alignItems: 'center',
		justifyContent: 'center',
		borderRadius: radius.chip,
		overflow: 'hidden',
	},
	tabActive: { backgroundColor: colors.s3 },
	rim: {
		position: 'absolute',
		top: 0,
		left: 10,
		right: 10,
		height: 1,
		backgroundColor: colors.rim,
	},
	label: { fontFamily: fonts.semibold, fontSize: 13 },
});
