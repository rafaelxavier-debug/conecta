import 'package:aride/core/extensions/safe_parsing_extension.dart';

class SocialMedia {
	String instagram;

	SocialMedia({
		required this.instagram
	});

	factory SocialMedia.fromJson(Map<String, dynamic> json) {
		return SocialMedia(
			instagram: json.getString('instagram')
		);
	}
}
