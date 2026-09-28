import 'package:flutter/material.dart';
import 'package:cpf_cnpj_validator/cpf_validator.dart';
import 'package:cpf_cnpj_validator/cnpj_validator.dart';

import 'package:aride/l10n/app_localizations.dart';

extension DocumentExtension on BuildContext {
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

	String? validateCNPJ(String? value) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (value == null || value.trim().isEmpty) {
			return l10n.registerVehicleValidatorEmptyCnpj;
		}

		if (!CNPJValidator.isValid(value)) {
			return l10n.registerVehicleValidatorInvalidCnpj;
		}

		return null;
	}
}
