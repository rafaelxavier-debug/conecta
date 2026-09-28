import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:aride/app/service/navigation_service.dart';

import 'package:aride/domain/constants/routes_constants.dart';

class DeepLinkService {
	static Future<void> processNotification(RemoteMessage message) async {
		try {
			final Map<String, dynamic> data = message.data;

			final String? route = data['route'] as String?,
				action = data['action'] as String?,
				cleanRoute = route?.trim();

			if (cleanRoute != null && cleanRoute.isNotEmpty) {
				await NavigationService.navigateFromNotification(message);

				return;
			}

			if (action != null && action.isNotEmpty) {
				await _processAction(action, data);

				return;
			}

			await NavigationService.navigateFromNotification(message);
		} catch (e, st) {
			log(
				'Erro ao processar notificacao - ID: ${message.messageId}, Route: ${message.data['route']}, Action: ${message.data['action']}',
				name: 'DeepLinkService',
				error: e,
				stackTrace: st,
			);
			await NavigationService.navigateFromNotification(message);
		}
	}

	static Future<void> _processAction(
		String action,
		Map<String, dynamic> data,
	) async {
		try {
			final Map<String, String> actionRouteMap = RoutesConstants.actionRouteMap;
			final String? route = actionRouteMap[action.toLowerCase()];

			if (route != null) {
				final Map<String, dynamic> notificationData = {'route': route, ...data};
				final RemoteMessage message = RemoteMessage(data: notificationData);

				await NavigationService.navigateFromNotification(message);

				return;
			}

			log('Unknown action: $action', name: 'DeepLinkService');

			await NavigationService.navigateFromNotification(
				RemoteMessage(data: data),
			);
		} catch (e, st) {
			log(
				'Error processing action $action: $e',
				name: 'DeepLinkService',
				stackTrace: st
			);
		}
	}

	static bool isValidNotificationData(RemoteMessage message) {
		final Map<String, dynamic> data = message.data;

		return data.containsKey('route') ||
			data.containsKey('action') ||
			data.containsKey('deep_link');
	}

	static Map<String, dynamic> getDebugInfo(RemoteMessage message) {
		final String? messageId = message.messageId,
			sentTime = message.sentTime?.toIso8601String(),
			from = message.from,
			collapseKey = message.collapseKey;

		final Map<String, dynamic> data = message.data;
		final Map<String, String?> notification = {
			'title': message.notification?.title,
			'body': message.notification?.body,
		};

		return {
			'messageId': messageId,
			'sentTime': sentTime,
			'data': data,
			'notification': notification,
			'from': from,
			'collapseKey': collapseKey,
		};
	}
}
