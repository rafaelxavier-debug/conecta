import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/failures/convert_failure.dart';
import 'package:aride/core/errors/failures/no_vehicle_selected_failure.dart';
import 'package:aride/core/errors/failures/session_expired_failure.dart';

extension AppStateHandler on BuildContext {
	void handleAction({
		required AppState<dynamic> state,
		required AppConfig appConfig,
		required VoidCallback onSuccess,
		VoidCallback? onError
	}) {
		final AppLocalizations l10n = AppLocalizations.of(this)!;

		if (state.isSuccess) {
			onSuccess();

			return;
		}

		if (state.isError) {
			final Failure? failure = state.failure;

			switch (failure) {
				case SessionExpiredFailure():
					_handleSessionExpired(l10n, appConfig);
					return;

				default:
					if (onError != null) {
						onError();
					} else {
						_showErrorToast(failure, l10n, appConfig);
					}
			}

			return;
		}
	}

	void _handleSessionExpired(AppLocalizations l10n, AppConfig appConfig) {
		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (!mounted) return;

			_showToast(l10n.errorSessionExpired, appConfig);
			pushAndRemoveUntilLogin();
		});
	}

	void _showToast(String message, AppConfig appConfig) {
		showAppToast(
			message,
			ToastConfig(
				backgroundColor: appConfig.primaryColor,
				textColor: appConfig.onPrimaryColor
			)
		);
	}

	void _showErrorToast(
		Failure? failure,
		AppLocalizations l10n,
		AppConfig appConfig
	) {
		final String message = switch (failure) {
			ConvertFailure() => l10n.registerVehicleToastConvertError,
			NoVehicleSelectedFailure() => l10n.homeNoVehicleForContracts,
			_ => failure?.message ?? l10n.errorUnexpected
		};

		_showToast(message, appConfig);
	}
}
