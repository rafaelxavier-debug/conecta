import 'package:intl/intl.dart';

import 'package:aride/domain/constants/string_constants.dart';

extension NullableStringExtension on String? {
	String orEmpty() {
		return this ?? StringConstants.empty;
	}
}

extension NormalizeStringExtension on String {
	String normalize() {
		const String withAccent = StringConstants.withAccent,
			withoutAccent = StringConstants.withoutAccent;

		return toLowerCase().split(StringConstants.empty).map((char) {
			final int index = withAccent.indexOf(char);

			return index != -1 ? withoutAccent[index] : char;
		}).join();
	}

	String formatDateToIso() {
		final List<String> parts = split(StringConstants.slash);

		if (isEmpty || parts.length < 3) {
			return '';
		}

		final String day = parts.first, month = parts[1], year = parts[2];

		return '$year-$month-$day';
	}

	String formatPhoneToDigits() {
		final RegExp regex = RegExp(StringConstants.onlyNumberRegex);

		return replaceAll(regex, StringConstants.empty);
	}
}

extension CurrencyParsing on String {
	double toCurrencyDouble() {
		if (isEmpty) return 0.0;

		final RegExp regex = RegExp(StringConstants.currencyAllowedCharsRegex);

		String cleaned = replaceAll(regex, StringConstants.empty);
		cleaned = cleaned
			.replaceAll(StringConstants.dot, StringConstants.empty)
			.replaceAll(StringConstants.comma, StringConstants.dot);

		return double.tryParse(cleaned) ?? 0.0;
	}
}

extension DateTimeStringExtension on String {
	String formatIsoDateTime() {
		final DateTime? dateTime = DateTime.tryParse(this);

		if (dateTime == null) return this;

		return DateFormat(StringConstants.dateTimeFormatBr)
			.format(dateTime.toLocal());
	}

	String formatUtcTimeToLocal(String date) {
		if (isEmpty || date.isEmpty) return this;

		final String utcDateTime = '${date}T${replaceAll('Z', '')}Z';
		final DateTime? dateTime = DateTime.tryParse(utcDateTime);

		if (dateTime == null) return this;

		return DateFormat('HH:mm:ss').format(dateTime.toLocal());
	}
}

extension CapitalizeStringExtension on String {
	String capitalize() {
		if (isEmpty) return this;

		return '${this[0].toUpperCase()}${substring(1)}';
	}
}

extension MonogramStringExtension on String {
	String toMonogram() {
		final String value = trim();

		return value.isEmpty ?
			StringConstants.questionMark :
			value[0].toUpperCase();
	}
}

extension MonthYearFormatting on DateTime {
	String formatMonthYear(String locale) {
		return DateFormat('MMMM yyyy', locale).format(this).capitalize();
	}
}
