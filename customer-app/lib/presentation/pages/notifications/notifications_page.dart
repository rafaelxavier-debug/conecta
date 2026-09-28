import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/itens/notification_item.dart';
import 'package:aride/presentation/pages/notifications/notifications_viewmodel.dart';
import 'package:aride/presentation/routes/app_routes.dart';

class NotificationsPage extends StatefulWidget {
	const NotificationsPage({ super.key });

	@override
	State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
	late final AppConfig appConfig;

	@override
		void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	void _back(BuildContext context) {
		final NavigatorState navigator = Navigator.of(context);

		if (navigator.canPop()) {
			navigator.pop();
		} else {
			navigator.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
		}
	}

	@override
	Widget build(BuildContext context) {
		final Map<String, dynamic>? arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
		final bool forceRefresh = arguments?['force_refresh'] as bool? ?? false;

		return ViewModelBuilder<NotificationsViewModel>.reactive(
			disposeViewModel: false,
			viewModelBuilder: () => getIt<NotificationsViewModel>(),
			onViewModelReady: (model) {
				WidgetsBinding.instance.addPostFrameCallback((_) {
					if (forceRefresh) {
						model.loadNotifications();

						return;
					}
				});
			},
			builder: (context, model, child) {
				final AppState<List<NotificationData>> state = model.notificationsState.value;

				return Scaffold(
					appBar: MainAppBar(
						title: AppLocalizations.of(context)!.notificationsTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => _back(context)
					),
					body: StateHandler<List<NotificationData>>(
						state: state,
						emptyWidget: Center(
							child: Padding(
								padding: const EdgeInsets.all(16.0),
								child: Text(
									AppLocalizations.of(context)!.notificationsEmpty,
									textAlign: TextAlign.center,							
									style: TextStyles.bodyMRegular.copyWith(
										fontSize: 16,
										color: AppColors.black
									),
								),
							),
						),
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						contentBuilder: (notifcationsList) {
							return ListView.separated(
								itemCount: notifcationsList.length,
								separatorBuilder: (_, __) => const Divider(
									height: 1,
									color: Colors.black
								),
								itemBuilder: (context, index) {
									final NotificationData notification = notifcationsList[index];

									return NotificationItem(
										key: ValueKey(
												'${notification.id}_${notification.readed}'
											),
										notification: notification,
										onMarkAsRead: model.markAsReadById
									);
								}
							);
						}
					)
				);
			}
		);
	}
}
