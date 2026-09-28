import 'package:aride/core/extensions/safe_parsing_extension.dart';

class CreditCardData {
	final String number, holderName, expMonth, expYear, cvv;

	const CreditCardData({
		this.number = '',
		this.holderName = '',
		this.expMonth = '',
		this.expYear = '',
		this.cvv = ''
	});

	factory CreditCardData.fromJson(Map<String, dynamic>? json) {
		if (json == null) return const CreditCardData();

		final Map<String, dynamic> card =
			(json['card'] as Map?)?.cast<String, dynamic>() ?? {};

		return CreditCardData(
			number: card.getString('number'),
			holderName: card.getString('holder_name'),
			expMonth: card.getString('exp_month'),
			expYear: card.getString('exp_year'),
			cvv: card.getString('cvv'),
		);
	}
}
