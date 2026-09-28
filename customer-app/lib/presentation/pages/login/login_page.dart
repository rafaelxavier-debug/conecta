import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/biometric_auth_messages.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/drawer/main_drawer.dart';
import 'package:aride/presentation/components/dialogs/biometric_auth_consent_dialog.dart';
import 'package:aride/presentation/components/dialogs/notification_consent_dialog.dart';
import 'package:aride/presentation/components/config_based_layout.dart';

import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';

import 'package:aride/presentation/pages/login/login_viewmodel.dart';
import 'package:aride/presentation/pages/login/login_content_aride.dart';
import 'package:aride/presentation/pages/login/login_content_motochefe.dart';

import 'package:aride/presentation/enums/splash_redirect.dart';

import 'package:aride/utils/noop.dart';
import 'package:aride/di/injection.dart';

class LoginPage extends StatefulWidget {
	const LoginPage({super.key});

	@override
	State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
	late final AppConfig appConfig;

	final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	Future<void> _handlePostLoginNavigation({
		required AppState<SplashRedirect> state,
		required LoginViewModel model
	}) async {
		if (!mounted) return;

		await _showBiometricAuthConsentDialogIfNeeded(model);

		if (!mounted) return;

		await _showNotificationConsentDialogIfNeeded(model);

		if (!mounted) return;

		final SplashRedirect destination = state.data as SplashRedirect;
		if (destination == SplashRedirect.terms) {
			await context.pushAndRemoveUntilTerms();

			return;
		}

		await context.pushAndRemoveUntilHome();
	}

	Future<void> _showBiometricAuthConsentDialogIfNeeded(
		LoginViewModel model
	) async {
		final bool shouldOffer = await model.shouldOfferBiometricAuthentication();

		if (!shouldOffer) return;
		if (!mounted) return;

		await showDialog<bool>(
			context: context,
			barrierDismissible: false,
			builder: (dialogContext) {
				return BiometricAuthConsentDialog(
					onAccept: () async {
						await model.enableBiometricAuthentication();

						if (!dialogContext.mounted) return;

						Navigator.of(dialogContext).pop(true);
					},
					onClose: () {
						Navigator.of(dialogContext).pop(false);
					}
				);
			}
		);
	}

	Future<void> _showNotificationConsentDialogIfNeeded(
		LoginViewModel model
	) async {
		final bool shouldShow = await model.shouldShowNotificationConsent();

		if (!shouldShow) return;
		if (!mounted) return;

		await model.markNotificationConsentAsShown();

		if (!mounted) return;

		await showDialog<bool>(
			context: context,
			barrierDismissible: false,
			builder: (dialogContext) {
				return NotificationConsentDialog(
					onAccept: () async {
						await model.handleNotificationConsent(true);

						if (!dialogContext.mounted) return;

						Navigator.of(dialogContext).pop();
					},
					onClose: () {
						Navigator.of(dialogContext).pop(false);
					}
				);
			}
		);
	}

	void _submit(LoginViewModel model) {
		FocusScope.of(context).unfocus();

		if (_formKey.currentState!.validate()) {
			model
				..completeOnboarding()
				..login();
		}
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<LoginViewModel>.reactive(
			viewModelBuilder: () => getIt<LoginViewModel>(),
			onViewModelReady: (model) {
				model
					..initialize(
						appConfig.shouldAlwaysRememberLoginEmail,
						appConfig.hasRememberMeToggle,
						_buildBiometricAuthMessages(l10n)
					)
					..loginState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: appConfig,
							onSuccess: () {
								doNothing();
							}
						);
					})
					..postLoginState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: appConfig,
							onSuccess: () {
								_handlePostLoginNavigation(state: state.neu, model: model);
							}
						);
					})
					..notificationError.onChange.listen((value) {
						if (value.neu?.message == null) return;
						if (!context.mounted) return;

						context.showAppToast(
							value.neu?.message,
							ToastConfig(
								backgroundColor: appConfig.primaryColor,
								textColor: appConfig.onPrimaryColor
							)
						);
					});
			},
			builder: (context, model, child) {
				return GestureDetector(
					onTap: () {
						FocusScope.of(context).unfocus();
					},
					child: Scaffold(
						appBar: MainAppBar(title: null, onBack: null),
						drawer: MainDrawer(
							onFragment: (fragment) {
								context.pushAndRemoveUntilHome(arguments: fragment);
							},
							onLogoutUser: () {
								doNothing();
							},
							isClientCredential: true,
							appConfig: appConfig
						),
						body: ConfigBasedLayout(
							appConfig: appConfig,
							aride: LoginContentAride(
								appConfig: appConfig,
								formKey: _formKey,
								emailController: model.emailController,
								passwordController: model.passwordController,
								isBusy: model.isBusy,
								isPasswordObscured: model.isPasswordObscured.value,
								rememberMe: model.rememberMe.value,
								onTogglePassword: model.togglePasswordVisibility,
								onRememberMeChanged: model.setRememberMe,
								onLogin: () => _submit(model),
								onForgotPassword: () => context.pushPasswordRecover()
							),
							motochefe: LoginContentMotochefe(
								appConfig: appConfig,
								formKey: _formKey,
								emailController: model.emailController,
								passwordController: model.passwordController,
								isBusy: model.isBusy,
								isPasswordObscured: model.isPasswordObscured.value,
								onTogglePassword: model.togglePasswordVisibility,
								onLogin: () => _submit(model),
								onForgotPassword: () => context.pushPasswordRecover(),
								onRegister: () => context.pushRegister()
							)
						)
					)
				);
			}
		);
	}

	BiometricAuthMessages _buildBiometricAuthMessages(AppLocalizations l10n) {
		return BiometricAuthMessages(
			localizedReason: l10n.loginBiometricAuthLocalizedReason,
			iosLockOut: l10n.loginBiometricIosLockOut,
			iosGoToSettingsButton: l10n.loginBiometricIosGoToSettingsButton,
			iosGoToSettingsDescription: l10n.loginBiometricIosGoToSettingsDescription,
			iosCancelButton: l10n.loginBiometricIosCancelButton,
			iosLocalizedFallbackTitle: l10n.loginBiometricIosLocalizedFallbackTitle,
			androidBiometricHint: l10n.loginBiometricAndroidBiometricHint,
			androidBiometricNotRecognized:
				l10n.loginBiometricAndroidBiometricNotRecognized,
			androidBiometricRequiredTitle:
				l10n.loginBiometricAndroidBiometricRequiredTitle,
			androidBiometricSuccess: l10n.loginBiometricAndroidBiometricSuccess,
			androidCancelButton: l10n.loginBiometricAndroidCancelButton,
			androidDeviceCredentialsRequiredTitle:
				l10n.loginBiometricAndroidDeviceCredentialsRequiredTitle,
			androidDeviceCredentialsSetupDescription:
				l10n.loginBiometricAndroidDeviceCredentialsSetupDescription,
			androidGoToSettingsButton: l10n.loginBiometricAndroidGoToSettingsButton,
			androidGoToSettingsDescription:
				l10n.loginBiometricAndroidGoToSettingsDescription,
			androidSignInTitle: l10n.loginBiometricAndroidSignInTitle
		);
	}
}
