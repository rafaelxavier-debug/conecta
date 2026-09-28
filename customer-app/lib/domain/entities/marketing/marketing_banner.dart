import 'package:aride/core/extensions/safe_parsing_extension.dart';

class MarketingBanner {
	final String id;
	final String imageUrl;
	final String title;
	final String ctaLabel;
	final String deepLink;

	const MarketingBanner({
		required this.id,
		required this.imageUrl,
		required this.title,
		required this.ctaLabel,
		required this.deepLink,
	});

	factory MarketingBanner.fromJson(Map<String, dynamic> json) {
		return MarketingBanner(
			id:       json.getString('id'),
			imageUrl: json.getString('imageUrl'),
			title:    json.getString('title'),
			ctaLabel: json.getString('ctaLabel'),
			deepLink: json.getString('deepLink'),
		);
	}
}
