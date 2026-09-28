import 'dart:convert';
import 'dart:typed_data';

class ServiceQuoteDecision {
	static const String _decisionApprove = 'aprovar',
		_decisionRefuse = 'recusar';

	final bool approve;
	final List<String> refusedItemIds;
	final String note, signatureName;
	final Uint8List? signature;

	const ServiceQuoteDecision.approve({
		required this.refusedItemIds,
		required this.signatureName,
		required this.signature
	}) : approve = true,
		note = '';

	const ServiceQuoteDecision.refuse({ required this.note })
		: approve = false,
			refusedItemIds = const <String>[],
			signatureName = '',
			signature = null;

	Map<String, dynamic> toJson() {
		if (!approve) {
			return <String, dynamic>{
				'decisao': _decisionRefuse,
				'observacao': note
			};
		}

		final Uint8List? png = signature;

		return <String, dynamic>{
			'decisao': _decisionApprove,
			if (refusedItemIds.isNotEmpty) 'itens_recusados': refusedItemIds,
			if (png != null) 'assinatura': <String, dynamic>{
				'nome': signatureName,
				'png_base64': base64Encode(png)
			}
		};
	}
}
