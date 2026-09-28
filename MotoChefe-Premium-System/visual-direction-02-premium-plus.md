# MotoChefe Premium System — Visual Direction 02 (Premium+)

Escopo: protótipo Expo `conecta-proto` (SDK 57). Mantém a identidade da Direction 01 (preto + `#FFD400`, Inter, pill nav, Live Card). Muda o craft: material, luz, render real, escala tipográfica, disciplina do amarelo, motion.

---

## 1. Diagnóstico

O atual lê como "menos premium" porque não tem **material**: tudo é `#1A1A18` chapado sobre `#0A0A0A` com a mesma hairline de 9%, sem highlight de aresta, sem gradiente, sem escada de superfície — cards são "retângulos um pouco menos pretos", e o mesmo raio de 22–28px em card, pill, chip, nav e badge achata tudo no mesmo plano. O **veículo é line-art** centrado em 3 telas; Tesla, Polestar, Rivian e BMW usam o produto com luz (reflexo especular, sombra de contato) pousado direto no fundo — o nosso lê como ícone, não como a moto do cliente. O **amarelo aparece 9–12 vezes por tela** (wordmark, badge, dot, nós, labels, CTA, 4 ícones, 2 itens de nav, segmented 200×56px de amarelo puro para um filtro) — quando tudo é acento, nada é sinal; e o glow radial a 16% sobre preto vira ocre sujo no canto, longe da moto. A **tipografia não tem escala**: displayXL 24px, título de tela centrado a 17px (nav bar iOS genérica), `R$` e `HH:MM` sem tabular nums, micro-caps 9–10px usado para tudo; os cinzas Tailwind frios (`#9CA3AF`) sobre pretos quentes dão o choque sutil de "template". Por fim, **cada tela tem três protagonistas ou nenhum** e só o pulse anima.

---

## 2. Referências-chave

| # | App · Tela | Mobbin | Lição específica para o Conecta |
|---|---|---|---|
| 1 | **Tesla · Home "Blackstar" carregando** | https://mobbin.com/screens/c0a37ffb-23c3-44d7-a3e8-fd50735582e0 | Render fotorreal pousado DIRETO no `#0d0d0d`, sem card. Um único painel elevado por tela. Telemetria em string inline com middle dots. Acento só onde há energia viva. → Live Card vira **palco + um painel**, não card com moto dentro. |
| 2 | **Tesla · Service** | https://mobbin.com/screens/863d9293-508b-4d6c-b102-33567304c660 | O mesmo render reaparece menor como cabeçalho; CTA cinza `#2a2a2a` quando nada é urgente; lista texto + chevron + hairline, zero cards. → "Para você", Histórico e Agendamentos viram listas com hairline. |
| 3 | **Polestar · Home "33% / 65 mi"** | https://mobbin.com/screens/326365c7-df35-49a2-9fbf-fd6648ca1b2a | Numeral "2" a ~220pt em `#2a2a2a` como marca d'água; só 3 cinzas; acento binário (tile inteiro na cor quando ativo). → Marca d'água "CPx" atrás da moto; custo zero. |
| 4 | **Polestar · Car status "All good."** | https://mobbin.com/screens/c0029cca-3635-4457-88b9-aebb38affec9 | Status é uma frase em 24pt, não um badge; checklist label/valor com hairlines; CTA neutro. → Modelo do Acompanhamento. |
| 5 | **Polestar · Exterior top-down** | https://mobbin.com/screens/10c957b4-6c3e-45e2-b5f6-865fdb5d7088 | Luz de estúdio = vinheta no chão + sombra de contato; título/subtítulo em dois tons no mesmo corpo. → Tratamento do render e par "Em execução / desde 10:30". |
| 6 | **Rivian · Home 61%** | https://mobbin.com/screens/4676f770-ecae-4dc1-856a-4bd60dfa4614 | Um número herói sem rótulo (~64pt regular); 3 botões circulares, só 1 preenchido. → Modo "com você" da home: bateria gigante; quick actions circulares. |
| 7 | **Rivian · Charging crop na roda** | https://mobbin.com/screens/fdd5e60c-a1d2-4525-94ce-8b4bffe986a8 | O enquadramento do veículo muda com o estado; faixa "ao vivo" docada no topo. → Crop por etapa da OS + crossfade. |
| 8 | **My BMW · "ALL GOOD" atrás do carro** | https://mobbin.com/screens/376fe4ca-1e62-4256-99ee-a8c35521aacb | Frase de estado em display ~96pt atrás do render; stat em hairline de 1px + numeral editorial; timestamp de confiança "Updated from vehicle…". → "Atualizado pela oficina há 12 min". |
| 9 | **WHOOP · Recovery 57%** | https://mobbin.com/screens/7bea0326-7a57-4132-9667-0373012375f9 | Preto + amarelo fica luxuoso quando o amarelo é só o dado (anel) e há 3 registros tipográficos (caps tracked / numeral / corpo). → Regra ≤3 toques de amarelo. |
| 10 | **Eight Sleep · Temperature "+2"** | https://mobbin.com/screens/fa64d65a-51ca-46f8-adf6-5c4bba3ffa8e | Brilho radial nasce DENTRO do card e muda de matiz com o estado. → Glow do painel do Live Card dirigido por status. |
| 11 | **Linear Mobile · My issues** | https://mobbin.com/screens/2b4047d8-3247-40db-8e3e-9e0d6b982f91 | Lista sem card; glifo de status com matiz; nav pill hairline + ação circular destacada; segmented com ativo em cinza escuro. → Segmented e listas. |
| 12 | **Bolt Food · Arriving** | https://mobbin.com/screens/9509b853-f44c-425e-81c0-c6e96efffe2c | Estado em 40pt light; timestamps em coluna esquerda alinhada à direita; nó atual = anel vazado. → Timeline do Acompanhamento. |
| 13 | **Posh · Total Due** | https://mobbin.com/screens/eb965762-076e-4c8b-b9ac-77156c322cc9 | Total aparece uma vez, 40pt, dentro do bloco de itens; CTA único abaixo. → Orçamento. |
| 14 | **Grok · SuperGrok card** | https://mobbin.com/screens/85704820-d600-4d30-9a78-f1ad48aba7f6 | Borda hairline mais clara que o fundo (edge light); CTA branco. → Receita do `Surface`. |

