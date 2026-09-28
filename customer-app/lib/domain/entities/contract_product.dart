import 'package:aride/core/extensions/safe_parsing_extension.dart';
import 'package:aride/domain/entities/contract_product_cover.dart';

class ContractProduct {
	final String name;
	final String description;
	final String productCategoryName;
	final List<ContractProductCover> cover;

	const ContractProduct({
		required this.name,
		required this.description,
		required this.productCategoryName,
		required this.cover,
	});

	factory ContractProduct.fromJson(Map<String, dynamic>? json) {
		if (json == null) {
			return const ContractProduct(
				name: '',
				description: '',
				productCategoryName: '',
				cover: <ContractProductCover>[],
			);
		}

		final dynamic rawCover = json['cover'];
		final List<ContractProductCover> coverList = rawCover is List
				? rawCover
						.map(
							(item) => ContractProductCover.fromJson(
								item as Map<String, dynamic>?,
							),
						)
						.toList()
				: <ContractProductCover>[];

		return ContractProduct(
			name: json.getString('name'),
			description: json.getString('description'),
			productCategoryName: json.getString('product_category_name'),
			cover: coverList,
		);
	}
}
