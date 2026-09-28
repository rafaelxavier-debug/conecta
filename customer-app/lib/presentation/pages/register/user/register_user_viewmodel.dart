import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/domain/usecases/auth/register_user_usecase.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/domain/constants/int_constants.dart';
import 'package:aride/presentation/enums/register_user_step.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';

class RegisterUserViewModel extends BaseViewModel {
	final RegisterUserUseCase _registerUserUseCase;

	final TextEditingController _nameController = TextEditingController();
	TextEditingController get nameController => _nameController;

	final TextEditingController _lastNameController = TextEditingController();
	TextEditingController get lastNameController => _lastNameController;

	final TextEditingController _dateOfBirthController = TextEditingController();
	TextEditingController get dateOfBirthController => _dateOfBirthController;

	final TextEditingController _emailController = TextEditingController();
	TextEditingController get emailController => _emailController;

	final TextEditingController _phoneController = TextEditingController();
	TextEditingController get phoneController => _phoneController;

	final TextEditingController _cpfController = TextEditingController();
	TextEditingController get cpfController => _cpfController;

	final TextEditingController _passwordController = TextEditingController();
	TextEditingController get passwordController => _passwordController;

	final TextEditingController _confirmPasswordController = TextEditingController();
	TextEditingController get confirmPasswordController => _confirmPasswordController;

	final TextEditingController _civilNameController = TextEditingController();
	TextEditingController get civilNameController => _civilNameController;

	final ReactiveValue<bool> _isSocialNameChecked = ReactiveValue<bool>(false);
	ReactiveValue<bool> get isSocialNameChecked => _isSocialNameChecked;

	final ReactiveValue<bool> _showInfoCard = ReactiveValue<bool>(false);
	ReactiveValue<bool> get showInfoCard => _showInfoCard;

	final ReactiveValue<bool> _isPasswordObscured = ReactiveValue<bool>(true);
	ReactiveValue<bool> get isPasswordObscured => _isPasswordObscured;

	final ReactiveValue<bool> _isConfirmPasswordObscured = ReactiveValue<bool>(true);
	ReactiveValue<bool> get isConfirmPasswordObscured => _isConfirmPasswordObscured;

	final ReactiveValue<String?> _selectedGender = ReactiveValue<String?>(null);
	ReactiveValue<String?> get selectedGender => _selectedGender;

	final ReactiveValue<String> _password = ReactiveValue<String>('');
	String get password => _password.value;

	final ReactiveValue<String> _confirmPassword = ReactiveValue<String>('');
	String get confirmPassword => _confirmPassword.value;

	final ReactiveValue<RegisterUserStep> _registerStep = 
		ReactiveValue<RegisterUserStep>(RegisterUserStep.personalData);
	ReactiveValue<RegisterUserStep> get registerStep => _registerStep;

	final ReactiveValue<AppState<AuthSession>> _registerState = 
		ReactiveValue<AppState<AuthSession>>(AppState.initial());
	ReactiveValue<AppState<AuthSession>> get registerState => _registerState;

	RegisterUserViewModel({
		required RegisterUserUseCase registerUserUseCase
	}) : _registerUserUseCase = registerUserUseCase;

	bool get hasMinLength => 
		_password.value.length >= IntConstants.minLength;

	bool get hasUppercase =>
		_password.value.contains(RegExp(StringConstants.uppercaseRegex));

	bool get hasLowercase =>
		_password.value.contains(RegExp(StringConstants.lowercaseRegex));

	bool get hasNumber =>
		_password.value.contains(RegExp(StringConstants.numberRegex));

	bool get hasSpecial =>
		_password.value.contains(RegExp(StringConstants.specialCharRegex));

	void setGender(String? value) {
		_selectedGender.value = value;
		notifyListeners();
	}

	void setPassword(String value) {
		_password.value = value;
		notifyListeners();
	}

	void setConfirmPassword(String value) {
		_confirmPassword.value = value;
		notifyListeners();
	}

	void toggleSocialName(bool? value) {
		_isSocialNameChecked.value = value ?? false;
		notifyListeners();
	}

	void toggleInfoCard() {
		_showInfoCard.value = !_showInfoCard.value;
		notifyListeners();
	}

	void togglePasswordVisibility() {
		_isPasswordObscured.value = !isPasswordObscured.value;
		notifyListeners();
	}

	void toggleConfirmPasswordVisibility() {
		_isConfirmPasswordObscured.value = !isConfirmPasswordObscured.value;
		notifyListeners();
	}

	void nextStep() {
		final RegisterUserStep currentStep = _registerStep.value;

		if (currentStep == RegisterUserStep.personalData) {
			_setStep(RegisterUserStep.contact);

			return;
		}
		if (currentStep == RegisterUserStep.gender) {
			_setStep(RegisterUserStep.contact);

			return;
		}
		if (currentStep == RegisterUserStep.contact) {
			_setStep(RegisterUserStep.password);

			return;
		}
		if (currentStep == RegisterUserStep.password) {
			_register();

			return;
		}
	}

	void _setStep(RegisterUserStep newStep) {
		_registerStep.value = newStep;
		notifyListeners();
	}

	Future<void> _register() async {
		_setState(AppState.loading());

		final String name = _isSocialNameChecked.value ? 
			'${_civilNameController.text.trim()} ${_lastNameController.text.trim()}' : 
			'${_nameController.text.trim()} ${_lastNameController.text.trim()}';
		final String socialName = _isSocialNameChecked.value ? 
			_nameController.text.trim() : 
			StringConstants.empty;
		final String birthDate = _dateOfBirthController.text.trim().formatDateToIso();
		final String mobilePhone = _phoneController.text.trim().formatPhoneToDigits();
		final String? gender = _selectedGender.value == null || _selectedGender.value!.isEmpty ? 
			null : 
			(_selectedGender.value == StringConstants.masculine  ? 
				StringConstants.male : StringConstants.female
			);

		final RegisterUserParams params = RegisterUserParams(
			username: _emailController.text.trim(),
			name: name,
			password: _passwordController.text.trim(),
			documentNumber: _cpfController.text.trim(),
			birthdate: birthDate,
			mobilePhone: mobilePhone,
			gender: gender ?? '',
			socialName: socialName
		);

		final Either<Failure, AuthSession> result = await runBusyFuture(
			_registerUserUseCase.run(params)
		);

		result.fold(
			(failure) => _setState(AppState.error(failure)),
			(authSession) => _setState(AppState.success(authSession)),
		);
	}

	void _setState(AppState<AuthSession> newState) {
		_registerState.value = newState;
		notifyListeners();
	}

	@override
	void dispose() {
		emailController.dispose();
		passwordController.dispose();
		super.dispose();
	}
}