---

## 3. Princípios Premium+

1. **Uma fonte de luz por tela, e ela é o dado.** Amarelo `#FFD400` em no máximo 3 pontos por tela: CTA primário, etapa/estado ativo, 1 indicador "ao vivo". Ícones, labels, wordmark, segmented, bordas de card e itens de nav: nunca amarelos. Sem urgência o CTA é branco (`#F5F5F5` / texto `#0A0A0A`).
2. **Material, não fill.** Toda superfície tem gradiente vertical de 1 degrau (`s2→s1`), borda `rgba(255,255,255,0.07)` e rim light de 1px no topo `rgba(255,255,255,0.12)`. Zero drop-shadow em cards (Linear); profundidade vem da escada de 5 cinzas.
3. **A moto pousa na página.** Render PNG da CPx sem container, sobre gradiente de estúdio + elipse de sombra de contato + linha de chão. Tamanho ≥ 100% da largura do conteúdo; sangra pela borda direita no Live Card. Glow amarelo só atrás/sob a moto, nunca no canto.
4. **Um herói por tela.** Home/oficina = estado ou ETA; Home/com você = bateria em %; Orçamento = total; Agendar = data escolhida; Acompanhamento = frase de estado. Herói em Inter Display ≥ 34pt, tudo o mais ≤ 20pt.
5. **Hairlines antes de cards.** Container só para o item vivo (OS em andamento, orçamento pendente, proposta de horário). Listas = linhas de 56–64px com separador `rgba(255,255,255,0.06)` inset à esquerda do texto.
6. **Raio é hierarquia.** `pill` só em CTA, nav e botões circulares; painel 24; card 20; tile/slab 14; chip técnico 8; raio interno = externo − padding.
7. **Três registros tipográficos.** Kicker caps tracked (11/600, +0.10em, 55% branco) — um por bloco; corpo Inter Regular/Medium 15; numeral display Inter Display 500–800 com `tabular-nums`. Datas, preços e horas SEMPRE tabulares.
8. **Motion com timing.** Press 120/160ms `bezier(0.23,1,0.32,1)`; entradas `opacity 0→1 + translateY 8→0` 260ms com stagger 40ms; mudanças de estado 400ms crossfade; springs `stiffness 320 / damping 28`; haptics em toda seleção.

---

## 4. Tokens

### 4.1 Cores (substitui `theme/colors.ts`)

```ts
export const colors = {
  // Escada de superfície (neutra; o amarelo é a única cor quente)
  bg0: '#050505',        // canvas / fundo de tela
  bg1: '#0B0B0B',        // seção / sheet / fundo do scroll com gradiente
  s1:  '#121212',        // card padrão
  s2:  '#181818',        // card elevado / topo do gradiente de card
  s3:  '#1F1F1F',        // slab, input, chip inativo, thumb do segmented
  s4:  '#272727',        // pressed / hover de s3
  s5:  '#303030',        // borda forte / ícone desabilitado

  line1: 'rgba(255,255,255,0.06)',   // hairline de lista
  line2: 'rgba(255,255,255,0.10)',   // borda de card / input
  line3: 'rgba(255,255,255,0.16)',   // foco / ring "hoje"
  rim:   'rgba(255,255,255,0.12)',   // 1px topo de Surface (edge light)
  rimHero: 'rgba(255,255,255,0.18)', // 1px topo do painel do Live Card

  text:  '#F5F5F5',
  text2: '#9E9E9E',   // 62%
  text3: '#6A6A6A',   // 42%
  text4: '#454545',   // desabilitado / passado

  // Amarelo — acento = estado
  yellow:     '#FFD400',
  yellowHi:   '#FFE14D',  // topo do gradiente do CTA / núcleo de luz
  yellowLo:   '#F2C800',  // base do gradiente do CTA
  yellowInk:  '#141200',  // texto sobre amarelo
  yellowA10:  'rgba(255,212,0,0.10)',  // fill tonal
  yellowA24:  'rgba(255,212,0,0.24)',  // borda tonal
  yellowA40:  'rgba(255,212,0,0.40)',  // linha de chão (pico)
  yellowGlow: 'rgba(255,212,0,0.14)',  // atmosfera (centro do radial)

  // Estado (fill 10% / borda 24% / texto na cor)
  success: '#3ECF8E',  attention: '#FF9F1C',  danger: '#F0564A',  info: '#4DA3FF',

  // Marca d'água tipográfica
  watermark: '#111111',
} as const;
```

