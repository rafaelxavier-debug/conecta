import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ServiceQuoteItem {
	static const String _typePart = 'peca';

	final String id, type, description;
	final int quantity;
	final double unitValue, subtotal;
	final bool approved;

	bool get isPart => type == _typePart;

	ServiceQuoteItem({
		required this.id,
		required this.type,
		required this.description,
		required this.quantity,
		required this.unitValue,
		required this.subtotal,
		required this.approved
	});

	factory ServiceQuoteItem.fromJson(Map<String, dynamic> json) {
		return ServiceQuoteItem(
			id: json.getString('id'),
			type: json.getString('tipo'),
			description: json.getString('descricao'),
			quantity: json.getInt('quantidade'),
			unitValue: json.getDouble('valor_unitario'),
			subtotal: json.getDouble('subtotal'),
			approved: json.getBool('aprovado')
		);
	}
}
