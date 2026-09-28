import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/pages/register/user/register_user_header.dart';

import 'package:aride/utils/input_masks.dart';

class RegisterUserStepContact extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController emailController,
		phoneController,
		cpfController;

	const RegisterUserStepContact({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.emailController,
		required this.phoneController,
		required this.cpfController
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return SingleChildScrollView(
			child: Column(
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
						controller: emailController,
						keyboardType: TextInputType.emailAddress,
						label: l10n.loginInputEmail,
						textInputAction: TextInputAction.next,
						borderRadius: appConfig.borderRadius,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) => context.validateEmail(value),
						onFieldSubmitted: (_) {
							FocusScope.of(context).nextFocus();
						}
					),

					SpacerHeights.h16,

					MainTextFormField(
						controller: cpfController,
						keyboardType: TextInputType.number,
						label: l10n.cpf,
						textInputAction: TextInputAction.done,
						borderRadius: appConfig.borderRadius,
						cursorColor: Theme.of(context).colorScheme.primary,
						inputFormatters: [MaskUtils.cpf],
						validator: (value) => context.validateCPF(value),
						onFieldSubmitted: (_) {
							FocusScope.of(context).nextFocus();
						}
					),

					SpacerHeights.h24
				]
			)
		);
	}
}
