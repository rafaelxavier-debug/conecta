import 'package:aride/domain/entities/service_quote_decision.dart';

class DecideQuoteParams {
	final String quoteId;
	final ServiceQuoteDecision decision;

	const DecideQuoteParams({
		required this.quoteId,
		required this.decision
	});
}
