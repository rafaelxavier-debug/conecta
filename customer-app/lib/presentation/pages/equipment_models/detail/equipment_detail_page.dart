import 'package:aride/app/config/app_config.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/sections/benefits_section.dart';
import 'package:aride/presentation/pages/equipment_models/detail/equipment_detail_viewmodel.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/pages/equipment_models/equipment_specification_section.dart';
import 'package:aride/presentation/components/icons/icon_button_custom.dart';
import 'package:aride/presentation/components/itens/equipment_item.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/utils/download_file.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:stacked/stacked.dart';

class EquipmentDetailPage extends StatefulWidget {
  	final EquipmentModel equipment;
	final VoidCallback nearbyStoreCallback;

  	const EquipmentDetailPage({
		super.key,
		required this.equipment,
		required this.nearbyStoreCallback
	});

  	@override
  	State<EquipmentDetailPage> createState() => _EquipmentDetailPageState();
}

class _EquipmentDetailPageState extends State<EquipmentDetailPage> {
  	@override
  	Widget build(BuildContext context) {
    	final AppConfig appConfig = getIt<AppConfig>();
		
		return ViewModelBuilder<EquipmentDetailViewModel>.reactive(
			viewModelBuilder: () => getIt<EquipmentDetailViewModel>(),
			builder: (context, model, child) {
				final AppState<List<Benefits>> benefitsState = model.benefitsState.value;
				
				return Scaffold(
					appBar: MainAppBar(
						title: widget.equipment.name,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						child: SingleChildScrollView(
							child: Padding(
								padding: const EdgeInsets.all(24),
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.stretch,
									children: [
										Column(
											crossAxisAlignment: CrossAxisAlignment.center,
											children: [
												EquipmentItem(
													title: widget.equipment.name,
													titleFontSize: 16,
													imageUrl: widget.equipment.mainPhotoLink,
													imageHeight: 215,
													imageWitdh: 250
												)
											]
										),

										SpacerHeights.h16,

										EquipmentSpecificationSection(equipment: widget.equipment),

										SpacerHeights.h16,

										Padding(
											padding: const EdgeInsets.symmetric(horizontal: 8.0),
											child: Text(
												widget.equipment.description,
												style: TextStyles.specificationsList()
											)
										),

										SpacerHeights.h16,

										if (widget.equipment.userManualLink.isNotEmpty)
										Row(
											children: [
												IconButtonCustom(
													text: AppLocalizations.of(context,)!.equipmentModelsVehicleManual,
													icon: Icons.file_download_outlined,
													onTap: () => DownloadFile.downloadAndOpenFile(
														widget.equipment.userManualLink
													)
												)
											]
										),

										SpacerHeights.h16,

										MainAppButton(
											label: AppLocalizations.of(context)!.searchForNearbyStore,
											onPressed: () {
												Navigator.pop(context);
												widget.nearbyStoreCallback.call();
											},
											textColor: appConfig.onPrimaryColor,
											borderRadius: appConfig.borderRadius,
											type: MainButtonType.large,
											backgroundColor: appConfig.primaryColor,
										),

										SpacerHeights.h32,
										
										if (benefitsState.isSuccess) ... {
											BenefitsSection(
												benefitsList: benefitsState.data,
												appConfig: appConfig
											)
										}
									]
								)
							)
						)
					)
				);
			}
		);
	}
}
