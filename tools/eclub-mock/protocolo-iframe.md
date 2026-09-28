# Protocolo de Integração e-Club ↔ Host via iframe

> Documento técnico de referência para integração do e-Club como iframe embarcado em uma página host (parceiro).
> Versão: 0.1 — template para alinhamento com futuros parceiros.

## 1. Contexto

Este documento descreve o protocolo de comunicação entre a página do parceiro (host) e o e-Club (guest), cobrindo:

1. URLs do e-Club disponíveis para incorporação.
2. Estrutura padrão de mensagem.
3. Eventos de autenticação, logout e reload.
4. Lista de pré-requisitos que precisamos do parceiro para implementar (seção 7).

```
┌─────────────────────────────────────────────────────────┐
│  Página do Host (parent)                                 │
│  ┌───────────────────────────────────────────────────┐  │
│  │  <iframe src="<URL do e-Club>">                   │  │
│  │   e-Club (guest / child)                          │  │
│  │  </iframe>                                        │  │
│  └───────────────────────────────────────────────────┘  │
│                                                         │
│  Comunicação: window.postMessage (bidirecional)         │
└─────────────────────────────────────────────────────────┘
```

## 2. URLs do e-Club

| Ambiente             | URL                                  |
|----------------------|--------------------------------------|
| Local (desenvolvimento) | `http://<host>.localhost:3000/`   |
| Staging / Homologação   | `https://<host>.staging.eclubapp.com/` |
| Produção                | `https://<host>.eclubapp.com/`      |

> **Pedido padrão para o parceiro — testes locais:** para que o time de engenharia do e-Club consiga testar a integração de ponta a ponta antes de subir para staging, é necessário que a página de homologação do parceiro aceite também a origem `http://<host>.localhost:3000`.

## 3. Estrutura padrão da mensagem

Todas as mensagens — em ambas as direções — seguem o mesmo envelope:

```ts
type BridgeMessage = {
  source: 'host-eclub-bridge'     // discriminador fixo (ajustar por integração, se necessário)
  name: string                    // nome do evento (ver §4 e §5)
  data?: Record<string, unknown>  // payload específico do evento
}
```

**Convenções:**

- **`source`** é obrigatório e tem valor fixo (ex.: `'host-eclub-bridge'`). Mensagens sem esse campo são ignoradas, evitando colisão com outras libs/extensions que também trafegam via `postMessage` na mesma janela.
- **`name`** segue `SCREAMING_SNAKE_CASE` com prefixo:
  - `HOST_*` → enviadas pelo host **para** o e-Club.
  - `ECLUB_*` → enviadas pelo e-Club **para** o host.
- **`data`** é opcional e específico de cada evento. Eventos sem payload omitem o campo.


### 3.1 Validação de origem (obrigatória dos dois lados)

Por segurança, ambos os lados devem validar `event.origin` antes de processar qualquer mensagem.

- **e-Club** aceitará mensagens apenas de origens do host previamente acordadas (ver §7).
- **Host** deve aceitar mensagens apenas das três origens listadas em §2.

Mensagens com `event.origin` fora da allowlist devem ser **descartadas silenciosamente** (sem `throw`, sem alerta no console em produção).

## 4. Eventos Host → e-Club (host → guest)

Este protocolo cobre três categorias de evento vindas do host: autenticação, logout e reload. Apenas a autenticação (`HOST_AUTH`) está definida abaixo. Os outros dois ficam em aberto, a definir caso a caso com cada parceiro:

- **Logout:** em vez de o host empurrar um evento "encerre a sessão", o protocolo é invertido — o e-Club é quem detecta fim de sessão (usuário clicou "sair", token expirou, backend invalidou) e dispara `ECLUB_NAVIGATE_BACK_TO_SUPER_APP` (§5.4) para o host reagir. Isso evita inconsistência entre os dois lados sobre quem é a fonte de verdade da sessão. Caso o host tenha um cenário onde precisa proativamente encerrar a sessão do iframe sem aguardar o e-Club detectar (ex.: logout no portal do host com iframe ainda visível), avalia-se a inclusão de um `HOST_LOGOUT` (ver §7.6).
- **Reload:** sem caso de uso concreto por padrão — a definir com o parceiro caso surja necessidade (ver §7.5).

### 4.1 `HOST_AUTH` — autenticação do usuário

Disparado pelo host para autenticar o usuário no e-Club.

```ts
{
  source: 'host-eclub-bridge',
  name: 'HOST_AUTH',
  data: {
    token: string,        // JWT emitido pelo host identificando o usuário (id, name, email, cpf e se é assinante ou não)
  }
}
```

**O que o e-Club faz ao receber:**

1. Valida o envelope (origem + schema do payload).
2. Repassa o `token` para o backend do e-Club, que valida assinatura, issuer, audience, expiração e troca por uma sessão interna do e-Club.
3. Se o backend aceitar o token, o e-Club fica logado e responde com `ECLUB_AUTHENTICATED`.
4. Se o backend rejeitar o token, o e-Club responde com `ECLUB_AUTH_FAILED` com o motivo.

