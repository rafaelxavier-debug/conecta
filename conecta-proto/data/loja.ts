import type { LucideIcon } from 'lucide-react-native';
import {
	BatteryCharging,
	CircleDot,
	Crown,
	Disc,
	HardHat,
	Package,
	Shirt,
	Smartphone,
	Zap,
} from 'lucide-react-native';

// Cenário de demonstração do módulo Loja (Loja Conecta · F0).
//
// O dono de uma CPx preta 2024 compra pastilhas de freio (R$ 89,90) e um
// capacete (R$ 299,90) com entrega expressa (R$ 24,90) → total R$ 414,70,
// 10x de R$ 41,47 SEM resto — todos os preços têm centavos múltiplos de 10
// de propósito, para o parcelamento fechar exato (o CTO confere).
//
// A compra leva o código de um vendedor MotoChefe (DANI10): a comissão da
// venda é atribuída a quem indicou, na loja física ou fora dela.
//
// Seguro é COMPRA DIRETA de plano (não cotação): 3 tiers da Aurora Seguros,
// seguradora FICTÍCIA de propósito — nunca usar marca real no protótipo.

// Preço vive como number (a sacola precisa somar); a formatação acontece na
// borda, sempre via este helper.
export function brl(v: number): string {
	const [int, dec] = v.toFixed(2).split('.');
	return `R$ ${int.replace(/\B(?=(\d{3})+(?!\d))/g, '.')},${dec}`;
}

export type CategoriaId = 'tudo' | 'pecas' | 'acessorios' | 'capacetes' | 'brindes';

export const CATEGORIAS: { id: CategoriaId; label: string }[] = [
	{ id: 'tudo', label: 'Tudo' },
	{ id: 'pecas', label: 'Peças' },
	{ id: 'acessorios', label: 'Acessórios' },
	{ id: 'capacetes', label: 'Capacetes' },
	{ id: 'brindes', label: 'Brindes' },
];

export type Produto = {
	id: string;
	nome: string;
	categoria: Exclude<CategoriaId, 'tudo'>;
	preco: number;
	compat: string;
	resumo: string;
	descricao: string;
	entrega: string;
	estoque: string;
	garantia: string;
	Icone: LucideIcon;
};

