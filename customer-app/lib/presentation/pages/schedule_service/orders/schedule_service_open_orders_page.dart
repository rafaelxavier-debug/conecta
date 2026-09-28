import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/service_history_card.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/pages/schedule_service/orders/schedule_service_open_orders_viewmodel.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_skeleton.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceOpenOrdersPage extends StatefulWidget {
	const ScheduleServiceOpenOrdersPage({super.key});

	@override
	State<ScheduleServiceOpenOrdersPage> createState() =>
		_ScheduleServiceOpenOrdersPageState();
}

class _ScheduleServiceOpenOrdersPageState
	extends State<ScheduleServiceOpenOrdersPage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceOpenOrdersViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceOpenOrdersViewModel(),
			builder: (context, model, child) {
				final AppState<List<ServiceHistoryItem>> state =
					model.ordersState.value;

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceOpenOrdersTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<List<ServiceHistoryItem>>(
						state: state,
						emptyMessage: l10n.scheduleServiceOpenOrdersEmpty,
						toastBackgroundColor: _appConfig.primaryColor,
						toastTextColor: _appConfig.onPrimaryColor,
						loadingWidget: const ScheduleServiceStoreSkeleton(),
						contentBuilder: _buildContent
					)
				);
			}
		);
	}

	Widget _buildContent(List<ServiceHistoryItem> items) {
		return ListView.builder(
			padding: const EdgeInsets.all(16),
			itemCount: items.length,
			itemBuilder: (context, index) => ServiceHistoryCard(item: items[index])
		);
	}
}
