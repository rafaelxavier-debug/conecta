class NotificationData {
	final String id, title, subtitle, date, time, imageAsset;
	final bool readed;
	final String? imageUrl, route, action;
	final Map<String, dynamic>? routeParams;

	const NotificationData({
		required this.id,
		required this.title,
		required this.subtitle,
		required this.date,
		required this.time,
		required this.imageAsset,
		required this.readed,
		this.imageUrl,
		this.route,
		this.action,
		this.routeParams
	});

	NotificationData copyWith({
		String? id,
		String? imageAsset,
		String? imageUrl,
		String? title,
		String? subtitle,
		String? date,
		String? time,
		String? route,
		String? action,
		bool? readed,
		Map<String, dynamic>? routeParams
	}) {
		return NotificationData(
			id: id ?? this.id,
			imageAsset: imageAsset ?? this.imageAsset,
			imageUrl: imageUrl ?? this.imageUrl,
			title: title ?? this.title,
			subtitle: subtitle ?? this.subtitle,
			date: date ?? this.date,
			time: time ?? this.time,
			readed: readed ?? this.readed,
			route: route ?? this.route,
			action: action ?? this.action,
			routeParams: routeParams ?? this.routeParams
		);
	}

	factory NotificationData.fromJson(Map<String, dynamic> json) {
		return NotificationData(
			id: json['id'] as String,
			imageAsset: json['imageAsset'] as String,
			imageUrl: json['imageUrl'] as String?,
			title: json['title'] as String,
			subtitle: json['subtitle'] as String,
			date: json['date'] as String,
			time: json['time'] as String,
			readed: json['readed'] as bool,
			route: json['route'] as String?,
			action: json['action'] as String?,
			routeParams: json['routeParams'] != null ? 
				Map<String, dynamic>.from(json['routeParams'] as Map) : 
				null
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'id': id,
			'imageAsset': imageAsset,
			'imageUrl': imageUrl,
			'title': title,
			'subtitle': subtitle,
			'date': date,
			'time': time,
			'readed': readed,
			'route': route,
			'action': action,
			'routeParams': routeParams
		};
	}
}
