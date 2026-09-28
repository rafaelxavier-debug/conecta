# 🧪 Testes - Customer App

Esta pasta contém os arquivos de teste e helpers para o projeto.

## 📁 Estrutura

```
test/
├── helpers/               # Helpers para testes manuais durante desenvolvimento
│   ├── app_router_test_helper.dart       # Testes de navegação e rotas
│   └── notification_test_helper.dart     # Testes de notificações push
└── README.md
```

## 🔧 Helpers Disponíveis

### AppRouterTestHelper

Helper para testar a implementação do sistema de rotas e navegação.

**Métodos principais:**
- `testEquipmentDetailWithValidParams()` - Testa navegação com parâmetros válidos
- `testEquipmentDetailWithInvalidParams()` - Testa navegação com parâmetros inválidos
- `testEquipmentDetailWithoutParams()` - Testa navegação sem parâmetros
- `runAllAppRouterTests()` - Executa todos os testes de rota
- `printTestInstructions()` - Imprime instruções de teste

**Exemplo de uso:**
```dart
import 'package:aride/test/helpers/app_router_test_helper.dart';

// Testar uma rota específica
await AppRouterTestHelper.testEquipmentDetailWithValidParams();

// Executar todos os testes
await AppRouterTestHelper.runAllAppRouterTests();
```

### NotificationTestHelper

Helper para testar notificações push durante o desenvolvimento.

**Métodos principais:**
- `createTestNotification()` - Cria notificação de teste por rota
- `createActionTestNotification()` - Cria notificação de teste por ação
- `testAllRoutes()` - Testa todas as rotas disponíveis
- `testAllActions()` - Testa todas as ações disponíveis
- `runAllTests()` - Executa todos os testes de notificação
- `printNotificationDebug()` - Imprime debug de uma notificação

**Exemplo de uso:**
```dart
import 'package:aride/test/helpers/notification_test_helper.dart';

// Criar e testar notificação personalizada
final notification = NotificationTestHelper.createTestNotification(
  route: '/home',
  title: 'Teste',
  body: 'Corpo da notificação',
);

// Testar todas as rotas
await NotificationTestHelper.testAllRoutes();

// Executar todos os testes
await NotificationTestHelper.runAllTests();
```

## ⚠️ Importante

- Estes helpers são apenas para **testes manuais durante desenvolvimento**
- **NÃO devem ser usados em código de produção**
- Para testes automatizados, use o framework de testes do Flutter/Dart

## 📝 Notas

- Os helpers importam código de produção da pasta `lib/`
- Logs de teste usam o namespace `AppRouterTest` e `NotificationTest`
- Todas as notificações de teste são marcadas com `messageId` prefixado por `test_`
