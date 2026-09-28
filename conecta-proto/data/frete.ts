// Cenário de demonstração do módulo Entregas (Conecta Fretes · F2).
//
// Um frete só, coerente da oferta ao recibo: a loja MotoChefe SJC manda uma
// Honda CG 160 do cliente para Jacareí, 18,4 km, ~32 min. O entregador NÃO é
// motoboy — ele dirige um utilitário (Fiorino) com rampa e cintas, CNH B+.
//
// Tarifa: bandeirada R$ 40,00 + R$ 3,00/km + R$ 0,50/min, mínimo R$ 80,00.
// Take rate Conecta = 20% → o entregador fica com 80%.
//   40,00 + (18,4 km × 3,00 = 55,20) + (32 min 36 s × 0,50 = 16,30) = 111,50
//   111,50 − 22,30 (20%) = 89,20 de repasse.

export const FRETE = {
	codigo: 'F-2608-4471',
	loja: 'MotoChefe SJC',
	lojaEndereco: 'Av. São João, 2200 · Jd. Esplanada',
	cliente: 'Bruno M.',
	clienteEndereco: 'R. Lamartine Delamare, 410 · Jacareí',
	carga: '1 moto · Honda CG 160 vermelha',
	cargaCurta: '1 moto · Honda CG 160',
	valorDeclarado: 'R$ 14.900 · segurada',
	ateColeta: '2,1 km · 6 min',
	rotaTotal: '18,4 km · 32 min',
	total: 'R$ 111,50',
	repasse: 'R$ 89,20',
	taxa: 'R$ 22,30',
	chegada: '14:51',
	pin: '4821',
	repasseDia: 'ter 26/08',
	pix: 'Pix ···9021',
} as const;

// Linhas do recibo. A tarifa fecha exatamente com o total — nada de número
// que não some (o CTO confere).
export const TARIFA: { label: string; detail?: string; value: string; muted?: boolean }[] = [
	{ label: 'Bandeirada', value: 'R$ 40,00' },
	{ label: 'Distância', detail: '18,4 km × R$ 3,00', value: 'R$ 55,20' },
	{ label: 'Tempo em rota', detail: '32 min 36 s × R$ 0,50', value: 'R$ 16,30' },
	{ label: 'Espera na coleta', detail: '6 min · tolerância de 10 min', value: 'isento', muted: true },
];

// Semana de 18 a 24 ago · 7 fretes · R$ 612,40. O domingo é hoje.
export const SEMANA = {
	total: 'R$ 612,40',
	periodo: 'semana de 18 a 24 ago · 7 fretes',
	hoje: 6,
	dias: [
		{ dia: 'S', valor: 82.4 },
		{ dia: 'T', valor: 0 },
		{ dia: 'Q', valor: 96.8 },
		{ dia: 'Q', valor: 71.4 },
		{ dia: 'S', valor: 118.2 },
		{ dia: 'S', valor: 67.3 },
		{ dia: 'D', valor: 176.3 },
	],
	// Sem "R$" no gráfico: a unidade já está no herói acima. Gráfico não repete
	// legenda — cabe na coluna em qualquer largura de tela.
	hojeLabel: '176,30',
};

export const FRETES_RECENTES = [
	{ codigo: 'F-2608-4471', rota: 'SJC → Jacareí', quando: 'hoje · 14:32 · 18,4 km', valor: 'R$ 89,20' },
	{ codigo: 'F-2608-4402', rota: 'SJC → Caçapava', quando: 'hoje · 11:05 · 16,8 km', valor: 'R$ 87,10' },
	{ codigo: 'F-2608-4310', rota: 'SJC → Taubaté', quando: 'sáb · 16:20 · 12,4 km', valor: 'R$ 67,30' },
	{ codigo: 'F-2608-4288', rota: 'SJC → Jacareí', quando: 'sex · 18:44 · 21,9 km', valor: 'R$ 118,20' },
];

export const REPASSES = [
	{ dia: 'ter 19/08', detalhe: '7 fretes · Pix ···9021', valor: 'R$ 548,10' },
	{ dia: 'ter 12/08', detalhe: '6 fretes · Pix ···9021', valor: 'R$ 471,60' },
];

export const ENTREGADOR = {
	nome: 'Rafael Xavier',
	nota: '4,96',
	fretes: '132',
	aceite: '92%',
	veiculo: 'Fiorino 1.4 · 2022 · branca',
	placa: 'SJC2F87',
	capacidade: 'até 2 motos',
};

// Estado vivo do protótipo. Fica fora do React de propósito: o "online" tem
// que sobreviver a ir e voltar da oferta/recibo sem prop drilling nem store.
export const driver = { online: false };
