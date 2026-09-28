import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:intl/intl.dart';

import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

class NotificationMapper {
	static NotificationData fromRemoteMessage(RemoteMessage message) {
		final DateTime now = DateTime.now();
		final DateFormat dateFormat = DateFormat('dd/MM'),
			timeFormat = DateFormat('HH:mm');

		return NotificationData(
			id: message.messageId ?? DateTime.now().millisecondsSinceEpoch.toString(),
			imageAsset: _getImageAsset(message),
			imageUrl: _getImageUrl(message),
			title: message.notification?.title ?? 'Notificação',
			subtitle: (message.notification?.body).orEmpty(),
			date: dateFormat.format(now),
			time: timeFormat.format(now),
			readed: false,
			route: message.data['route'] as String?,
			action: message.data['action'] as String?,
			routeParams: _extractRouteParams(message.data)
		);
	}

	static String _getImageAsset(RemoteMessage message) {
		if (message.data.containsKey('image')) {
			return message.data['image'] as String;
		}

		return 'assets/illustrations/static_image_notification.png';
	}

	static String? _getImageUrl(RemoteMessage message) {
		if (message.notification?.android?.imageUrl != null) {
			return message.notification!.android!.imageUrl;
		}
		if (message.notification?.apple?.imageUrl != null) {
			return message.notification!.apple!.imageUrl;
		}
		if (message.data.containsKey('image_url')) {
			return message.data['image_url'] as String?;
		}

		return null;
	}

	static Map<String, dynamic> _extractRouteParams(Map<String, dynamic> data) {
		final Map<String, dynamic> params = <String, dynamic>{};

		if (data.containsKey('route_params')) {
			final String? routeParams = data['route_params'] as String?;

			if (routeParams != null && routeParams.isNotEmpty) {
				try {
					final Map<String, String> parsed = 
						Uri.parse(routeParams).queryParameters;
					params.addAll(parsed);
				} catch (e) {
					params['param'] = routeParams;
				}
			}
		}

		for (final String key in data.keys) {
			if (key.startsWith('param_')) {
				final String paramKey = key.substring(6);
				params[paramKey] = data[key];
			}
		}

		return params;
	}
}
