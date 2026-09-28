# Landing de Serviços no MotoChefe Conecta (Seguro, Rastreador, Clube)

Data: 2026-09-28. Status: em revisão pelo CTO.

## 1. Objetivo

Na home do app MotoChefe Conecta (flavor `motochefe`), os botões **Seguro**, **Rastreador** e **Clube dos Chefes** da faixa "Serviços" passam a abrir uma landing única de vendas, dentro do app, em um popup (bottom sheet) que cobre quase toda a tela. Cada botão abre a landing já posicionada na seção do produto correspondente. O CTA de cada seção leva o cliente ao WhatsApp comercial da MotoChefe para fechar o produto.

Sucesso: o cliente toca em Seguro, vê a seção de Seguro em menos de 1,5 s em 4G, entende a oferta e toca em "Falar no WhatsApp"; o WhatsApp abre com a mensagem pré-preenchida identificando produto e origem. O conteúdo da landing muda sem release do app.

## 2. Situação atual

| Botão | Hoje | Depois |
|---|---|---|
| Clube dos Chefes | tela WebView do e-Club com login automático (branch `feature/eclub`, PR na Aride) | landing, seção Clube, CTA WhatsApp |
| Seguro | tela nativa "Meus contratos" | landing, seção Seguro, CTA WhatsApp |
| Rastreador | abre app externo SSX Mobile (SystemSat) | landing, seção Rastreador, CTA WhatsApp |

A aba Benefícios abre landings externas de terceiros no navegador (`LaunchUtils.openUrl`, modo externo). Esse padrão sai do app e não é reaproveitado aqui.

## 3. Decisões

1. **Web hospedada, não conteúdo nativo nem asset embarcado.** Motivo: quem controla o conteúdo é a MotoChefe. Texto, preço, foto e número do WhatsApp mudam sem depender de release da Aride, que historicamente leva meses. Só a URL fica fixa no app.
2. **Sem subdomínio novo.** A landing mora em `https://hub.motochefeconecta.com.br/servicos/`, um bloco `location` no vhost `hub` que já existe (mesmo domínio da landing da parceria). Sem DNS, sem certificado, sem vhost novo.
3. **Uma página, três seções.** Seleção da seção por `?secao=seguro|rastreador|clube`, com a âncora `#seguro` etc. aceita como fallback para o link funcionar também fora do app (WhatsApp, Instagram).
4. **Popup = bottom sheet travado.** Cobre ~92% da altura, app escurecido atrás, cantos superiores arredondados, botão X. Sem arrastar para fechar (evita a disputa de gesto entre o sheet e o scroll da WebView no Android). Fecha pelo X, tocando fora ou pelo botão voltar.
5. **CTA para WhatsApp por interceptação de navegação.** A página usa links `https://wa.me/...` normais. A WebView do app intercepta qualquer navegação para `wa.me`, `api.whatsapp.com` ou esquema `whatsapp:` e abre o WhatsApp externamente. Sem JavaScript acoplado ao app, sem canal JS.
6. **Os três CTAs vendem por WhatsApp**, inclusive o Clube. A tela do e-Club (`/eclub_webview`) continua existindo, mas perde a entrada da home. Ponto de atenção registrado na seção 9.

## 4. Arquitetura

Duas peças independentes, com um contrato simples entre elas: a URL com `?secao=` e os links `wa.me`.

```
app Conecta (Flutter)                      nossa VPS (nginx, estático)
+-----------------------------+            +------------------------------+
| home > Servicos > [Seguro]  |            | hub.motochefeconecta.com.br  |
|   showServicesLanding(      |  GET ?secao|   /servicos/index.html       |
|     .insurance)             |----------->|   /servicos/assets/*         |
| ServicesLandingSheet        |            |                              |
|   WebView                   |<-----------|  pagina rola ate a secao     |
|   NavigationDelegate        |  wa.me/... |  CTA "Falar no WhatsApp"     |
|     intercepta wa.me -------+--> WhatsApp|                              |
+-----------------------------+            +------------------------------+
```

## 5. Landing (repo `oficina`, pasta `conecta_servicos/`)

### 5.1 Conteúdo e estrutura

