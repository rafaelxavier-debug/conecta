# Inventário técnico de privacidade — landing MotoChefe Conecta

Resposta do time de TI ao pedido do Jurídico: **quais cookies, pixels, tags,
ferramentas de analytics, gerenciadores de campanha e integrações estão
instalados** na landing da campanha Bradesco Viva Prime.

- **Página auditada:** `conecta_landing/index.html` (arquivo único, HTML + CSS +
  JS inline, sem build e sem npm)
- **Endereços:** `hub.motochefeconecta.com.br` e `/parceria/<n>`
- **Data da auditoria:** 02/09/2026
- **Como foi levantado:** varredura do arquivo publicado + inspeção da rede da
  página carregada em navegador (Chrome headless)

Este arquivo tem que ser reauditado a cada mudança na landing. A Política de
Privacidade precisa refletir exatamente o que estiver aqui.

---

## Resumo para o Jurídico

| Categoria | Situação hoje |
|---|---|
| Cookies próprios | **Nenhum** |
| Cookies de terceiros | **Nenhum** |
| `localStorage` / `sessionStorage` / IndexedDB | **Nenhum** |
| Pixels (Meta, Google Ads, TikTok, LinkedIn…) | **Nenhum** |
| Analytics (GA4, Hotjar, Clarity, Amplitude…) | **Nenhum** |
| Gerenciador de tags (GTM, Tealium…) | **Nenhum** |
| Chat / CRM embarcado | **Nenhum** |
| Scripts de terceiros | **Nenhum** |
| iframes | **Nenhum** |

**Consequência prática:** hoje a landing **não usa cookies de publicidade,
análise ou personalização**, portanto **não há hipótese que exija banner de
consentimento de cookies**. O único consentimento necessário é o do formulário
— e ele já está implementado com três aceites independentes e sem marcação
automática (detalhe abaixo).

Se, antes de ir ao ar, o time de marketing pedir Pixel da Meta, GA4 ou GTM,
**isso muda a resposta acima** e passa a exigir banner de consentimento. Nesse
caso este documento e a Política de Privacidade precisam ser revistos antes da
instalação.

---

## 1. O que a página carrega de fora do nosso domínio

Só existe **um** terceiro:

### Google Fonts (`fonts.googleapis.com` e `fonts.gstatic.com`)

Fontes tipográficas (Plus Jakarta Sans, Space Mono, Oswald). É requisição de
arquivo de fonte, **não instala cookie nem identificador**. O que sai daqui é o
que qualquer requisição HTTP carrega: **endereço IP e user-agent do visitante**,
que chegam à Google (empresa nos EUA).

Para a Política de Privacidade, é isto que precisa constar: *"a página carrega
fontes do serviço Google Fonts; nesse carregamento o endereço IP do visitante é
transmitido à Google"*. Não há cookie, não há perfil, não há tag.

> Se o Jurídico preferir eliminar até essa transferência, dá para hospedar as
> três fontes no nosso próprio servidor. É meia hora de trabalho e zera o item.
> **Decisão do Jurídico, não nossa** — pedimos a orientação.

### Tag de verificação de domínio da Meta

```html
<meta name="facebook-domain-verification" content="pyo8fkfqmcd35tgfjegq0vcaw26q9s">
```

**Não é o Pixel da Meta.** É uma linha de texto estática no `<head>` que serve
só para a Meta confirmar que o domínio é nosso. Não carrega script, não faz
requisição, não instala cookie e não coleta nada. Está declarada aqui para não
ser confundida com pixel numa auditoria futura.

### Instagram

Um link comum (`<a href>`) no botão "Conhecer o MotoChefe Conecta". Abre o
Instagram numa aba nova. **Não há widget nem script embarcado** — nada do
Instagram roda dentro da nossa página.

---

## 2. Dados pessoais coletados

Só pelo formulário. **Não há coleta silenciosa, rastreamento de navegação, mapa
de calor ou gravação de sessão.**

### Informados pelo titular

Nome completo · CPF · WhatsApp · E-mail · CEP · Cidade/UF · modelo de interesse
· unidade MotoChefe escolhida para atendimento.

### Capturados automaticamente no envio

Estes viajam junto com o formulário e servem para atribuir o lead à campanha e à
franquia certa:

- endereço da página de origem (`url_origem`) e página anterior (`referrer`)
- parâmetros de campanha da URL (`utm_source`, `utm_medium`, `utm_campaign`)
- número/identificação da parceria (`/parceria/<n>`), código da campanha e
  percentual de desconto aplicado

