import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';

abstract class AuthRepository {
	Future<AuthSession> login(String username, String password);
	Future<AuthSession> generateClientCredential();
	Future<AuthSession> refreshToken(String refreshToken);
	Future<AuthTokens?> getTokens();
	Future<Unit> saveTokens(AuthTokens tokens);
	Future<Unit> logout();
	Future<bool> sendResetPassword(String email);
	Future<Unit> saveLoginEmail(String email);
	Future<String?> getLastLoginEmail();
	Future<Unit> enableRememberMe();
	Future<Unit> disableRememberMe();
	Future<bool> getRememberMe();
}
