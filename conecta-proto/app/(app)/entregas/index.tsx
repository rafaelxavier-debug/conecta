import * as Haptics from 'expo-haptics';
import { useFocusEffect, useRouter } from 'expo-router';
import { BadgeCheck, BookOpen, Wallet } from 'lucide-react-native';
import React, { useCallback, useState } from 'react';
import { ScrollView, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Button } from '../../../components/Button';
import { Enter } from '../../../components/Enter';
import { FreteMap } from '../../../components/FreteMap';
import { ListRow } from '../../../components/ListRow';
import { LiveTag } from '../../../components/LiveCard';
import { MapSheet } from '../../../components/MapSheet';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { StatRow } from '../../../components/StatRow';
import { Kicker } from '../../../components/StatusWord';
import { driver, ENTREGADOR, SEMANA } from '../../../data/frete';
import { colors, radius, spacing, text } from '../../../theme';

// E2 · Modo online — a casa do módulo.
//
// Premium+: o mapa é o palco (full-bleed, sem card), o painel nasce dele e o
// herói é a decisão do entregador: ficar online. Offline há UM amarelo — o
// CTA. Online o CTA some e sobra o pulso do "ao vivo": o acento migra, nunca
// se soma. Depois de 4 s online a oferta chega sozinha (é assim que o CTO vê
// o fluxo sem precisar de backend).
export default function EntregasHome() {
	const router = useRouter();
	const insets = useSafeAreaInsets();
	const { height } = useWindowDimensions();
	const [online, setOnline] = useState(driver.online);

	const mapH = Math.max(300, Math.round(height * 0.4));

	// O "online" mora fora do React: voltar do recibo devolve o entregador ao
	// estado offline sem remontar nada.
	useFocusEffect(
		useCallback(() => {
			setOnline(driver.online);
		}, []),
	);

	// Procura de frete. Rearma a cada foco enquanto estiver online (recusar uma
	// oferta traz a próxima) e cancela ao sair da tela ou ao ficar offline.
	useFocusEffect(
		useCallback(() => {
			if (!online) return;
			const t = setTimeout(() => router.push('/(app)/entregas/oferta'), 4000);
			return () => clearTimeout(t);
		}, [online, router]),
	);

	const toggle = () => {
		Haptics.impactAsync(
			online ? Haptics.ImpactFeedbackStyle.Light : Haptics.ImpactFeedbackStyle.Medium,
		).catch(() => {});
		driver.online = !online;
		setOnline(!online);
	};

	return (
		<Screen>
			<ScrollView
				contentContainerStyle={{ paddingBottom: spacing.xxl + insets.bottom }}
				showsVerticalScrollIndicator={false}
			>
				<View>
					<FreteMap height={mapH} route={false} pulse={online} fadeTop />
					<View style={styles.nav}>
						<ScreenHeader compact />
					</View>
				</View>

				<MapSheet>
					<Enter index={0}>
						<Kicker>Entregas</Kicker>
						<Text style={[text.display, styles.title]}>Boa tarde, Rafael</Text>
						<Text style={[text.caption, styles.sub]}>
							{ENTREGADOR.veiculo} · {ENTREGADOR.placa} · {ENTREGADOR.capacidade}
						</Text>
					</Enter>

					<Enter index={1} style={styles.stats}>
						<StatRow
							stats={[
								{ label: 'Ganhos R$', value: '176,30' },
								{ label: 'Fretes', value: '2' },
								{ label: 'Online', value: '4h12' },
							]}
						/>
					</Enter>

					<Enter index={2} style={styles.cta}>
						{online ? (
							<>
								<View style={styles.live}>
									<LiveTag label="Ao vivo" />
									<Text style={[text.bodyMedium, styles.liveTitle]}>Você está online</Text>
									<Text style={[text.caption, styles.sub]}>
										procurando fretes · São José dos Campos · 25 km
									</Text>
								</View>
								<Button variant="text" label="Ficar offline" onPress={toggle} style={styles.offline} />
							</>
						) : (
							<Button label="Ficar online" onPress={toggle} />
						)}
					</Enter>

					<Enter index={3} style={styles.rows}>
						<ListRow
							icon={<Wallet color={colors.text2} size={20} strokeWidth={1.5} />}
							title="Ganhos"
							subtitle={`${SEMANA.total} nesta semana`}
							onPress={() => router.push('/(app)/entregas/ganhos')}
						/>
						<ListRow
							icon={<BadgeCheck color={colors.text2} size={20} strokeWidth={1.5} />}
							title="Sua conta de entregador"
							subtitle={`Aprovado · ${ENTREGADOR.nota} · ${ENTREGADOR.fretes} fretes`}
							onPress={() => router.push('/(app)/entregas/conta')}
						/>
						<ListRow
							icon={<BookOpen color={colors.text2} size={20} strokeWidth={1.5} />}
							title="Como funciona"
							subtitle="Documentos, veículo e repasses"
							onPress={() => router.push('/(app)/entregas/onboarding')}
							last
						/>
					</Enter>
				</MapSheet>
			</ScrollView>
		</Screen>
	);
}

const styles = StyleSheet.create({
	nav: { position: 'absolute', left: 0, right: 0, top: 0, paddingHorizontal: spacing.l },
	title: { color: colors.text, marginTop: 6 },
	sub: { color: colors.text2, marginTop: 2 },
	stats: { marginTop: spacing.xl },
	cta: { marginTop: 28 },
	live: {
		borderRadius: radius.panel,
		borderWidth: 1,
		borderColor: colors.line2,
		backgroundColor: 'rgba(255,255,255,0.04)',
		paddingHorizontal: 18,
		paddingVertical: 16,
		gap: 2,
	},
	liveTitle: { color: colors.text, marginTop: 10 },
	offline: { alignSelf: 'center', marginTop: 4 },
	rows: { marginTop: spacing.xl },
});
