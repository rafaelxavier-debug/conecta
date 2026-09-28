# Paridade do cliente: hub → MotoChefe Conecta

Levantamento feito lendo `oficina_app/lib/core/router.dart` (as 7 rotas de cliente do hub),
o tier `/v1/app/*` em `oficina_api/src/app/routes.ts` (12 rotas) e o que o
`customer-app` realmente consome. Estado em 2026-08-27, com a PR #117 já empurrada.

## Resumo

| Funcionalidade do cliente no hub | Conecta hoje | Backend `/v1/app` |
|---|---|---|
| Lojas: lista e busca | tem | pronto |
| Agendar serviço | tem | pronto |
| Histórico de serviços concluídos + detalhe da OS | tem (PR #117) | pronto |
| Meus agendamentos (em aberto) | **falta** | **pronto** |
| Cancelar agendamento | **falta** | **pronto** |
| Aceitar/recusar reagendamento proposto pela loja | **falta** | **pronto** |
| OS em andamento (acompanhar antes de concluir) | **falta** | falta filtro |
| Orçamentos: listar, aprovar, recusar | **falta** | **não existe** |
| Próxima revisão do veículo | **falta** | **pronto** |
| Catálogo de serviços da loja (com preço) | **falta** (lista fixa) | **pronto** |
| Detalhe da loja | parcial (só card) | pronto |
| Meu cadastro e veículos por NF-e | não se aplica | n/a |
| Tutoriais em vídeo | **falta** | não existe |

## Fase 1: agendamento ganha ciclo de vida

Hoje o cliente agenda e o agendamento some da tela até virar histórico. É o buraco mais
grave, porque quebra um fluxo que já existe no hub e já tem backend.

1. **Tela "Meus agendamentos"**: `GET /v1/app/agendamentos` (aceita `status`, `from`, `to`,
   paginação). Mostrar pendente, confirmado e recusado.
2. **Cancelar**: `PATCH /v1/app/agendamentos/:id` com `{status: "cancelado"}`.
3. **Responder proposta de reagendamento**: mesmo PATCH com
   `{reagendamento: "aceitar" | "recusar"}`. O 409 `slot_taken` precisa de tratamento na UI
   (o horário proposto pode ter sido ocupado). Referência de UX: o banner de proposta em
   `client_appointments_page.dart`, com data antiga riscada e a nova em destaque.

Backend: zero trabalho. É só app.

## Fase 2: acompanhar a OS em andamento

O `GET /v1/app/historico` filtra `status = concluido/concluida` (ver `supabase-gateway.ts`).
O cliente não vê a moto que está na oficina agora. No hub ele vê, em `/cliente/os`.

- Backend: aceitar `?status=` no histórico, ou uma rota de OS em aberto. Meia hora.
- App: reaproveitar a lista e o detalhe que a PR #117 já criou, mais o estado da esteira.

## Fase 3: orçamentos (a maior, e a única sem backend)

No hub o cliente faz muito mais do que "aprovar":

- lista os orçamentos dele;
- abre o detalhe com itens (peça e serviço), valores e mídia;
- **marca e desmarca item a item** antes de aprovar (aprovar tudo desmarcado é bloqueado,
  o caminho certo é recusar);
- **aprova assinando** (captura de assinatura, ver `_aprovarComAssinatura`);
- **recusa com justificativa** obrigatória;
- vê o **vídeo do orçamento** (`orcamento_video_section.dart`);
- imprime o PDF.

O tier `/v1/app/*` não tem **nenhuma** rota de orçamento. Precisa de:

- `GET /v1/app/orcamentos` e `GET /v1/app/orcamentos/:id` (itens, mídia, status);
- `PATCH /v1/app/orcamentos/:id` com `{aprovar: [itemIds], assinatura}` e
  `{recusar: {observacao}}`;
- storage da assinatura e do vínculo com a OS gerada.

Decisão de produto que preciso de você: **assinatura no app** vale a pena na V1, ou o
aceite pelo app é botão simples e a assinatura fica só no balcão? Isso muda o tamanho da
fase inteira.

## Fase 4: itens menores, cada um com backend pronto

- **Próxima revisão**: `GET /v1/app/veiculos/:ref/proxima-revisao` está pronto e sem tela em
  lugar nenhum. Cabe como card na home do Conecta.
- **Catálogo de serviços da loja**: hoje o
  `service_type_repository_impl.dart` devolve 4 categorias fixas com `Future.delayed` para
  simular loading. A `GET /v1/app/lojas/:id/servicos` entrega o catálogo real, com preço.
  Enquanto isso não trocar, o cliente escolhe "Revisão" em loja que não faz revisão.
- **Detalhe da loja**: hoje o Conecta só tem o card. O hub tem página com serviços e o botão
  de agendar já com o serviço escolhido (`/lojas/:id/agendar?servico=`).

## O que NÃO deve ser portado

- **Meu cadastro e veículos por NF-e** (`/cliente/cadastro`): no hub o cliente cadastra a
  moto enviando o PDF da NF-e. No Conecta o veículo já é entidade nativa do app deles
  (`register_vehicle_page`), e o agendamento manda `veiculo.external_ref` a partir daquele
  cadastro. Portar isso duplicaria a fonte de verdade do veículo.
- **Tutoriais em vídeo**: existe no hub (`/cliente/tutoriais`) mas é conteúdo, não fluxo.
  Só faz sentido se o Conecta não tiver canal próprio de conteúdo.

## Ordem sugerida

1. Fase 1 numa PR própria, logo depois que o João aprovar a #117 (backend pronto, escopo
   fechado, resolve o buraco mais visível).
2. Fase 2 junto, se o filtro de status entrar rápido.
3. Fase 4 numa PR de polimento.
4. Fase 3 (orçamentos) como projeto separado, começando pelo backend, depois da sua decisão
   sobre assinatura.