- `index.html`, `styles.css`, `app.js`, `assets/` (imagens em AVIF/WebP com fallback, fontes Inter self-hosted). Sem framework, sem script de terceiros.
- **Header fixo fino** com três abas (Seguro, Rastreador, Clube). A aba ativa acompanha a seção visível (IntersectionObserver) e tocar numa aba rola até a seção. Serve de navegação e de indicador de posição.
- **Três seções**, mesma anatomia: hero (título, subtítulo, imagem), argumentos (3 a 4 pontos), o que está incluso, CTA. A cópia final e as imagens vêm da MotoChefe. Enquanto não chegarem, a página sobe com textos de rascunho marcados no HTML para troca.
- **CTA fixo no rodapé**, sempre visível: "Falar no WhatsApp sobre {produto}". O rótulo e o link mudam conforme a seção ativa.
- Página mobile-first: a viewport real é o sheet, ~92% de um celular. Desktop só precisa não quebrar.

### 5.2 Navegação por seção

1. `app.js` lê `?secao=` e, se ausente, o `location.hash`. Valores válidos: `seguro`, `rastreador`, `clube`. Valor inválido ou ausente: fica no topo (Seguro).
2. Aguarda `document.fonts.ready` e o `decode()` da imagem do hero da seção alvo, com teto de 800 ms, e então rola até a seção sem animação. Isso evita aterrissar torto por reflow de fonte e imagem.
3. `scroll-margin-top` igual à altura do header em cada seção.
4. Ao trocar de seção pelas abas ou pelo scroll, atualiza `history.replaceState` com o `?secao=` correspondente, para o link compartilhado refletir onde a pessoa está.

### 5.3 WhatsApp

- Link do CTA: `https://wa.me/<numero>?text=<mensagem codificada>`.
- Um bloco de configuração no topo de `app.js` com número e mensagem por produto. O número pode ser um só ou um por produto; o CTO vai informar. Mensagem padrão: "Olá! Vim pelo app MotoChefe Conecta e quero saber mais sobre o {produto}."
- Fora do app, o mesmo link abre o WhatsApp normalmente. Dentro do app, a WebView intercepta (seção 6.3).

### 5.4 Design

MotoChefe Premium System vigente: Urban Black como superfície, `#FFD400` como cor de sinal, Inter. Nada de template: hero editorial com tipografia grande, faixas diagonais da marca como assinatura, transições curtas entre seções. Referência de conversão: páginas de produto da Apple e do Nubank em mobile, com CTA fixo.

### 5.5 Performance e segurança

- Orçamento: HTML+CSS+JS críticos abaixo de 60 KB comprimidos; imagens com `loading="lazy"` exceto o hero da seção alvo, `fetchpriority="high"` nele; fontes com `font-display: swap` e `preload` de Regular e Bold.
- Sem coleta de dados, sem formulário, sem cookies.
- Cabeçalhos no nginx: `Content-Security-Policy` estrita (`default-src 'self'`, sem inline exceto `style-src` com hash se necessário), `Referrer-Policy: strict-origin-when-cross-origin`, `X-Content-Type-Options: nosniff`, `Permissions-Policy` vazia.
- Cache: `index.html` com `no-cache, must-revalidate`; assets com nome versionado por hash e `immutable`.

### 5.6 Hospedagem e deploy

- Bloco `location /servicos/` no `conecta_landing/nginx-hub.conf`, root `/var/www/hub/servicos`, `try_files $uri $uri/ /servicos/index.html`.
- Script `conecta_servicos/deploy.sh` no molde do `conecta_landing/deploy.sh`: só toca `/var/www/hub/servicos`. Como o classificador bloqueia SSH daqui, o comando final fica pronto em PowerShell para o CTO executar.
- Verificação pós-deploy: `curl -I` da URL com 200 e os cabeçalhos acima, e um `curl` com `?secao=clube` contendo a seção.

## 6. App (repo Aride `customer-app`, convenções em `CONVENCOES-APP-ARIDE.md`)

Só camada de apresentação. Não há caso de uso, repositório nem AppState, porque a tela não chama API.

### 6.1 Arquivos

| Arquivo | Papel |
|---|---|
| `lib/domain/constants/string_constants.dart` | `servicesLandingPage = 'https://hub.motochefeconecta.com.br/servicos/'` |
| `lib/presentation/enums/services_landing_section.dart` | `enum ServicesLandingSection { insurance, tracking, club }` com `queryValue` (`seguro`, `rastreador`, `clube`) e `Uri buildUri(String base)` |
| `lib/presentation/models/services_landing_navigation_policy.dart` | Dart puro: dado um `Uri` e o host da landing, decide `allow`, `openExternal` ou `openWhatsApp`. Testável sem WebView |
| `lib/presentation/components/sheets/services_landing_sheet.dart` | `StatefulWidget` com header (título da seção, X), WebView, indicador de carregamento até o primeiro `onPageFinished`, estado de erro com "Tentar de novo" para offline |
| `lib/presentation/extensions/navigation_extension.dart` | `Future<void> showServicesLanding(ServicesLandingSection section)` que chama `showModalBottomSheet` |
| `lib/presentation/builders/home_definition_builder.dart` | `onContracts`, `onTracking`, `onEclub` passam a chamar `showServicesLanding` com a seção. `_openTrackingApp` é removido |
| `lib/l10n/*.arb` | título do sheet reaproveita `homeServicesInsurance`, `homeServicesTracking`, `eclubTitle`; novas chaves só para erro de carregamento e "Tentar de novo" |