**Quando disparar:**

- Logo após o iframe sinalizar `ECLUB_READY` (ver §5.1).
- Quando o host detectar que precisa renovar o vínculo de sessão (ex.: após receber `ECLUB_NAVIGATE_BACK_TO_SUPER_APP` — ver §5.4).

## 5. Eventos e-Club → Host (guest → host)

Eventos que o e-Club envia para a página do host. Recomenda-se que o host registre listener para esses eventos para poder reagir adequadamente (ex.: re-autenticar quando receber `ECLUB_NAVIGATE_BACK_TO_SUPER_APP`).

### 5.1 `ECLUB_READY`

Disparado **uma única vez** quando o iframe está pronto para receber e processar mensagens. "Pronto" significa, especificamente:

1. Listener de `postMessage` registrado.
2. Camada de autenticação inicializada e capaz de processar `HOST_AUTH` (providers React montados, query client inicializado, etc.).
3. Validador de schema disponível.

**O host deve aguardar este evento antes de enviar qualquer `HOST_*`.** Caso uma mensagem chegue antes (race de carregamento), ela será descartada silenciosamente — não há buffering pré-`READY`.

Se o host não receber `ECLUB_READY` em até **15 segundos** após o iframe começar a carregar, considerar falha de inicialização e exibir UI apropriada (ex.: erro genérico, retry).

```ts
{ source: 'host-eclub-bridge', name: 'ECLUB_READY' }
```

### 5.2 `ECLUB_AUTHENTICATED`

Resposta de sucesso a `HOST_AUTH`.

```ts
{
  source: 'host-eclub-bridge',
  name: 'ECLUB_AUTHENTICATED',
  data: { userRef?: string }
}
```

### 5.3 `ECLUB_AUTH_FAILED`

Resposta de falha a `HOST_AUTH`.

```ts
{
  source: 'host-eclub-bridge',
  name: 'ECLUB_AUTH_FAILED',
  data: {
    error: string,    // mensagem legível
    code?: string     // código curto (ex.: 'INVALID_TOKEN', 'EXPIRED', 'NETWORK')
  }
}
```

### 5.4 `ECLUB_NAVIGATE_BACK_TO_SUPER_APP`

Único evento que o e-Club dispara para sinalizar que o usuário **deixou de ter sessão válida no iframe** — seja por ação explícita do próprio usuário, seja por expiração/invalidação detectada pelo e-Club. O host deve tratar este evento como gatilho para retirar o usuário do contexto do iframe (esconder, redirecionar, recarregar com novo token, etc.).

```ts
{ source: 'host-eclub-bridge', name: 'ECLUB_NAVIGATE_BACK_TO_SUPER_APP' }
```

**Quando o e-Club dispara este evento:**

| Situação                                           | Detalhe                                                                                                                    |
|----------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------|
| Usuário clica em "Sair" dentro da UI do e-Club    | Ação explícita do usuário no menu/botão de logout do iframe. O e-Club limpa a sessão local e dispara o evento.            |
| Backend retorna `401 Unauthorized`                | Qualquer chamada de API do e-Club que volte com `401`. Indica que o token de sessão interno expirou ou foi invalidado.   |
| Backend retorna `403 Forbidden` em rota de sessão | Sessão foi explicitamente revogada pelo backend (ex.: usuário banido, conta desativada, política de segurança).           |
| Refresh de token falha de forma irrecuperável     | Tentativa automática de renovação interna falhou e o e-Club não consegue recuperar a sessão.                              |
| Erro irrecuperável de auth durante `HOST_AUTH`    | Exceção: nesse caso específico, o evento de resposta é `ECLUB_AUTH_FAILED` (§5.3), não `ECLUB_NAVIGATE_BACK_TO_SUPER_APP`.  |

### 5.5 `ECLUB_ERROR`

Erro genérico inesperado (ex.: falha de carregamento crítico).

```ts
{
  source: 'host-eclub-bridge',
  name: 'ECLUB_ERROR',
  data: { message: string, code?: string }
}
```

## 6. Sequência típica de eventos

```
Host                                                e-Club
 |                                                    |
 |                             (iframe começa a carregar)
 |                                                    |
 |  ←──── ECLUB_READY ─────────────────────────────── |
 |                                                    |
 |  ──── HOST_AUTH { token } ─────────────────────→  |
 |                                                    | valida token via backend
 |  ←──── ECLUB_AUTHENTICATED ────────────────────── |
 |                                                    |
 |  ...usuário interage no e-Club...                  |
 |                                                    |
```

Caso A — usuário clica em "Sair" dentro do e-Club:

```
Host                                                e-Club
 |                                                    |
 |                          (usuário clica em "Sair")
 |                                                    | limpa sessão local
 |  ←──── ECLUB_NAVIGATE_BACK_TO_SUPER_APP ────────── |
 |                                                    |
 |  redireciona ou esconde o iframe                   |
 |                                                    |
```

Caso B — token interno expirou (recuperação silenciosa):

