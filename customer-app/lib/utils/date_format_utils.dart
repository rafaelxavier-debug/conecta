import 'package:intl/intl.dart';

import 'package:aride/domain/constants/string_constants.dart';

class DateFormatUtils {
	static final DateFormat _dateBr = DateFormat(StringConstants.dateFormatBr),
		_dateTimeBr = DateFormat('${StringConstants.dateFormatBr} HH:mm');

	static String toDateBr(String isoDate) => _format(isoDate, _dateBr);

	static String toDateTimeBr(String isoDate) => _format(isoDate, _dateTimeBr);

	static String _format(String isoDate, DateFormat format) {
		final DateTime? date = DateTime.tryParse(isoDate);

		if (date == null) return StringConstants.empty;

		return format.format(date.toLocal());
	}
}