Regras: `#FFD400` nunca é fundo de área > 56px de altura exceto o CTA primário. `attention` é laranja (não `#FBBF24`) para não competir com o amarelo da marca. Cinzas neutros — apagar `#9CA3AF`/`#6B7280`/`#1A1A18`/`#232321`.

**Gradientes e luz (valores):**
- `screen`: `LinearGradient ['#111111','#0B0B0B','#050505'] locations [0,0.45,1]` vertical.
- `studioKey` (atrás da moto): SVG `RadialGradient` branco `cx 50% cy 38% r 60%`, stops `0 → #FFFFFF@0.07`, `0.6 → @0.02`, `1 → 0`.
- `groundGlow` (sob as rodas, só quando estado = vivo): elipse `rx 60% ry 14%` em `cy 92%`, stops `0 → #FFE14D@0.26`, `1 → 0`.
- `groundShadow`: elipse preta `rgba(0,0,0,0.7)`, largura 70% da moto, altura 9%, `feGaussianBlur stdDeviation 10`.
- `groundLine`: `LinearGradient horizontal [transparent, yellowA40, transparent]` height 1.
- `surface`: `LinearGradient ['#181818','#121212']` vertical + rim 1px topo `inset 12px` em gradiente horizontal `[transparent, rim, transparent]`.
- `panelGlow` (painel do Live Card, dirigido por status): radial `cx 85% cy 110% r 70%`: recebida → `#FFFFFF@0.04`; em execução → `#FFD400@0.10`; pronta → `#FFD400@0.18` + groundLine @0.55; entregue → `#3ECF8E@0.06`.
- `ctaYellow`: `LinearGradient ['#FFE14D','#F2C800']` vertical + highlight 1px topo `rgba(255,255,255,0.38)`.

### 4.2 Tipografia (substitui `theme/typography.ts`)

Famílias: `InterDisplay` (opsz 32: Light 300, Regular 400, Medium 500, Bold 700, ExtraBold 800, Black 900 — baixar do release 4.x em rsms.me/inter, carregar via `expo-font`) para tudo ≥ 20px; `Inter` (texto, do `@expo-google-fonts/inter`) para ≤ 17px.

| Token | Família/peso | Tamanho/lh | Tracking | Uso |
|---|---|---|---|---|
| `hero` | InterDisplay 500 | 64/68 | −0.035em | `87%`, `18:00`, data escolhida |
| `heroSm` | InterDisplay 500 | 48/52 | −0.03em | total do orçamento, ETA no Acompanhamento |
| `displayXL` | InterDisplay 800 | 34/38 | −0.03em | estado ("Em execução"), lockup |
| `display` | InterDisplay 700 | 26/30 | −0.025em | título de tela, mês |
| `title` | InterDisplay 700 | 20/24 | −0.02em | nome do modelo, total |
| `heading` | Inter 600 | 17/22 | −0.01em | título de row |
| `body` | Inter 400 | 15/22 | 0 | corpo |
| `bodyMd` | Inter 500 | 15/22 | 0 | label de lista |
| `caption` | Inter 400 | 13/18 | 0 | subtítulo |
| `kicker` | Inter 600 | 11/14 | +0.10em, uppercase | um por bloco |
| `micro` | Inter 500 | 11/14 | +0.01em | timestamps, unidades |
| `numeral` | InterDisplay 600 | 22/26 | −0.02em | stat row |
| `numeralSm` | Inter 600 | 15/20 | 0 | valor em lista |
| `watermark` | InterDisplay 900 | 200/200 | −0.06em | "CPx" atrás da moto |

Todos os numerais e horários: `fontVariant: ['tabular-nums']`. Kicker com `fontFeatureSettings`-equivalente não existe em RN — usar `textTransform: 'uppercase'`. Unidade ao lado de numeral: `micro` em `text2`, baseline alinhada (`alignItems:'baseline'`).

### 4.3 Raios (substitui `theme/radius.ts`)

`chip 8 · input 12 · tile 14 · card 20 · panel 24 · pill 999`. Regra concêntrica: elemento interno = externo − padding (painel 24 com padding 20 → CTA interno em pill está OK, card interno 8→ usa `chip`). Apagar `LG 22` e `Hero 28`.

### 4.4 Sombras / glow

- Cards: nenhuma.
- Nav pill: `shadowColor #000, opacity 0.55, radius 24, offset {0,12}`; Android `elevation 0` + `View` absoluta abaixo com radial preto @0.5 (elevation preta some no preto).
- CTA amarelo: iOS `shadowColor #FFD400, opacity 0.28, radius 24, offset {0,10}`; Android: elipse SVG radial `#FFD400@0.30→0`, largura 80% do botão, altura 28, `bottom −14`.
- Nó ativo de progresso: `shadowColor #FFD400, opacity 0.6, radius 8` + ring pulse 1.6s.
- Dot de StatusPill: `shadowColor = fg, opacity 0.8, radius 4`.

### 4.5 Motion

```ts
export const motion = {
  pressIn:  { duration: 120, easing: Easing.bezier(0.23, 1, 0.32, 1), scale: 0.97 },
  pressOut: { duration: 160, easing: Easing.bezier(0.23, 1, 0.32, 1) },
  enter:    { duration: 260, stagger: 40, translateY: 8, easing: Easing.out(Easing.cubic) },
  push:     { duration: 300, easing: Easing.bezier(0.32, 0.72, 0, 1) },   // stack
  thumb:    { stiffness: 320, damping: 28 },                                // segmented / nav
  state:    { duration: 400, easing: Easing.out(Easing.cubic) },            // glow, crop, rail
  countUp:  { duration: 600 },
  pulse:    { period: 1600 },
  parallax: { amplitude: 6 },                                               // useAnimatedSensor
};
```
Haptics: `selectionAsync` em chip/dia/tab; `impactAsync(Light)` em press de row; `impactAsync(Medium)` em Aprovar/Aceitar; `notificationAsync(Success)` ao concluir assinatura.

