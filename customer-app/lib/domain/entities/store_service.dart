import 'package:aride/core/extensions/safe_parsing_extension.dart';

class StoreService {
	final String id, name, description;
	final double basePrice;
	final int durationMinutes;

	bool get hasPrice => basePrice > 0;

	StoreService({
		required this.id,
		required this.name,
		required this.description,
		required this.basePrice,
		required this.durationMinutes
	});

	factory StoreService.fromJson(Map<String, dynamic> json) {
		return StoreService(
			id: json.getString('id'),
			name: json.getString('nome'),
			description: json.getString('descricao'),
			basePrice: json.getDouble('preco_base'),
			durationMinutes: json.getInt('duracao_minutos')
		);
	}
}