// Catálogo 1P da MotoChefe — tudo coerente com moto ELÉTRICA (nada de óleo,
// vela ou escape).
export const PRODUTOS: Produto[] = [
	{
		id: 'bateria-60v',
		nome: 'Bateria extra 60V 45Ah',
		categoria: 'pecas',
		preco: 4990,
		compat: 'CPx · todas as versões',
		resumo: 'Dobre sua autonomia — troque em segundos',
		descricao:
			'Segunda bateria original com célula LG e BMS inteligente. Troca sem ferramenta no baú da CPx: uma em uso, outra carregando em casa.',
		entrega: 'qui 27',
		estoque: '8 un',
		garantia: '24 m',
		Icone: BatteryCharging,
	},
	{
		id: 'pastilha-freio',
		nome: 'Pastilhas de freio dianteiras',
		categoria: 'pecas',
		preco: 89.9,
		compat: 'CPx · todas as versões',
		resumo: 'Par original, freada firme',
		descricao:
			'Par de pastilhas semi-metálicas originais. Composto de baixa poeira, mordida progressiva — a freada que a CPx tinha ao sair da loja.',
		entrega: 'qui 27',
		estoque: '12 un',
		garantia: '90 d',
		Icone: Disc,
	},
	{
		id: 'pneu-12',
		nome: 'Pneu dianteiro 90/90-12',
		categoria: 'pecas',
		preco: 249.9,
		compat: 'CPx · todas as versões',
		resumo: 'Composto macio, chuva e seco',
		descricao:
			'Pneu urbano com composto de sílica: aquece rápido, drena bem e mantém o grip no molhado. Medida exata da dianteira da CPx.',
		entrega: 'sex 28',
		estoque: '6 un',
		garantia: '5 anos',
		Icone: CircleDot,
	},
	{
		id: 'carregador-rapido',
		nome: 'Carregador rápido 60V 5A',
		categoria: 'pecas',
		preco: 890,
		compat: 'CPx · todas as versões',
		resumo: '0 a 100% em metade do tempo',
		descricao:
			'Fonte de 5A com ventilação ativa e desligamento automático. Carga completa em cerca de 3h30 — metade do tempo do carregador de série.',
		entrega: 'qui 27',
		estoque: '5 un',
		garantia: '12 m',
		Icone: Zap,
	},
	{
		id: 'bau-29l',
		nome: 'Baú 29L com base e chave',
		categoria: 'acessorios',
		preco: 349.9,
		compat: 'Universal',
		resumo: 'Cabe o capacete fechado',
		descricao:
			'Baú rígido de 29 litros com base de liberação rápida e duas chaves. Engole um capacete fechado e a capa de chuva com folga.',
		entrega: 'sex 28',
		estoque: '9 un',
		garantia: '12 m',
		Icone: Package,
	},
	{
		id: 'suporte-celular',
		nome: 'Suporte de celular com USB',
		categoria: 'acessorios',
		preco: 159.9,
		compat: 'Universal',
		resumo: 'Navegue carregando',
		descricao:
			'Garra de alumínio com trava de segurança e saída USB-C de 20W ligada direto na bateria. O celular navega o dia todo sem descarregar.',
		entrega: 'qui 27',
		estoque: '14 un',
		garantia: '12 m',
		Icone: Smartphone,
	},
	{
		id: 'capacete-fechado',
		nome: 'Capacete MotoChefe preto fosco',
		categoria: 'capacetes',
		preco: 299.9,
		compat: 'Tamanhos P ao GG',
		resumo: 'Viseira fumê inclusa',
		descricao:
			'Capacete fechado com casco em ABS de alta densidade, forro removível e viseira fumê extra na caixa. Preto fosco, sem grafismo.',
		entrega: 'qui 27',
		estoque: '11 un',
		garantia: '12 m',
		Icone: HardHat,
	},
	{
		id: 'bone-preto',
		nome: 'Boné MotoChefe',
		categoria: 'brindes',
		preco: 79.9,
		compat: 'Tamanho único',
		resumo: 'Bordado tom sobre tom',
		descricao:
			'Boné six panel preto com bordado tom sobre tom e fecho metálico. O logotipo aparece de perto — de longe é só um bom boné.',
		entrega: 'sex 28',
		estoque: '20 un',
		garantia: '30 d',
		Icone: Crown,
	},
	{
		id: 'camiseta-eletrica',
		nome: 'Camiseta "100% elétrica"',
		categoria: 'brindes',
		preco: 69.9,
		compat: 'Tamanhos P ao GG',
		resumo: 'Algodão penteado 30.1',
		descricao:
			'Camiseta preta em algodão penteado com estampa "100% elétrica" em relevo grafite. Corte reto, gola reforçada.',
		entrega: 'sex 28',
		estoque: '17 un',
		garantia: '30 d',
		Icone: Shirt,
	},
];

export const DESTAQUE_ID = 'bateria-60v';

// Imagens dos produtos (assets/loja/prod-*.png, PNG transparente 1024×1024,
// gerado + recorte de fundo — o produto "pousa" no canvas como o render CPx).
// Mapa estático — require dinâmico não existe no Metro (mesmo padrão do
// RENDERS do VehicleStage). Sem entrada no mapa, a UI cai no ícone fallback.
export const IMAGENS: Record<string, number | undefined> = {
	'bateria-60v': require('../assets/loja/prod-bateria.png'),
	'pastilha-freio': require('../assets/loja/prod-pastilha.png'),
	'pneu-12': require('../assets/loja/prod-pneu.png'),
	'carregador-rapido': require('../assets/loja/prod-carregador.png'),
	'bau-29l': require('../assets/loja/prod-bau.png'),
	'suporte-celular': require('../assets/loja/prod-suporte.png'),
	'capacete-fechado': require('../assets/loja/prod-capacete.png'),
	'bone-preto': require('../assets/loja/prod-bone.png'),
	'camiseta-eletrica': require('../assets/loja/prod-camiseta.png'),
};

