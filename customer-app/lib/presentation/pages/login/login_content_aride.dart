import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';

import 'package:aride/utils/launch_utils.dart';

class LoginContentAride extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController emailController, passwordController;
	final bool isBusy, isPasswordObscured, rememberMe;
	final VoidCallback onTogglePassword, onLogin, onForgotPassword;
	final Function(bool) onRememberMeChanged;

	const LoginContentAride({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.emailController,
		required this.passwordController,
		required this.isBusy,
		required this.isPasswordObscured,
		required this.rememberMe,
		required this.onTogglePassword,
		required this.onLogin,
		required this.onForgotPassword,
		required this.onRememberMeChanged
	});

	String _loginIllustrationPath() => 'assets/illustrations/ride_motorcycle_light.png';

	@override
	Widget build(BuildContext context) {
		return Container(
			decoration: BoxDecoration(
				gradient: LinearGradient(
					begin: Alignment.topCenter,
					end: Alignment.bottomCenter,
					colors: [
						AppColors.primary,
						AppColors.white,
						AppColors.white,
						AppColors.white,
					]
				)
			),
			width: double.infinity,
			height: double.infinity,
			child: SafeArea(
				child: SingleChildScrollView(
					padding: const EdgeInsets.symmetric(horizontal: 24),
					child: Column(
						children: [
							_buildLoginHeader(),

							Column(
								children: [
									_buildLoginForm(context),

									SpacerHeights.h16,

									_buildIllustration(),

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

	Widget _buildLoginHeader() {
		return Column(
			children: [
				SpacerHeights.h88,

				Image.asset(
					appConfig.logoPath, 
					fit: BoxFit.contain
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
						hintText: AppLocalizations.of(context)!.loginInputEmail,
						label: '',
						textInputAction: TextInputAction.next,
						borderRadius: appConfig.borderRadius,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) => context.validateEmail(value),
						onFieldSubmitted: (_) => FocusScope.of(context).nextFocus()
					),

					MainTextFormField(
						controller: passwordController,
						hintText: AppLocalizations.of(context)!.loginInputPassword,
						label: '',
						keyboardType: TextInputType.visiblePassword,
						textInputAction: TextInputAction.done,
						borderRadius: appConfig.borderRadius,
						obscureText: isPasswordObscured,
						cursorColor: Theme.of(context).colorScheme.primary,
						validator: (value) {
							return context.validatePassword(
								value.orEmpty(),
								emptyMessage: AppLocalizations.of(context)!.loginValidatorEmptyPassword,
							);
						},
						suffixIcon: IconButton(
							icon: Icon(
								isPasswordObscured ? 
									Icons.visibility_off_outlined : 
									Icons.visibility_outlined,
								color: AppColors.textDark,
							),
							onPressed: onTogglePassword,
						),
						onFieldSubmitted: (_) => onLogin()
					),
					
					SpacerHeights.h16,

					MainAppButton(
						label: AppLocalizations.of(context)!.loginButtonEnter.toUpperCase(),
						onPressed: onLogin,
						textColor: appConfig.onPrimaryColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.none,
						backgroundColor: appConfig.primaryColor,
						isLoading: isBusy
					),
					
					SpacerHeights.h8,

					Row(
						children: [
							_buildRemember(context),

							Align(
								alignment: Alignment.centerRight,
								child: GestureDetector(
									onTap: onForgotPassword,
									child: Text(
										AppLocalizations.of(context)!.loginButtonForgotMyPassword,
										style: TextStyles.bodySmall().copyWith(
											color: AppColors.primary,
											fontSize: 12,
											fontWeight: FontWeight.w600
										)
									)
								)
							)
						]
					)
				]
			)
		);
	}

	Widget _buildRemember(BuildContext context) {
		return Flexible(
			child: Row(
				children: [
					SizedBox(
						height: 24,
						width: 24,
						child: Checkbox(
							value: rememberMe,
							onChanged: (value) {
								if (value != null) {
									onRememberMeChanged(value);
								}
							},
							activeColor: Theme.of(context).colorScheme.primary,
							checkColor: Colors.white,
							side: const BorderSide(
								color: Colors.black,
								width: 1.5
							)
						)
					),

					SizedBox(
						child: Text(
							AppLocalizations.of(context)!.loginRememberMe,
							style: TextStyles.bodySmall().copyWith(
								color: AppColors.black,
								fontWeight: FontWeight.w300,
								fontSize: 11
							)
						)
					)
				]
			)
		);
	}

	Widget _buildIllustration() {
		if (appConfig is! ArideConfig) return const SizedBox.shrink();

		return Column(
			children: [
				SpacerHeights.h48,

				Image.asset(
					_loginIllustrationPath(),
					height: 120
				),

				SpacerHeights.h22
			]
		);
	}

	Widget _buildRegisterRow(BuildContext context) {
		return Row(
			crossAxisAlignment: CrossAxisAlignment.center,
			mainAxisAlignment: MainAxisAlignment.spaceEvenly,
			children: [
				Text(
					AppLocalizations.of(context)!.loginTextIsNotClient,
					style: TextStyles.bodySmall().copyWith(
						fontSize: 14,
						fontWeight: FontWeight.w500,
						color: AppColors.black
					)
				),

				GestureDetector(
					onTap: () => LaunchUtils.openUrl(appConfig.website),
					child: Text(
						AppLocalizations.of(context)!.loginTextRequestQuote,
						style: TextStyles.bodyMEmphasis.copyWith(
							fontSize: 14,
							fontWeight: FontWeight.w600,
							color: AppColors.primary
						)
					)
				)
			]
		);
	}
}
