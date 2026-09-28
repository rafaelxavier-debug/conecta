import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:aride/app/service/deep_link_service.dart';
import 'package:aride/presentation/routes/app_routes.dart';

class NotificationTestHelper {
  static RemoteMessage createTestNotification({
    required String route,
    String? title,
    String? body,
    Map<String, dynamic>? additionalData,
  }) {
    final routeName = route
        .replaceAll('/', '')
        .replaceAll('_', ' ')
        .toLowerCase();
    final capitalizedRoute = routeName
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1)
              : word,
        )
        .join(' ');

    return RemoteMessage(
      messageId:
          'test_${route.replaceAll('/', '_')}_${DateTime.now().millisecondsSinceEpoch}',
      data: {
        'route': route,
        'type': 'test',
        'priority': 'normal',
        ...?additionalData,
      },
      notification: RemoteNotification(
        title: title ?? 'Teste - $capitalizedRoute',
        body: body ?? 'Esta notificação deve navegar para $capitalizedRoute',
      ),
    );
  }

  static RemoteMessage createActionTestNotification({
    required String action,
    String? title,
    String? body,
    Map<String, dynamic>? additionalData,
  }) {
    final actionName = action
        .replaceAll('open_', '')
        .replaceAll('_', ' ')
        .toLowerCase();
    final capitalizedAction = actionName
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1)
              : word,
        )
        .join(' ');

    return RemoteMessage(
      messageId:
          'test_action_${action}_${DateTime.now().millisecondsSinceEpoch}',
      data: {
        'action': action,
        'type': 'test',
        'priority': 'normal',
        ...?additionalData,
      },
      notification: RemoteNotification(
        title: title ?? 'Teste - Ação $capitalizedAction',
        body: body ?? 'Esta notificação usa ação $action para navegar',
      ),
    );
  }

  static RemoteMessage createDefaultNotification() {
    return RemoteMessage(
      messageId: 'test_default_${DateTime.now().millisecondsSinceEpoch}',
      data: {'type': 'test', 'priority': 'normal'},
      notification: const RemoteNotification(
        title: 'Teste - Padrão',
        body: 'Esta notificação deve ir para a rota padrão do flavor',
      ),
    );
  }

  static RemoteMessage createParameterizedNotification({
    required String route,
    required Map<String, dynamic> params,
    String? title,
    String? body,
  }) {
    return createTestNotification(
      route: route,
      title: title,
      body: body,
      additionalData: {'route_params': params.toString(), ...params},
    );
  }

  static Future<void> testAllRoutes() async {
    log('Iniciando testes de todas as rotas...', name: 'NotificationTest');

    final routes = AppRoutes.getAllRoutes();

    for (int i = 0; i < routes.length; i++) {
      final route = routes[i];

      log(
        'Testando rota ${i + 1}/${routes.length}: $route',
        name: 'NotificationTest',
      );

      try {
        final notification = createTestNotification(route: route);
        await DeepLinkService.processNotification(notification);
        log('Rota $route testada com sucesso', name: 'NotificationTest');
      } catch (e, st) {
        log(
          'Erro ao testar rota $route: $e',
          name: 'NotificationTest',
          stackTrace: st,
        );
      }

      await Future.delayed(const Duration(seconds: 1));
    }

    log('Testes de rotas concluidos!', name: 'NotificationTest');
  }

  static Future<void> testAllActions() async {
    log('Iniciando testes de todas as acoes...', name: 'NotificationTest');

    final actions = [
      'open_home',
      'open_notifications',
      'open_stores',
      'open_equipment',
      'open_equipment_detail',
      'open_login',
      'open_register',
      'open_password_recover',
      'open_password_reset',
      'open_password_reset_success',
      'open_onboarding',
      'open_splash',
    ];

    for (int i = 0; i < actions.length; i++) {
      final action = actions[i];

      log(
        'Testando acao ${i + 1}/${actions.length}: $action',
        name: 'NotificationTest',
      );

      try {
        final notification = createActionTestNotification(action: action);
        await DeepLinkService.processNotification(notification);
        log('Acao $action testada com sucesso', name: 'NotificationTest');
      } catch (e, st) {
        log(
          'Erro ao testar acao $action: $e',
          name: 'NotificationTest',
          stackTrace: st,
        );
      }

      await Future.delayed(const Duration(seconds: 1));
    }

    log('Testes de acoes concluidos!', name: 'NotificationTest');
  }

  static Future<void> testNotification(RemoteMessage notification) async {
    log(
      'Testando notificacao: ${notification.notification?.title}',
      name: 'NotificationTest',
    );

    try {
      await DeepLinkService.processNotification(notification);
      log('Notificacao processada com sucesso', name: 'NotificationTest');
    } catch (e, st) {
      log(
        'Erro ao processar notificacao: $e',
        name: 'NotificationTest',
        stackTrace: st,
      );
    }
  }

  static Future<void> testDefaultNotification() async {
    log('Testando notificacao padrao (sem rota)...', name: 'NotificationTest');

    final notification = createDefaultNotification();
    await testNotification(notification);
  }

  static Future<void> testParameterizedNotification() async {
    log('Testando notificacao com parametros...', name: 'NotificationTest');

    final notification = createParameterizedNotification(
      route: '/equipment_detail',
      params: {'id': '123', 'name': 'Equipamento Teste', 'category': 'Motor'},
      title: 'Teste - Parametros',
      body: 'Esta notificacao deve navegar com parametros',
    );

    await testNotification(notification);
  }

  static Future<void> runAllTests() async {
    log(
      'Iniciando todos os testes de notificacao...',
      name: 'NotificationTest',
    );

    await testDefaultNotification();
    await testParameterizedNotification();
    await testAllRoutes();
    await testAllActions();

    log('Todos os testes concluidos!', name: 'NotificationTest');
  }

  static void printNotificationDebug(RemoteMessage notification) {
    log('Debug da Notificacao:', name: 'NotificationTest');
    log('  ID: ${notification.messageId}', name: 'NotificationTest');
    log(
      '  Titulo: ${notification.notification?.title}',
      name: 'NotificationTest',
    );
    log(
      '  Corpo: ${notification.notification?.body}',
      name: 'NotificationTest',
    );
    log('  Dados: ${notification.data}', name: 'NotificationTest');
    log('  Rota: ${notification.data['route']}', name: 'NotificationTest');
    log('  Acao: ${notification.data['action']}', name: 'NotificationTest');
    log(
      '  Parametros: ${notification.data['route_params']}',
      name: 'NotificationTest',
    );
  }
}
