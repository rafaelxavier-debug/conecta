import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/presentation/extensions/string_extension.dart';

void main() {
	group('DateTimeStringExtension', () {
		test('formats API ISO timestamps in the device local timezone', () {
			const String value = '2026-08-26T15:30:00Z';
			final String expected = DateFormat(
				StringConstants.dateTimeFormatBr,
			).format(DateTime.parse(value).toLocal());

			expect(value.formatIsoDateTime(), expected);
		});

		test('formats history UTC time in the device local timezone', () {
			const String date = '2026-08-26';
			const String time = '01:30:00';
			final String expected = DateFormat(
				'HH:mm:ss',
			).format(DateTime.parse('${date}T${time}Z').toLocal());

			expect(time.formatUtcTimeToLocal(date), expected);
		});

		test('keeps invalid history times unchanged', () {
			expect('invalid'.formatUtcTimeToLocal('2026-08-26'), 'invalid');
		});
	});
}
