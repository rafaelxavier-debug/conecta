import { LinearGradient } from 'expo-linear-gradient';
import React, { useEffect, useMemo, useRef } from 'react';
import { Animated, StyleSheet, useWindowDimensions, View, ViewStyle } from 'react-native';
import Svg, {
	Circle,
	Defs,
	G,
	Line,
	LinearGradient as SvgGradient,
	Path,
	RadialGradient,
	Rect,
	Stop,
} from 'react-native-svg';
import { colors, radius } from '../theme';

// Mapa do módulo Entregas — abstração desenhada, não um Google Maps quebrado.
//
// Direction 02: o chão é a escada de superfície (bg1 → bg0), as ruas são as
// MESMAS hairlines das listas (line1/line2) e as avenidas são `s3`. O único
// dado colorido é a rota percorrida — e o entregador é a ponta dessa rota, um
// sinal só. Nenhum label, nenhum POI: o mapa é contexto, o painel é conteúdo.

// Malha irregular de propósito: espaçamento uniforme lê como papel milimetrado.
const AVENIDAS_V = [0.55];
const AVENIDAS_H = [0.66];
const RUAS_V = [0.07, 0.19, 0.3, 0.41, 0.67, 0.78, 0.91];
const RUAS_H = [0.08, 0.16, 0.3, 0.39, 0.47, 0.58, 0.76, 0.86, 0.94];

// Quadras: retângulos entre ruas, quase invisíveis — só dão massa ao chão.
const QUADRAS: [number, number, number, number][] = [
	[0.19, 0.16, 0.3, 0.3],
	[0.41, 0.3, 0.55, 0.39],
	[0.67, 0.47, 0.78, 0.58],
	[0.07, 0.66, 0.19, 0.76],
	[0.78, 0.76, 0.91, 0.86],
	[0.3, 0.86, 0.41, 0.94],
];

// A rota anda pelas ruas (escada), nunca em linha reta: loja no canto de baixo
// à esquerda, cliente lá em cima à direita.
const ROTA: [number, number][] = [
	[0.19, 0.86],
	[0.19, 0.66],
	[0.41, 0.66],
	[0.41, 0.47],
	[0.67, 0.47],
	[0.67, 0.3],
	[0.78, 0.3],
	[0.78, 0.16],
];

type Props = {
	/** Altura do palco. A largura preenche a tela (full-bleed). */
	height?: number;
	width?: number;
	/** 0–1 — quanto da rota já foi percorrida (trecho amarelo + posição do puck). */
	progress?: number;
	/** Sem rota: a cidade em espera, só o entregador. */
	route?: boolean;
	/** Anel pulsante sob o puck — o indicador "ao vivo" da tela. */
	pulse?: boolean;
	/** Escurece o mapa quando o painel é o protagonista (oferta). */
	dim?: number;
	/** Degradê inferior: o painel nasce do mapa, sem costura. */
	fade?: boolean;
	/** Degradê superior para o chevron de voltar respirar. */
	fadeTop?: boolean;
	style?: ViewStyle;
};

type Ponto = { x: number; y: number; angle: number };

