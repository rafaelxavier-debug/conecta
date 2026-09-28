import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart' show AndroidAuthMessages, AuthMessages;
import 'package:local_auth_darwin/local_auth_darwin.dart' show IOSAuthMessages;

import 'package:aride/domain/entities/biometric_auth_messages.dart';
import 'package:aride/domain/entities/biometric_credentials.dart';
import 'package:aride/domain/repositories/biometric_auth_repository.dart';

class BiometricAuthRepositoryImpl implements BiometricAuthRepository {
	static const String _keyEmail = 'biometric_login_email',
		_keyPassword = 'biometric_login_password';

	final FlutterSecureStorage _storage;
	final LocalAuthentication _localAuthentication;

	BiometricAuthRepositoryImpl(this._storage, this._localAuthentication);

	@override
	Future<bool> canAuthenticate() async {
		final bool isDeviceSupported = await _localAuthentication.isDeviceSupported(),
			canCheckBiometrics = await _localAuthentication.canCheckBiometrics;

		return isDeviceSupported && canCheckBiometrics;
	}

	@override
	Future<bool> authenticate(BiometricAuthMessages messages) async {
		if (!await canAuthenticate()) return false;

		return _localAuthentication.authenticate(
			localizedReason: messages.localizedReason,
			authMessages: _buildAuthMessages(messages),
			options: const AuthenticationOptions(
				biometricOnly: true,
				stickyAuth: true
			)
		);
	}

	List<AuthMessages> _buildAuthMessages(BiometricAuthMessages messages) {
		return <AuthMessages>[
			IOSAuthMessages(
				lockOut: messages.iosLockOut,
				goToSettingsButton: messages.iosGoToSettingsButton,
				goToSettingsDescription: messages.iosGoToSettingsDescription,
				cancelButton: messages.iosCancelButton,
				localizedFallbackTitle: messages.iosLocalizedFallbackTitle
			),
			AndroidAuthMessages(
				biometricHint: messages.androidBiometricHint,
				biometricNotRecognized: messages.androidBiometricNotRecognized,
				biometricRequiredTitle: messages.androidBiometricRequiredTitle,
				biometricSuccess: messages.androidBiometricSuccess,
				cancelButton: messages.androidCancelButton,
				deviceCredentialsRequiredTitle: messages.androidDeviceCredentialsRequiredTitle,
				deviceCredentialsSetupDescription: messages.androidDeviceCredentialsSetupDescription,
				goToSettingsButton: messages.androidGoToSettingsButton,
				goToSettingsDescription: messages.androidGoToSettingsDescription,
				signInTitle: messages.androidSignInTitle
			)
		];
	}

	@override
	Future<bool> hasCredentials() async {
		final bool hasEmail = await _storage.containsKey(key: _keyEmail),
			hasPassword = await _storage.containsKey(key: _keyPassword);

		return hasEmail && hasPassword;
	}

	@override
	Future<BiometricCredentials?> getCredentials() async {
		final String? email = await _storage.read(key: _keyEmail),
			password = await _storage.read(key: _keyPassword);

		if (email == null || email.isEmpty ||
			password == null || password.isEmpty
		) {
			return null;
		}

		return BiometricCredentials(
			email: email,
			password: password
		);
	}

	@override
	Future<Unit> saveCredentials(BiometricCredentials credentials) async {
		await _storage.write(
			key: _keyEmail,
			value: credentials.email
		);
		await _storage.write(
			key: _keyPassword,
			value: credentials.password
		);

		return unit;
	}

	@override
	Future<Unit> clearCredentials() async {
		await _storage.delete(key: _keyEmail);
		await _storage.delete(key: _keyPassword);

		return unit;
	}
}
