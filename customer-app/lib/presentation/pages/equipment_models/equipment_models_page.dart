import 'package:aride/presentation/components/search_bar_component.dart';
import 'package:aride/presentation/components/shimmer_view.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';

import 'package:aride/presentation/components/itens/equipment_item.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/pages/equipment_models/equipment_viewmodel.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/di/injection.dart';

class EquipmentModelsPage extends StatefulWidget {
	final VoidCallback nearbyStoreCallback;

	const EquipmentModelsPage({ 
		super.key,
		required this.nearbyStoreCallback
	});

	@override
	State<EquipmentModelsPage> createState() => _EquipmentModelsPageState();
}

class _EquipmentModelsPageState extends State<EquipmentModelsPage> {
	late final AppConfig appConfig;

	final TextEditingController _searchController = TextEditingController();

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<EquipmentViewModel>.reactive(
			viewModelBuilder: () => getIt<EquipmentViewModel>(),
			builder: (context, model, child) {
				final AppState<List<EquipmentModel>> state = model.equipmentState.value;

				return Scaffold(
					appBar: MainAppBar(
						title: AppLocalizations.of(context)!.equipmentModelsTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						child: StateHandler<List<EquipmentModel>>(
							state: state,
							emptyMessage: AppLocalizations.of(context)!.equipmentModelsEmpty,
							toastBackgroundColor: appConfig.primaryColor,
							toastTextColor: appConfig.onPrimaryColor,
							loadingWidget: Skeletonizer(
								enabled: true,
								enableSwitchAnimation: true,
								child: _shimmer(),
							),
							contentBuilder: (equipmentList) {
								return Column(
									children: [
										SearchBarComponent(
											hintText: AppLocalizations.of(context)!.searchBarModel,
											controller: _searchController,
											onChanged: (text) => model.onSearchChanged(text),
											onSearchPressed: (text) => model.onSearchChanged(text)
										),

										Expanded(
        									child: GridView.builder(
												padding: EdgeInsets.all(24),
												gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
													crossAxisCount: 2,
													crossAxisSpacing: 12,
													mainAxisSpacing: 12,
													childAspectRatio: 0.7
												),
												itemCount: equipmentList.length,
												itemBuilder: (context, index) {
													final EquipmentModel equipment = equipmentList[index];

													return EquipmentItem(
														title: equipment.name,
														titleFontSize: 12,
														imageUrl: equipment.mainPhotoLink,
														onTap: () => context.pushEquipmentDetail(
															equipment:  equipment,
															nearbyStoreCallback: () {
																Navigator.pop(context);
																widget.nearbyStoreCallback.call();
															}
														)
													);
												}
											)
										)
									],
								);
							}
						)
					)
				);
			}
		);
	}

	Widget _shimmer() {
		return Column(
			children: [
				SpacerHeights.h24,
				ShimmerView(
					height: 40
				),
				SpacerHeights.h24,
				_shimmerRow(),
				SpacerHeights.h24,
				_shimmerRow(),
				SpacerHeights.h24,
				_shimmerRow()
			],
		);
	}

	Widget _shimmerRow() {
		return Row(
			mainAxisAlignment: MainAxisAlignment.center,
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				_shimmerCard(),
				_shimmerCard()
			],
		);
	}

	Widget _shimmerCard() {
		return Column(
			children: [
				ShimmerView(
					height: 150, 
					width: 150
				),
				ShimmerView(
					height: 20, 
					width: 150
				)
			],
		);
	}
}
