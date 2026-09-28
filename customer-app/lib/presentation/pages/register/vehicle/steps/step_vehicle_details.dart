import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';

import 'package:aride/presentation/components/main/main_dropdown_form_field.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/models/register_vehicle_data.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class RegisterVehicleStepVehicleDetails extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final RegisterVehicleData registerData;
	final EquipmentType? selectedType;
	final EquipmentModel? selectedModel;
	final String? selectedYear;
	final List<String> years;
	final TextEditingController chassiController;
	final ValueChanged<EquipmentType?> onTypeChanged;
	final ValueChanged<EquipmentModel?> onModelChanged;
	final ValueChanged<String?> onYearChanged;

	const RegisterVehicleStepVehicleDetails({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.registerData,
		required this.selectedType,
		required this.selectedModel,
		required this.selectedYear,
		required this.years,
		required this.chassiController,
		required this.onTypeChanged,
		required this.onModelChanged,
		required this.onYearChanged
	});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SpacerHeights.h16,

            Text(
              l10n.registerVehicleVehicleTitle,
              style: TextStyles.bodyMEmphasis,
            ),

            SpacerHeights.h8,

            Text(
              l10n.registerVehicleVehicleSubtitle,
              style: TextStyles.bodySmall(color: AppColors.navBarTitle),
            ),

            const Divider(height: 28),

						MainDropdownFormField<EquipmentType>(
							label: l10n.registerVehicleInputType,
							labelColor: AppColors.navBarTitle,
							borderRadius: appConfig.borderRadius,
							items: registerData.equipmentTypes,
							value: selectedType,
							labelBuilder: (value) => value.getLabel(l10n),
							onChanged: onTypeChanged,
							validator: (value) => value == null
								? l10n.registerVehicleValidatorEmptyType
								: null,
						),

            SpacerHeights.h16,

						MainDropdownFormField<EquipmentModel>(
							label: l10n.registerVehicleInputModel,
							labelColor: AppColors.navBarTitle,
							borderRadius: appConfig.borderRadius,
							items: registerData.equipmentModels,
							value: selectedModel,
							labelBuilder: (value) => value.name,
							onChanged: onModelChanged,
							validator: (value) => value == null
								? l10n.registerVehicleValidatorEmptyModel
								: null,
						),

            SpacerHeights.h16,

						MainTextFormField(
							controller: chassiController,
							label: l10n.registerVehicleInputChassi,
							labelColor: AppColors.navBarTitle,
							keyboardType: TextInputType.name,
							borderRadius: appConfig.borderRadius,
							cursorColor: appConfig.primaryColor,
							textInputAction: TextInputAction.next,
							validator: (value) => (value == null || value.isEmpty)
								? l10n.registerVehicleValidatorEmptyChassi
								: null,
						),

            SpacerHeights.h16,

						MainDropdownFormField<String>(
							label: l10n.registerVehicleInputYearOfManufacture,
							labelColor: AppColors.navBarTitle,
							borderRadius: appConfig.borderRadius,
							items: years,
							value: selectedYear,
							onChanged: onYearChanged,
							validator: (value) => (value == null || value.isEmpty)
								? l10n.registerVehicleValidatorEmptyYearOfManufacture
								: null
						),
					],
				),
			),
		);
	}
}
