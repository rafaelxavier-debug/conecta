import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/biometric_auth_messages.dart';
import 'package:aride/domain/entities/biometric_credentials.dart';

abstract class BiometricAuthRepository {
	Future<bool> canAuthenticate();
	Future<bool> authenticate(BiometricAuthMessages messages);
	Future<bool> hasCredentials();
	Future<BiometricCredentials?> getCredentials();
	Future<Unit> saveCredentials(BiometricCredentials credentials);
	Future<Unit> clearCredentials();
}
