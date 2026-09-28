import 'package:aride/domain/entities/address.dart';
import 'package:aride/domain/entities/credit_card/credit_card_info.dart';
import 'package:aride/domain/entities/credit_card/credit_card_added.dart';

abstract class CreditCardRepository {
	Future<List<CreditCardInfo>> getListCreditCards();
	Future<bool> deleteCreditCard(String cardId);
  	Future<CreditCardAdded> addCreditCard(String appId, Map<String, dynamic> params);
	Future<void> saveCard({
		required String cardToken,
		Address? address
	});
}
