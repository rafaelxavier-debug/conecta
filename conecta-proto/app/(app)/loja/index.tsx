import { useFocusEffect, useRouter } from 'expo-router';
import { Search, ShieldCheck, ShoppingBag } from 'lucide-react-native';
import * as Haptics from 'expo-haptics';
import { Image } from 'expo-image';
import React, { useCallback, useState } from 'react';
import {
	Pressable,
	ScrollView,
	StyleSheet,
	Text,
	TextInput,
	useWindowDimensions,
	View,
} from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Enter } from '../../../components/Enter';
import { ListRow } from '../../../components/ListRow';
import { ProductStage } from '../../../components/ProductStage';
import { Screen } from '../../../components/Screen';
import { ScreenHeader } from '../../../components/ScreenHeader';
import { Kicker } from '../../../components/StatusWord';
import {
	brl,
	CATEGORIAS,
	CategoriaId,
	DESTAQUE_ID,
	IMAGENS,
	PRODUTOS,
	Produto,
	qtdTotal,
} from '../../../data/loja';
import { colors, fonts, radius, spacing, text } from '../../../theme';

// L1 · Vitrine (GOAT browse sobre a gramática da D02): busca, chips de
// categoria, UM destaque com a luz da casa e o grid em tiles s1. O único
// amarelo da tela é o glow do palco do destaque.
export default function Vitrine() {
	const router = useRouter();
	const insets = useSafeAreaInsets();
	const { width } = useWindowDimensions();
	const contentW = width - spacing.l * 2;

	const [busca, setBusca] = useState('');
	const [cat, setCat] = useState<CategoriaId>('tudo');
	const [naSacola, setNaSacola] = useState(0);

	// A sacola muda em outras telas — sincroniza o badge ao voltar o foco.
	useFocusEffect(
		useCallback(() => {
			setNaSacola(qtdTotal());
		}, []),
	);

	const q = busca.trim().toLowerCase();
	const filtrados = PRODUTOS.filter(
		(p) => (cat === 'tudo' || p.categoria === cat) && (!q || p.nome.toLowerCase().includes(q)),
	);
	const destaque = PRODUTOS.find((p) => p.id === DESTAQUE_ID);
	const mostraDestaque = cat === 'tudo' && !q && destaque;
	const noGrid = mostraDestaque ? filtrados.filter((p) => p.id !== DESTAQUE_ID) : filtrados;

	const abrir = (p: Produto) => router.push(`/(app)/loja/produto?id=${p.id}`);

	return (
		<Screen>
			<ScrollView
				contentContainerStyle={[styles.content, { paddingBottom: spacing.xxl + insets.bottom }]}
				showsVerticalScrollIndicator={false}
				keyboardShouldPersistTaps="handled"
			>
				<ScreenHeader
					compact
					trailing={<SacolaButton count={naSacola} onPress={() => router.push('/(app)/loja/sacola')} />}
				/>

				<Enter index={0}>
					<Kicker>MotoChefe SJC</Kicker>
					<Text style={[text.display, styles.title]}>Loja</Text>
				</Enter>

				<Enter index={1}>
					<View style={styles.buscaBox}>
						<Search color={colors.text3} size={18} strokeWidth={1.75} />
						<TextInput
							value={busca}
							onChangeText={setBusca}
							placeholder="Buscar peças e acessórios"
							placeholderTextColor={colors.text3}
							style={styles.buscaInput}
							returnKeyType="search"
						/>
					</View>

					<ScrollView
						horizontal
						showsHorizontalScrollIndicator={false}
						style={styles.chipsWrap}
						contentContainerStyle={styles.chips}
					>
						{CATEGORIAS.map((c) => {
							const on = c.id === cat;
							return (
								<Pressable
									key={c.id}
									onPress={() => {
										Haptics.selectionAsync().catch(() => {});
										setCat(c.id);
									}}
									style={[styles.chip, on && styles.chipOn]}
								>
									<Text style={[text.captionMedium, { color: on ? colors.text : colors.text2 }]}>
										{c.label}
									</Text>
								</Pressable>
							);
						})}
					</ScrollView>
				</Enter>

				{mostraDestaque ? (
					<Enter index={2}>
						<Pressable
							onPress={() => abrir(destaque)}
							style={({ pressed }) => [styles.destaque, pressed && styles.pressed]}
						>
							<ProductStage
								source={IMAGENS[destaque.id] ?? null}
								width={Math.round(contentW * 0.62)}
								glow
								Fallback={destaque.Icone}
								style={styles.destaqueStage}
							/>
							<Kicker>Destaque</Kicker>
							<View style={styles.destaqueRow}>
								<Text style={[text.title, styles.destaqueNome]} numberOfLines={1}>
									{destaque.nome}
								</Text>
								<Text style={[text.numeral, { color: colors.text }]}>{brl(destaque.preco)}</Text>
							</View>
							<Text style={[text.caption, { color: colors.text2 }]}>{destaque.resumo}</Text>
						</Pressable>
					</Enter>
				) : null}

				<Enter index={3} style={styles.gridWrap}>
					{noGrid.length ? (
						<View style={styles.grid}>
							{noGrid.map((p) => (
								<Tile key={p.id} produto={p} onPress={() => abrir(p)} />
							))}
						</View>
					) : (
						<Text style={[text.caption, styles.vazio]}>
							Nada por aqui — tente outra busca ou categoria.
						</Text>
					)}
				</Enter>

				<Enter index={4} style={styles.protecao}>
					<Kicker>Proteção</Kicker>
					<ListRow
						icon={<ShieldCheck color={colors.text2} size={20} strokeWidth={1.5} />}
						title="Seguro MotoChefe"
						subtitle="Planos a partir de R$ 29,90/mês"
						onPress={() => router.push('/(app)/loja/seguro')}
						last
					/>
				</Enter>
			</ScrollView>
		</Screen>
	);
}

