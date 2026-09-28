import { MessageCircle, Phone } from 'lucide-react-native';
import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { colors, radius, spacing, text } from '../theme';
import { CircleButton } from './Button';

// Técnico responsável: avatar (iniciais em s3), nome, função/box e dois
// botões circulares outline. Sem amarelo.
export function MechanicRow({ name, role }: { name: string; role: string }) {
	const initials = name
		.split(' ')
		.slice(0, 2)
		.map((p) => p[0])
		.join('')
		.toUpperCase();

	return (
		<View style={styles.row}>
			<View style={styles.avatar}>
				<Text style={[text.heading, { color: colors.text }]}>{initials}</Text>
			</View>
			<View style={styles.texts}>
				<Text style={[text.bodyMedium, { color: colors.text }]} numberOfLines={1}>{name}</Text>
				<Text style={[text.caption, { color: colors.text2 }]} numberOfLines={1}>{role}</Text>
			</View>
			<CircleButton size={40} icon={<MessageCircle color={colors.text} size={17} strokeWidth={1.75} />} />
			<CircleButton size={40} icon={<Phone color={colors.text} size={17} strokeWidth={1.75} />} />
		</View>
	);
}

const styles = StyleSheet.create({
	row: { flexDirection: 'row', alignItems: 'center', gap: 8 },
	avatar: {
		width: 44,
		height: 44,
		borderRadius: radius.tile,
		backgroundColor: colors.s3,
		alignItems: 'center',
		justifyContent: 'center',
		marginRight: 4,
	},
	texts: { flex: 1, gap: 2 },
});
