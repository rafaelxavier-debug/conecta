import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/search_bar_component.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_card.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_skeleton.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_viewmodel.dart';
import 'package:aride/presentation/routes/app_routes.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/utils/noop.dart';

class ScheduleServiceStorePage extends StatefulWidget {
	const ScheduleServiceStorePage({super.key});

	@override
	State<ScheduleServiceStorePage> createState() =>
		_ScheduleServiceStorePageState();
}

class _ScheduleServiceStorePageState extends State<ScheduleServiceStorePage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	void _back(BuildContext context) {
		final NavigatorState navigator = Navigator.of(context);
		if (navigator.canPop()) {
			navigator.pop();

			return;
		}

		navigator.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceStoreViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceStoreViewModel(),
			builder: (context, model, child) {

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceStoreTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => _back(context)
					),
					body: StateHandler<List<Store>>(
						state: model.storesState.value,
						emptyMessage: l10n.scheduleServiceStoreEmpty,
						toastBackgroundColor: _appConfig.primaryColor,
						toastTextColor: _appConfig.onPrimaryColor,
						loadingWidget: _buildLoading(),
						contentBuilder: (stores) => _buildContent(
							stores,
							l10n,
							model.searchController
						)
					)
				);
			}
		);
	}

	Widget _buildLoading() => const ScheduleServiceStoreSkeleton();

	Widget _buildContent(
		List<Store> stores,
		AppLocalizations l10n,
		TextEditingController searchController
	) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				SearchBarComponent(
					hintText: l10n.searchBarCityDistrictPostalCode,
					controller: searchController,
					onChanged: (_) {
						doNothing();
					},
					onSearchPressed: (_) {
						doNothing();
					}
				),

				Padding(
					padding: const EdgeInsets.only(
						left: 16,
						bottom: 6
					),
					child: Text(
						l10n.drawerStores.toUpperCase(),
						style: TextStyles.eyebrow()
					)
				),

				Padding(
					padding: const EdgeInsets.only(
						left: 16,
						right: 16,
						bottom: 8
					),
					child: Text(
						l10n.scheduleServiceStoreHint,
						style: TextStyles.meta(color: AppColors.black)
					)
				),

				Expanded(
					child: ListView.builder(
						padding: const EdgeInsets.only(bottom: 16),
						itemCount: stores.length,
						itemBuilder: (context, index) {
							final Store store = stores[index];

							return ScheduleServiceStoreCard(
								store: store,
								appConfig: _appConfig,
								isSelected: false,
								onSelect: () => Navigator.of(context).pop(store)
							);
						}
					)
				)
			]
		);
	}
}
