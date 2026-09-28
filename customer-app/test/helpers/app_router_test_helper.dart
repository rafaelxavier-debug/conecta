import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:aride/app/service/deep_link_service.dart';
import 'package:aride/presentation/routes/app_routes.dart';

class AppRouterTestHelper {
  static Future<void> testEquipmentDetailWithValidParams() async {
    final notification = RemoteMessage(
      messageId:
          'test_equipment_detail_valid_${DateTime.now().millisecondsSinceEpoch}',
      data: {
        'route': AppRoutes.equipmentDetail,
        'id': 'test_equipment_123',
        'name': 'Equipamento Teste',
        'power': '1000W',
        'type_of_equipment': 'Elétrico',
        'specification': ['Velocidade máx de 25km/h', 'Autonomia até 40km'],
        'main_photo_link': 'https://example.com/image.jpg',
        'obs': 'Equipamento de teste para validação',
        'user_manual_link': 'https://example.com/manual.pdf',
      },
      notification: const RemoteNotification(
        title: 'Teste - Equipment Detail Válido',
        body: 'Esta notificação deve navegar para equipment_detail com sucesso',
      ),
    );

    try {
      await DeepLinkService.processNotification(notification);
    } catch (e, st) {
      log(
        'Error testing EquipmentDetail with valid params: $e',
        name: 'AppRouterTest',
        stackTrace: st,
      );
    }
  }

  static Future<void> testEquipmentDetailWithInvalidParams() async {
    final notification = RemoteMessage(
      messageId:
          'test_equipment_detail_invalid_${DateTime.now().millisecondsSinceEpoch}',
      data: {
        'route': AppRoutes.equipmentDetail,
        'id': 'test_equipment_invalid',
        'invalid_field': 'valor_inválido',
      },
      notification: const RemoteNotification(
        title: 'Teste - Equipment Detail Inválido',
        body: 'Esta notificação deve mostrar erro de dados inválidos',
      ),
    );

    try {
      await DeepLinkService.processNotification(notification);
    } catch (e, st) {
      log(
        'Error testing EquipmentDetail with invalid params: $e',
        name: 'AppRouterTest',
        stackTrace: st,
      );
    }
  }

  static Future<void> testEquipmentDetailWithoutParams() async {
    final notification = RemoteMessage(
      messageId:
          'test_equipment_detail_no_params_${DateTime.now().millisecondsSinceEpoch}',
      data: {'route': AppRoutes.equipmentDetail},
      notification: const RemoteNotification(
        title: 'Teste - Equipment Detail Sem Parâmetros',
        body:
            'Esta notificação deve mostrar erro de parâmetros não encontrados',
      ),
    );

    try {
      await DeepLinkService.processNotification(notification);
    } catch (e, st) {
      log(
        'Error testing EquipmentDetail without params: $e',
        name: 'AppRouterTest',
        stackTrace: st,
      );
    }
  }

  static void testManualEquipmentDetailNavigation() {
    log('Test manual navigation:', name: 'AppRouterTest');
    log('1. Go to /equipment_models', name: 'AppRouterTest');
    log('2. Click on equipment', name: 'AppRouterTest');
    log('3. Verify navigation to /equipment_detail', name: 'AppRouterTest');
  }

  static Future<void> runAllAppRouterTests() async {
    await testEquipmentDetailWithValidParams();
    await Future.delayed(const Duration(seconds: 2));

    await testEquipmentDetailWithInvalidParams();
    await Future.delayed(const Duration(seconds: 2));

    await testEquipmentDetailWithoutParams();
    await Future.delayed(const Duration(seconds: 2));

    testManualEquipmentDetailNavigation();
  }

  static RemoteMessage createCompleteEquipmentNotification({
    String? equipmentId,
    String? equipmentName,
    String? power,
    String? typeOfEquipment,
    List<String>? specifications,
    String? photoLink,
    String? obs,
    String? manualLink,
  }) {
    return RemoteMessage(
      messageId: 'complete_equipment_${DateTime.now().millisecondsSinceEpoch}',
      data: {
        'route': AppRoutes.equipmentDetail,
        'id': equipmentId ?? 'complete_test_123',
        'name': equipmentName ?? 'Equipamento Completo',
        'power': power ?? '1200W',
        'type_of_equipment': typeOfEquipment ?? 'Completo',
        'specification':
            specifications ??
            [
              'Velocidade máx de 30km/h',
              'Autonomia até 60km',
              'Bateria removível',
              'Freio a disco',
            ],
        'main_photo_link': photoLink ?? 'https://example.com/complete.jpg',
        'obs': obs ?? 'Equipamento completo para teste',
        'user_manual_link':
            manualLink ?? 'https://example.com/complete_manual.pdf',
      },
      notification: RemoteNotification(
        title: 'Teste - Equipamento Completo',
        body: 'Notificação com todos os dados do equipamento',
      ),
    );
  }

  static void printTestInstructions() {
    log('Test Instructions:', name: 'AppRouterTest');
    log('1. Valid Push Notification:', name: 'AppRouterTest');
    log(
      '   Execute: AppRouterTestHelper.testEquipmentDetailWithValidParams()',
      name: 'AppRouterTest',
    );
    log(
      '   Expected: Navigate to /equipment_detail with correct data',
      name: 'AppRouterTest',
    );
    log('', name: 'AppRouterTest');
    log('2. Invalid Push Notification:', name: 'AppRouterTest');
    log(
      '   Execute: AppRouterTestHelper.testEquipmentDetailWithInvalidParams()',
      name: 'AppRouterTest',
    );
    log(
      '   Expected: Show error screen with Back button',
      name: 'AppRouterTest',
    );
    log('', name: 'AppRouterTest');
    log('3. Push Notification Without Params:', name: 'AppRouterTest');
    log(
      '   Execute: AppRouterTestHelper.testEquipmentDetailWithoutParams()',
      name: 'AppRouterTest',
    );
    log(
      '   Expected: Show "Parameters not found" screen',
      name: 'AppRouterTest',
    );
    log('', name: 'AppRouterTest');
    log('4. Manual Navigation:', name: 'AppRouterTest');
    log('   Go to /equipment_models', name: 'AppRouterTest');
    log('   Click on any equipment', name: 'AppRouterTest');
    log(
      '   Expected: Navigate normally to /equipment_detail',
      name: 'AppRouterTest',
    );
    log('', name: 'AppRouterTest');
    log('5. Run All Tests:', name: 'AppRouterTest');
    log(
      '   Execute: AppRouterTestHelper.runAllAppRouterTests()',
      name: 'AppRouterTest',
    );
  }
}
