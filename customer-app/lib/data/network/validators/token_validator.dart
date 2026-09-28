class TokenValidator {
	bool isAccessTokenValid(int expiresIn) {
		final int now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

		return expiresIn > now;
	}

	bool isRefreshTokenValid(int refreshExpiresIn) {
		final int now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

		return refreshExpiresIn > now;
	}
}
