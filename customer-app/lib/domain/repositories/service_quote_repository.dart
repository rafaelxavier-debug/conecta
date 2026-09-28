import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/entities/service_quote_decision.dart';

abstract class ServiceQuoteRepository {
	Future<List<ServiceQuote>> getQuotes();
	Future<ServiceQuote> getQuote(String quoteId);
	Future<ServiceQuote> decide({
		required String quoteId,
		required ServiceQuoteDecision decision
	});
}
