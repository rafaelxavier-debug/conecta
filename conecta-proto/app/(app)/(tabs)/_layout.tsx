import * as Haptics from 'expo-haptics';
import { LinearGradient } from 'expo-linear-gradient';
import { Tabs } from 'expo-router';
import { MessageSquare, User, Wrench } from 'lucide-react-native';
import React from 'react';
import { Pressable, StyleSheet, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Scooter } from '../../../components/icons/Scooter';
import { colors, radius } from '../../../theme';

// Pill de navegação (Premium+): 4 itens — Moto (home) · Serviços · Mensagens
// · Conta. Uma única forma cheia: o disco amarelo 44×44 do ativo (assinatura
// D01). Ícones soltos, sem discos cinza; scrim por baixo para o conteúdo
// apagar antes da pill.
type IconProps = { color: string; size: number; strokeWidth?: number };
const ICONS: Record<string, React.ComponentType<IconProps>> = {
	index: Scooter,
	servicos: Wrench,
	mensagens: MessageSquare,
	conta: User,
};

type TabBarProps = {
	state: { index: number; routes: { key: string; name: string }[] };
	navigation: {
		emit: (e: { type: string; target?: string; canPreventDefault?: boolean }) => {
			defaultPrevented: boolean;
		};
		navigate: (name: string) => void;
	};
};

function PillTabBar({ state, navigation }: TabBarProps) {
	const insets = useSafeAreaInsets();
	const bottom = Math.max(insets.bottom, 12) + 4;

	return (
		<>
			<LinearGradient
				pointerEvents="none"
				colors={['rgba(6,6,5,0)', 'rgba(6,6,5,0.88)', '#060605']}
				locations={[0, 0.6, 1]}
				style={[styles.scrim, { height: 104 + insets.bottom }]}
			/>
			<View pointerEvents="box-none" style={[styles.wrap, { bottom }]}>
				<View style={styles.pill}>
					<View style={styles.rim} />
					{state.routes.map((route, index) => {
						const Icon = ICONS[route.name] ?? Wrench;
						const active = state.index === index;
						const onPress = () => {
							Haptics.selectionAsync().catch(() => {});
							const event = navigation.emit({ type: 'tabPress', target: route.key, canPreventDefault: true });
							if (!active && !event.defaultPrevented) navigation.navigate(route.name);
						};
						return (
							<Pressable
								key={route.key}
								onPress={onPress}
								style={({ pressed }) => [styles.item, pressed && styles.pressed]}
							>
								<View style={[styles.disc, active && styles.discActive]}>
									<Icon color={active ? colors.yellowInk : colors.text2} size={22} strokeWidth={1.5} />
								</View>
							</Pressable>
						);
					})}
				</View>
			</View>
		</>
	);
}

export default function TabsLayout() {
	return (
		<Tabs
			tabBar={(props) => <PillTabBar {...(props as unknown as TabBarProps)} />}
			screenOptions={{ headerShown: false, sceneStyle: { backgroundColor: colors.bg0 } }}
		>
			<Tabs.Screen name="index" />
			<Tabs.Screen name="servicos" />
			<Tabs.Screen name="mensagens" />
			<Tabs.Screen name="conta" />
		</Tabs>
	);
}

const styles = StyleSheet.create({
	scrim: { position: 'absolute', left: 0, right: 0, bottom: 0 },
	wrap: { position: 'absolute', left: 0, right: 0, alignItems: 'center' },
	pill: {
		flexDirection: 'row',
		backgroundColor: 'rgba(14,14,13,0.92)',
		borderRadius: radius.pill,
		borderWidth: 1,
		borderColor: colors.line2,
		padding: 6,
		overflow: 'hidden',
	},
	rim: { position: 'absolute', top: 0, left: 24, right: 24, height: 1, backgroundColor: 'rgba(255,255,255,0.14)' },
	item: { width: 60, height: 48, alignItems: 'center', justifyContent: 'center' },
	disc: { width: 44, height: 44, borderRadius: 22, alignItems: 'center', justifyContent: 'center', overflow: 'hidden' },
	discActive: { backgroundColor: colors.yellow },
	pressed: { transform: [{ scale: 0.94 }] },
});