---

## 5. Componentes

### `Surface` (novo primitivo; substitui o corpo de `Card`, painel do `LiveCard`, `Timeline`, pad de assinatura)
`LinearGradient ['#181818','#121212']`, `borderWidth 1 line2`, `borderRadius 20` (prop `panel` → 24, `rimHero`), rim: `View` absoluta `top 0, left 12, right 12, height 1` com `LinearGradient horizontal [transparent, rim, transparent]`. Padding 18 (panel 20). Prop `glow?: 'received'|'live'|'ready'|'done'` renderiza o `panelGlow` (SVG absoluto, `pointerEvents none`). Prop `accent` → borda `yellowA24` + barra esquerda 3px `yellow` (só para o item vivo).

### `VehicleStage` (substitui `MotoPlaceholder`/`VehicleHero`)
Props: `variant: 'side'|'cropRear'|'cropFront'`, `size` (largura em px), `glow: boolean`, `reflection: boolean`, `watermark?: string`. Camadas (de trás para frente): `watermark` Text 200/900 `#111111` centralizado 12% acima das rodas → `studioKey` radial → `groundGlow` (se `glow`) → `groundShadow` elipse blur → imagem (`expo-image`, `contentFit 'contain'`, `transition {duration 300, effect 'cross-dissolve'}`, `cachePolicy 'memory-disk'`) → reflexo opcional (`MaskedView` + imagem `scaleY −1`, opacity 0.12, máscara gradiente 1→0 em 44px) → `groundLine`. Parallax ±6px via `useAnimatedSensor(GRAVITY)`. Crops via `contentPosition` + `size` 1.6× e `overflow hidden` no pai. Uma só instância animada por tela.

### `LiveCard` → vira `LiveStage` (home) = **palco + painel**
- Palco (sem borda, full-bleed até as margens de 20): kicker `SUA MOTO · AGORA` com dot pulse (único indicador vivo) · `VehicleStage side size=width*1.08` ancorado `right −14%` · watermark `CPx`.
- Painel (`Surface panel glow={status}`): esquerda = herói (`hero 64` "18:00" + `micro` "previsão · hoje" em `text2`), direita = `StatusWord` ("Em execução" `title 20` branco + "desde 10:30 · há 2h14" `caption text2` tabular). Abaixo: `ProgressSteps` (1 linha) · `StatRow` (3 colunas) · CTA `Button size 44 variant ghost` "Acompanhar" com `ArrowUpRight 16`. Quatro toques de amarelo no máximo: dot pulse, nó ativo, glow, nada no CTA (ghost branco).
- Modo `withOwner` (moto não está na oficina): herói = `87%` `hero 64` + `micro` "bateria", `StatusWord` "Pronta para rodar · 62 km"; sem progress; glow `done`.

### `Button`
- `primary`: altura 56 (small 44), `pill`, `ctaYellow` gradiente + highlight 1px + glow amarelo; label `Inter 700 15/−0.01em` `yellowInk`; ícone 18 à direita quando houver. Só para urgência/ação principal da tela.
- `neutral` (novo, default para CTA sem urgência): fill `#F5F5F5`, label `#0A0A0A`, sem sombra.
- `ghost`: fill `rgba(255,255,255,0.04)`, borda `line2`, rim 0.08, label `text`.
- `text`: label `Inter 600 13` `text2`, sem container ("Recusar", "Criar conta").
- `circle` (novo): 56×56 pill, ícone 20; `filled` (amarelo) ou `outline` (borda `line2`); label `micro` 8px abaixo. Para quick actions (Rivian/inDrive).
- Press: `usePressScale()` 0.97 com os timings de 4.5 + overlay `rgba(0,0,0,0.08)` em primary.
- Split CTA do Orçamento: **removido** (total aparece uma vez no bloco).

### `Card`
Vira alias de `Surface`. Default sem `accent`. Uso permitido: item vivo, mecânico, proposta de horário, bloco de itens do orçamento, stat tiles. Listas não usam.

### `StatusPill`
Fill `cor@0.10`, borda `cor@0.24`, texto `Inter 600 12/+0.02em` na cor, dot 6px com glow de LED, `paddingVertical 6 paddingHorizontal 11`, raio `pill`. Kinds: `live` (yellow), `success`, `attention` (laranja — substitui "pending" cinza), `danger`, `neutral` (`text2`). Nunca fill sólido. Usado em listas (Agendamentos), nunca duplicando um `StatusWord` já presente na tela.

### `StatusWord` (novo)
Par título/subtítulo em dois tons (Polestar): `title 20` ou `displayXL 34` `text` + `caption text2` tabular. Substitui badge + label de stepper + texto de timeline quando o estado já é o herói.

### `Segmented`
Trilho `rgba(255,255,255,0.05)` + borda `line1`, raio 12, altura 44; thumb `s3` raio 8 (concêntrico) com rim 0.12 e `withSpring(thumb)`; texto ativo `Inter 600 13` `text`, inativo `text2`. Zero amarelo.

