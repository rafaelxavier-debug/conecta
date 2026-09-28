import 'package:flutter/material.dart';

import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/service/push_notification_service.dart';

import 'package:aride/domain/usecases/auth/login_user_usecase.dart';
import 'package:aride/domain/usecases/auth/get_login_email_usecase.dart';
import 'package:aride/domain/usecases/auth/save_device_token_usecase.dart';
import 'package:aride/domain/usecases/auth/disable_remember_me_usecase.dart';
import 'package:aride/domain/usecases/auth/enable_remember_me_usecase.dart';
import 'package:aride/domain/usecases/auth/get_remember_me_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/authenticate_with_biometrics_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/can_authenticate_with_biometrics_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/clear_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/get_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/has_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/save_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/onboarding/complete_onboarding_usecase.dart';
import 'package:aride/domain/usecases/notification_consent/should_show_notification_consent_usecase.dart';
import 'package:aride/domain/usecases/notification_consent/mark_notification_consent_as_shown_usecase.dart';
import 'package:aride/domain/usecases/term/check_term_usecase.dart';
import 'package:aride/domain/usecases/term/get_general_term_usecase.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/biometric_auth_messages.dart';
import 'package:aride/domain/entities/term_of_use.dart';
import 'package:aride/domain/entities/biometric_credentials.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/presentation/enums/splash_redirect.dart';

import 'package:aride/utils/noop.dart';

class LoginViewModel extends BaseViewModel {
	final LoginUserUseCase _loginUserUseCase = getIt<LoginUserUseCase>();
	final GetLoginEmailUseCase _getLoginEmailUseCase = getIt<GetLoginEmailUseCase>();
	final SaveDeviceTokenUseCase _saveDeviceTokenUseCase = getIt<SaveDeviceTokenUseCase>();
	final EnableRememberMeUseCase _enableRememberMeUseCase = getIt<EnableRememberMeUseCase>();
	final DisableRememberMeUseCase _disableRememberMeUseCase = getIt<DisableRememberMeUseCase>();
	final GetRememberMeUseCase _getRememberMeUseCase = getIt<GetRememberMeUseCase>();
	final PushNotificationService _pushService = getIt<PushNotificationService>();
	final CompleteOnboardingUseCase _completeOnboardingUseCase = getIt<CompleteOnboardingUseCase>();
	final GetGeneralTermUseCase _getGeneralTermUseCase = getIt<GetGeneralTermUseCase>();
	final CheckTermUseCase _checkTermStatusUseCase = getIt<CheckTermUseCase>();
	final SaveBiometricCredentialsUseCase _saveBiometricCredentialsUseCase = getIt<SaveBiometricCredentialsUseCase>();
	final CanAuthenticateWithBiometricsUseCase _canAuthenticateWithBiometricsUseCase = getIt<CanAuthenticateWithBiometricsUseCase>();
	final AuthenticateWithBiometricsUseCase _authenticateWithBiometricsUseCase = getIt<AuthenticateWithBiometricsUseCase>();
	final GetBiometricCredentialsUseCase _getBiometricCredentialsUseCase = getIt<GetBiometricCredentialsUseCase>();	
	final HasBiometricCredentialsUseCase _hasBiometricCredentialsUseCase = getIt<HasBiometricCredentialsUseCase>();
	final ClearBiometricCredentialsUseCase _clearBiometricCredentialsUseCase = getIt<ClearBiometricCredentialsUseCase>();
	final ShouldShowNotificationConsentUseCase _shouldShowNotificationConsentUseCase = getIt<ShouldShowNotificationConsentUseCase>();
	final MarkNotificationConsentAsShownUseCase _markNotificationConsentAsShownUseCase = getIt<MarkNotificationConsentAsShownUseCase>();

	final TextEditingController _emailController = TextEditingController();
	TextEditingController get emailController => _emailController;

	final TextEditingController _passwordController = TextEditingController();
	TextEditingController get passwordController => _passwordController;

	final ReactiveValue<Failure?> _notificationError = ReactiveValue<Failure?>(null);
	ReactiveValue<Failure?> get notificationError => _notificationError;

	final ReactiveValue<bool> _isPasswordObscured = ReactiveValue<bool>(true);
	ReactiveValue<bool> get isPasswordObscured => _isPasswordObscured;

	final ReactiveValue<bool> _rememberMe = ReactiveValue<bool>(false);
	ReactiveValue<bool> get rememberMe => _rememberMe;

