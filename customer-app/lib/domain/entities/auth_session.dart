import 'package:aride/core/extensions/safe_parsing_extension.dart';

class AuthSession {
	final String accessToken, refreshToken, tokenType, idToken, sessionState, scope;
	final int expiresIn, refreshExpiresIn, notBeforePolicy;

	const AuthSession({
		required this.accessToken,
		required this.refreshToken,
		required this.tokenType,
		required this.idToken,
		required this.sessionState,
		required this.scope,
		required this.expiresIn,
		required this.refreshExpiresIn,
		required this.notBeforePolicy
	});

	factory AuthSession.fromJson(Map<String, dynamic> map) {
		return AuthSession(
			accessToken: map.getString('access_token'),
			refreshToken: map.getString('refresh_token'),
			tokenType: map.getString('token_type'),
			idToken: map.getString('id_token'),
			sessionState: map.getString('session_state'),
			scope: map.getString('scope'),
			expiresIn: map.getInt('expires_in'),
			refreshExpiresIn: map.getInt('refresh_expires_in'),
			notBeforePolicy: map.getInt('not-before-policy')
		);
	}
}