```
Host                                                e-Club
 |                                                    |
 |                              (chamada de API recebe 401)
 |  ←──── ECLUB_NAVIGATE_BACK_TO_SUPER_APP ────────── |
 |                                                    |
 |  obtém novo token do host                          |
 |  ──── HOST_AUTH { token novo } ─────────────────→ |
 |  ←──── ECLUB_AUTHENTICATED ──────────────────────  |
 |                                                    |
```

## 7. O que precisamos do parceiro (host) para concluir a integração

Lista de pontos que dependem de input/decisão do parceiro antes de finalizarmos a implementação:

### 7.1 Origens oficiais da página do host

Para popularmos a allowlist de origens autorizadas a falar com o e-Club, precisamos das URLs exatas (esquema + host + porta) de:

- Página do host em **homologação** que vai embarcar o iframe.
- Página do host em **produção** que vai embarcar o iframe.

### 7.2 Especificação do JWT enviado em `HOST_AUTH`

Precisamos do contrato técnico do token para que o backend do e-Club consiga validar:

- **Algoritmo de assinatura** (ex.: RS256, ES256, HS256).
- **Endpoint JWKS** (ou chave pública compartilhada de outra forma) para verificar a assinatura.
- **Claims obrigatórios** que estarão no payload, no mínimo:
  - `iss` (issuer) — valor exato esperado.
  - `aud` (audience) — valor exato esperado.
  - `sub` (subject) — identificador estável do usuário no domínio do host.
  - `exp` (expiration time) — validade do token.
  - `iat` (issued at).
  - `jti` (JWT ID) — para detecção de replay, se possível.
- **Claims opcionais** que sejam úteis (email, nome, etc.) — opcional, mas se enviarem, padronizar nomes.

### 7.3 Estratégia de expiração e renovação

- **Tempo de vida** do token (`exp`).
- **Quem renova** quando expira:
  - Opção A: o host escuta `ECLUB_NAVIGATE_BACK_TO_SUPER_APP` e envia novo `HOST_AUTH` com token renovado.
  - Opção B: o host envia `HOST_AUTH` periodicamente (sliding window) antes do token expirar.
  - Outra estratégia que o host prefira.

### 7.4 Testes locais

Conforme já mencionado em §2, pede-se a liberação da origem `http://<host>.localhost:3000` em ambiente de homologação para que o time de engenharia do e-Club consiga validar a integração antes de cada deploy.

### 7.5 Caso de uso para "reload do iframe"

Por padrão, não se define o evento `reload` por falta de clareza sobre o caso de uso pretendido.

Pelo lado do e-Club:

- O e-Club já gerencia atualização de dados internamente (cache invalidation, refetch on focus, refetch após mutations) — não depende de sinal externo para isso.
- O host não tem visibilidade do estado interno do iframe (queries em cache, rota corrente, dados stale), então qualquer "reload" disparado pelo host seria genérico.

**Pergunta para o parceiro:** há um cenário concreto em mente para esse evento? Por exemplo, alguma ação no portal do host que altera dados do usuário no backend do e-Club e requer refresh imediato no iframe?

Se houver, pode-se definir um evento mais específico (ex.: `HOST_USER_DATA_CHANGED { fields: [...] }`) com semântica clara, em vez de um `HOST_RELOAD` genérico. Se não houver caso real, mantém-se o protocolo enxuto e o e-Club gerencia refresh internamente.

### 7.6 Necessidade de um `HOST_LOGOUT` (logout iniciado pelo host)

Pela mesma razão da seção anterior — preferência por protocolo enxuto e fonte única de verdade — por padrão não se define um evento `HOST_LOGOUT` (host → e-Club). A linha de raciocínio: o e-Club é quem sabe o estado da própria sessão, então é o e-Club que detecta fim de sessão e dispara `ECLUB_NAVIGATE_BACK_TO_SUPER_APP` (§5.4) — seja quando o usuário clica "sair" no iframe, seja quando o backend invalida o token.

**Cenário onde `HOST_LOGOUT` seria necessário:** o usuário faz logout no portal do host **enquanto o iframe ainda está visível na página**. Sem um sinal explícito do host, o e-Club continuaria autenticado até a próxima chamada de API receber `401` — pode ser segundos, pode ser minutos. Se isso for um problema real para a UI/produto do parceiro, pode-se adicionar `HOST_LOGOUT` ao protocolo.

**Pergunta para o parceiro:**

- O iframe do e-Club é mantido visível após logout no portal do host?
- Ou, no momento do logout, o host já redireciona/esconde o iframe naturalmente (caso em que `HOST_LOGOUT` é desnecessário)?

Se o cenário existir, define-se um `HOST_LOGOUT` simples (sem payload, fire-and-forget) que apenas força o e-Club a limpar a sessão imediatamente.

## 8. Próximos passos sugeridos

1. Parceiro revisa este documento e responde aos itens da §7.
2. Equipes alinham eventuais ajustes no protocolo (nomes de eventos, payloads).
3. Parceiro disponibiliza ambiente de homologação com a página que embarcará o iframe.
4. e-Club implementa o listener de `HOST_AUTH` e os emissores de `ECLUB_*`.
