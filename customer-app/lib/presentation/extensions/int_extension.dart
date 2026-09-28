import 'package:intl/intl.dart';

extension NullableIntExtension on int? {
	String formatValue({
		required String suffix,
		bool useThousandsSeparator = false
	}) {
		if (this == null) return '--';

		return useThousandsSeparator ?
			'${NumberFormat.decimalPattern('pt_BR').format(this)}$suffix' :
			'$this$suffix';
	}
}
