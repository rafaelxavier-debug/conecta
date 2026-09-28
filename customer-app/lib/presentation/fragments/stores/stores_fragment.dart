import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/store.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/search_bar_component.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/cards/store_card.dart';
import 'package:aride/presentation/components/shimmer_view.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/stores/stores_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

import 'package:aride/utils/fake_store_utils.dart';

class StoresFragment extends StatefulWidget {
	const StoresFragment({ super.key });

	@override
	State<StoresFragment> createState() => _StoresFragmentState();
}

class _StoresFragmentState extends State<StoresFragment> {
	late final AppConfig appConfig;

	final TextEditingController _searchController = TextEditingController();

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

				return Scaffold(
					backgroundColor: AppColors.ink,
					body: SafeArea(
						child: StateHandler<List<Store>>(
							state: state,
							emptyMessage: AppLocalizations.of(context)!.storePageNoStoreRegistred,
							toastBackgroundColor: appConfig.primaryColor,
							toastTextColor: appConfig.onPrimaryColor,
							loadingWidget: Skeletonizer(
								enabled: true,
								enableSwitchAnimation: true,
								child: _stores(
									FakeStoreUtils.generate(10),
									model.onSearchChanged,
									true
								)
							),
							contentBuilder: (storeList) {
								return _stores(
									storeList,
									model.onSearchChanged,
									false
								);
							}
						)
					)
				);
			}
		);
	}

	Widget _stores(
		List<Store> storeList,
		void Function(String) onSearchChanged,
		bool isSkeleton
	) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [

				Padding(
					padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								appConfig.appName.toUpperCase(),
								style: TextStyles.eyebrow(
									color: AppColors.yellow100
								)
							),

							SpacerHeights.h6,

							Text(
								l10n.drawerStores,
								style: TextStyles.display()
							)
						]
					)
				),

				if (isSkeleton)
					const Padding(
						padding: EdgeInsets.all(16),
						child: ShimmerView(
							height: 40
						)
					)
				else
					SearchBarComponent(
						hintText: l10n.searchBarCityDistrictPostalCode,
						controller: _searchController,
						onChanged: (text) {
							onSearchChanged(text);
						},
						onSearchPressed: (text) => onSearchChanged(text)
					),

				Expanded(
					child: Container(
						width: double.infinity,
						decoration: const BoxDecoration(
							color: AppColors.background,
							borderRadius: BorderRadius.vertical(
								top: Radius.circular(MarketplaceStyles.sheetRadius)
							)
						),
						child: ListView.builder(
							padding: const EdgeInsets.only(top: 12, bottom: 16),
							itemCount: storeList.length,
							itemBuilder: (context, index) {
								final Store store = storeList[index];

								if (isSkeleton) {
									return const ShimmerView(
										height: 120
									);
								}

								return StoreCard(
									appConfig: appConfig,
									store: store
								);
							}
						)
					)
				)
			]
		);
	}
}
