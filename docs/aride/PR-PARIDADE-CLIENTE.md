# PR: paridade do cliente (agendamentos, OS em aberto, orçamentos, revisão)

**Branch:** `feature/services-cliente-paridade` → `main`
**Abrir em:** https://bitbucket.org/aride/customer-app/pull-requests/new?source=feature/services-cliente-paridade

> Sai de `feature/services-history` (PR #117). Ideal mergear a #117 antes, senão o diff
> vem com os dois.

## Título

Paridade do cliente: meus agendamentos, OS em aberto, orçamentos e próxima revisão

## Descrição

Hoje o módulo de oficina no app faz só metade do que o cliente já faz no nosso hub: ele
agenda e vê o histórico. Esta PR fecha o resto, consumindo endpoints que já existem e
estão testados na nossa API.

### 1. Meus agendamentos (`GET /v1/app/agendamentos`)
O agendamento sumia da tela depois de criado e só reaparecia semanas depois, concluído, no
histórico. Agora tem lista com status, e duas ações que existiam só no hub:
- **cancelar** (`PATCH` com `{status: "cancelado"}`), com confirmação;
- **responder a proposta de reagendamento da loja** (`PATCH` com
  `{reagendamento: "aceitar" | "recusar"}`). A loja propõe outro horário, o app mostra o
  horário antigo riscado e o novo em destaque. A lista sempre recarrega depois da ação,
  porque quem manda no status é a API (aceitar pode falhar se o horário foi ocupado).

### 2. Serviços em andamento (`GET /v1/app/ordens-servico`)
A OS que está acontecendo agora era invisível no app: o histórico só traz concluídas.
Como o endpoint devolve o mesmo formato de item do histórico, a lista reusa o mesmo card.

### 3. Orçamentos (`GET/PATCH /v1/app/orcamentos`)
O cliente passa a ver, aprovar e recusar orçamento pelo app:
- detalhe com observação do mecânico, itens e a mídia que a oficina mandou (link assinado,
  abre no navegador);
- **aprovação item a item**: desmarcar um item recalcula o total na hora e ele vai no
  `itens_recusados`. Aprovar com tudo desmarcado é bloqueado, igual ao hub;
- **recusa exige motivo**, que é o que permite a oficina refazer o orçamento;
- **assinatura do aceite** capturada no app.

Sobre a assinatura: implementei um `SignatureDialog` com `CustomPaint` + `PictureRecorder`,
**sem adicionar dependência no `pubspec.yaml`**. O PNG vai em base64 e a nossa API grava em
`os_assinaturas`, no mesmo lugar onde o balcão grava, então a loja vê o aceite venha ele de
onde vier.

### 4. Próxima revisão e catálogo da loja
- faixa de próxima revisão sugerida no topo do módulo, do veículo selecionado. Se a API
  responde 404 por falta de histórico, a faixa some em vez de virar erro;
- **catálogo real da loja, com preço**, no passo do calendário. Até agora o cliente
  escolhia categoria de uma lista fixa no app, sem saber se a loja faz aquilo.

## Padrões seguidos

Escrevi já no padrão que o João apontou na #117: sem comentário explicativo, uma classe por
arquivo (`*_params`, cards e widgets separados), constantes privadas, `fromJson` sem
variável intermediária, `return Left(ErrorHandler.handle(error))`, predicado de negócio no
model, espaçamento por `SpacerHeights`/`SpacerWidths`, cor em `AppColors` e fonte em
`TextStyles`, e ViewModel recebendo id por método (`getQuoteDetails(id)`) em vez de
construtor.

Dois pontos de reuso que caíram fora de propósito:
- `ServiceHistoryCard` foi extraído do histórico e serve as duas listas;
- o rótulo do veículo virou `Map.vehicleLabel(key)`, usado pelas duas entidades, e o
  repositório de histórico perdeu o envelope repetido três vezes.

## Como testar

1. Módulo de oficina: os atalhos agora são Agendamentos, Orçamentos, Em andamento,
   Histórico e Suporte.
2. Crie um agendamento. Ele aparece em **Agendamentos** como "Aguardando".
3. No hub, proponha um reagendamento para esse agendamento. O card mostra o banner com
   aceitar/recusar.
4. No hub, envie um orçamento para o cliente. Ele aparece em **Orçamentos**; desmarque um
   item, confira o total mudando, aprove e assine.
5. Com uma OS aberta no hub, ela aparece em **Em andamento**.

## Verificação

`flutter analyze --no-pub lib/` limpo do lado desta PR.
Backend: 156 testes passando, `typecheck` limpo, já em produção.