export const ENTREGAS = [
	{ id: 'padrao', label: 'Padrão', prazo: '3 a 5 dias úteis', preco: 12.9 },
	{ id: 'expressa', label: 'Expressa', prazo: 'amanhã · parceiro Conecta', preco: 24.9 },
] as const;

export type EntregaId = (typeof ENTREGAS)[number]['id'];

export const ENDERECO = {
	nome: 'Rafael Xavier',
	linha1: 'R. Paraibuna, 811 · ap 62',
	linha2: 'Jd. São Dimas · São José dos Campos/SP',
	cep: 'CEP 12245-020',
};

export const CARTAO = 'Visa ···4021';

// Vendedores MotoChefe — o código digitado no checkout valida contra esta
// lista e credita a comissão da venda (atribuição, decisão do CTO 2026-08-24).
export const VENDEDORES = [
	{ codigo: 'DANI10', nome: 'Daniela Rocha', loja: 'MotoChefe SJC' },
	{ codigo: 'CAIO22', nome: 'Caio Martins', loja: 'MotoChefe SJC' },
	{ codigo: 'YARA07', nome: 'Yara Lins', loja: 'MotoChefe Taubaté' },
];

// A moto do cliente, como o app já conhece (snapshot — sem telemetria).
export const MOTO = { nome: 'Sua CPx preta · 2024', placa: 'ABC1D23', fipe: 'R$ 15.900' };

// Seguradora FICTÍCIA de propósito — nunca usar marca real no protótipo.
export const SEGURADORA = {
	nome: 'Aurora Seguros S.A.',
	susep: 'Processo SUSEP 15414.902101/2026-01',
};

export type Plano = {
	id: string;
	nome: string;
	preco: number;
	resumo: string;
	destaque?: boolean;
	coberturas: { label: string; detail?: string }[];
	excecoes: string[];
	franquia: { label: string; value: string }[];
	acionamento: { title: string; caption: string }[];
};