### 6.2 Sheet

- `showModalBottomSheet(isScrollControlled: true, useSafeArea: true, enableDrag: false, isDismissible: true, backgroundColor: Colors.transparent)`.
- Altura `0.92 * MediaQuery.sizeOf(context).height`, cantos superiores 24, cor de fundo do design system.
- WebView com `gestureRecognizers` contendo `EagerGestureRecognizer`, para o scroll vertical ficar com a página e não com o sheet.
- JavaScript habilitado (a página precisa dele para as abas e o scroll por seção).

### 6.3 Política de navegação

`onNavigationRequest` consulta a política:

- host `wa.me` ou `api.whatsapp.com`, ou esquema `whatsapp`: abre com `launchUrl(..., mode: LaunchMode.externalApplication)` e retorna `prevent`.
- host igual ao da landing: `navigate`.
- qualquer outro: abre externamente e retorna `prevent`.

O link `wa.me` já chega com o `text` montado pela página. O app não monta mensagem.

### 6.4 Efeitos colaterais

- `_openTrackingApp` e o import de `external_app_launcher` saem do builder. A dependência continua no `pubspec.yaml` se outro ponto do app a usar; conferir no momento da implementação.
- `viewModel.navigateToMyContracts` continua existindo para o drawer. Só a home muda.
- A rota `/eclub_webview` e a tela do e-Club permanecem; só a entrada da home muda.

### 6.5 Branch e PR

Base: `feature/eclub` no worktree `C:\src\customer-app-eclub`, porque a mudança toca o wiring `onEclub` que essa branch cria. Branch nova `feature/services-landing`, PR separado no Bitbucket, declarado como dependente do PR do e-Club. Antes do push, restaurar o `pubspec.lock` (CI Flutter 3.41.7). Autoria Rafael Xavier. Diff conferido com `git diff feature/eclub...HEAD`.

## 7. Testes

Landing (Playwright, viewport mobile 390x760):
- `?secao=rastreador` aterrissa com a seção Rastreador no topo visível e a aba correspondente ativa; idem para `#clube`.
- Valor inválido cai no topo sem erro de console.
- CTA fixo tem `href` `wa.me` com número e mensagem do produto da seção ativa, e troca ao rolar.
- Cabeçalhos de segurança presentes em produção.
- Lighthouse mobile: Performance e Acessibilidade acima de 95.

App (Flutter):
- Testes unitários de `ServicesLandingSection.buildUri` (query correta para as três seções).
- Testes unitários de `ServicesLandingNavigationPolicy` (wa.me, api.whatsapp.com, whatsapp:, host próprio, host externo).
- `flutter analyze` e `dart_code_linter` limpos nos arquivos novos.
- E2E manual no APK de produção: os três botões abrem a seção certa, CTA abre o WhatsApp com a mensagem, X e voltar fecham, modo avião mostra o estado de erro e "Tentar de novo" recupera.

## 8. Fora de escopo

- Analytics de cliques no CTA. A mensagem pré-preenchida identifica produto e origem para quem atende, o que basta para começar.
- Adaptar a landing a quem já tem o produto (ex.: esconder venda de seguro para quem já é segurado).
- Push, deep link para abrir a landing de fora do app.
- Mudar a aba Benefícios.

## 9. Pontos de atenção

1. **Entrada do e-Club.** Com o botão Clube indo para a landing, membros do Clube dos Chefes perdem o acesso pela home ao e-Club com login automático que acabamos de entregar. A tela continua no app, sem entrada. Decisão do CTO: aceitar por agora, ou dar à seção Clube um link secundário "Já sou membro" que a WebView intercepta e abre a tela do e-Club.
2. **Número do WhatsApp.** Entra como configuração na landing quando o CTO informar. Um por produto ou um só.
3. **Cópia e imagens.** A página sobe com rascunho; a troca é só de conteúdo, sem release.
4. **PR do e-Club ainda aberto na Aride.** Este PR depende dele. Se o do e-Club travar, rebasear esta branch na `main` deles e trazer só o wiring necessário.
