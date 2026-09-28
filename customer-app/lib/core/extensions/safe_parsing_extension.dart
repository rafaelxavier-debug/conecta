import 'package:aride/domain/entities/tracking/trailer.dart';

extension SafeParsingExtension on Map<String, dynamic> {
	String getString(String key) {
		final value = this[key];

		if (value == null) return '';
		if (value is String) return value;

		return value.toString();
	}

	int getInt(String key) {
		final value = this[key];

		if (value == null) return 0;
		if (value is int) return value;
		if (value is String) return int.tryParse(value) ?? 0;
		if (value is double) return value.toInt();

		return 0;
	}

	double getDouble(String key) {
		final value = this[key];

		if (value is double) return value;
		if (value is int) return value.toDouble();
		if (value is String) return double.tryParse(value) ?? 0.0;

		return 0.0;
	}

	bool getBool(String key) {
		final value = this[key];

		if (value is bool) return value;
		if (value is int) return value != 0;
		if (value is String) {
			final String lower = value.toLowerCase();

			return lower == 'true' || lower == '1';
		}

		return false;
	}

	Map<String, bool> getBoolMap(String key) {
		final value = this[key];

		if (value is! Map<String, dynamic>) return {};

		return value.map((key, value) => MapEntry(key, value == true));
	}

	Map<String, double> getDoubleMap(String key) {
		final value = this[key];

		if (value is! Map<String, dynamic>) return {};

		return value.map((key, value) => MapEntry(key, getDoubleValue(value)));
	}

	double getDoubleValue(dynamic value) {
		if (value is double) return value;
		if (value is int) return value.toDouble();
		if (value is String) return double.tryParse(value) ?? 0;

		return 0;
	}

	List<Trailer> getTrailerList(String key) {
		final value = this[key];

		if (value is! List) return [];

		return value
			.whereType<Map<String, dynamic>>()
			.map(Trailer.fromJson)
			.toList();
	}
}

extension DoubleParsingExtension on double {
	int? toIntOrNull() {
		if (this == 0) return null;

		return toInt();
	}
}
