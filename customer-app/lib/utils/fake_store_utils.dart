import 'package:aride/domain/entities/opening_hours.dart';
import 'package:aride/domain/entities/social_media.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/presentation/enums/store_type.dart';

class FakeStoreUtils {
	static List<Store> generate(int count) {
		return List.generate(
			count,
			(i) => Store(
				tradeName: '$count',
				address: '$count',
				landmark: '$count',
				phone: '$count',
				whatsApp: '$count',
				socialMedia: SocialMedia(
					instagram: '$count'
				),
				openingHours: OpeningHours(
					monday: '$count',
					tuesday: '$count',
					wednesday: '$count',
					thursday: '$count',
					friday: '$count',
					saturday: '$count',
					sunday: '$count'
				),
				type: StoreType.proprio
			)
		);
	}
}
