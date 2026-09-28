import 'package:aride/core/extensions/safe_parsing_extension.dart';

class CreditCardInfo {
	String id, lastFourDigits, brand, expiration, holderName;
	bool isDefault;

	CreditCardInfo({
		this.id = '',
		this.lastFourDigits = '',
		this.brand = '',
		this.expiration = '',
		this.holderName = '',
		this.isDefault = false
	});

	factory CreditCardInfo.fromJson(Map<String, dynamic>? json) {
		if (json == null) return CreditCardInfo();

		return CreditCardInfo(
			id: json.getString('id'),
			lastFourDigits: json.getString('lastFourDigits'),
			brand: json.getString('brand'),
			expiration: json.getString('expiration'),
			holderName: json.getString('holderName')
		);
	}

	String get brandAsset {
		final String brandLower = brand.toLowerCase().trim();

		if (brandLower.contains('visa')) return 'assets/credit_card/visa.png';
		if (brandLower.contains('master')) return 'assets/credit_card/mastercard.png';

		return 'assets/credit_card/visa.png';
	}

	void checkIfDefault(String defaultCardId) {
    	isDefault = (id == defaultCardId);
  	}
	
	String get maskedNumber {
		final digits = lastFourDigits.replaceAll('*', '');
		
		return '**** $digits';
	}
}
