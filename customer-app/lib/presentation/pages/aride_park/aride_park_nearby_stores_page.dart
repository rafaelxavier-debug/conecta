import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/store.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/search_bar_component.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/cards/store_card.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/stores/stores_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ArideParkNearbyStoresPage extends StatefulWidget {
	const ArideParkNearbyStoresPage({ super.key });

	@override
	State<ArideParkNearbyStoresPage> createState() => _ArideParkNearbyStoresPageState();
}

class _ArideParkNearbyStoresPageState extends State<ArideParkNearbyStoresPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<StoresViewModel>.reactive(
			viewModelBuilder: () => getIt<StoresViewModel>(),
			builder: (context, model, child) {
				final AppState<List<Store>> state = model.storeState.value;
				final AppLocalizations l10n = AppLocalizations.of(context)!;

				return Scaffold(
					appBar: MainAppBar(
						title: l10n.nearbySafetyUnits,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop(),
					),
					backgroundColor: AppColors.background,
					body: SafeArea(
						child: StateHandler<List<Store>>(
							state: state,
							emptyMessage: l10n.storePageNoStoreRegistred,
							toastBackgroundColor: appConfig.primaryColor,
							toastTextColor: appConfig.onPrimaryColor,
							contentBuilder: (storeList) {
								return Column(
									children: [
										SpacerHeights.h16,

										SearchBarComponent(
											hintText: l10n.searchBarCityDistrictPostalCode,
											controller: model.searchController,
											onChanged: (text) {
												model.onSearchChanged(text);
											},
											onSearchPressed: (text) => model.onSearchChanged(text)
										),

										Expanded(
											child: ListView.builder(
												padding: const EdgeInsets.only(bottom: 16),
												itemCount: storeList.length,
												itemBuilder: (context, index) {
													final Store store = storeList[index];

													return StoreCard(
														appConfig: appConfig,
														store: store
													);
												}
											)
										)
									]
								);
							}
						)
					)
				);
			}
		);
	}
}
