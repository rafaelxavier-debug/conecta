class AuthTokens {
	final String accessToken, refreshToken;
	final int expiresAt, refreshExpiresAt;
	final bool isClientCredential;

	AuthTokens({
		required this.accessToken,
		required this.refreshToken,
		required this.expiresAt,
		required this.refreshExpiresAt,
		this.isClientCredential = false
	});
}
