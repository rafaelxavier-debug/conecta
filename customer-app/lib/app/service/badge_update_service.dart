import 'dart:developer';

import 'package:aride/di/injection.dart';

import 'package:aride/presentation/pages/notifications/notifications_viewmodel.dart';

class BadgeUpdateService {
	static NotificationsViewModel? _viewModel;

	static void registerViewModel(NotificationsViewModel viewModel) {
		_viewModel = viewModel;
	}

	static void unregisterViewModel() {
		_viewModel = null;
	}

	static Future<void> notifyNotificationRead() async {
		try {
			await _loadNotifications();
		} catch (e, st) {
			log(
				'Error notifying badge update: $e',
				name: 'BadgeUpdateService',
				stackTrace: st
			);
		}
	}

	static Future<void> _loadNotifications() async {
		if (_viewModel != null) {
			await _viewModel!.loadNotifications();

			return;
		}

		try {
			final NotificationsViewModel viewModel = getIt<NotificationsViewModel>();
			await viewModel.loadNotifications();
		} catch (e) {
			log('Failed to get ViewModel from DI: $e', name: 'BadgeUpdateService');
		}
	}

	static Future<void> forceBadgeUpdate() async {
		try {
			await _loadNotifications();
		} catch (e, st) {
			log(
				'Error forcing badge update: $e',
				name: 'BadgeUpdateService',
				stackTrace: st
			);
		}
	}
}