	final ReactiveValue<AppState<AuthSession>> _loginState = 
		ReactiveValue<AppState<AuthSession>>(AppState.initial());
	ReactiveValue<AppState<AuthSession>> get loginState => _loginState;

	final ReactiveValue<AppState<SplashRedirect>> _postLoginState = 
		ReactiveValue<AppState<SplashRedirect>>(AppState.initial());
	ReactiveValue<AppState<SplashRedirect>> get postLoginState => _postLoginState;

	bool _lastLoginUsedBiometrics = false;

	void togglePasswordVisibility() {
		_isPasswordObscured.value = !isPasswordObscured.value;
		notifyListeners();
	}

	Future<void> initialize(
		bool shouldAlwaysRememberLoginEmail,
		bool hasRememberMeToggle,
		BiometricAuthMessages biometricAuthMessages
	) async {
		await _loadLastEmail(shouldAlwaysRememberLoginEmail, hasRememberMeToggle);
		await _tryLoginWithBiometrics(biometricAuthMessages);
	}

	Future<void> _loadLastEmail(
		bool shouldAlwaysRememberLoginEmail,
		bool hasRememberMeToggle
	) async {
		if (shouldAlwaysRememberLoginEmail) {
			await _getLastEmail();

			return;
		}

		if (hasRememberMeToggle) {
			await _loadRememberMe();

			if (!rememberMe.value) {
				_emailController.text = '';
				notifyListeners();

				return;
			}

			await _getLastEmail();
		}
	}

	Future<void> _getLastEmail() async {
		final Either<Failure, String?> result = await _getLoginEmailUseCase.run(NoParams());

		result.fold(
			(_) { doNothing(); },
			(email) {
				if (email != null && email.isNotEmpty) {
					_emailController.text = email;
					notifyListeners();
				}
			}
		);
	}

	Future<void> _loadRememberMe() async {
		final Either<Failure, bool> result = await _getRememberMeUseCase.run(NoParams());

		result.fold(
			(_) { doNothing(); },
			(value) {
				_rememberMe.value = value;
				notifyListeners(); 
			}
		);
	}

	Future<void> _tryLoginWithBiometrics(BiometricAuthMessages biometricAuthMessages) async {
		final bool hasCredentials = await _hasBiometricCredentials();
		if (!hasCredentials) return;

		final bool authenticated = await _authenticateWithBiometrics(biometricAuthMessages);
		if (!authenticated) return;

		final BiometricCredentials? credentials = await _loadBiometricCredentials();
		if (credentials == null) return;

		_lastLoginUsedBiometrics = true;

		await _login(
			email: credentials.email,
			password: credentials.password,
			onFailure: (Failure failure) async {
				final bool isInvalidCredentialsFailure = failure.code?.toLowerCase() == '401';

				if (_lastLoginUsedBiometrics && isInvalidCredentialsFailure) {
					await _clearBiometricCredentialsUseCase.run(NoParams());
				}
			}
		);
	}

	Future<bool> _hasBiometricCredentials() async {
		final Either<Failure, bool> result = 
			await _hasBiometricCredentialsUseCase.run(NoParams());

		return result.fold(
			(_) => false,
			(hasCredentials) => hasCredentials
		);
	}

	Future<BiometricCredentials?> _loadBiometricCredentials() async {
		final Either<Failure, BiometricCredentials?> result = 
			await _getBiometricCredentialsUseCase.run(NoParams());

		return result.fold(
			(_) => null,
			(credentials) => credentials
		);
	}

	Future<bool> _authenticateWithBiometrics(BiometricAuthMessages biometricAuthMessages) async {
		final Either<Failure, bool> result = 
			await _authenticateWithBiometricsUseCase.run(biometricAuthMessages);

		return result.fold(
			(_) => false,
			(authenticated) => authenticated
		);
	}

	Future<void> _login({
		required String email,
		required String password,
		required Future<void> Function(Failure)? onFailure
	}) async {
		_setLoginState(AppState.loading());

		final LoginUserParams params = LoginUserParams(
			username: email.trim(),
			password: password.trim()
		);
		final Either<Failure, AuthSession> result = await runBusyFuture(
			_loginUserUseCase.run(params)
		);

		await result.fold(
			(failure) async {
				if (onFailure != null) {
					await onFailure(failure);
				}

				_setLoginState(AppState.error(failure));
			},
			(authSession) async {
				_setLoginState(AppState.success(authSession));
				await _checkTermsAcceptance();
			}
		);
	}

