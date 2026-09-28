import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/pages/register/user/register_user_header.dart';
import 'package:aride/presentation/models/config/password_validation_config.dart';

class RegisterUserStepPassword extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController passwordController, confirmPasswordController;
	final bool hasTyped,
		hasMinLength,
		hasUppercase,
		hasLowercase,
		hasNumber,
		hasSpecial,
		isPasswordObscured,
		isConfirmPasswordObscured;
	final String? password;
	final Function(String) setPassword, setConfirmPassword;
	final Function togglePasswordVisibility, toggleConfirmPasswordVisibility;

	const RegisterUserStepPassword({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.passwordController,
		required this.confirmPasswordController,
		required this.hasTyped,
		required this.hasMinLength,
		required this.hasUppercase,
		required this.hasLowercase,
		required this.hasNumber,
		required this.hasSpecial,
		required this.isPasswordObscured,
		required this.isConfirmPasswordObscured,
		required this.password,
		required this.setPassword,
		required this.setConfirmPassword,
		required this.togglePasswordVisibility,
		required this.toggleConfirmPasswordVisibility
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return SingleChildScrollView(
			child: Column(
				children: [
					RegisterUserHeader(
						imagePath: appConfig.logoPath,
						description: l10n.registerPasswordTitle
					),

					_buildForm(l10n, context),

					SpacerHeights.h16,

					_buildRules(l10n)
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
						controller: passwordController,
						label: l10n.password,
						textInputAction: TextInputAction.next,
						borderRadius: appConfig.borderRadius,
						obscureText: isPasswordObscured,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) => context.validatePasswordRules(
							value: value,
							config: PasswordValidationConfig(
								hasMinLength: hasMinLength,
								hasUppercase: hasUppercase,
								hasLowercase: hasLowercase,
								hasNumber: hasNumber,
								hasSpecial: hasSpecial
							)
						),
						suffixIcon: IconButton(
							icon: Icon(
								isPasswordObscured ?
									Icons.visibility_outlined :
									Icons.visibility_off_outlined,
								color: AppColors.textDark
							),
							onPressed: () {
								togglePasswordVisibility();
							}
						),
						onFieldSubmitted: (_) {
							FocusScope.of(context).nextFocus();
						},
						onChanged: setPassword
					),

					SpacerHeights.h16,

					MainTextFormField(
						controller: confirmPasswordController,
						label: l10n.passwordRepeat,
						textInputAction: TextInputAction.done,
						borderRadius: appConfig.borderRadius,
						obscureText: isConfirmPasswordObscured,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) {
							if (value == null || value.isEmpty) {
								return l10n.passwordValidatorConfirmEmpty;
							}
							if (value != password) {
								return l10n.passwordValidatorConfirmMismatch;
							}

							return null;
						},
						suffixIcon: IconButton(
							icon: Icon(
								isConfirmPasswordObscured ?
									Icons.visibility_outlined :
									Icons.visibility_off_outlined,
								color: AppColors.textDark
							),
							onPressed: () {
								toggleConfirmPasswordVisibility();
							}
						),
						onFieldSubmitted: (_) {
							FocusScope.of(context).nextFocus();
						},
						onChanged: setConfirmPassword
					)
				]
			)
		);
	}

	Widget _buildRules(AppLocalizations l10n) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				_buildRuleItem(l10n.passwordRuleLength, hasMinLength, hasTyped),

				_buildRuleItem(l10n.passwordRuleUppercase, hasUppercase, hasTyped),

				_buildRuleItem(l10n.passwordRuleLowercase, hasLowercase, hasTyped),

				_buildRuleItem(l10n.passwordRuleNumber, hasNumber, hasTyped),

				_buildRuleItem(l10n.passwordRuleSpecial, hasSpecial, hasTyped)
			]
		);
	}

	Widget _buildRuleItem(String text, bool met, bool hasTyped) {
		Color color = AppColors.white;
		if (hasTyped) {
			color = met ? AppColors.green : AppColors.alertRed;
		}

		return Padding(
			padding: const EdgeInsets.only(bottom: 6),
			child: Row(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Text('• ', style: TextStyles.bodySmall().copyWith(color: color)),

					Expanded(
						child: Text(
							text,
							style: TextStyles.bodySmall().copyWith(color: color)
						)
					)
				]
			)
		);
	}
}
