import 'package:flutter_test/flutter_test.dart';

import 'package:aride/presentation/extensions/int_extension.dart';

void main() {
	group('NullableIntExtension', () {
		test('formats value with thousands separator', () {
			expect(
				19757.formatValue(
					suffix: '',
					useThousandsSeparator: true
				),
				'19.757'
			);
			expect(
				129.formatValue(
					suffix: '',
					useThousandsSeparator: true
				),
				'129'
			);
			expect(
				1500.formatValue(
					suffix: '',
					useThousandsSeparator: true
				),
				'1.500'
			);
		});

		test('preserves placeholder for null value', () {
			const int? value = null;

			expect(
				value.formatValue(
					suffix: ' km',
					useThousandsSeparator: true
				),
				'--'
			);
		});
	});
}
