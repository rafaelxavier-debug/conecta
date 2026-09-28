import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/motochefe_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failures/password_reset_failure.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/config_based_layout.dart';

import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/background_color_extension.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';

import 'package:aride/presentation/pages/password/recover/password_recover_viewmodel.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/app_text_styles.dart';
import 'package:aride/di/injection.dart';

class PasswordRecoverPage extends StatefulWidget {
	const PasswordRecoverPage({ super.key });

	@override
	State<PasswordRecoverPage> createState() => _PasswordRecoverPageState();
}

class _PasswordRecoverPageState extends State<PasswordRecoverPage> {
	late final AppConfig appConfig;

	final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	Color get _primaryColor => appConfig.primaryColor;

	void _handleState(AppState<void> state) {
		if (state.isSuccess) {
			final AppLocalizations l10n = AppLocalizations.of(context)!;

			context
				..pushAndRemoveUntilLogin()
				..showAppToast(
					l10n.passwordRecoverSendResetSuccess,
					ToastConfig(
						backgroundColor: _primaryColor,
						textColor: appConfig.onPrimaryColor
					)
				);

			return;
		}

		if (state.isError) {
			_showErrorToast(state.failure);

			return;
		}
	}

	void _showErrorToast(Failure? failure) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;
		final String message = switch (failure) {
			PasswordResetFailure() => l10n.passwordRecoverTitle,
			_ => failure?.message ?? l10n.errorUnexpected
		};

		context.showAppToast(
			message,
			ToastConfig(
				backgroundColor: _primaryColor,
				textColor: appConfig.onPrimaryColor
			)
		);
	}

	void _submit(PasswordRecoverViewModel model) {
		FocusScope.of(context).unfocus();

		if (_formKey.currentState!.validate()) {
			model.sendRecoveryEmail();
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<PasswordRecoverViewModel>.reactive(
			viewModelBuilder: () => getIt<PasswordRecoverViewModel>(),
			onViewModelReady: (model) {
				model.recoverState.onChange.listen(
					(state) => _handleState(state.neu)
				);
			},
			builder: (context, model, child) {
				return GestureDetector(
					onTap: () {
						FocusScope.of(context).unfocus();
					},
					child: Scaffold(
						appBar: MainAppBar(
							title: AppLocalizations.of(context)!.passwordRecoverTitle,
							showBackButton: true,
							onBack: () {
								Navigator.pop(context);
							}
						),
						body: Container(
							decoration: appConfig is MotochefeConfig ? 
								appConfig.getBackgroundDecoration() : 
								null,
							width: double.infinity,
							height: double.infinity,
							child: SafeArea(
								child: SingleChildScrollView(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: SingleChildScrollView(
										child: Form(
											key: _formKey,
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												mainAxisSize: MainAxisSize.min,
												children: [
													SpacerHeights.h88,

													ConfigBasedLayout(
														appConfig: appConfig,
														aride: SpacerHeights.h16,
														motochefe: Image.asset(
															appConfig.logoPath,
															height: 99
														)
													),

													MainTextFormField(
														controller: model.emailController,
														label: '',
														keyboardType: TextInputType.emailAddress,
														textInputAction: TextInputAction.done,
														borderRadius: appConfig.borderRadius,
														hintText: AppLocalizations.of(context)!.passwordRecoverFormHint,
														cursorColor: AppColors.primary,
														validator: (value) {
															return context.validateEmail(value);
														},
														onFieldSubmitted: (_) {
															_submit(model);
														}
													),

													SpacerHeights.h16,

													MainAppButton(
														label: AppLocalizations.of(context)!.passwordRecoverButtonSend,
														onPressed: () {
															_submit(model);
														},
														textColor: appConfig.onPrimaryColor,
														borderRadius: appConfig.borderRadius,
														type: MainButtonType.large,
														backgroundColor: appConfig.primaryColor,
														isLoading: model.isBusy
													),

													SpacerHeights.h32,

													Text(
														AppLocalizations.of(context)!.passwordRecoverHelperText,
														style: TextStyles.bodyMRegular.copyWith(
															fontSize: 16,
															fontWeight: FontWeight.w400,
															color: AppColors.labelColor
														),
														textAlign: TextAlign.center
													),

													SpacerHeights.h32,

													ConfigBasedLayout(
														appConfig: appConfig,
														aride: TextButton(
															onPressed: () => Navigator.pop(context),
															child: Text(
																AppLocalizations.of(context)!.returnToLogin,
																style: AppTextStyles.loginLink(
																	Theme.of(context).colorScheme.primary,
																)
															)
														),
														motochefe: SizedBox.shrink()
													)
												]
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