export function FreteMap({
	height = 320,
	width,
	progress = 0,
	route = true,
	pulse,
	dim,
	fade = true,
	fadeTop,
	style,
}: Props) {
	const { width: screen } = useWindowDimensions();
	const W = width ?? screen;
	const H = height;

	const fx = (f: number) => f * W;
	const fy = (f: number) => f * H;

	// Chão + malha: não dependem do progresso, então não voltam a montar a cada
	// frame do frete andando.
	const chao = useMemo(
		() => (
			<G>
				<Rect x={0} y={0} width={W} height={H} fill="url(#mapGround)" />
				<Circle cx={W * 0.5} cy={H * 0.44} r={Math.max(W, H) * 0.62} fill="url(#mapHalo)" />
				<Rect
					x={fx(0.67)}
					y={fy(0.86)}
					width={fx(0.24)}
					height={fy(0.14)}
					rx={8}
					fill="#0E1510"
				/>
				{QUADRAS.map(([x1, y1, x2, y2]) => (
					<Rect
						key={`q${x1}-${y1}`}
						x={fx(x1) + 3}
						y={fy(y1) + 3}
						width={fx(x2 - x1) - 6}
						height={fy(y2 - y1) - 6}
						rx={3}
						fill={colors.s1}
					/>
				))}
				{AVENIDAS_V.map((f) => (
					<Line key={`av${f}`} x1={fx(f)} y1={-6} x2={fx(f)} y2={H + 6} stroke={colors.s3} strokeWidth={5} />
				))}
				{AVENIDAS_H.map((f) => (
					<Line key={`ah${f}`} x1={-6} y1={fy(f)} x2={W + 6} y2={fy(f)} stroke={colors.s3} strokeWidth={5} />
				))}
				<Line
					x1={fx(-0.05)}
					y1={fy(0.3)}
					x2={fx(0.38)}
					y2={fy(-0.05)}
					stroke={colors.s3}
					strokeWidth={4}
				/>
				{RUAS_V.map((f, i) => (
					<Line
						key={`v${f}`}
						x1={fx(f)}
						y1={0}
						x2={fx(f)}
						y2={H}
						stroke={i % 2 ? colors.line1 : colors.line2}
						strokeWidth={i % 2 ? 1 : 1.4}
					/>
				))}
				{RUAS_H.map((f, i) => (
					<Line
						key={`h${f}`}
						x1={0}
						y1={fy(f)}
						x2={W}
						y2={fy(f)}
						stroke={i % 2 ? colors.line1 : colors.line2}
						strokeWidth={i % 2 ? 1 : 1.4}
					/>
				))}
			</G>
		),
		// eslint-disable-next-line react-hooks/exhaustive-deps
		[W, H],
	);

	// Geometria da rota em px + comprimento por trecho (para o dash amarelo e
	// para a posição do entregador virem do MESMO parâmetro).
	const geo = useMemo(() => {
		const pts = ROTA.map(([x, y]) => ({ x: fx(x), y: fy(y) }));
		const segs: number[] = [];
		let total = 0;
		for (let i = 0; i < pts.length - 1; i++) {
			const a = pts[i];
			const b = pts[i + 1];
			const len = Math.hypot(b.x - a.x, b.y - a.y);
			segs.push(len);
			total += len;
		}
		const d = pts.map((p, i) => `${i === 0 ? 'M' : 'L'} ${p.x.toFixed(1)} ${p.y.toFixed(1)}`).join(' ');
		return { pts, segs, total, d };
		// eslint-disable-next-line react-hooks/exhaustive-deps
	}, [W, H]);

	const p = Math.max(0, Math.min(1, progress));
	const driver: Ponto = route
		? pontoEm(geo.pts, geo.segs, geo.total, p)
		: { x: fx(0.46), y: fy(0.53), angle: -22 };

	return (
		<View style={[{ width: W, height: H, backgroundColor: colors.bg0, overflow: 'hidden' }, style]}>
			<Svg width={W} height={H}>
				<Defs>
					<SvgGradient id="mapGround" x1="0" y1="0" x2="0" y2="1">
						<Stop offset="0" stopColor={colors.bg1} />
						<Stop offset="1" stopColor={colors.bg0} />
					</SvgGradient>
					<RadialGradient id="mapHalo" cx="50%" cy="50%" r="50%">
						<Stop offset="0" stopColor="#FFFFFF" stopOpacity={0.035} />
						<Stop offset="0.55" stopColor="#FFFFFF" stopOpacity={0.012} />
						<Stop offset="1" stopColor="#FFFFFF" stopOpacity={0} />
					</RadialGradient>
					<RadialGradient id="mapDriver" cx="50%" cy="50%" r="50%">
						<Stop offset="0" stopColor={colors.yellow} stopOpacity={0.22} />
						<Stop offset="1" stopColor={colors.yellow} stopOpacity={0} />
					</RadialGradient>
				</Defs>

				{chao}

				{route ? (
					<G>
						<Path
							d={geo.d}
							stroke={colors.text3}
							strokeWidth={3.5}
							strokeOpacity={0.5}
							strokeLinecap="round"
							strokeLinejoin="round"
							fill="none"
						/>
						{p > 0 ? (
							<Path
								d={geo.d}
								stroke={colors.yellow}
								strokeWidth={3.5}
								strokeLinecap="round"
								strokeLinejoin="round"
								strokeDasharray={`${(geo.total * p).toFixed(1)} ${geo.total.toFixed(1)}`}
								fill="none"
							/>
						) : null}
						{/* Origem vazada (a loja) e pino cheio (o cliente): dois pesos, zero cor. */}
						<Circle
							cx={geo.pts[0].x}
							cy={geo.pts[0].y}
							r={5.5}
							fill={colors.bg0}
							stroke={colors.text}
							strokeWidth={2}
						/>
						<Path d={pino(geo.pts[geo.pts.length - 1])} fill={colors.text} />
						<Circle
							cx={geo.pts[geo.pts.length - 1].x}
							cy={geo.pts[geo.pts.length - 1].y - 16}
							r={2.6}
							fill={colors.bg0}
						/>
					</G>
				) : null}

				{/* Entregador: disco escuro + chevron amarelo apontando pela rota. */}
				<Circle cx={driver.x} cy={driver.y} r={26} fill="url(#mapDriver)" />
				<Circle
					cx={driver.x}
					cy={driver.y}
					r={13}
					fill="rgba(6,6,5,0.92)"
					stroke={colors.yellowA24}
					strokeWidth={1}
				/>
				<G rotation={driver.angle} originX={driver.x} originY={driver.y}>
					<Path
						d={`M ${driver.x} ${driver.y - 6.4} L ${driver.x + 5.4} ${driver.y + 6} L ${driver.x} ${
							driver.y + 2.6
						} L ${driver.x - 5.4} ${driver.y + 6} Z`}
						fill={colors.yellow}
					/>
				</G>
			</Svg>

			{pulse ? <Pulso x={driver.x} y={driver.y} /> : null}

			{dim ? (
				<View
					pointerEvents="none"
					style={[StyleSheet.absoluteFill, { backgroundColor: `rgba(6,6,5,${dim})` }]}
				/>
			) : null}
			{fadeTop ? (
				<LinearGradient
					pointerEvents="none"
					colors={['rgba(6,6,5,0.85)', 'rgba(6,6,5,0)']}
					style={[styles.fade, { top: 0, height: 96 }]}
				/>
			) : null}
			{fade ? (
				<LinearGradient
					pointerEvents="none"
					colors={['rgba(6,6,5,0)', 'rgba(6,6,5,0.72)', colors.bg0]}
					locations={[0, 0.58, 1]}
					style={[styles.fade, { bottom: 0, height: 112 }]}
				/>
			) : null}
		</View>
	);
}

