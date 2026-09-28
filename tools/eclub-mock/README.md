# e-Club mock — host page + guest fake

Simula a integração e-Club de ponta a ponta pra testar a tela `EClubWebViewPage`
do customer-app sem depender da host page da Aride nem do ambiente do e-Club.

- `index.html` — papel da **host page** (Aride em produção): embeda o iframe,
  faz o handshake `ECLUB_READY → HOST_AUTH → ECLUB_AUTHENTICATED` e repassa os
  eventos pro app via JavaScriptChannel `EClubBridge`. Serve de implementação
  de referência pra Aride.
- `eclub.html` — papel do **e-Club** (guest): responde ao protocolo conforme o
  doc `protocolo-iframe.md` (§4/§5), com botões de "Sair" e erro.

## Rodar

```bash
node tools/eclub-mock/serve.cjs        # porta 8081
ngrok http 8081                        # WebView exige HTTPS (sem cleartext no app)
```

Aponte `UrlsConstants.eclubHostPage` (customer-app) pra URL do ngrok
(mudança local, não commitar) e rode o app no celular via APK.

## Cenários (query na URL)

| URL                        | Comportamento                                                  |
|----------------------------|----------------------------------------------------------------|
| `/`                        | fluxo feliz: READY → AUTH → AUTHENTICATED                      |
| `/?scenario=auth_failed`   | e-Club rejeita o token → `ECLUB_AUTH_FAILED` → tela de erro    |
| `/?scenario=silent`        | e-Club nunca fica pronto → timeout de 15 s do app              |
| `/?scenario=error`         | autentica e 2 s depois dispara `ECLUB_ERROR`                   |

Dentro do e-Club fake: **Sair** dispara `ECLUB_NAVIGATE_BACK_TO_SUPER_APP`
(o app deve fechar a tela); o outro botão dispara `ECLUB_ERROR` manual.

Em browser desktop (sem o canal `EClubBridge`), os eventos que iriam pro app
caem no console com prefixo `[toApp]`.

## Modo staging (e-Club real dentro do host mock)

O ambiente de homologação do e-Club existe: `https://motochefe.staging.eclubapp.com`
(sem `X-Frame-Options`/CSP de frame — embeda de qualquer origem, verificado 2026-09-01).

| URL              | Comportamento                                                        |
|------------------|----------------------------------------------------------------------|
| `/?guest=staging` | embeda o e-Club REAL de staging no lugar do guest fake              |

O `HOST_AUTH` com o JWT fake deve voltar `ECLUB_AUTH_FAILED` (esperado — o token
de verdade é o da Aride). Pra navegar no produto real: `/login` dentro do iframe
com `user@motochefe.com` / `123456` (credencial de TESTE do staging, enviada
pelo e-Club por e-mail — não é segredo de produção).

Handshake completo (READY → AUTH → AUTHENTICATED) só quando o e-Club liberar a
origem da host page na allowlist deles (§3.1/§7.1) e o token da Aride estiver valendo.
