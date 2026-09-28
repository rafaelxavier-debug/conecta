import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/background_color_extension.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';

class LoginContentMotochefe extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController emailController, passwordController;
	final bool isBusy, isPasswordObscured;
	final VoidCallback onTogglePassword, onLogin, onForgotPassword, onRegister;

	const LoginContentMotochefe({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.emailController,
		required this.passwordController,
		required this.isBusy,
		required this.isPasswordObscured,
		required this.onTogglePassword,
		required this.onLogin,
		required this.onForgotPassword,
		required this.onRegister
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			decoration: appConfig.getBackgroundDecoration(),
			width: double.infinity,
			height: double.infinity,
			child: SafeArea(
				child: SingleChildScrollView(
					padding: const EdgeInsets.symmetric(horizontal: 24),
					child: Column(
						children: [
							_buildLoginHeader(context),

							Column(
								children: [
									_buildLoginForm(context),

									SpacerHeights.h16,

									_buildRegisterRow(context)
								]
							)
						]
					)
				)
			)
		);
	}

	Widget _buildLoginHeader(BuildContext context) {
		return Column(
			children: [
				SpacerHeights.h88,

				Text(
					AppLocalizations.of(context)!.loginTitle,
					style: TextStyles.h2
				),

				SpacerHeights.h16,

				Text(
					AppLocalizations.of(context)!.loginDescription,
					style: TextStyles.bodyMRegular
				),

				SpacerHeights.h16
			]
		);
	}

	Widget _buildLoginForm(BuildContext context) {
		return Form(
			key: formKey,
			child: Column(
				children: [
					MainTextFormField(
						controller: emailController,
						keyboardType: TextInputType.emailAddress,
						label: AppLocalizations.of(context)!.loginInputEmail,
						textInputAction: TextInputAction.next,
						borderRadius: appConfig.borderRadius,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) => context.validateEmail(value),
						onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
					),

					SpacerHeights.h16,

					MainTextFormField(
						controller: passwordController,
						label: AppLocalizations.of(context)!.loginInputPassword,
						keyboardType: TextInputType.visiblePassword,
						textInputAction: TextInputAction.done,
						borderRadius: appConfig.borderRadius,
						obscureText: isPasswordObscured,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) {
							return context.validatePassword(
								value.orEmpty(),
								emptyMessage: AppLocalizations.of(context)!.loginValidatorEmptyPassword
							);
						},
						suffixIcon: IconButton(
							icon: Icon(
								isPasswordObscured ? 
									Icons.visibility_outlined : 
									Icons.visibility_off_outlined,
								color: AppColors.textDark,
							),
							onPressed: onTogglePassword,
						),
						onFieldSubmitted: (_) => onLogin()
					),

					SpacerHeights.h8,

					Align(
						alignment: Alignment.centerLeft,
						child: GestureDetector(
							onTap: onForgotPassword,
							child: Text(
								AppLocalizations.of(context)!.loginButtonForgotMyPassword,
								style: TextStyles.bodySmall(color: appConfig.primaryHighlightColor)
							)
						)
					),

					SpacerHeights.h16,

					MainAppButton(
						label: AppLocalizations.of(context)!.loginButtonEnter,
						onPressed: onLogin,
						textColor: appConfig.onPrimaryColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.large,
						backgroundColor: appConfig.primaryColor,
						disabledBackgroundColor: appConfig.primaryColor,
						disabledForegroundColor: appConfig.onPrimaryColor,
						isLoading: isBusy
					)
				]
			)
		);
	}

	Widget _buildRegisterRow(BuildContext context) {
		return Row(
			children: [
				Text(
					AppLocalizations.of(context)!.loginTextDontHaveAnAccount,
					style: TextStyles.bodySmall()
				),

				SpacerWidths.w6,

				GestureDetector(
					onTap: onRegister,
					child: Text(
						AppLocalizations.of(context)!.loginLinkCreateAccount,
						style: TextStyles.subtitle()
					)
				)
			]
		);
	}
}