// Anel "ao vivo" sob o puck. Fica em RN (e não no SVG) para animar na thread
// de UI — o mapa não volta a renderizar por causa do pulso.
function Pulso({ x, y }: { x: number; y: number }) {
	const anim = useRef(new Animated.Value(0)).current;

	useEffect(() => {
		const loop = Animated.loop(
			Animated.timing(anim, { toValue: 1, duration: 1600, useNativeDriver: true }),
		);
		loop.start();
		return () => loop.stop();
	}, [anim]);

	return (
		<Animated.View
			pointerEvents="none"
			style={[
				styles.pulse,
				{
					left: x - 26,
					top: y - 26,
					opacity: anim.interpolate({ inputRange: [0, 1], outputRange: [0.3, 0] }),
					transform: [{ scale: anim.interpolate({ inputRange: [0, 1], outputRange: [0.5, 1.8] }) }],
				},
			]}
		/>
	);
}

/** Pino de destino: gota fechada com o bico exatamente no ponto. */
function pino({ x, y }: { x: number; y: number }) {
	return `M ${x} ${y} L ${x - 5.6} ${y - 11.8} A 7 7 0 1 1 ${x + 5.6} ${y - 11.8} Z`;
}

/** Ponto e rumo a `t` (0–1) do comprimento da polilinha. */
function pontoEm(
	pts: { x: number; y: number }[],
	segs: number[],
	total: number,
	t: number,
): Ponto {
	let d = t * total;
	for (let i = 0; i < segs.length; i++) {
		const len = segs[i];
		if (d <= len || i === segs.length - 1) {
			const f = len === 0 ? 0 : Math.min(1, d / len);
			const a = pts[i];
			const b = pts[i + 1];
			return {
				x: a.x + (b.x - a.x) * f,
				y: a.y + (b.y - a.y) * f,
				angle: (Math.atan2(b.x - a.x, -(b.y - a.y)) * 180) / Math.PI,
			};
		}
		d -= len;
	}
	const last = pts[pts.length - 1];
	return { x: last.x, y: last.y, angle: 0 };
}

const styles = StyleSheet.create({
	fade: { position: 'absolute', left: 0, right: 0 },
	pulse: {
		position: 'absolute',
		width: 52,
		height: 52,
		borderRadius: radius.pill,
		backgroundColor: colors.yellow,
	},
});
