import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/app/service/badge_update_service.dart';

import 'package:aride/domain/usecases/notification/load_notifications_usecase.dart';
import 'package:aride/domain/usecases/notification/add_notification_usecase.dart';
import 'package:aride/domain/usecases/notification/clear_all_notifications_usecase.dart';
import 'package:aride/domain/usecases/notification/read_notification_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/domain/entities/notification_data.dart';

class NotificationsViewModel extends BaseViewModel {
	final LoadNotificationsUseCase _loadNotificationsUseCase;
	final AddNotificationUseCase _addNotificationUseCase;
	final ReadNotificationUseCase _readNotificationUseCase;
	final ClearAllNotificationsUseCase _clearAllNotificationsUseCase;

	final ReactiveValue<AppState<List<NotificationData>>> _notificationsState = 
		ReactiveValue<AppState<List<NotificationData>>>(AppState.initial());
	ReactiveValue<AppState<List<NotificationData>>> get notificationsState => _notificationsState;

	final ReactiveValue<int> _unreadCount = ReactiveValue<int>(0);
	ReactiveValue<int> get unreadCount => _unreadCount;

	List<NotificationData> _notifications = List.empty();

	NotificationsViewModel({
		required LoadNotificationsUseCase loadNotificationsUseCase,
		required AddNotificationUseCase addNotificationUseCase,
		required ReadNotificationUseCase readNotificationUseCase,
		required ClearAllNotificationsUseCase clearAllNotificationsUseCase
	}) : _loadNotificationsUseCase = loadNotificationsUseCase,
		_addNotificationUseCase = addNotificationUseCase,
		_readNotificationUseCase = readNotificationUseCase,
		_clearAllNotificationsUseCase = clearAllNotificationsUseCase {
		BadgeUpdateService.registerViewModel(this);
	}

	@override
	void dispose() {
		BadgeUpdateService.unregisterViewModel();
		super.dispose();
	}

	Future<void> loadNotifications() async {
		_setState(AppState.loading());

		final Either<Failure, List<NotificationData>> result = await _loadNotificationsUseCase.run(
			const NoParams()
		);

		result.fold(
			(failure) => _setState(AppState.error(failure)),
			(notifications) => _dealSuccess(notifications)
		);
	}

	void _setState(AppState<List<NotificationData>> newState) {
		_notificationsState.value = newState;
	}

	void _dealSuccess(List<NotificationData> notifications) {
		_notifications = notifications;
		_unreadCount.value = notifications.where(
			(notification) => !notification.readed
		).length;

		final AppState<List<NotificationData>> state = notifications.isEmpty ? 
			AppState.empty() : AppState.success(notifications);

		_setState(state);
	}

	Future<void> addNotification(NotificationData notification) async {
		final AddNotificationParams params = AddNotificationParams(
			notification: notification
		);
		final Either<Failure, void> result = await _addNotificationUseCase.run(params);

		result.fold(
			(failure) => log(
				'Error adding notification: ${failure.message}',
				name: 'NotificationsViewModel'
			),
			(_) => loadNotifications()
		);
	}

	Future<void> markAsRead(int index) async {
		if (index < 0 || index >= _notifications.length) {
			return;
		}

		final NotificationData notification = _notifications[index];
		if (notification.readed) return;

		await markAsReadById(notification.id);
	}

	Future<void> markAsReadById(String notificationId) async {
		final ReadNotificationParams params = ReadNotificationParams(
			notificationId: notificationId
		);
		final Either<Failure, void> result = await _readNotificationUseCase.run(params);

		result.fold(
			(failure) => log(
				'Error marking notification as read: ${failure.message}',
				name: 'NotificationsViewModel'
			),
			(_) => loadNotifications()
		);
	}

	Future<void> clearAll() async {
		final Either<Failure, void> result = await _clearAllNotificationsUseCase.run(
			const NoParams()
		);

		result.fold(
			(failure) => log(
				'Error clearing notifications: ${failure.message}',
				name: 'NotificationsViewModel'
			),
			(_) => loadNotifications()
		);
	}
}
