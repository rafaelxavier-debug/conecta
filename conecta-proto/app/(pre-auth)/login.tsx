import { useRouter } from 'expo-router';
import React from 'react';
import { Pressable, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import { Button } from '../../components/Button';
import { Screen } from '../../components/Screen';
import { VehicleStage } from '../../components/VehicleStage';
import { colors, fonts, spacing, text } from '../../theme';

// Login cinematográfico: a moto é a protagonista (1.08× a largura, sangrando
// pela direita, luz de estúdio + luz de chão). Lockup por contraste de peso
// logo abaixo, alinhado à esquerda. Amarelos: "Conecta", CTA, luz.
export default function Login() {
	const router = useRouter();
	const { width, height } = useWindowDimensions();
	const stageW = Math.round(width * 1.08);

	return (
		<Screen edges={['top', 'bottom']}>
			<View style={[styles.stage, { height: height * 0.5 }]}>
				<VehicleStage width={stageW} glow style={{ position: 'absolute', right: -stageW * 0.1, bottom: 0 }} />
			</View>

			<View style={styles.lockup}>
				<Text style={styles.brand}>MOTOCHEFE</Text>
				<Text style={styles.brandLight}>Conecta</Text>
				<Text style={[text.body, styles.tagline]}>{'Sua moto e sua oficina,\nem tempo real.'}</Text>
			</View>

			<View style={styles.footer}>
				<Button label="Entrar" onPress={() => router.replace('/(app)/(tabs)')} />
				<Button variant="text" label="Criar conta" />
				<View style={styles.legal}>
					<Text style={[text.micro, { color: colors.text3 }]}>v1.0</Text>
					<Pressable hitSlop={12} style={styles.legalLink}>
						<Text style={[text.micro, { color: colors.text2 }]}>Privacidade</Text>
					</Pressable>
					<Pressable hitSlop={12} style={styles.legalLink}>
						<Text style={[text.micro, { color: colors.text2 }]}>Termos</Text>
					</Pressable>
				</View>
			</View>
		</Screen>
	);
}

const styles = StyleSheet.create({
	stage: { overflow: 'hidden' },
	lockup: { paddingHorizontal: spacing.xl, marginTop: 12 },
	brand: { fontFamily: fonts.dBlack, fontSize: 40, lineHeight: 42, letterSpacing: -1.8, color: colors.text },
	brandLight: { fontFamily: fonts.dLight, fontSize: 40, lineHeight: 44, letterSpacing: -0.8, color: colors.yellow, marginTop: -2 },
	tagline: { color: colors.text2, marginTop: spacing.m },
	footer: { marginTop: 'auto', paddingHorizontal: spacing.xl, paddingBottom: spacing.s, gap: spacing.xs },
	legal: { flexDirection: 'row', justifyContent: 'center', alignItems: 'center', gap: 16, marginTop: 4 },
	legalLink: { minHeight: 32, justifyContent: 'center' },
});
