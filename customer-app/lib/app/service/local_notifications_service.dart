import 'dart:developer';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:aride/domain/constants/notification_constants.dart';

class LocalNotificationService {
	static final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();

	static bool _initialized = false;

	static Future<void> initialize() async {
		if (_initialized) return;

		try {
			const AndroidInitializationSettings androidSettings = AndroidInitializationSettings(
				NotificationConstants.androidIcon
			);
			const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
				requestAlertPermission: true,
				requestBadgePermission: true,
				requestSoundPermission: true
			);
			const InitializationSettings initSettings = InitializationSettings(
				android: androidSettings,
				iOS: iosSettings
			);

			await _notifications.initialize(
				initSettings,
				onDidReceiveNotificationResponse: _onNotificationTapped
			);
			await _createNotificationChannel();

			_initialized = true;

			log(
				'Local notification service initialized',
				name: 'LocalNotificationService'
			);
		} catch (e, st) {
			log(
				'Error initializing local notifications: $e',
				name: 'LocalNotificationService',
				stackTrace: st
			);
		}
	}

	static Future<void> _createNotificationChannel() async {
		const AndroidNotificationChannel channel = AndroidNotificationChannel(
			NotificationConstants.channelId,
			NotificationConstants.channelName,
			description: NotificationConstants.channelDescription,
			importance: Importance.high,
			playSound: true,
			enableVibration: true
		);

		await _notifications
			.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
			?.createNotificationChannel(channel);
	}

	static void _onNotificationTapped(NotificationResponse response) {
		log(
			'Notification tapped: ${response.payload}',
			name: 'LocalNotificationService'
		);
	}

	static Future<void> showNotificationFromRemoteMessage(RemoteMessage message) async {
		try {
			final RemoteNotification? notification = message.notification;
			if (notification == null) return;

			final platformDetails = _createPlatformDetails(
				icon: NotificationConstants.androidIcon,
			);

			await _notifications.show(
				message.hashCode,
				notification.title,
				notification.body,
				platformDetails,
				payload: message.data.toString(),
			);

			log(
				'Local notification shown: ${notification.title}',
				name: 'LocalNotificationService'
			);
		} catch (e, st) {
			log(
				'Error showing local notification: $e',
				name: 'LocalNotificationService',
				stackTrace: st
			);
		}
	}

	static NotificationDetails _createPlatformDetails({String? icon}) {
		return NotificationDetails(
			android: _createAndroidDetails(icon: icon),
			iOS: _createIosDetails()
		);
	}

	static AndroidNotificationDetails _createAndroidDetails({String? icon}) {
		return AndroidNotificationDetails(
			NotificationConstants.channelId,
			NotificationConstants.channelName,
			channelDescription: NotificationConstants.channelDescription,
			importance: Importance.high,
			priority: Priority.high,
			playSound: true,
			enableVibration: true,
			icon: icon
		);
	}

	static DarwinNotificationDetails _createIosDetails() {
		return DarwinNotificationDetails(
			presentAlert: NotificationConstants.iosPresentAlert,
			presentBadge: NotificationConstants.iosPresentBadge,
			presentSound: NotificationConstants.iosPresentSound
		);
	}

	static Future<void> showNotification({
		required int id,
		required String title,
		required String body,
		String? payload,
	}) async {
		try {
			final NotificationDetails platformDetails = _createPlatformDetails();

			await _notifications.show(
				id,
				title,
				body,
				platformDetails,
				payload: payload
			);

			log(
				'Custom notification shown: $title',
				name: 'LocalNotificationService',
			);
		} catch (e, st) {
			log(
				'Error showing custom notification: $e',
				name: 'LocalNotificationService',
				stackTrace: st,
			);
		}
	}

	static Future<void> cancelNotification(int id) async {
		await _notifications.cancel(id);
	}

	static Future<void> cancelAllNotifications() async {
		await _notifications.cancelAll();
	}
}
