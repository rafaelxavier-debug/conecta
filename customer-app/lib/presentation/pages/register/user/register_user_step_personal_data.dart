import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';


import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/components/card_info.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/pages/register/user/register_user_header.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class RegisterUserStepPersonalData extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController nameController, civilNameController, 
		lastNameController, dateOfBirthController;
	final bool isSocialNameChecked, showInfoCard;
	final String? selectedGender;
	final Function(String?) setGender;
	final Function(bool?) toggleSocialName;
	final VoidCallback toggleInfoCard;

	const RegisterUserStepPersonalData({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.nameController,
		required this.civilNameController,
		required this.lastNameController,
		required this.dateOfBirthController,
		required this.isSocialNameChecked,
		required this.showInfoCard,
		required this.selectedGender,
		required this.setGender,
		required this.toggleSocialName,
		required this.toggleInfoCard
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return SingleChildScrollView(
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.center,
				children: [
					RegisterUserHeader(
						imagePath: appConfig.logoPath,
						description: l10n.registerDescription
					),

					_buildForm(l10n, context)
				]
			)
		);
	}

	Widget _buildForm(AppLocalizations l10n, BuildContext context) {
		return Form(
			key: formKey,
			child: Column(
				children: [
					MainTextFormField(
						controller: nameController,
						keyboardType: TextInputType.name,
						label: isSocialNameChecked ? l10n.registerSocialFirstName : l10n.name,
						textInputAction: TextInputAction.next,
						borderRadius: appConfig.borderRadius,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) => context.validateName(value),
						onFieldSubmitted: (_) {
							FocusScope.of(context).nextFocus();
						}
					),

					_buildSocialNameForm(l10n, context),

					SpacerHeights.h16,

					if (isSocialNameChecked) ...[
						MainTextFormField(
							controller: civilNameController,
							keyboardType: TextInputType.name,
							label: l10n.registerCivilFirstName,
							textInputAction: TextInputAction.next,
							borderRadius: appConfig.borderRadius,
							cursorColor: Theme.of(context).colorScheme.primary,
							validator: (value) => context.validateName(value),
							onFieldSubmitted: (_) {
								FocusScope.of(context).nextFocus();
							}
						),

						SpacerHeights.h16
					],

					MainTextFormField(
						controller: lastNameController,
						keyboardType: TextInputType.name,
						label: isSocialNameChecked ? l10n.registerCivilLastName : l10n.lastName,
						textInputAction: TextInputAction.next,
						borderRadius: appConfig.borderRadius,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) => context.validateLastName(value),
						onFieldSubmitted: (_) {
							FocusScope.of(context).nextFocus();
						}
					),

					SpacerHeights.h16,
				]
			)
		);
	}

	Widget _buildSocialNameForm(AppLocalizations l10n, BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					children: [
						SizedBox(
							height: 24,
							width: 24,
							child: Checkbox(
								value: isSocialNameChecked,
								onChanged: toggleSocialName,
								activeColor: Theme.of(context).colorScheme.primary,
								checkColor: Colors.white,
								side: const BorderSide(
									color: Colors.white,
									width: 1.5
								)
							)
						),

						Expanded(
							child: Text(
								AppLocalizations.of(context)!.registerSocialNameCheckBox,
								style: TextStyles.bodySmall().copyWith(
									color: AppColors.white,
									fontWeight: FontWeight.w300,
									fontSize: 11
								)
							)
						),

						IconButton(
							icon: Icon(
								Icons.info_outline,
								color: AppColors.white
							),
							onPressed: toggleInfoCard
						)
					]
				),

				AnimatedSwitcher(
					duration: const Duration(milliseconds: 200),
					child: showInfoCard ? 
						InfoCardWidget(
							text: l10n.registerSocialNameDescription
						) : 
						const SizedBox.shrink()
				)
			]
		);
	}
}