### `ListRow`
Altura 60, sem card: ícone Lucide 20 stroke 1.5 `text2` (sem slab, sem amarelo) · título `bodyMd text` · subtítulo `caption text2` · trailing (valor `numeralSm` tabular, `StatusPill` ou `ChevronRight 18 text3`) · separador `line1` inset `left 48` (alinhado ao texto). Press: fundo `rgba(255,255,255,0.03)` + scale 0.985. Entrada staggered.

### `ScreenHeader`
Editorial, alinhado à esquerda: linha 1 = `ChevronLeft 24` sem círculo (hit 44) + trailing opcional (`circle outline 40`); linha 2 = kicker opcional (`text2`, nunca amarelo) + `display 26` título; `marginBottom 24`. O gear do dev-client não existe em capturas (desligar FAB no dev menu).

### `ProgressSteps`
Trilho 2px: feito = `LinearGradient ['#FFD400','#FFB800']`; restante = `#FFD400@0.18` (mesmo matiz apagado, Apple Fitness — apaga o tracejado de 8 Views). Nós 8px (`s5` futuros, amarelo feito); nó ativo 14px borda 3 amarela + glow + ring pulse. Um único label abaixo: `"Etapa 2 de 4 · Em execução"` `micro text2` com a palavra do estado em `text`. Rail anima `width withTiming 600ms` no mount.

### `Timeline` (Acompanhamento)
Checklist Bolt/Polestar: coluna esquerda 56px com timestamp `micro tabular text2` alinhado à direita · nó: feito = check 18 amarelo preenchido; atual = anel vazado 18 borda 2 amarela + pulse; futuro = anel `s5`; linha contínua 2px (`yellow` até o atual, `#FFD400@0.18` depois) · direita: título `bodyMd` (futuros a opacity 0.45) + frase real da oficina em `caption text2` (omitir quando não houver — sem "Aguardando finalização"). Sem card em volta; separadores `line1`.

### Tab bar (`PillTabBar`)
`BlurView tint 'dark' intensity 45` (Android: `blurMethod 'dimezisBlurViewSdk31Plus'` + `BlurTargetView` no scroll raiz), fill `rgba(14,14,14,0.72)`, borda `line2`, rim 0.14, raio pill, altura 64, `bottom 16 + insets.bottom`, sombra preta. **4 itens, sem círculos**: Moto (home) · Serviços · Mensagens · Conta. Thumb ativo = segmento `rgba(255,255,255,0.08)` 52×44 raio pill deslizando com `withSpring(thumb)`; ícone ativo `#FFD400` 22, inativos `#9E9E9E` 22 stroke 1.5; labels `micro` só no ativo (aparece com fade). Tap: `selectionAsync` + scale 0.94/110ms. `paddingBottom` do scroll = 100 + insets.

### `StatRow` (novo — bateria / autonomia / odômetro)
Não é tile: 3 colunas iguais separadas por hairline vertical `line2` 24px; cada uma = `numeral 22` + unidade `micro text2` na baseline + kicker abaixo (`BATERIA / AUTONOMIA / ODÔMETRO`). Valores: `87 %`, `62 km`, `4.812 km`. Bateria com mini-barra 2px abaixo do numeral (`yellow` preenchido / `#FFD400@0.18` restante) — é o único dado amarelo quando a moto está com o dono.

### `StatTile` (Histórico/Conta)
`Surface` raio 14, padding 16, kicker + `numeral 22` tabular. Máximo 2 por linha.

### `MechanicRow` (novo)
Avatar 44 raio 14 (foto, fallback iniciais em `s3`) · "Carlos Mendes" `bodyMd` · "Mecânico · Box 03 · desde 2019" `caption text2` · dois `Button circle outline 44` (MessageCircle, Phone) à direita. Dentro de `Surface` só no Acompanhamento.

### `DarkMap` (novo)
Proto: `react-native-svg` com malha de ruas (`Path` stroke `#2A2D33` 1–3px sobre `#141619`, quadras `#1A1C20`, parque `#15201A`), pin amarelo 10px com ring pulse, rota `#FFD400` 2.5px com glow 0.4. Produção: `react-native-maps` com style JSON dark dessaturado (asfalto `#2a2d33`, labels off) ou Mapbox Static dark. Raio 20, altura 160, sobreposto por gradiente inferior para o texto.

---

## 6. Telas

### 01 · Login
1. Fundo `screen` + `studioKey` deslocado `cx 70% cy 45%`.
2. `VehicleStage side size=width*1.5 glow reflection` ancorado `right −22%`, rodas a 46% da altura, cortada pela borda direita (`overflow hidden`) — protagonista.
3. Terço inferior, alinhado à esquerda (padding 24): lockup por contraste de peso — `MOTOCHEFE` `displayXL 40/900/−0.04em` branco + `Conecta` `InterDisplay 300 40` `#FFD400` na linha seguinte; frase `body text2` "Sua moto e sua oficina, em tempo real." Apagar "PREMIUM URBAN MOBILITY" e o sub-kicker tracked.
4. `Button primary 56` "Entrar" (único amarelo de superfície) · `Button text` "Criar conta" · `micro text3` versão/privacidade.
5. Motion: moto `FadeIn 600 + translateX 24→0`; lockup `FadeInUp 420 delay 200`; CTA `FadeInUp delay 380`.
Amarelo: "Conecta", CTA, groundGlow = 3.