export const PLANOS: Plano[] = [
	{
		id: 'terceiros',
		nome: 'Terceiros',
		preco: 29.9,
		resumo: 'O essencial para rodar tranquilo',
		coberturas: [
			{ label: 'Danos a terceiros', detail: 'RCF até R$ 30 mil' },
			{ label: 'Vidros, faróis e retrovisores' },
			{ label: 'Assistência 24 h', detail: 'guincho até 100 km' },
		],
		excecoes: ['Roubo e furto da moto', 'Danos à própria moto', 'Acessórios não declarados'],
		franquia: [
			{ label: 'Danos a terceiros', value: 'sem franquia' },
			{ label: 'Vidros e retrovisores', value: 'R$ 120' },
		],
		acionamento: [
			{ title: 'Avise pelo app', caption: 'Em até 24 h após o ocorrido' },
			{ title: 'Envie fotos e boletim', caption: 'Tudo pelo próprio app' },
			{ title: 'Análise da seguradora', caption: 'Resposta em até 2 dias úteis' },
			{ title: 'Reparo autorizado', caption: 'Rede credenciada ou MotoChefe SJC' },
		],
	},
	{
		id: 'roubo-furto',
		nome: 'Roubo e Furto',
		preco: 49.9,
		resumo: 'Sua CPx de volta, valor integral',
		coberturas: [
			{ label: 'Roubo e furto', detail: `indenização integral FIPE (${MOTO.fipe})` },
			{ label: 'Rastreamento incluso', detail: 'instalado na MotoChefe' },
			{ label: 'Assistência 24 h', detail: 'guincho até 100 km' },
		],
		excecoes: ['Colisão e danos parciais', 'Danos a terceiros', 'Uso comercial · entregas'],
		franquia: [
			{ label: 'Roubo e furto', value: 'sem franquia' },
			{ label: 'Rastreador · reinstalação', value: 'R$ 90' },
		],
		acionamento: [
			{ title: 'Avise pelo app', caption: 'Em até 24 h após o ocorrido' },
			{ title: 'Boletim de ocorrência', caption: 'Anexe o B.O. digital' },
			{ title: 'Bloqueio e busca', caption: 'Rastreador acionado na hora' },
			{ title: 'Indenização integral', caption: 'Em até 7 dias úteis' },
		],
	},
	{
		id: 'completo',
		nome: 'Completo',
		preco: 89.9,
		resumo: 'Proteção total, incluindo colisão',
		destaque: true,
		coberturas: [
			{ label: 'Roubo, furto e colisão', detail: `indenização integral FIPE (${MOTO.fipe})` },
			{ label: 'Danos a terceiros', detail: 'RCF até R$ 50 mil' },
			{ label: 'Recarga de emergência', detail: 'bateria carregada até você' },
			{ label: 'Assistência 24 h', detail: 'guincho até 200 km' },
			{ label: 'Vidros, faróis e retrovisores' },
		],
		excecoes: ['Uso comercial · entregas', 'Condutor sem CNH válida', 'Competições e trilha'],
		franquia: [
			{ label: 'Colisão · perda parcial', value: 'R$ 1.590' },
			{ label: 'Roubo e furto', value: 'sem franquia' },
			{ label: 'Vidros e retrovisores', value: 'R$ 120' },
		],
		acionamento: [
			{ title: 'Avise pelo app', caption: 'Em até 24 h após o ocorrido' },
			{ title: 'Vistoria por foto', caption: 'Sem sair de casa' },
			{ title: 'Guincho até a MotoChefe', caption: 'Reparo na loja, peças originais' },
			{ title: 'Indenização ou reparo', caption: 'Em até 7 dias úteis' },
		],
	},
];

// ---- Estado vivo do protótipo ----
// Fora do React de propósito (padrão `driver` do frete.ts): a sacola tem que
// sobreviver a ir e voltar entre vitrine, PDP e checkout sem prop drilling.
export const sacola: { itens: { id: string; qtd: number }[] } = { itens: [] };

export function alterarQtd(id: string, delta: number): void {
	const item = sacola.itens.find((i) => i.id === id);
	if (!item) {
		if (delta > 0) sacola.itens.push({ id, qtd: delta });
		return;
	}
	item.qtd += delta;
	if (item.qtd <= 0) sacola.itens = sacola.itens.filter((i) => i.id !== id);
}

export function qtdTotal(): number {
	return sacola.itens.reduce((n, i) => n + i.qtd, 0);
}

export function subtotal(): number {
	return sacola.itens.reduce((n, i) => {
		const p = PRODUTOS.find((x) => x.id === i.id);
		return n + (p ? p.preco * i.qtd : 0);
	}, 0);
}

export type LinhaResumo = { label: string; detail?: string; value: string; muted?: boolean };

// Snapshot do que foi pago — o checkout limpa a sacola antes do replace, então
// a tela de sucesso lê daqui, nunca recomputa.
export const ultimoPedido = {
	tipo: 'pecas' as 'pecas' | 'seguro',
	numero: '',
	pagamento: 'pix' as 'pix' | 'cartao',
	linhas: [] as LinhaResumo[],
	total: '',
	vendedor: '',
	entrega: '',
	plano: '',
};

// Apólice contratada nesta sessão (id do plano) — vira o "Meus planos" do hub.
export const seguro = { contratado: '' };
