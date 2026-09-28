import 'dart:convert';

class SessionUser {
	final String? givenName, initial;
	// Dados do usuário logado extraídos do payload do JWT, usados pelo módulo de
	// oficina para identificar o cliente (nome/email) e o contato (telefone).
	final String? fullName, email, phone;

	SessionUser({
		required this.givenName,
		required this.initial,
		this.fullName,
		this.email,
		this.phone
	});

	factory SessionUser.fromToken(String token) {
		try {
			final List<String> parts = token.split('.');
			if (parts.length != 3) {
				return SessionUser(
					givenName: null,
					initial: null
				);
			}

			final String normalized = base64.normalize(
				parts[1]
					.replaceAll('-', '+')
					.replaceAll('_', '/')
			);

			final payloadMap = json.decode(
				utf8.decode(base64.decode(normalized))
			) as Map<String, dynamic>;

			final String? name = payloadMap['given_name'] as String?;
			final String? initial = (name != null && name.isNotEmpty) ?
				name[0].toUpperCase() :
				null;

			return SessionUser(
				givenName: name,
				initial: initial,
				fullName: payloadMap['name'] as String?,
				email: payloadMap['email'] as String?,
				phone: payloadMap['phone_number'] as String?
			);
		} catch (_) {
			return SessionUser(
				givenName: null,
				initial: null
			);
		}
	}
}