### Endereço IP

Usado **apenas** para o limite anti-flood da API (20 envios por minuto por IP).
Fica em memória do processo, numa janela de 60 segundos, e é descartado ao fim
dela. **Não é gravado no banco de leads.** O IP também aparece no log de acesso
do servidor web (nginx), como em qualquer site.

---

## 3. Onde os dados ficam e quem enxerga

```
formulário → POST /api/v1/conecta/leads → RPC conecta_registrar_lead → tabela conecta_leads
```

- A gravação passa por uma função de banco executada com credencial de serviço.
  **Não existe permissão de escrita para a chave pública da página** — CPF e
  contato não entram na base por nenhum outro caminho.
- Leitura por franquia é restrita por RLS: a revenda enxerga apenas os leads da
  própria unidade (`loja_id`). A gestão enxerga todos.
- Banco: Supabase (PostgreSQL gerenciado). API e site: VPS própria.
- Reenvio do mesmo CPF na mesma parceria em até 10 minutos devolve o protocolo
  já emitido, em vez de duplicar o cadastro.

**Pendência que é do Jurídico responder:** prazo de retenção dos leads. Hoje não
há descarte automático — os registros ficam indefinidamente. Se houver prazo
definido, implementamos a rotina de expurgo.

---

## 4. Consentimento implementado no formulário

Três caixas **independentes**, **todas desmarcadas** ao abrir a página, conforme
pedido do Jurídico:

1. **Política de Privacidade** — obrigatória. Sem ela o envio é bloqueado.
2. **Ofertas, novidades e condições comerciais por WhatsApp e e-mail** —
   **opcional**. É o único opt-in de marketing.
3. **Declaração de maioridade** — obrigatória. Sem ela o envio é bloqueado.

Acima das caixas aparece o aviso *"Atenção: campanha exclusiva para pessoas
maiores de 18 anos."*

As três respostas são gravadas no lead (`aceite_privacidade`,
`aceite_marketing`, `aceite_maioridade`, `aceite_em`) — é a prova de quem
autorizou o quê e quando. A base para disparo comercial é **só** quem está com
`aceite_marketing = true`; quem recusou fica registrado como recusa, não como
ausência de resposta.

Depois do envio aparece a mensagem de confirmação pedida pelo Jurídico:

> **Solicitação recebida!**
> Em breve, a MotoChefe poderá entrar em contato para dar continuidade ao
> atendimento relacionado ao seu benefício.

---

## 5. Pendências que travam o go-live

Estas quatro não são técnicas — dependem de informação que o time de TI não tem:

1. **Arquivo da Política de Privacidade.** Enquanto não for publicado, o texto
   do aceite aparece sem link (marcado como "documento em validação jurídica").
   O aceite de LGPD sem política acessível não se sustenta.
2. **Regulamento completo aprovado.** Mesmo tratamento: o botão "Consulte o
   regulamento completo" nasce desabilitado até o PDF existir. Depois é preciso
   conferir se o FAQ da landing bate com o regulamento aprovado.
3. **Endereço do controlador** (QPA DISTRIBUIÇÃO LTDA, CNPJ 53.780.554/0001-15)
   para o rodapé.
4. **E-mail do canal de privacidade**, para o exercício de direitos do titular.

Os itens 3 e 4 já têm lugar reservado no rodapé: enquanto vierem vazios, a
frase correspondente simplesmente não é impressa — a página **não** publica
`[ENDEREÇO]` na cara do cliente.

---

## 6. Como refazer esta auditoria

```bash
cd conecta_landing
grep -nE 'document\.cookie|localStorage|sessionStorage|indexedDB' index.html   # esperado: nada
grep -nE '<script[^>]*src=|<iframe' index.html                                 # esperado: nada
grep -noE 'https?://[a-zA-Z0-9.-]+' index.html | sort -u                       # hosts de terceiros
```

O esperado hoje é: nenhuma ocorrência nas duas primeiras, e na terceira apenas
`fonts.googleapis.com`, `fonts.gstatic.com`, `hub.motochefeconecta.com.br`,
`www.instagram.com`, `www.facebook.com`, `www.tiktok.com`, `www.youtube.com` e
`motochefebrasil.com.br` (as redes e o site da MotoChefe Brasil no rodapé — são
**links de saída**: o navegador só chama se o cliente clicar, não há script nem
pixel deles na página) e `www.w3.org` (namespace de SVG, não é requisição).
Qualquer host novo nessa lista é um terceiro que precisa entrar na Política de
Privacidade antes de subir.
