# conecta_landing — landing de captação do MotoChefe Conecta

Página estática (um `index.html` + `assets/`). **Sem build, sem npm.** Um link
numerado por empresa parceira; o lead cai em `conecta_leads` no mesmo banco do
Oficina.

```
https://hub.motochefeconecta.com.br/parceria/1   → Bradesco
https://hub.motochefeconecta.com.br/parceria/2   → TOTVS
```

```
conecta_landing/
  index.html       página inteira (HTML + CSS + JS inline)
  assets/          foto do hero, logos, fotos e avatares
  nginx-hub.conf   vhost do hub (app + landing + proxy /api)
  deploy.sh        empacota e sobe para a VPS
```

## O texto estático é a campanha Bradesco Viva Prime

O HTML vem escrito com a campanha em cartaz: **5% OFF na MotoChefe GIGA**,
código **PRIMEGIGA05**, válido até **01/12/2026**. Esses valores moram na
constante `CAMPANHA` no topo do `<script>` do `index.html` e são o que a página
mostra quando **não há parceria no link** ou quando a API não responde.

```js
const CAMPANHA = { parceiro:'Bradesco', programa:'Viva Prime',
                   codigo:'PRIMEGIGA05', validade:'01/12/2026',
                   off:5, modelo:'giga' };
```

Com `/parceria/<n>` carregado, o motor continua mandando: nome, campanha,
código (`campanha_id`) e percentuais vêm do banco e sobrescrevem o texto do
hero, da topbar, do selo e do card.

Trocar a campanha em cartaz é editar a `CAMPANHA` — trocar de parceria
continua sendo um INSERT.

## Layout exclusivo da parceria Bradesco (15/09/2026)

O marketing aprovou um layout **só para a página do Bradesco**. As demais
parcerias (TOTVS e as que vierem) continuam com o layout anterior.

| | Bradesco | Demais parcerias |
|---|---|---|
| Nav | logo oficial "MOTO CHEFE" (manual da marca) + logo Bradesco Prime | MC + "MOTOCHEFE Conecta" |
| Hero | foto do casal na GIGA; selo "MOTOCHEFE + Bradesco Prime"; frase "Desconto Especial para **clientes Prime** viverem…" (fixa) | vídeo; kicker, título e subtítulo reescritos pela API |
| Rodapé | logo oficial completo + "Maior marca de mobilidade elétrica leve do Brasil." + @motochefeconecta e as redes do site oficial (Instagram, Facebook, TikTok, YouTube e motochefebrasil.com.br/contato) | MC + "MOTOCHEFE Conecta" + texto do ecossistema |

Quem decide é um script no `<head>`, **pela URL** (não pela resposta da API,
para a TOTVS não piscar o layout do Bradesco): `/parceria/1`,
`?parceiro=bradesco` e a página **sem parceria** (raiz
`motochefeconecta.com.br`, cujo texto estático já é a campanha Bradesco) ganham
`campanha-bradesco` no `<html>`; qualquer outra chave ganha `parceria-outra`.
No HTML os blocos vêm em par, `.so-bradesco` e `.so-outras`. Foto e vídeo não
têm `src` no HTML: o script do hero baixa só um dos dois.

## Consentimento LGPD (o que o jurídico exigiu)

O formulário tem **três aceites independentes, todos desmarcados** ao abrir:
Política de Privacidade (obrigatório), ofertas por WhatsApp/e-mail (**opcional**)
e declaração de maioridade (obrigatório). Os dois obrigatórios barram o envio no
próprio navegador; os três viajam no lead e ficam gravados em
`aceite_privacidade`, `aceite_marketing`, `aceite_maioridade` e `aceite_em`.

`aceite_marketing` é o que importa depois: **só quem está `true` pode entrar em
disparo comercial.** `false` é recusa registrada e `null` é lead de antes desta
subida — são coisas diferentes de propósito.

Rodar `oficina_app/supabase/conecta_consentimento.sql` **depois** de
`conecta_lojas.sql` (é ele que recria `conecta_registrar_lead` por cima).

