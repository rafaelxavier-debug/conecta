import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/components/main/main_dropdown_form_field.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/presentation/models/update_vehicle_data.dart';
import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';

import 'package:aride/utils/currency_utils.dart';

class EditVehicleForm extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final UpdateVehicleData updateData;
	final TextEditingController chassiController, 
		batteryModelController, batterySerialNumberController, valueController,
		nameControler;

  final EquipmentType? selectedType;
  final EquipmentModel? selectedModel;
  final String? selectedYearOfManufacture;
  final List<String> yearsOfManufacture;

  final Function(EquipmentType?) setType;
  final Function(EquipmentModel?) setModel;
  final Function(String?) setYearOfManufacture;
  final Function() onDone;

	const EditVehicleForm({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.updateData,
		required this.chassiController,
		required this.batteryModelController,
		required this.batterySerialNumberController,
		required this.valueController,
		required this.nameControler,
		required this.selectedType,
		required this.selectedModel,
		required this.selectedYearOfManufacture,
		required this.yearsOfManufacture,
		required this.setType,
		required this.setModel,
		required this.setYearOfManufacture,
		required this.onDone,
	});

  String get _appIcon => '${appConfig.assetsPath}/app_icon.png';

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SpacerHeights.h24,

						Image.asset(
							_appIcon,
							height: 99,
						),

            SpacerHeights.h16,

						Text(
							l10n.updateVehicleDescription,
							textAlign: TextAlign.center,
							style: TextStyles.bodySmall(
								color: Colors.black,
							),
						),

            SpacerHeights.h40,

            MainDropdownFormField<EquipmentType>(
              label: l10n.registerVehicleInputType,
              labelColor: AppColors.navBarTitle,
              borderRadius: appConfig.borderRadius,
              items: updateData.equipmentTypes,
              value: selectedType,
              labelBuilder: (type) => type.getLabel(l10n),
              onChanged: setType,
              validator: (value) {
                if (value == null) {
                  return l10n.registerVehicleValidatorEmptyType;
                }

								return null;
							},
						),

            SpacerHeights.h16,

						MainDropdownFormField<EquipmentModel>(
							label: l10n.registerVehicleInputModel,
							labelColor: AppColors.navBarTitle,
							borderRadius: appConfig.borderRadius,
							items: updateData.equipmentModels,
							value: selectedModel,
							labelBuilder: (model) => model.name,
							onChanged: setModel,
							validator: (value) {
								if (value == null) {
									return l10n.registerVehicleValidatorEmptyModel;
								}

								return null;
							},
						),

            SpacerHeights.h16,

            MainTextFormField(
              controller: chassiController,
              keyboardType: TextInputType.name,
              label: l10n.registerVehicleInputChassi,
              labelColor: AppColors.navBarTitle,
              textInputAction: TextInputAction.next,
              borderRadius: appConfig.borderRadius,
              cursorColor: Theme.of(context).colorScheme.primary,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.registerVehicleValidatorEmptyChassi;
                }

								return null;
							},
							onFieldSubmitted: (_) {
								FocusScope.of(context).nextFocus();
							},
						),

            SpacerHeights.h16,

						ConstrainedBox(
							constraints: const BoxConstraints(
								maxHeight: 200,
							),
							child: IntrinsicHeight(
								child: Row(
									children: [
										Expanded(
											child: MainDropdownFormField(
												label: l10n.registerVehicleInputYearOfManufacture,
												labelColor: AppColors.navBarTitle,
												borderRadius: appConfig.borderRadius,
												items: yearsOfManufacture,
												value: selectedYearOfManufacture,
												onChanged: setYearOfManufacture,
												validator: (value) {
													if (value == null || value.isEmpty) {
														return l10n.registerVehicleValidatorEmptyYearOfManufacture;
													}

													return null;
												},
											),
										),

                    SpacerWidths.w16,

                    Expanded(
                      child: MainTextFormField(
                        controller: valueController,
                        keyboardType: TextInputType.number,
                        label: l10n.registerVehicleInputValue,
                        labelColor: AppColors.navBarTitle,
                        hintText: l10n.registerVehicleHintValue,
                        textInputAction: TextInputAction.next,
                        borderRadius: appConfig.borderRadius,
                        cursorColor: Theme.of(context).colorScheme.primary,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.registerVehicleValidatorEmptyValue;
                          }

													return null;
												},
												onFieldSubmitted: (_) {
													FocusScope.of(context).nextFocus();
												},
												inputFormatters: [
													CurrencyUtils.getInputFormmater(),
												],
											),
										),
									],
								),
							),
						),

            SpacerHeights.h16,

            MainTextFormField(
              controller: batteryModelController,
              keyboardType: TextInputType.name,
              label: l10n.registerVehicleInputBatteryModel,
              labelColor: AppColors.navBarTitle,
              textInputAction: TextInputAction.next,
              borderRadius: appConfig.borderRadius,
              cursorColor: Theme.of(context).colorScheme.primary,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.registerVehicleValidatorEmptyBatteryModel;
                }

								return null;
							},
							onFieldSubmitted: (_) {
								FocusScope.of(context).nextFocus();
							},
						),

            SpacerHeights.h16,

            MainTextFormField(
              controller: batterySerialNumberController,
              keyboardType: TextInputType.name,
              label: l10n.registerVehicleInputBatterySerialNumber,
              labelColor: AppColors.navBarTitle,
              textInputAction: TextInputAction.next,
              borderRadius: appConfig.borderRadius,
              cursorColor: Theme.of(context).colorScheme.primary,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.registerVehicleValidatorEmptyBatterySerialNumber;
                }

								return null;
							},
							onFieldSubmitted: (_) {
								FocusScope.of(context).nextFocus();
							},
						),

            SpacerHeights.h16,

            MainTextFormField(
              controller: nameControler,
              keyboardType: TextInputType.name,
              label: l10n.registerVehicleInputName,
              labelColor: AppColors.navBarTitle,
              hintText: l10n.registerVehicleHintName,
              textInputAction: TextInputAction.done,
              borderRadius: appConfig.borderRadius,
              cursorColor: Theme.of(context).colorScheme.primary,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.registerVehicleValidatorEmptyName;
                }

								return null;
							},
							onFieldSubmitted: (_) {
								onDone();
							},
						),
					],
				),
			),
		);
	}
}
