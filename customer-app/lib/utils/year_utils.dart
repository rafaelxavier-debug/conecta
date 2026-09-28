import 'package:aride/domain/constants/int_constants.dart';

class YearUtils {
	static List<String> getYearsList() {
		final DateTime now = DateTime.now();

		int endYear = now.year;
		if (now.month == 12) {
			endYear += 1;
		}

		final int listSize = endYear - IntConstants.startYear + 1;

		return List.generate(
			listSize,
			(index) => (endYear - index).toString()
		);
	}
}
