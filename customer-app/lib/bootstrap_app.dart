import 'dart:developer';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:hive_flutter/hive_flutter.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';
import 'package:aride/app/service/local_notifications_service.dart';
import 'package:aride/app/service/push_notification_service.dart';

import 'package:aride/domain/enums/environment.dart';
import 'package:aride/domain/enums/brand.dart';
import 'package:aride/domain/datasources/vehicles_local_datasource.dart';
import 'package:aride/domain/constants/flavors_constants.dart';

import 'package:aride/app/config/motochefe_config.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/aride_app.dart';

import 'package:aride/utils/firebase_utils.dart';

class BootstrapApp extends StatelessWidget {
	const BootstrapApp({ super.key });

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			debugShowCheckedModeBanner: false,
			theme: ThemeData(
				scaffoldBackgroundColor: Colors.white
			),
			home: const BootstrapPage()
		);
	}
}

class BootstrapPage extends StatefulWidget {
	const BootstrapPage({ super.key });

	@override
	State<BootstrapPage> createState() => _BootstrapPageState();
}

class _BootstrapPageState extends State<BootstrapPage> {
	@override
	void initState() {
		super.initState();

		WidgetsBinding.instance.addPostFrameCallback((_) {
			_initializeApp();
		});
	}

	Future<void> _initializeApp() async {
		try {
			setupErrorHandlers();

			final AppConfig appConfig = await getAppConfig();

			await configureDependencies(appConfig);
			await Future.wait([
				initializeFirebase(appConfig),
				initializeHive()
			]);

			runApp(ArideApp());
		} catch (error, stack) {
			await FirebaseUtils.recordFatalError(error, stack);
		}
	}

	void setupErrorHandlers() {
		FlutterError.onError = (details) {
			FlutterError.presentError(details);
			FirebaseUtils.recordFatalError(details.exception, details.stack ?? StackTrace.empty);
		};

		PlatformDispatcher.instance.onError = (error, stack) {
			FirebaseUtils.recordFatalError(error, stack);

			return true;
		};
	}

  	Future<Brand> getBrandFromPlatform() async {
		try {
			final String? brandString = await const MethodChannel(
				FlavorConstants.methodChannelName
			).invokeMethod<String>(FlavorConstants.methodName);

			return Brand.values.firstWhere(
				(brand) => brand.name == brandString,
				orElse: () => Brand.aride
			);
		} catch (e, st) {
			log('Failed to load brand: $e', name: 'AppConfig', stackTrace: st);

			return Brand.aride;
		}
	}

	Environment getEnvironment() {
		if (kReleaseMode) return Environment.prod;
		if (kProfileMode) return Environment.prodDebug;

		return Environment.homolog;
	}

	Future<AppConfig> getAppConfig() async {
		final Brand brand = await getBrandFromPlatform();
		final Environment environment = getEnvironment();

		return switch (brand) {
			Brand.aride => ArideConfig(environment),
			Brand.motochefe => MotochefeConfig(environment)
		};
	}

	Future<void> initializeFirebase(AppConfig appConfig) async {
		await FirebaseUtils.initializeFirebase(appConfig);

		await Future.wait([
			FirebaseCrashlytics.instance.setCustomKey('app_name', appConfig.appName),
			LocalNotificationService.initialize(),
			FirebaseUtils.initializePushNotifications(),
			FirebaseUtils.checkInitialNotification()
		]);

		FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
	}

	Future<void> initializeHive() async {
		await Hive.initFlutter();
		await Hive.openBox<String>(VehiclesLocalDataSource.boxVehicles);
	}

	@override
	Widget build(BuildContext context) {
		return const Scaffold(
			body: Center(
				child: CircularProgressIndicator()
			)
		);
	}
}
