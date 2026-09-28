import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Product {
	String contractItemCode, name;
	double price;
	int productId;
	bool hasDocument;

	Product({
		this.contractItemCode = '',
		this.name = '',
		this.price = 0.0,
		this.productId = 0,
		this.hasDocument = false
	});

	factory Product.fromJson(Map<String, dynamic>? json) {
		if (json == null) return Product();

		return Product(
			contractItemCode: json.getString('contract_item_code'),
			name: json.getString('name'),
			price: json.getDouble('price'),
			productId: json.getInt('product_id'),
			hasDocument: json.getBool('has_document')
		);
	}
}
