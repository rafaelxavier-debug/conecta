import 'package:dartz/dartz.dart';

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/usecases/auth/biometric/clear_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/send_reset_password_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class PasswordRecoverViewModel extends BaseViewModel {
	final SendResetPasswordUseCase _sendResetPasswordUseCase;
	final ClearBiometricCredentialsUseCase _clearBiometricCredentialsUseCase;

	final TextEditingController _emailController = TextEditingController();
	TextEditingController get emailController => _emailController;

	final ReactiveValue<AppState<void>> _recoverState = ReactiveValue<AppState<void>>(AppState.initial());
	ReactiveValue<AppState<void>> get recoverState => _recoverState;

	PasswordRecoverViewModel({
		required SendResetPasswordUseCase sendResetPasswordUseCase,
		required ClearBiometricCredentialsUseCase clearBiometricCredentialsUseCase
	}) : _sendResetPasswordUseCase = sendResetPasswordUseCase,
		_clearBiometricCredentialsUseCase = clearBiometricCredentialsUseCase;

	Future<void> sendRecoveryEmail() async {
		_setState(AppState.loading());

		final String email = _emailController.text.trim();
		final SendResetPasswordParams params = SendResetPasswordParams(
			email: email
		);
		final Either<Failure, bool> result = await runBusyFuture(
			_sendResetPasswordUseCase.run(params)
		);

		await result.fold<Future<void>>(
			(failure) {
				_setState(AppState.error(failure));

				return Future.value();
			},
			(_) async {
				await _clearBiometricCredentialsUseCase.run(NoParams());
				_setState(AppState.success(unit));
			}
		);
	}

	void _setState(AppState<Unit> newState) {
		_recoverState.value = newState;
		notifyListeners();
	}

	@override
	void dispose() {
		_emailController.dispose();
		super.dispose();
	}
}