// Botão da sacola no header — badge branco (o amarelo da tela já é do palco).
function SacolaButton({ count, onPress }: { count: number; onPress: () => void }) {
	return (
		<Pressable onPress={onPress} hitSlop={10} style={({ pressed }) => [pressed && styles.pressed]}>
			<ShoppingBag color={colors.text} size={22} strokeWidth={1.5} />
			{count > 0 ? (
				<View style={styles.badge}>
					<Text style={styles.badgeLabel}>{count}</Text>
				</View>
			) : null}
		</Pressable>
	);
}

function Tile({ produto, onPress }: { produto: Produto; onPress: () => void }) {
	const img = IMAGENS[produto.id];
	const Icone = produto.Icone;
	return (
		<Pressable onPress={onPress} style={({ pressed }) => [styles.tile, pressed && styles.pressed]}>
			<View style={styles.tileBox}>
				{img != null ? (
					<Image source={img} contentFit="contain" transition={200} style={styles.tileImg} />
				) : (
					<Icone color={colors.text3} size={32} strokeWidth={1.25} />
				)}
			</View>
			<Text style={[text.captionMedium, styles.tileNome]} numberOfLines={1}>
				{produto.nome}
			</Text>
			<Text style={[text.numeralSm, { color: colors.text }]}>{brl(produto.preco)}</Text>
		</Pressable>
	);
}

const styles = StyleSheet.create({
	content: { paddingHorizontal: spacing.l },
	title: { color: colors.text, marginTop: 6 },
	pressed: { opacity: 0.85, transform: [{ scale: 0.985 }] },
	badge: {
		position: 'absolute',
		top: -5,
		right: -7,
		minWidth: 16,
		height: 16,
		borderRadius: radius.pill,
		backgroundColor: '#F5F5F2',
		alignItems: 'center',
		justifyContent: 'center',
		paddingHorizontal: 4,
	},
	badgeLabel: { fontFamily: fonts.bold, fontSize: 10, color: '#0A0A0A', fontVariant: ['tabular-nums'] },
	buscaBox: {
		flexDirection: 'row',
		alignItems: 'center',
		gap: spacing.m,
		height: 48,
		paddingHorizontal: 14,
		borderRadius: radius.input,
		borderWidth: 1,
		borderColor: colors.line1,
		backgroundColor: 'rgba(255,255,255,0.05)',
		marginTop: spacing.l,
	},
	buscaInput: { flex: 1, ...text.body, color: colors.text, paddingVertical: 0 },
	chipsWrap: { marginTop: spacing.m, marginHorizontal: -spacing.l },
	chips: { gap: spacing.s, paddingHorizontal: spacing.l },
	chip: {
		borderRadius: radius.pill,
		borderWidth: 1,
		borderColor: colors.line1,
		paddingHorizontal: 14,
		paddingVertical: 9,
	},
	chipOn: { borderColor: colors.line3, backgroundColor: colors.s3 },
	destaque: { marginTop: spacing.l },
	destaqueStage: { alignSelf: 'center', marginBottom: spacing.s },
	destaqueRow: {
		flexDirection: 'row',
		alignItems: 'baseline',
		justifyContent: 'space-between',
		gap: spacing.m,
		marginTop: 6,
	},
	destaqueNome: { color: colors.text, flex: 1 },
	gridWrap: { marginTop: spacing.xl },
	grid: {
		flexDirection: 'row',
		flexWrap: 'wrap',
		justifyContent: 'space-between',
		rowGap: spacing.l,
	},
	tile: { flexBasis: '48%' },
	tileBox: {
		aspectRatio: 1,
		borderRadius: radius.tile,
		borderWidth: 1,
		borderColor: colors.line2,
		backgroundColor: colors.s1,
		alignItems: 'center',
		justifyContent: 'center',
	},
	tileImg: { width: '78%', height: '78%' },
	tileNome: { color: colors.text, marginTop: spacing.s, marginBottom: 2 },
	vazio: { color: colors.text2, textAlign: 'center', paddingVertical: spacing.xl },
	protecao: { marginTop: spacing.xl, gap: 4 },
});
