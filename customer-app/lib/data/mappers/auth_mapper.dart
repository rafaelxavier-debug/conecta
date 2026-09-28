import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';

class AuthMapper {
	static AuthTokens toTokens(
		AuthSession session, {
		bool isClientCredential = false,
	}) {
		final int now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

		return AuthTokens(
			accessToken: session.accessToken,
			refreshToken: session.refreshToken,
			expiresAt: now + session.expiresIn,
			refreshExpiresAt: now + session.refreshExpiresIn,
			isClientCredential: isClientCredential
		);
	}
}
