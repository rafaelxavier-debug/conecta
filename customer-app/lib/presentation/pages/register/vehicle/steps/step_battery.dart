import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class RegisterVehicleStepBattery extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController batteryModelController, batterySerialNumberController;

	const RegisterVehicleStepBattery({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.batteryModelController,
		required this.batterySerialNumberController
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
							l10n.registerVehicleBatteryTitle,
							style: TextStyles.bodyMEmphasis
						),

						SpacerHeights.h8,

						Text(
							l10n.registerVehicleBatterySubtitle,
							style: TextStyles.bodySmall(color: AppColors.navBarTitle)
						),

						const Divider(height: 28),

						MainTextFormField(
							controller: batteryModelController,
							label: l10n.registerVehicleInputBatteryModel,
							labelColor: AppColors.navBarTitle,
							keyboardType: TextInputType.name,
							borderRadius: appConfig.borderRadius,
							cursorColor: appConfig.primaryColor,
							textInputAction: TextInputAction.next,
							validator: (value) => (value == null || value.isEmpty) ? 
								l10n.registerVehicleValidatorEmptyBatteryModel : 
								null,
							onFieldSubmitted: (_) => FocusScope.of(context).nextFocus()
						),

						SpacerHeights.h16,

						MainTextFormField(
							controller: batterySerialNumberController,
							label: l10n.registerVehicleInputBatterySerialNumber,
							labelColor: AppColors.navBarTitle,
							keyboardType: TextInputType.name,
							borderRadius: appConfig.borderRadius,
							cursorColor: appConfig.primaryColor,
							textInputAction: TextInputAction.done,
							validator: (value) => (value == null || value.isEmpty) ? 
								l10n.registerVehicleValidatorEmptyBatterySerialNumber : 
								null
						)
					]
				)
			)
		);
	}
}