Depois do envio abre um pop-up com o texto aprovado pelo jurídico
("Solicitação recebida!"), sem prometer contato garantido nem prazo.

O inventário de cookies/pixels/tags que o jurídico pediu está em
[PRIVACIDADE-TECNICA.md](PRIVACIDADE-TECNICA.md) — resumo: **a página não usa
nenhum**, então hoje não há hipótese que exija banner de consentimento. Instalar
GA4, Pixel ou GTM muda isso e obriga a revisar o documento antes.

## Fotos dos modelos na vitrine

A vitrine "Modelos" tem 30 cards. Os 25 novos vieram de
`Downloads/fotos-modelos-motochefe/modelos.json` (nome e categoria do catálogo);
a descrição diz só o que a categoria garante — autopropelido e bicicleta sem
CNH/emplacamento, ciclomotor com — e o que se vê na foto. **Potência, autonomia
e velocidade a equipe de produto preenche** em `PRODUCTS` no `index.html`.

As miniaturas (`assets/modelos/<pasta>.webp`, ≤640px, alpha mantido) são geradas
por `build-fotos-modelos.py`, que também regrava o bloco `const FOTOS` no
`index.html`. Ele só aceita imagem confiável: o `principal` do `modelos.json` ou
um recorte RGBA ≥300px. Foto opaca ou de detalhe (farol, painel, baú) fica de
fora de propósito — como miniatura, engana. **Modelo sem recorte mostra o ícone.**

Hoje os 30 têm foto: os recortes estão em
`Downloads/fotos-modelos-motochefe/recortes/` (nomes livres — o gerador casa
ignorando maiúsculas, espaços e hífens, e conhece os apelidos `Joy` → joyzinha,
`Jetmax` → jet-max, `x12_pop-1` → x12). Para trocar uma foto:

1. Salvar os recortes em `Downloads/fotos-modelos-motochefe/recortes/` como
   `<pasta>.png` (`big-tri.png`, `bob.png`, `giga.png`… — as pastas são as do
   `modelos.json`). O gerador também aceita o `principal` do JSON dentro da
   pasta do modelo, mas o `recortes/` dispensa decorar nome.
2. `cd conecta_landing && python build-fotos-modelos.py` — idempotente, troca
   os ícones pelas fotos e regrava `FOTOS`.
3. `bash conecta_landing/deploy.sh`.

## Pendências que travam o go-live

Documentos jurídicos: as duas constantes `DOCS` no topo do JS do `index.html`
nascem `null`. Enquanto estiverem assim **nenhum link é publicado** — o texto
fica legível com a marca "documento em validação jurídica" e o botão do
regulamento nasce desabilitado, em vez de mandar o cliente para um 404.
Publicar = subir o arquivo em `assets/` e preencher a constante.

- [ ] `DOCS.privacidade` — arquivo da Política de Privacidade. **Sem ele o
      aceite de LGPD não se sustenta**: é o link do próprio consentimento.
- [ ] `DOCS.regulamento` — regulamento completo aprovado. Depois de aprovado,
      conferir se o FAQ da landing bate com ele.
- [ ] `CONTROLADOR.endereco` — endereço no bloco do controlador (rodapé).
- [ ] `CONTROLADOR.emailPrivacidade` — canal de exercício de direitos do
      titular. Enquanto vazio, a frase não é impressa.
- [x] @ do Instagram: **@motochefeconecta** (15/09/2026). O CTA da seção
      Conecta aponta para ele em todas as parcerias; o ícone no rodapé é só do
      layout do Bradesco.
- [ ] URL do site MotoChefe Brasil para o botão "Conheça nossos modelos" (hoje
      aponta para a seção `#modelos` da própria landing).
- [ ] Prazo de retenção dos leads: não existe expurgo automático. Se o jurídico
      definir prazo, é uma rotina a escrever.

## Como a empresa parceira é identificada

O número em `/parceria/<n>` é a chave. A página lê o número da própria URL e
pergunta à API de quem é a parceria:

```
GET /api/v1/conecta/parceiros/1
→ { numero, slug, nome, campanha, campanha_id, origem, descontos }
```