### 02 · Home "Sua moto agora" (tab Moto; arquivo `servicos.tsx` hoje)
1. Top bar: "Olá, Rafael" `title 20` + "Super Soco CPx · Placa ABC1D23" `caption text2`; trailing `circle outline 40` sino com dot amarelo 6px (conta como indicador? não — sino só quando há notificação não lida; então remover o dot pulse do kicker nesse caso). Sem wordmark textual.
2. `LiveStage` (palco + painel) conforme §5 — modo `inShop` quando há OS ativa; modo `withOwner` caso contrário. Herói: `18:00` (ETA) ou `87%`.
3. `StatRow` dentro do painel (bateria / autonomia / odômetro) — no modo `inShop` substitui por string inline Tesla: `OS #10432 · Recebida 09:10 · Box 03 · MotoChefe SJC` `caption text2`.
4. Quick actions: 3 `Button circle` em linha, label abaixo — "Agendar" (Calendar), "Oficina" (MessageCircle), "Como chegar" (Navigation). Preenchido só o que é urgente (nenhum por default → todos outline).
5. Pendência (só se existir): `Surface accent` — kicker `AGUARDA SUA APROVAÇÃO` (`text2`) · "Orçamento #1043" `heading` · "R$ 480,00" `numeral 22` tabular à direita · "Pneu traseiro, pastilha, câmara · MotoChefe SJC" `caption` · `Button small neutral` "Ver e aprovar".
6. Kicker `ATALHOS` + 3 `ListRow` sem card: Meus agendamentos (subtítulo = próximo: "Qui 23 mai · 09:00"), Histórico ("4 serviços · R$ 1.230 em 2025"), Manual e garantia.
7. Nav pill 4 itens.
Sai: badge "Em execução" no topo do card, 4 labels do stepper, 4 cards idênticos, ícones amarelos em slabs, botão amarelo "Acompanhar serviço" (vira ghost no painel).

### 03 · Orçamento
1. `ScreenHeader`: kicker `ORÇAMENTO #1043 · MOTOCHEFE SJC` + título "Pneu traseiro e freios" (`display 26`, o serviço, não o número).
2. Bloco herói: "R$ 480,00" `heroSm 48` tabular + "válido até 13 mai · 18:00" `caption text2`. Única aparição grande do total.
3. `Surface` "Itens" (título fora, `kicker`): rows label/valor — esquerda "Mão de obra técnica" `bodyMd text` + "Diagnóstico e reparo" `caption text2`; direita `R$ 180,00` `numeralSm` tabular coluna fixa 96. Peças com prefixo `1×` `micro text3` antes do nome. Separadores `line1`. Última linha "Total" `heading` + valor `title 20` (sem repetir em barra amarela).
4. Linha `ListRow` "Fotos do diagnóstico (3)" com thumbnails 40px, chevron.
5. Barra inferior sticky (`BlurView` + hairline topo): `Button primary 56 flex 1` "Aprovar e assinar" (urgência real → amarelo) + `Button text` "Recusar" (cinza; vermelho só no diálogo).
6. Assinatura = bottom sheet ao tocar Aprovar: pad 180px `Surface`, linha-base `Line strokeDasharray '4 6'` `line3` a 72% com "×" `micro`, placeholder "Assine aqui" `text3` que some no 1º traço, traço `#FFD400` 2.5 round, "Limpar" = `RotateCcw 16` `text2`; `notificationAsync(Success)` ao confirmar.
Amarelo: CTA + traço da assinatura = 2.

### 04 · Agendar
1. `ScreenHeader` título "Agendar serviço"; kicker `MOTOCHEFE SJC · BOX 03`.
2. Herói: data escolhida — "14" `hero 64` + "sábado, maio" `caption text2` à direita na baseline; ao mudar, crossfade 180ms.
3. Fita horizontal de 14 dias (`FlatList horizontal snapToInterval 64`): item 56×76 raio 14 `s1` + rim — weekday `micro text2` + dia `numeral 20` tabular; disponível = dot 4px `text2` (não amarelo); hoje = ring `line3`; selecionado = fill `#F5F5F5` + texto `#0A0A0A` (seleção branca, Resy); passado opacity 0.35. Chevrons de mês removidos — rolagem contínua com kicker de mês sticky.
4. Horários: grupos `MANHÃ` / `TARDE` (kicker), rows 52px sem card: `14:00` `heading` tabular + "2 vagas · 45 min" `caption text2`; selecionado = barra esquerda 3px branca + `Check 16`; lotado = opacity 0.35 + "lotado". `selectionAsync` + `LinearTransition`.
5. Barra sticky: resumo "Sáb 14 mai · 14:00" `bodyMd` + "Revisão geral · MotoChefe SJC" `caption` + `Button primary 52` "Solicitar" (o amarelo da tela).
Sai: grid 7×6 stock, 8 pílulas, dia selecionado em disco amarelo.

