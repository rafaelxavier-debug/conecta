import 'package:flutter/material.dart';
import 'package:cpf_cnpj_validator/cpf_validator.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/models/config/password_validation_config.dart';
import 'package:aride/presentation/models/config/text_field_validation_config.dart';

extension ValidateDataExtension on BuildContext {
	static final RegExp _lettersRegex = RegExp(
		StringConstants.lettersWithSpacesRegex
		),
		_zipCodeRegex = RegExp(StringConstants.zipCodeRegex),
		_numberRegex = RegExp(StringConstants.numericOnlyRegex);

	static const int _minTextLength = 3, _minUfLength = 2;

	String? validateName(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return l10n.registerValidatorEmptyName;
		}

		if (!_lettersRegex.hasMatch(value.trim())) {
			return l10n.registerValidatorInvalidName;
		}
		if (value.trim().length < 3) {
			return l10n.registerValidatorShortName;
		}

		return null;
	}

	String? validateLastName(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return l10n.registerValidatorEmptyLastName;
		}

		if (!_lettersRegex.hasMatch(value.trim())) {
			return l10n.registerValidatorInvalidLastName;
		}
		if (value.trim().length < 3) {
			return l10n.registerValidatorShortLastName;
		}

		return null;
	}

	String? validateCardName(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return l10n.creditCardLabelFillCardName;
		}

		if (!_lettersRegex.hasMatch(value.trim())) {
			return l10n.registerValidatorInvalidName;
		}
		if (value.trim().length < 3) {
			return l10n.registerValidatorShortName;
		}

		return null;
	}

	String? validatePassword(String password, {String? emptyMessage}) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		final String passwordTrimmed = password.trim();

		if (passwordTrimmed.isEmpty) {
			return emptyMessage ?? l10n.passwordResetValidationEmpty;
		}
		if (passwordTrimmed.length < 6) {
			return l10n.passwordResetValidationMinLength;
		}

		return null;
	}

	String? validateConfirmPassword(String password, String confirmPassword) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		final String? validation = validatePassword(
			confirmPassword,
			emptyMessage: l10n.passwordResetEmptyConfirmPassword
		);
		if (validation != null) return validation;

		final String passwordTrimmed = password.trim(),
			confirmPasswordTrimmed = confirmPassword.trim();

		if (confirmPasswordTrimmed != passwordTrimmed) {
			return l10n.passwordResetInvalidPasswordAndConfirmPassword;
		}

		return null;
	}

	String? validatePasswordRules({
		required String? value,
		required PasswordValidationConfig config
	}) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.isEmpty) {
			return l10n.passwordValidatorEmpty;
		}

		if (!config.hasMinLength ||
			!config.hasUppercase ||
			!config.hasLowercase ||
			!config.hasNumber ||
			!config.hasSpecial) {
			return l10n.passwordValidatorRequirements;
		}

		return null;
	}

	String? validatePhone(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return null;
		}

		final String digitsOnly = value.replaceAll(
			RegExp(StringConstants.onlyNumberRegex),
			''
		);

		if (digitsOnly.length < 10) {
			return l10n.registerValidatorInvalidPhone;
		}

		return null;
	}

	String? validateCPF(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return l10n.registerValidatorEmptyCpf;
		}

		if (!CPFValidator.isValid(value)) {
			return l10n.registerValidatorInvalidCPF;
		}

		return null;
	}

	String? validateEmail(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;
		final String email = value.orEmpty().trim();

		if (email.isEmpty) {
			return l10n.loginValidatorEmptyEmail;
		}
		if (!email.isValidEmail()) {
			return l10n.loginValidatorInvalidEmail;
		}

		return null;
	}

	String? validateCardExpiry(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return l10n.creditCardInvalidDate;
		}

		final String exp = value.trim();
		final RegExp regex = RegExp(StringConstants.cardExpiryRegex);
		if (!regex.hasMatch(exp)) {
			return l10n.creditCardInvalidDate;
		}

		try {
			final List<String> parts = exp.split('/');
			final int month = int.parse(parts.first), year = int.parse(parts[1]);

			if (month < 1 || month > 12) {
				return l10n.creditCardInvalidDate;
			}

			final int fullYear = 2000 + year;
			final DateTime expiryDate = DateTime(fullYear, month + 1, 0),
				now = DateTime.now(),
				currentMonth = DateTime(now.year, now.month, 1);

			if (expiryDate.isBefore(currentMonth)) {
				return l10n.creditCardInvalidDate;
			}
		} catch (_) {
			return l10n.creditCardInvalidDate;
		}

		return null;
	}

	String? validateBirthDate(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return null;
		}

		final RegExp regex = RegExp(StringConstants.birthDateRegex);
		if (!regex.hasMatch(value.trim())) {
			return l10n.registerValidatorInvalidBirthDate;
		}

		try {
			final List<String> parts = value.split('/');
			final int day = int.parse(parts.first);
			final int month = int.parse(parts[1]);
			final int year = int.parse(parts[2]);

			final DateTime date = DateTime(year, month, day);

			if (date.year != year || date.month != month || date.day != day) {
				return l10n.registerValidatorInvalidBirthDate;
			}

			if (date.isAfter(DateTime.now()) || year < 1900) {
				return l10n.registerValidatorInvalidBirthDate;
			}
		} catch (_) {
			return l10n.registerValidatorInvalidBirthDate;
		}

		return null;
	}

	String? _validateTextField({
		required String? value,
		required TextFieldValidationConfig config
	}) {
		final String valueNormalized = value?.trim() ?? '';

		if (valueNormalized.isEmpty) return config.emptyMessage;
		if (!config.pattern.hasMatch(valueNormalized)) return config.invalidMessage;
		if (valueNormalized.length < config.minLength) return config.shortMessage;

		return null;
	}

	String? validateStreetName(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		return _validateTextField(
			value: value,
			config: TextFieldValidationConfig(
				emptyMessage: l10n.creditCardAddressValidatorFillStreet,
				invalidMessage: l10n.creditCardAddressValidatorInvalidStreetName,
				shortMessage: l10n.creditCardAddressValidatorShortStreetName,
				pattern: _lettersRegex,
				minLength: _minTextLength
			)
		);
	}

	String? validateCityName(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		return _validateTextField(
			value: value,
			config: TextFieldValidationConfig(
				emptyMessage: l10n.creditCardAddressValidatorFillCity,
				invalidMessage: l10n.creditCardAddressValidatorInvalidCity,
				shortMessage: l10n.creditCardAddressValidatorShortCity,
				pattern: _lettersRegex,
				minLength: _minTextLength
			)
		);
	}

	String? validateNeighborhood(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		return _validateTextField(
			value: value,
			config: TextFieldValidationConfig(
				emptyMessage: l10n.creditCardAddressValidatorFillNeighborhood,
				invalidMessage: l10n.creditCardAddressValidatorInvalidNeighborhood,
				shortMessage: l10n.creditCardAddressValidatorShortNeighborhood,
				pattern: _lettersRegex,
				minLength: _minTextLength
			)
		);
	}

	String? validateUF(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		return _validateTextField(
			value: value,
			config: TextFieldValidationConfig(
				emptyMessage: l10n.creditCardAddressValidatorFillUF,
				invalidMessage: l10n.creditCardAddressValidatorInvalidUF,
				shortMessage: l10n.creditCardAddressValidatorShortUF,
				pattern: _lettersRegex,
				minLength: _minUfLength
			)
		);
	}

	String? validateZipCode(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;
		final String valueNormalized = value?.trim() ?? '';

		if (valueNormalized.isEmpty)
			return l10n.creditCardAddressValidatorFillZipCode;
		if (!_zipCodeRegex.hasMatch(valueNormalized))
			return l10n.creditCardAddressValidatorInvalidZipCode;

		return null;
	}

	String? validateNumber(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;
		final String valueNormalized = value?.trim() ?? '';

		if (valueNormalized.isEmpty)
			return l10n.creditCardAddressValidatorFillNumber;
		if (!_numberRegex.hasMatch(valueNormalized))
			return l10n.creditCardAddressValidatorInvalidNumber;

		return null;
	}
}

extension EmailByStringExtension on String {
	static final RegExp _emailPattern = RegExp(StringConstants.emailRegex);

	bool isValidEmail() {
		final String trimmedValue = trim();

		if (trimmedValue.isEmpty) return false;
		if (!trimmedValue.contains('@')) return false;
		if (trimmedValue.startsWith('@') || trimmedValue.endsWith('@'))
			return false;
		if (trimmedValue.split('@').length != 2) return false;

		final String domainPart = trimmedValue.split('@')[1];
		if (!domainPart.contains('.')) return false;

		final String tld = domainPart.split('.').last;
		if (tld.length < 2) return false;

		return _emailPattern.hasMatch(trimmedValue);
	}
}
