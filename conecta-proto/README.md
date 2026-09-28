# Conecta Proto — fluxo do cliente da oficina

Protótipo visual (Expo + expo-router) do fluxo do cliente do módulo Oficina do
MotoChefe Conecta, fiel ao mockup de referência. Telas com placeholders e dados
estáticos — sem chamadas de rede ainda.

## Rodar

```bash
npm install --legacy-peer-deps
npx expo start
```

Abra no Expo Go (Android/iOS) ou pressione `w` para web.

## Estrutura

- `theme/` — design tokens extraídos do mockup (cores, tipografia Inter,
  espaçamento em grid de 8pt, raios)
- `components/` — Button, Card, ListRow, StatusPill, Segmented, ProgressSteps,
  Timeline, ScreenHeader, MotoPlaceholder
- `app/(pre-auth)/` — login (esqueleto; o real é a conta Conecta/Keycloak)
- `app/(app)/(tabs)/` — tab bar (Início · Serviços · [moto] · Mensagens · Conta);
  `servicos` é a home do módulo com o card de estado vivo "Sua moto"
- `app/(app)/` — agendar, agendamentos, orcamento, acompanhamento, historico

## Fluxo (espelha o ciclo real do serviço)

Serviços (hub) → Agendar → Meus agendamentos (aceitar/recusar novo horário)
→ Orçamento (aprovar com assinatura) → Acompanhamento (esteira) → Histórico

## Assets a fornecer (placeholders no código)

1. **Foto/render da moto** (hero do hub + card do acompanhamento) — hoje é o
   `MotoPlaceholder` (ícone). Ideal: PNG com fundo transparente, ~3x.
2. **Logo MotoChefe Conecta** (horizontal, versão clara) — hoje é texto.
3. **Ícone do app + splash** — hoje os defaults do Expo.

## Notas

- A tab central (moto) navega para o Acompanhamento; é um botão, não uma aba.
- O pad de assinatura do orçamento é um placeholder ilustrativo (SVG); o real
  entra quando o fluxo for ligado (captura de traço + upload).
- `.env` já traz as URLs públicas de API/homolog para a fase de integração.
