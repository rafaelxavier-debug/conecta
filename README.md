# Conecta

Trabalho da MotoChefe em volta do app **MotoChefe Conecta** (app da Aride, flavor `motochefe`): páginas web que o app embarca, protótipo visual, design system e documentação de integração.

O código do app em si (repo `aride/customer-app` no Bitbucket) não mora aqui. As mudanças que fazemos nele vão por PR para a Aride; este repositório guarda o que é nosso.

## Pastas

| Pasta | O que é |
|---|---|
| `conecta_landing/` | Landing da parceria, no ar em `hub.motochefeconecta.com.br/parceria/N`. HTML estático, deploy em `deploy.sh`, vhost em `nginx-hub.conf`. |
| `tools/eclub-host/` | Host page do Clube dos Chefes (e-Club) que o app abre em WebView com login automático. No ar em `eclub.motochefeconecta.com.br`. |
| `tools/eclub-mock/` | Mock local do e-Club e da host page para testar o protocolo sem depender do e-Club real. |
| `conecta-proto/` | Protótipo Expo do Conecta na direção visual Premium. Rodar com `npm install` e `npx expo start`. |
| `MotoChefe-Premium-System/` | Design system vigente (Urban Black, amarelo `#FFD400`, Inter) e a direção visual 02. |
| `docs/specs/` | Specs de design: Loja no Conecta, landing de Serviços (Seguro, Rastreador, Clube). |
| `docs/aride/` | Convenções do app da Aride que seguimos ao codar no repo deles, e as descrições e respostas dos PRs. |
| `docs/CONECTA-PARIDADE-CLIENTE.md` | Paridade de funcionalidades do cliente entre o app e a loja. |

## Segredos

Nenhum `.env` é versionado. O protótipo lê variáveis de um `.env` local que fica fora do git.
