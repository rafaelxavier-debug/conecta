import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

import 'package:aride/domain/constants/notification_constants.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

import 'package:aride/utils/noop.dart';

typedef OnNotificationReceived = void Function(RemoteMessage message);
typedef OnTokenRefresh = void Function(String token);

class PushNotificationService {
	final FirebaseMessaging _messaging = FirebaseMessaging.instance;
	final Set<String> _subscribedTopics = {};

	String? _fcmToken;
	String? get fcmToken => _fcmToken;

	OnNotificationReceived? _onNotificationReceived, _onNotificationOpened;
	OnTokenRefresh? _onTokenRefresh;

	List<String> get subscribedTopics => _subscribedTopics.toList();

	Future<void> initialize({
		OnNotificationReceived? onNotificationReceived,
		OnNotificationReceived? onNotificationOpened,
		OnTokenRefresh? onTokenRefresh
	}) async {
		try {
			_onNotificationReceived = onNotificationReceived;
			_onNotificationOpened = onNotificationOpened;
			_onTokenRefresh = onTokenRefresh;

			await _requestPermissions();
			await _getFcmToken();

			_setupListeners();
		} catch (e, st) {
			log(
				'Error initializing push notification service: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);
		}
	}

	Future<bool> _requestPermissions() async {
		try {
			final NotificationSettings settings = await _messaging.requestPermission(
				alert: true,
				announcement: false,
				badge: true,
				carPlay: false,
				criticalAlert: false,
				provisional: false,
				sound: true
			);

			return settings.authorizationStatus == AuthorizationStatus.authorized ||
				settings.authorizationStatus == AuthorizationStatus.provisional;
		} catch (e, st) {
			log(
				'Error requesting permissions: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);

			return false;
		}
	}

	Future<void> _getFcmToken() async {
		try {
			String? apnsToken = await _messaging.getAPNSToken();

			if (apnsToken == null) {
				int attempts = 0;

				while (apnsToken == null && attempts < NotificationConstants.maxTokenRetryAttempts) {
					await Future.delayed(const Duration(seconds: 1));

					apnsToken = await _messaging.getAPNSToken();
					attempts++;
				}
			}

			_fcmToken = await _messaging.getToken();

			if (_fcmToken != null) {
				_onTokenRefresh?.call(_fcmToken!);
			}
		} catch (e, st) {
			log(
				'Error getting FCM token: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);
		}
	}

	void _setupListeners() {
		FirebaseMessaging.onMessage.listen((RemoteMessage message) {
			_onNotificationReceived?.call(message);
		});
		FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
			_onNotificationOpened?.call(message);
		});

		_messaging.onTokenRefresh.listen((String token) {
			_fcmToken = token;
			_onTokenRefresh?.call(token);
		});

		_checkInitialMessage();
	}

	Future<void> _checkInitialMessage() async {
		try {
			final RemoteMessage? initialMessage = await _messaging.getInitialMessage();

			if (initialMessage != null) {
				_onNotificationOpened?.call(initialMessage);
			}
		} catch (e, st) {
			log(
				'Error checking initial message: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);
		}
	}

	Future<Map<String, bool>> subscribeToTopics(List<String> topics) async {
		final Map<String, bool> results = {};

		for (final topic in topics) {
			results[topic] = await subscribeToTopic(topic);
		}

		return results;
	}

	Future<bool> subscribeToTopic(String topic) async {
		try {
			await _messaging.subscribeToTopic(topic);
			_subscribedTopics.add(topic);

			return true;
		} catch (e, st) {
			log(
				'Error subscribing to topic $topic: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);

			return false;
		}
	}

	Future<Map<String, bool>> unsubscribeFromTopics(List<String> topics) async {
		final Map<String, bool> results = {};

		for (final topic in topics) {
			results[topic] = await unsubscribeFromTopic(topic);
		}

		return results;
	}

	Future<bool> unsubscribeFromTopic(String topic) async {
		try {
			await _messaging.unsubscribeFromTopic(topic);
			_subscribedTopics.remove(topic);

			return true;
		} catch (e, st) {
			log(
				'Error unsubscribing from topic $topic: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);

			return false;
		}
	}

	bool isSubscribedToTopic(String topic) {
		return _subscribedTopics.contains(topic);
	}

	Future<void> dispose() async {
		await unsubscribeFromAllTopics();
		await deleteToken();

		_onNotificationReceived = null;
		_onNotificationOpened = null;
		_onTokenRefresh = null;
	}

	Future<void> unsubscribeFromAllTopics() async {
		final List<String> topics = _subscribedTopics.toList();
		await unsubscribeFromTopics(topics);
	}

	Future<void> deleteToken() async {
		try {
			await _messaging.deleteToken();

			_fcmToken = null;
		} catch (e, st) {
			log(
				'Error deleting FCM token: $e',
				name: 'PushNotificationService',
				stackTrace: st
			);
		}
	}
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
	try {
		final SharedPreferences prefs = await SharedPreferences.getInstance();
		await _saveNotificationInBackground(prefs, message);
	} catch (e) {
		doNothing();
	}
}

Future<void> _saveNotificationInBackground(SharedPreferences prefs, RemoteMessage message) async {
	final String key = NotificationConstants.savedNotificationsKey,
		id = message.messageId ?? DateTime.now().millisecondsSinceEpoch.toString();
	final String? jsonString = prefs.getString(key);

	List<Map<String, dynamic>> notifications = [];

	if (jsonString != null && jsonString.isNotEmpty) {
		try {
			final jsonList = jsonDecode(jsonString) as List;
			notifications = jsonList.map((e) => e as Map<String, dynamic>).toList();
		} catch (e) {
			notifications = [];
		}
	}

	final bool exists = notifications.any((n) => n['id'] == id);
	if (exists) return;

	final DateTime now = DateTime.now();
	final DateFormat dateFormat = DateFormat('dd/MM'),
		timeFormat = DateFormat('HH:mm');

	final Map<String, dynamic> newNotification = {
		'id': id,
		'imageAsset': 'assets/illustrations/static_image_notification.png',
		'imageUrl':
			message.notification?.android?.imageUrl ??
			message.notification?.apple?.imageUrl ??
			message.data['image_url'],
		'title': message.notification?.title ?? 'Notificação',
		'subtitle': message.notification?.body.orEmpty(),
		'date': dateFormat.format(now),
		'time': timeFormat.format(now),
		'readed': false,
		'route': message.data['route'],
		'action': message.data['action'],
		'routeParams': message.data['route_params']
	};

	notifications.insert(0, newNotification);

	await prefs.setString(key, jsonEncode(notifications));
}
