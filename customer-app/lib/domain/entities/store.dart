import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/domain/entities/opening_hours.dart';
import 'package:aride/domain/entities/social_media.dart';
import 'package:aride/presentation/enums/store_type.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

class Store {
	// `id` é o identificador da loja na API de oficina (loja_id). Vazio para os
	// pontos de venda da MotoChefe, que não têm esse id.
	final String id;
	final String tradeName, address, landmark, phone, whatsApp;
	final SocialMedia socialMedia;
	final OpeningHours openingHours;
	final StoreType type;

	String get searchableText =>
		'$tradeName $address $landmark'.normalize();

	bool get isUnknown => type == StoreType.unknown;

	Store({
		this.id = '',
		required this.tradeName,
		required this.address,
		required this.landmark,
		required this.phone,
		required this.whatsApp,
		required this.socialMedia,
		required this.openingHours,
		required this.type
	});

	factory Store.fromJson(Map<String, dynamic> json) {
		return Store(
			id: json.getString('id'),
			tradeName: json.getString('tradeName'),
			address: json.getString('address'),
			landmark: json.getString('landmark'),
			phone: json.getString('phone'),
			whatsApp: json.getString('whatsapp'),
			socialMedia: SocialMedia.fromJson(
				json['social_media'] ?? {}
			),
			openingHours: OpeningHours.fromJson(
				json['opening_hours'] ?? {}
			),
			type: StoreTypeX.fromString(
				json.getString('type')
			)
		);
	}
}
