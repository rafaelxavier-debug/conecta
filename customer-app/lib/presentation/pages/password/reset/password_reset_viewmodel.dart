import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class PasswordResetViewModel extends BaseViewModel {
	final TextEditingController _passwordController = TextEditingController();
	TextEditingController get passwordController => _passwordController;

	final TextEditingController _confirmPasswordController = TextEditingController();
	TextEditingController get confirmPasswordController => _confirmPasswordController;

	final ReactiveValue<bool> _isPasswordObscured = ReactiveValue<bool>(true);
	ReactiveValue<bool> get isPasswordObscured => _isPasswordObscured;

	final ReactiveValue<bool> _isConfirmPasswordObscured = ReactiveValue<bool>(true);
	ReactiveValue<bool> get isConfirmPasswordObscured => _isConfirmPasswordObscured;

	void togglePasswordVisibility() {
		_isPasswordObscured.value = !_isPasswordObscured.value;
		notifyListeners();
	}

	void toggleConfirmPasswordVisibility() {
		_isConfirmPasswordObscured.value = !_isConfirmPasswordObscured.value;
		notifyListeners();
	}

	@override
	void dispose() {
		_passwordController.dispose();
		_confirmPasswordController.dispose();
		super.dispose();
	}
}
