import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/domain/entities/credit_card/credit_card_data.dart';

class CreditCardAdded {
	final String id, type, createdAt, expiresAt;
	final CreditCardData card;

	const CreditCardAdded({
		this.id = '',
		this.type = '',
		this.createdAt = '',
		this.expiresAt = '',
		this.card = const CreditCardData(),
	});

	factory CreditCardAdded.fromJson(Map<String, dynamic>? json) {
		if (json == null) return const CreditCardAdded();

		final Map<String, dynamic> cardMap =
			(json['card'] as Map?)?.cast<String, dynamic>() ?? {};

		return CreditCardAdded(
			id: json.getString('id'),
			type: json.getString('type'),
			createdAt: json.getString('created_at'),
			expiresAt: json.getString('expires_at'),
			card: CreditCardData.fromJson(cardMap)
		);
	}
}