Nome, campanha e descontos por modelo vivem em `conecta_parceiros` no banco —
**não** no HTML. Criar uma parceria nova é um INSERT, sem redeploy:

```sql
insert into conecta_parceiros (slug, nome, campanha, campanha_id, origem, descontos)
values ('acme', 'ACME', 'ACME 2026', 'ACME2026', 'Portal ACME',
        '{"space":15,"cargo":8}'::jsonb)
returning numero, 'https://hub.motochefeconecta.com.br/parceria/' || numero as link;
```

O `numero` sai sozinho da sequência. As chaves de `descontos` são os slugs do
`PRODUCTS` no `index.html` (`space`, `grid`, `red`, `urban`, `cargo`).

**Se a API não responder**, a página abre nas condições normais em vez de dar
tela branca — e o lead ainda leva o `parceiro_numero` lido da URL, então a
atribuição da empresa não se perde.

Links antigos `?parceiro=totvs` continuam funcionando: a API aceita slug além
de número.

## Local de retirada = as revendas do sistema

O select "Loja para retirada" lê as revendas cadastradas, não uma lista fixa no
HTML:

```
GET /api/v1/conecta/lojas
→ { data: [ { id, nome, cidade }, ... ] }   # lojas com ativo = true
```

O `id` (UUID de `lojas`) vai junto com o lead em `loja_id`. **É ele que faz o
lead chegar à franquia**: a RLS de `conecta_leads` casa por
`loja_id = my_loja_id()`, e o dono da loja vê os leads dela em `/loja/leads` no
app. Sem o id o lead só aparece para a gestão.

Cadastrar uma revenda nova não exige nada aqui: entrou em `lojas` com
`ativo = true`, aparece no select (a resposta é cacheada por 5 min).

**Se a API não responder**, o select cai na lista fixa `STORES` do `index.html`
— o lead entra com o texto e o banco tenta casar pelo nome normalizado, mas a
atribuição deixa de ser garantida. É rede de segurança, não fonte da verdade.

## Rodar local

```bash
cd oficina_api && set -a && . ./.env && set +a && npm run dev   # API na 8787
cd conecta_landing && python -m http.server 8080 --bind 127.0.0.1
```

Abrir `http://127.0.0.1:8080/?parceria=1`. Em localhost a página fala direto com
`http://localhost:8787`; em produção usa `/api` na mesma origem. O switcher no
rodapé alterna entre as parcerias.

## Onde o lead vai

`POST /api/v1/conecta/leads` → `oficina_api/src/conecta/leads.ts` → RPC
`conecta_registrar_lead` (service_role) → `conecta_leads`.

Público (a página é estática), com rate limit de 20/min por IP e validação zod.
CPF/e-mail/WhatsApp não são graváveis nem legíveis pela chave anon: não existe
policy de insert para anon/authenticated.

Reenviar o mesmo CPF na mesma parceria em até 10 min devolve o protocolo já
emitido em vez de duplicar o lead.

## Deploy

Ordem na primeira vez:

1. **Banco** — rodar no SQL Editor, nesta ordem:
   `conecta_leads.sql`, `conecta_parceria_numero.sql`, `conecta_admin.sql`,
   `conecta_lojas.sql` (é ele que grava o `loja_id` do lead) e por último
   `conecta_consentimento.sql` (aceites de LGPD) — a ordem importa: cada um
   recria `conecta_registrar_lead` por cima do anterior
2. **DNS** — registro A de `hub.motochefeconecta.com.br` → `187.127.4.157`
3. **nginx** — instalar `nginx-hub.conf` (instruções no cabeçalho do arquivo)
4. **certbot** — `certbot --nginx -d hub.motochefeconecta.com.br`
5. **landing** — `bash conecta_landing/deploy.sh`

Depois disso, subir a landing de novo é só o passo 5.

O app Flutter continua com o deploy dele (`oficina_app/DEPLOY-WEB.md`) — o vhost
do hub serve os mesmos arquivos de `/var/www/motoos`, então nada muda lá.
