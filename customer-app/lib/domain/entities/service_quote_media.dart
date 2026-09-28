import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ServiceQuoteMedia {
	static const String _typeVideo = 'video';

	final String id, type, url;

	bool get isVideo => type == _typeVideo;

	ServiceQuoteMedia({
		required this.id,
		required this.type,
		required this.url
	});

	factory ServiceQuoteMedia.fromJson(Map<String, dynamic> json) {
		return ServiceQuoteMedia(
			id: json.getString('id'),
			type: json.getString('tipo'),
			url: json.getString('url')
		);
	}
}
