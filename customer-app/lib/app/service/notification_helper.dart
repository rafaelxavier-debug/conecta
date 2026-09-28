import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/data/mappers/notification_mapper.dart';

class NotificationHelper {
	static NotificationData fromRemoteMessage(RemoteMessage message) {
		return NotificationMapper.fromRemoteMessage(message);
	}

	static Map<String, dynamic> getCustomData(RemoteMessage message) {
		return {
			'messageId': message.messageId,
			'sentTime': message.sentTime?.toIso8601String(),
			'data': message.data,
			'category': message.category
		};
	}

	static bool isHighPriority(RemoteMessage message) {
		return message.data['priority'] == 'high' ||
			message.data['type'] == 'alert' ||
			message.data['type'] == 'warning';
	}
}
