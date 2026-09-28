import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ServiceOrderItem {
	static const String _typeService = 'servico';

	final String type, description;
	final int quantity;
	final double unitValue, subtotal;

	bool get isService => type == _typeService;

	ServiceOrderItem({
		required this.type,
		required this.description,
		required this.quantity,
		required this.unitValue,
		required this.subtotal
	});

	factory ServiceOrderItem.fromJson(Map<String, dynamic> json) {
		return ServiceOrderItem(
			type: json.getString('tipo'),
			description: json.getString('descricao'),
			quantity: json.getInt('quantidade'),
			unitValue: json.getDouble('valor_unitario'),
			subtotal: json.getDouble('subtotal')
		);
	}
}