### 05 · Meus agendamentos
1. `ScreenHeader` "Agendamentos" + `Segmented` Próximos/Passados (sem amarelo).
2. Proposta (item vivo): `Surface accent glow='live'` — kicker `NOVO HORÁRIO PROPOSTO` `text2` com `Clock 12` laranja + "responda até 13 mai · 18:00" `micro attention`; "Sáb 14 mai · 14:00" `title 20` tabular; "Proposto pela MotoChefe SJC" `caption`; ações: `Button primary 48 flex 1` "Aceitar" + `Button text` "Recusar".
3. Lista sem card, rows de ticket 72px: bloco de data 52px à esquerda — "23" `numeral 22` + "MAI" `micro text3` + "QUI" `micro`; hairline vertical `line2`; serviço `bodyMd` ("Revisão geral") + "MotoChefe SJC · 09:00" `caption`; `StatusPill` à direita (`success` Confirmado / `attention` Aguardando).
4. Vazio: `VehicleStage side size 200 opacity 0.35` + "Nenhum agendamento." `title` + `Button neutral` "Agendar".
Amarelo: Aceitar + glow = 2.

### 06 · Histórico
1. `ScreenHeader` "Histórico".
2. 2 `StatTile`: `SERVIÇOS` "4" · `INVESTIDO 2025` "R$ 1.230".
3. Lista agrupada por mês (kicker sticky `2025 · ABRIL`), rows 64px sem card: `CircleCheck 16 success` + serviço `bodyMd` ("Pneu traseiro + freios") + "MotoChefe SJC · 12 abr" `caption`; valor `numeralSm` tabular à direita + chevron. Sem "Serviço concluído" verde repetido.
4. Detalhe expande inline (`LinearTransition 220`, um aberto por vez) com as linhas label/valor do Orçamento e "Baixar nota" `Button text` com `FileDown 14`.
Amarelo: zero (nada vivo nesta tela).

### 07 · Acompanhamento
1. `ScreenHeader` kicker `SERVIÇO #10432` + dot pulse (`AO VIVO`); título omitido — o herói é o estado.
2. Herói (BMW "ALL GOOD"): "EM EXECUÇÃO" `watermark 96/900` `#111111` atrás; `VehicleStage cropRear size=width*1.4 glow` sobreposto (crop muda por etapa: recebida = lateral, execução = traseira/roda, pronta = lateral, entregue = frontal; crossfade 400); por cima `StatusWord displayXL`: "Sua moto está em execução." `displayXL 34` + "desde 10:30 · há 2h14 · atualizado pela oficina há 12 min" `caption text2` tabular (contador 30s).
3. Painel ETA (`Surface panel glow='live'`): "Pronta em ~3h 20min" `title 20` + "entre 17:30 e 18:00 · tolerância 30 min" `caption`; `ProgressSteps` com label único.
4. `MechanicRow` em `Surface`.
5. `Timeline` checklist (sem card), eventos com frase real ("Pneu traseiro trocado · foto") e thumbnails 40px onde houver.
6. `DarkMap` 160px "Onde está" — pin da oficina, "MotoChefe SJC · 2,4 km" `caption`, `Button circle outline` Navigation sobre o mapa.
7. Rodapé: `Button neutral 52` "Falar com a oficina" (sem urgência → branco) + `Button text` "Ver fotos (3)".
Amarelo: dot pulse, nó ativo/rail, glow do painel = 3. Sai: Live Card repetido, badge "Em execução", captions placeholder.

---

## 7. Assets — Super Soco CPx

URLs verificadas (HTTP 200, PNG com alpha real, perfil lateral, roda dianteira à direita, luz de estúdio neutra):

| Uso | URL |
|---|---|
| Principal (preta) | `https://vmoto.com/assets/Products/CPx/_800xAUTO_crop_center_90_partition/CPX_BLACK_2025-07-16-095608_ccbm.png` (800×514) |
| Variante branca | `https://vmoto.com/assets/Products/CPx/_800xAUTO_crop_center_90_partition/CPX_WHITE.png` |
| Variante vermelha | `https://vmoto.com/assets/Products/CPx/_800xAUTO_crop_center_90_partition/CPX_RED.png` |
| Crop justo (preta) | `https://vmoto.com/assets/_640x400_crop_bottom%20center_partition/CPX_2026_Vehicles_Menu.png` (640×400) |

Cópias locais: `C:\Users\rafae\AppData\Local\Temp\claude\c--Users-rafae-OneDrive-Desktop-oficina\b8a4c40a-e848-4133-9d2e-a8b022e2c128\scratchpad\cpx_black800.png`, `cpx_white800.png`, `menu.png`. Não usar `_1xAUTO_…` (placeholders 1×1); não existe >800w. Direitos: marketing Vmoto — OK para protótipo; produção pede press kit à Vmoto Brasil (ou foto da moto do próprio cliente, recortada).

Tratamento:
1. Copiar para `conecta-proto/assets/vehicle/cpx-black@2x.png` (800w serve como @2x para palco de ~400pt). Trim do bbox (0,66→759,463) com PIL para remover margem: `img.crop(img.getbbox())`.
2. Preta sobre preto precisa de **key light**: `studioKey` radial branco @0.07 atrás + chão `#0B0B0B→#050505`; a carenagem preta já tem especular do estúdio original, o radial destaca a silhueta.
3. Sombra de contato: elipse `rgba(0,0,0,0.7)` blur 10 sob as rodas, `cy` na base do bbox + 2%.
4. Reflexo (login e modo `withOwner` apenas): espelho vertical opacity 0.12, máscara 44px.
5. Linha de chão amarela só em estado vivo; nunca o halo retangular atual.
6. Crops: `cropRear` = `size 1.4×`, `contentPosition {right: '-30%', bottom: 0}`; `cropFront` = `{left: '-30%'}`. Mesmo PNG, só enquadramento.
7. Variantes por cor da moto do cliente: mapear `cor → asset` (BLACK/WHITE/RED); default BLACK.
8. Live Activity / notificação (planejar): mesmo PNG a 64px + barra de 4 nós.

