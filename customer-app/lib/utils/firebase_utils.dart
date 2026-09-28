import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/service/local_notifications_service.dart';
import 'package:aride/app/service/push_notification_service.dart';
import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/service/deep_link_service.dart';

import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/usecases/notification/save_notification_usecase.dart';

import 'package:aride/presentation/pages/notifications/notifications_viewmodel.dart';

import 'package:aride/firebase_options.dart';

class FirebaseUtils {
	static Future<void> recordFatalError(Object error, StackTrace stack) async {
		await FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
	}

	static Future<void> initializeFirebase(AppConfig appConfig) async {
		try {
			await Firebase.initializeApp(
				options: DefaultFirebaseOptions.forAppConfig(appConfig)
			);
		} catch (e) {
			if (e.toString().contains('duplicate-app')) {
				log('Firebase already initialized - using existing instance');
			} else {
				rethrow;
			}
		}
	}

	static Future<void> initializePushNotifications() async {
		try {
			final PushNotificationService pushService = getIt<PushNotificationService>();
			final AppConfig appConfig = getIt<AppConfig>();

			await pushService.initialize(
				onNotificationReceived: (message) async {
					await LocalNotificationService.showNotificationFromRemoteMessage(message);
					await _saveNotification(message);
				},
				onNotificationOpened: (message) async {
					await DeepLinkService.processNotification(message);
				},
				onTokenRefresh: (token) {
					log('FCM Token updated: $token', name: 'PushNotifications');
				}
			);

			for (final topic in appConfig.notificationTopics) {
				await pushService.subscribeToTopic(topic);
			}
		} catch (e, st) {
			log(
				'Failed to initialize push notifications: $e',
				name: 'PushNotifications',
				stackTrace: st
			);
		}
	}

	static Future<void> _saveNotification(RemoteMessage message) async {
		final SaveNotificationParams params = SaveNotificationParams(
			message: message
		);
		final Either<Failure, void> result = await getIt<SaveNotificationUseCase>().run(params);

		result.fold(
			(failure) {
				log('Error saving notification: ${failure.message}');
			},
			(_) {
				getIt<NotificationsViewModel>().loadNotifications();
			}
		);
	}

	static Future<void> checkInitialNotification() async {
		final RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
		if (initialMessage == null) return;

		Future.delayed(
			const Duration(seconds: 1),
			() {
				DeepLinkService.processNotification(initialMessage);
			}
		);
	}
}
