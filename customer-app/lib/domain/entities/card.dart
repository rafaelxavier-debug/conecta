import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Card {
	String cardId, lastFourDigits, brand;

	Card({
		this.cardId = '',
		this.lastFourDigits = '',
		this.brand = '',
	});

	factory Card.fromJson(Map<String, dynamic>? json) {
		if (json == null) return Card();

		return Card(
			cardId: json.getString('card_id'),
			lastFourDigits: json.getString('last_four_digits'),
			brand: json.getString('brand')
		);
	}
}
