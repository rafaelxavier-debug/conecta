extension MapExtensions on Map<String, dynamic> {
	Map<String, dynamic> removeNullValues() {
		return this..removeWhere((key, value) => value == null);
	}

	Map<String, dynamic> emptyToNull() {
		final Map<String, dynamic> result = {};

		forEach((key, value) {
			if (value is String && value.trim().isEmpty) {
				result[key] = null;
			} else {
				result[key] = value;
			}
		});

		return result;
	}
}
