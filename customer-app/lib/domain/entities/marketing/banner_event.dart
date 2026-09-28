class BannerEvent {
	final String bannerId;
	final String type;
	final String platform;
	final String? appVersion;

	const BannerEvent({
		required this.bannerId,
		required this.type,
		required this.platform,
		this.appVersion,
	});

	Map<String, dynamic> toJson() => {
		'bannerId': bannerId,
		'type': type,
		'platform': platform,
		'appVersion': appVersion,
	};
}