---

## 8. Viabilidade — Expo Go SDK 57

Já instalado no proto (`package.json`): `expo-linear-gradient ~57.0.1`, `react-native-svg 15.15.4`, `react-native-reanimated 4.5.1`, **`expo-blur ~57.0.2`** e **`expo-image ~57.0.3`** (o relatório web os listou como ausentes — estão presentes; falta usá-los).

| Necessidade | Lib | Expo Go | Nota |
|---|---|---|---|
| Escada, gradiente de Surface, rim, CTA | `expo-linear-gradient` | sim | já instalado |
| studioKey, groundGlow, groundShadow (blur), DarkMap, assinatura, rail | `react-native-svg` | sim | `RadialGradient`, `FeGaussianBlur` OK; sem `FeTurbulence` (grain) |
| Render CPx com crossfade e cache | `expo-image` | sim | já instalado; `cross-dissolve` é o único efeito no Android |
| Nav pill de vidro, barras sticky | `expo-blur` | sim | já instalado; Android: `blurMethod 'dimezisBlurViewSdk31Plus'` + `BlurTargetView` + `overflow hidden` para raio; só na camada de navegação |
| Press, stagger, thumb spring, parallax, contador | `react-native-reanimated 4` + `react-native-worklets` | sim | `useAnimatedSensor(GRAVITY)`, `Layout`/`LinearTransition`, `FadeInDown` |
| Haptics | **instalar** `expo-haptics ~57.0.1` | sim | custo zero |
| Reflexo da moto (máscara) | **instalar** `@react-native-masked-view/masked-view` | sim | alternativa: `Mask` do react-native-svg com `Image` dentro do Svg |
| Inter Display (opsz 32) | `expo-font` (já instalado) + 6 TTFs locais | sim | `useFonts({ 'InterDisplay-Medium': require(...) })` |
| Grain, inner shadow físico, BackdropBlur sem restrições | `@shopify/react-native-skia 2.6.2` | sim (nativo já no Go) | **P2, opcional**: um `Canvas` fixo por tela para grain @0.04 `FractalNoise freq 0.9 octaves 3` |
| Mapa real | `react-native-maps` | sim (Expo Go Android usa chave própria) | proto usa `DarkMap` SVG; produção decide Maps vs Mapbox |
| `expo-glass-effect` | — | iOS 26 only | ignorar |

Nada exige dev build. Fontes Inter Display: baixar `InterDisplay-{Light,Regular,Medium,Bold,ExtraBold,Black}.ttf` do release 4.x (rsms.me/inter) para `assets/fonts/`.

---

## 9. Plano de implementação (ordem de impacto)

**P0 — muda de categoria (1 sessão)**
1. `theme/colors.ts`, `radius.ts`, `typography.ts`, novo `motion.ts`: tokens do §4; carregar Inter Display; `tabular-nums` em todo numeral.
2. `components/Surface.tsx` (gradiente + borda + rim + glow por status) e trocar `Card`, painel do `LiveCard`, `Timeline`.
3. `components/Screen.tsx` com gradiente `screen` + `studioKey` opcional; remover glows de canto de `LiveCard`, `login`, `MotoPlaceholder`.
4. `components/VehicleStage.tsx` com o PNG da CPx (expo-image), sombra de contato, linha de chão, watermark; apagar `MotoPlaceholder`/`VehicleHero`.
5. Home: `LiveStage` (palco + painel, herói `18:00`/`87%`, `StatusWord`, `ProgressSteps` de 1 label, `StatRow`, quick actions circulares, pendência em `Surface accent`, atalhos em `ListRow` sem card).
6. Tab bar: `BlurView`, 4 itens sem círculos, thumb deslizante, ícone ativo amarelo.
7. Login cinematográfico (moto 1.5× sangrando, lockup por contraste de peso).
8. Agendamentos: `Segmented` sem amarelo, "Recusar" em texto, `attention` laranja.
9. Desligar FAB do dev-client antes de qualquer captura.

**P1 — fecha tela a tela**
10. `Button` (primary gradiente + highlight + glow; `neutral`; `circle`; `text`) + `usePressScale` + `expo-haptics`.
11. `ScreenHeader` editorial à esquerda.
12. Orçamento como documento (herói `R$ 480,00` 48pt, bloco de itens, barra sticky, assinatura em sheet).
13. Acompanhamento (herói de estado com watermark + crop, painel ETA com contador, `MechanicRow`, `Timeline` checklist, `DarkMap` SVG, CTA neutro).
14. Agendar (herói da data, fita de dias, horários em rows com vagas, barra sticky).
15. Entradas staggered e `LinearTransition` em todas as listas; `Stack` com `push` 300ms.

**P2 — acabamento**
16. Histórico (stat tiles, agrupamento por mês, expansão inline).
17. Reflexo da moto (masked-view) + parallax por giroscópio + crops por etapa com crossfade.
18. Skia: grain @0.04 em tela + inner shadow no painel; `BackdropBlur` se o `expo-blur` Android decepcionar.
19. Live Activity / ongoing notification com o mesmo render e rail de 4 nós.
20. Atualizar `MotoChefe-Premium-System/visual-direction-02.html` com as pranchas desta direção (tokens §4, componentes §5, 7 telas §6) e marcar a 01 como superseded.