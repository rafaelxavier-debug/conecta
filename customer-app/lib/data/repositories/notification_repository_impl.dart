import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:aride/domain/entities/notification_data.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/constants/notification_constants.dart';

class NotificationRepositoryImpl implements NotificationRepository {
	static const String _key = NotificationConstants.savedNotificationsKey;

	final SharedPreferences _prefs;

	NotificationRepositoryImpl(this._prefs);

	@override
	Future<void> saveNotifications(List<NotificationData> notifications) async {
		final List<Map<String, dynamic>> jsonList = notifications
			.map((n) => n.toJson())
			.toList();
		final String jsonString = jsonEncode(jsonList);
		await _prefs.setString(_key, jsonString);
		await _prefs.reload();
	}

	@override
	Future<List<NotificationData>> loadNotifications() async {
		await _prefs.reload();

		final String? jsonString = _prefs.getString(_key);
		if (jsonString == null || jsonString.isEmpty) {
			return [];
		}

		final List<dynamic> jsonList = jsonDecode(jsonString) as List;
		final List<NotificationData> notifications = <NotificationData>[];

		for (final dynamic json in jsonList) {
			final NotificationData notification = NotificationData.fromJson(
				json as Map<String, dynamic>,
			);
			notifications.add(notification);
		}

		return notifications;
	}

	@override
	Future<void> addNotification(NotificationData notification) async {
		final List<NotificationData> notifications = await loadNotifications();

		final bool exists = notifications.any((n) => n.id == notification.id);

		if (exists) {
			return;
		}

		notifications.insert(0, notification);
		await saveNotifications(notifications);
	}

	@override
	Future<void> markAsReadByIndex(int index) async {
		final List<NotificationData> notifications = await loadNotifications();
		if (index >= 0 && index < notifications.length) {
			notifications[index] = notifications[index].copyWith(readed: true);
			await saveNotifications(notifications);
		}
	}

	@override
	Future<void> markAsRead(
		List<NotificationData> notifications,
		String notificationId,
	) async {
		final int index = notifications.indexWhere((n) => n.id == notificationId);

		if (index != -1) {
			notifications[index] = notifications[index].copyWith(readed: true);
			await saveNotifications(notifications);
		}
	}

	@override
	Future<void> clearAll() async {
		await _prefs.remove(_key);
	}
}
