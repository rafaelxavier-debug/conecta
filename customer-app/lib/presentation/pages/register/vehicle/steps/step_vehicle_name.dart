import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class RegisterVehicleStepName extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController nameController;

	const RegisterVehicleStepName({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.nameController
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
							l10n.registerVehicleNameTitle,
							style: TextStyles.h4
						),

						SpacerHeights.h8,

						Text(
							l10n.registerVehicleNameSubtitle,
							style: TextStyles.bodySmall(color: AppColors.navBarTitle)
						),

						const Divider(height: 28),

						MainTextFormField(
							controller: nameController,
							label: l10n.registerVehicleInputName,
							labelColor: AppColors.navBarTitle,
							hintText: l10n.registerVehicleHintName,
							keyboardType: TextInputType.name,
							borderRadius: appConfig.borderRadius,
							cursorColor: appConfig.primaryColor,
							textInputAction: TextInputAction.done,
							validator: (value) => (value == null || value.isEmpty) ? 
								l10n.registerVehicleValidatorEmptyName : 
								null
						)
					]
				)
			)
		);
	}
}
