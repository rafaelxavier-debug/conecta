# Loja Conecta — marketplace na aba Serviços (design aprovado 2026-08-24)

> Spec do módulo "Loja" do MotoChefe Conecta. F0 = protótipo no `conecta-proto`
> (Expo, Direction 02 Premium+), dados mock. Port pro `customer-app` Flutter e
> backend `/v1/app/loja/*` são as features seguintes.
> **Nota de versionamento**: o `conecta-proto` é gitignored — este doc é o
> artefato versionável do design. Não commitar na `feat/fretes-f0`; entra em
> branch própria quando o port começar.

## Decisões do CTO

1. **Proto primeiro** — validar design antes do port Flutter.
2. **Checkout completo in-app** (Pix + cartão) **com código do vendedor**: o
   comprador informa o código de um vendedor MotoChefe e a comissão da venda é
   atribuída a ele. Vale para produtos E para seguro.
3. **Seguro = compra direta de planos** (Grab/GoPay Insurance) — fluxo próprio,
   nunca entra no carrinho de peças.
4. **Catálogo 1P** — só a MotoChefe vende (peças, acessórios, capacetes, brindes).

## Análise Mobbin (a "melhor loja virtual")

**Referência-mestra: GOAT** — única loja com a nossa linguagem (preto absoluto,
tipografia editorial, produto como objeto de desejo em render cinematográfico):

- Browse dark editorial: https://mobbin.com/flows/8d222d83-7ad8-4466-8996-f1b54824c806
- PDP + add to cart: https://mobbin.com/flows/92a0951d-9af9-455d-8a9b-18d905b43b9f
- Checkout de UMA tela: https://mobbin.com/flows/c34f9bac-a2d5-4cf8-a371-800e7329649d

Complementos: **Uber Services** (hub em seções — como a Loja entra na aba
Serviços) https://mobbin.com/flows/e9ac0f63-2f27-481b-9a90-b6a25c7018b4 ·
**Grab Insurance** (hub Explore/My Plans) https://mobbin.com/flows/c6d120d7-77a7-4699-a52d-b778bb7fbefd ·
**GoPay Insurance** (tiers + Coverage/Exception/Claim) https://mobbin.com/flows/93d7b957-dfd9-4107-9fd7-bc418547e281.
Descartados: Monzo (wizard de cotação — somos compra direta), Revolut/Klarna
Shops (3P — somos 1P), Nike/adidas/Shopee (estética não passa).

## Arquitetura (proto)

- Stack única `app/(app)/loja/` (padrão `entregas/`): `index` vitrine ·
  `produto` PDP · `sacola` (modal) · `checkout` (peças|seguro por param) ·
  `sucesso` (replace, sem gesto de voltar) · `seguro` hub · `plano` detalhe.
- Portas na aba Serviços: 2 `ListRow` ("Loja de peças e acessórios",
  "Seguro MotoChefe") entre Histórico e Fretes.
- Sacola mutável fora do React (padrão `driver` de `data/frete.ts`) +
  snapshot `ultimoPedido` lido pela tela de sucesso.
- Componentes novos: `ProductStage` (palco de produto — receita SVG do
  `VehicleStage`) e `QtyStepper`. O resto é reuso (Surface, ListRow, Button,
  Segmented, StatusPill, StatRow, Timeline, LiveTag, Enter).
- Mock `data/loja.ts`: 9 produtos coerentes com moto elétrica, 3 planos de
  seguro de seguradora **fictícia** ("Aurora Seguros S.A."), 3 vendedores
  (DANI10/CAIO22/YARA07). Conta canônica: 89,90 + 299,90 + frete 24,90 =
  **R$ 414,70** (10x de R$ 41,47 exato).

## Regras D02 aplicadas

≤3 amarelos por tela (auditado tela a tela no plano); material não fill;
hairlines antes de cards (containers só em seleção/resumo); um herói
tipográfico; numerais tabulares em todo preço; motion 260 ms staggered +
haptics; identidade: "sua CPx", nunca "Super Soco", nunca watermark.

## Código do vendedor (atribuição de comissão)

Campo no checkout (peças e seguro): input caps máx. 6 + "Aplicar" → valida
contra `VENDEDORES`; inválido = caption danger; válido = pill success
"✓ {nome}" + "{loja} · comissão desta venda" + "Trocar". No sucesso, linha
"Comissão da venda · {vendedor} · creditada" no resumo. No backend futuro:
tabela `vendedores` (código, loja, % por categoria) + atribuição no pedido +
ledger de comissões.

## F1 (registrado, fora deste escopo)

Port Flutter (CONVENCOES-APP-ARIDE.md; `PagarMeApiClient` já existe lá);
backend `/v1/app/loja/*` (produtos, pedidos, pedido_itens, vendedores,
apólices); conta Pagar.me a decidir (a do Fretes é separada por decisão de
2026-08-22); seguradora parceira embarcável (SUSEP) pro seguro real.
