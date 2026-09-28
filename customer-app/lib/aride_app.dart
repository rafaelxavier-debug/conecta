import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/presentation/routes/app_router.dart';
import 'package:aride/presentation/routes/app_routes.dart';
import 'package:aride/presentation/pages/notifications/notifications_viewmodel.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/enums/environment.dart';

import 'package:aride/app/service/navigation_service.dart';

class ArideApp extends StatefulWidget {
	const ArideApp({ super.key });

	@override
	State<ArideApp> createState() => _ArideAppState();
}

class _ArideAppState extends State<ArideApp> with WidgetsBindingObserver {
	@override
	void initState() {
		super.initState();
		WidgetsBinding.instance.addObserver(this);
	}

	@override
	void dispose() {
		WidgetsBinding.instance.removeObserver(this);
		super.dispose();
	}

	@override
	void didChangeAppLifecycleState(AppLifecycleState state) {
		super.didChangeAppLifecycleState(state);

		if (state == AppLifecycleState.resumed) {
			getIt<NotificationsViewModel>().loadNotifications();
		}
	}

	@override
	Widget build(BuildContext context) {
		final AppConfig appConfig = getIt<AppConfig>();

		return MaterialApp(
			navigatorKey: NavigationService.navigatorKey,
			debugShowCheckedModeBanner: appConfig.environment == Environment.homolog,
			title: appConfig.appName,
			theme: appConfig.theme,
			supportedLocales: appConfig.supportedLocales,
			localizationsDelegates: AppLocalizations.localizationsDelegates,
			onGenerateRoute: AppRouter.generateRoute,
			initialRoute: AppRoutes.splash
		);
	}
}
