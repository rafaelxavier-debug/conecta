import 'package:aride/app/config/motochefe_config.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/background_color_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/pages/password/reset/password_reset_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/app_text_styles.dart';

class PasswordResetPage extends StatefulWidget {
	const PasswordResetPage({ super.key });

	@override
	State<PasswordResetPage> createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
	late final AppConfig appConfig;

	final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	void _submitForm(BuildContext context) {
		FocusScope.of(context).unfocus();

		if (_formKey.currentState!.validate()) {
			context.pushResetSuccess();
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<PasswordResetViewModel>.reactive(
			viewModelBuilder: () => getIt<PasswordResetViewModel>(),
			builder: (context, model, child) {
				return GestureDetector(
					onTap: () {
						FocusScope.of(context).unfocus();
					},
					child: Scaffold(
						body: Container(
							decoration: appConfig is MotochefeConfig ? 
								appConfig.getBackgroundDecoration() : 
								null,
							child: SafeArea(
								child: Center(
									child: SingleChildScrollView(
										padding: const EdgeInsets.symmetric(
											horizontal: 24,
											vertical: 32
										),
										child: ConstrainedBox(
											constraints: const BoxConstraints(maxWidth: 400),
											child: Form(
												key: _formKey,
												child: Column(
													crossAxisAlignment: CrossAxisAlignment.stretch,
													mainAxisSize: MainAxisSize.min,
													children: [
														SpacerHeights.h48,

														Text(
															AppLocalizations.of(context)!.passwordResetTitle,
															style: AppTextStyles.pageTitle
														),

														SpacerHeights.h32,

														MainTextFormField(
															controller: model.passwordController,
															label: AppLocalizations.of(context)!.passwordResetInputNewPassword,
															labelColor: AppColors.labelColor,
															hintText: AppLocalizations.of(context)!.passwordResetInputNewPasswordHint,
															borderRadius: appConfig.borderRadius,
															keyboardType: TextInputType.visiblePassword,
															obscureText: model.isPasswordObscured.value,
															textInputAction: TextInputAction.next,
															cursorColor: Theme.of(context).colorScheme.primary,
															validator: (value) {
																return context.validatePassword(
																	value.orEmpty()
																);
															},
															suffixIcon: IconButton(
																icon: Icon(
																	model.isPasswordObscured.value ? 
																		Icons.visibility_outlined : 
																		Icons.visibility_off_outlined,
																	color: AppColors.textDark
																),
																onPressed: () {
																	model.togglePasswordVisibility();
																}
															),
															onFieldSubmitted: (_) {
																FocusScope.of(context).nextFocus();
															}
														),

														SpacerHeights.h16,

														MainTextFormField(
															controller: model.confirmPasswordController,
															label: AppLocalizations.of(context)!.passwordResetInputConfirmPassword,
															labelColor: AppColors.labelColor,
															hintText: AppLocalizations.of(context)!.passwordResetInputConfirmPasswordHint,
															borderRadius: appConfig.borderRadius,
															keyboardType: TextInputType.visiblePassword,
															obscureText: model.isConfirmPasswordObscured.value,
															textInputAction: TextInputAction.done,
															cursorColor: Theme.of(context).colorScheme.primary,
															validator: (value) {
																return context.validateConfirmPassword(
																	model.passwordController.text,
																	value.orEmpty()
																);
															},
															suffixIcon: IconButton(
																icon: Icon(
																	model.isConfirmPasswordObscured.value ? 
																		Icons.visibility_outlined : 
																		Icons.visibility_off_outlined,
																	color: AppColors.textDark
																),
																onPressed: () {
																	model.toggleConfirmPasswordVisibility();
																}
															),
															onFieldSubmitted: (_) {
																_submitForm(context);
															}
														),

														SpacerHeights.h16,

														MainAppButton(
															label: AppLocalizations.of(context)!.passwordResetButtonSave,
															onPressed: () {
																_submitForm(context);
															},
															textColor: AppColors.textButton,
															borderRadius: appConfig.borderRadius,
															type: MainButtonType.large,
															backgroundColor: Theme.of(context).colorScheme.primary
														),

														SpacerHeights.h24,

														TextButton(
															onPressed: () => context.pushAndRemoveUntilLogin(),
															child: Text(
																AppLocalizations.of(context)!.returnToLogin,
																style: AppTextStyles.loginLink(
																	Theme.of(context).colorScheme.primary,
																)
															)
														)
													]
												)
											)
										)
									)
								)
							)
						)
					)
				);
			}
		);
	}
}
