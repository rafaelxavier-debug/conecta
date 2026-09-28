# Módulo de Oficina — Agendamento de serviços

## O que é
Implementa o fluxo **Serviços/Oficina** (que estava como stub `// TODO V2`): o cliente
agenda um serviço numa oficina da rede — escolhendo categoria, veículo, oficina, data e
horário. As solicitações caem no nosso backend de oficina (separado da `api.aride.com.br`)
e aparecem na agenda da loja.

## Arquitetura
Segue o padrão do projeto (clean-arch, stacked, dartz/`Either`, GetIt, Dio). **Nenhuma
mudança** em login, cadastro ou veículos do app — apenas a feature de oficina e a "fiação"
de dados das telas que já existiam na branch.

## Backend (nosso)
- **Base URL:** `https://api.motoos.com.br` — configurável por ambiente em `MotochefeConfig.oficinaApiUrl`.
- **Client dedicado:** um `DioApiClient` próprio (resolvido por `instanceName`), separado do
  client da `api.aride.com.br`, reaproveitando o `TokenProvider`.
- **V1 (sem token de vocês):** discovery (lojas, serviços, horários) e o agendamento **não**
  exigem o token da Aride — a identidade do cliente (nome/email/WhatsApp) vai no corpo do
  agendamento, lida da sessão. As leituras futuras (histórico / próxima revisão) vão exigir
  token verificado, e ficam **fora deste PR**.

## Principais mudanças
- **Config:** `oficinaApiUrl` em `AppConfig` / `MotochefeConfig` / `ArideConfig`.
- **Client + DI:** 2º `DioApiClient` (oficina) + repositórios/usecases do módulo (`oficina_*`).
- **Lojas:** vêm da nossa API (`GET /v1/app/lojas`) — não dos points-of-sale.
- **Horários + envio:** `GET .../horarios` e `POST /v1/app/agendamentos`.
- **Fluxo:** categoria → veículo/km/obs → oficina → data/horário → resumo → enviar.
- **UX:** botão "Selecionar esta oficina" + texto-guia na lista de lojas; campo de WhatsApp no
  resumo (o JWT não traz o telefone, então confirmamos com o cliente). Strings no `l10n`.
- `skipAuthCheck: true` nas chamadas de oficina — V1 é discovery aberto, não depende da
  sessão (cujo access token dura ~2 min).

## O que revisar
- Aderência à arquitetura / nomenclatura / clean code do projeto.
- A `oficinaApiUrl` por ambiente.
- O threading do fluxo (navigation extensions + rotas).

## Como foi testado
Validado **ponta a ponta**: app Android (flavor motochefe, homolog) → nossa API em
produção (`https://api.motoos.com.br`) → agendamento criado no banco e visível na agenda da
loja. `dart analyze lib` sem issues novos (apenas as pré-existentes do projeto).
