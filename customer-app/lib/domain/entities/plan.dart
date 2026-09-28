import 'package:aride/domain/entities/club_cover.dart';
import 'package:aride/domain/entities/product.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Plan {
	String name, clubName, clubDescription;
	bool hasClub, hasModeration;
	int clubId, typeClub;
	double clubValue, membershipFee;
	List<Product> products;
	List<ClubCover> clubCovers;

	Plan({
		this.name = '',
		this.clubName = '',
		this.clubDescription = '',
		this.hasClub = false,
		this.hasModeration = false,
		this.clubId = 0,
		this.typeClub = 0,
		this.clubValue = 0.0,
		this.membershipFee = 0.0,
		this.clubCovers = const [],
		this.products = const []
	});

	factory Plan.fromJson(Map<String, dynamic>? json) {
		if (json == null) return Plan();

		return Plan(
			name: json.getString('name'),
			hasClub: json.getBool('has_club'),
			clubName: json.getString('club_name'),
			clubDescription: json.getString('club_description'),
			hasModeration: json.getBool('has_moderation'),
			clubId: json.getInt('club_id'),
			typeClub: json.getInt('type_club'),
			clubValue: json.getDouble('club_value'),
			membershipFee: json.getDouble('membership_fee'),
			clubCovers: (json['club_covers'] as List?)
				?.map((e) => ClubCover.fromJson(e))
				.toList() ?? [],
			products: (json['products'] as List?)
				?.map((e) => Product.fromJson(e))
				.toList() ?? []
		);
	}
}
