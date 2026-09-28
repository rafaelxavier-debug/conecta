import 'package:aride/domain/entities/notification_data.dart';

abstract class NotificationRepository {
	Future<void> saveNotifications(List<NotificationData> notifications);
	Future<List<NotificationData>> loadNotifications();
	Future<void> addNotification(NotificationData notification);
	Future<void> markAsReadByIndex(int index);
	Future<void> markAsRead(List<NotificationData> notifications, String notificationId);
	Future<void> clearAll();
}