	void _setLoginState(AppState<AuthSession> newState) {
		_loginState.value = newState;
		notifyListeners();
	}

	Future<void> completeOnboarding() async {
		await _completeOnboardingUseCase.run(NoParams());
	}

	Future<void> login() async {
		await _login(
			email: _emailController.text,
			password: _passwordController.text,
			onFailure: null
		);
	}

	Future<void> _checkTermsAcceptance() async {
		_setPostLoginState(AppState.loading());

		final Either<Failure, TermOfUser> termResult = await runBusyFuture(
			_getGeneralTermUseCase.run(NoParams())
		);
		
		termResult.fold(
			(failure) => _setPostLoginState(AppState.success(SplashRedirect.home)),
			(term) async {
				await _verifyTermStatus(term);
			}
		);
	}

	void _setPostLoginState(AppState<SplashRedirect> newState) {
		_postLoginState.value = newState;
		notifyListeners();
	}

	Future<void> _verifyTermStatus(TermOfUser term) async {
		final CheckTermStatusParams params = CheckTermStatusParams(
			termId: term.id, 
			version: term.version
		);
		final Either<Failure, bool> statusResult = await runBusyFuture(
			_checkTermStatusUseCase.run(params)
		);

		statusResult.fold(
			(failure) => _setPostLoginState(AppState.success(SplashRedirect.home)),
			(accepted) => _setPostLoginState(
				AppState.success(
					accepted ? SplashRedirect.home : SplashRedirect.terms
				)
			)
		);
	}

	Future<void> setRememberMe(bool value) async {
		if (value == _rememberMe.value) return;

		_rememberMe.value = value;
		notifyListeners(); 

		if (value) {
			await _enableRememberMe();

			return;
		}

		await _disableRememberMe();
	}

	Future<void> _enableRememberMe() async {
		final result = await _enableRememberMeUseCase.run(NoParams());

		result.fold(
			(failure) {
				_notificationError.value = failure;
			},
			(_) { doNothing(); }
		);
	}

	Future<void> _disableRememberMe() async {
		final result = await _disableRememberMeUseCase.run(NoParams());

		result.fold(
			(failure) {
				_notificationError.value = failure;
				notifyListeners();
			},
			(_) { doNothing(); }
		);
	}

	Future<bool> shouldOfferBiometricAuthentication() async {
		if (_lastLoginUsedBiometrics) return false;

		final BiometricCredentials? credentials = await runBusyFuture(
			_loadBiometricCredentials()
		);
		if (credentials != null) return false;

		return _canUseBiometrics();
	}

	Future<bool> _canUseBiometrics() async {
		final Either<Failure, bool> result = await runBusyFuture(
			_canAuthenticateWithBiometricsUseCase.run(NoParams())
		);

		return result.fold(
			(_) => false,
			(canAuthenticate) => canAuthenticate
		);
	}

	Future<bool> shouldShowNotificationConsent() async {
		final String userId = _emailController.text.trim().toLowerCase();
		final Either<Failure, bool> result =
			await _shouldShowNotificationConsentUseCase.run(userId);

		return result.fold(
			(_) => false,
			(shouldShow) => shouldShow
		);
	}

	Future<void> markNotificationConsentAsShown() async {
		final String userId = _emailController.text.trim().toLowerCase();

		await _markNotificationConsentAsShownUseCase.run(userId);
	}

	Future<void> enableBiometricAuthentication() async {
		final BiometricCredentials params = BiometricCredentials(
			email: _emailController.text.trim(),
			password: _passwordController.text.trim()
		);
		final Either<Failure, Unit> result = await runBusyFuture(
			_saveBiometricCredentialsUseCase.run(params)
		);

		result.fold(
			(failure) {
				_notificationError.value = failure;
				notifyListeners();
			},
			(_) { doNothing(); }
		);
	}

	Future<void> handleNotificationConsent(bool enabled) async {
		if (!enabled) return;

		try {
			final String? token = _pushService.fcmToken;
			if (token == null) return;

			final Either<Failure, void> result = await _saveDeviceTokenUseCase.run(
				SaveDeviceTokenParams(token: token)
			);

			result.fold(
				(failure) { _notificationError.value = failure; },
				(_) { doNothing(); }
			);
		} catch (e) {
			final Failure failure = ErrorHandler.handle(e);
			_notificationError.value = failure;
		} finally {
			notifyListeners();
		}
	}

	@override
	void dispose() {
		emailController.dispose();
		passwordController.dispose();
		super.dispose();
	}
}
