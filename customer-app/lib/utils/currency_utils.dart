import 'package:flutter_multi_formatter/formatters/currency_input_formatter.dart';
import 'package:flutter_multi_formatter/formatters/formatter_utils.dart';
import 'package:flutter_multi_formatter/formatters/money_input_enums.dart';

class CurrencyUtils {
	static CurrencyInputFormatter getInputFormmater() => CurrencyInputFormatter(
		leadingSymbol: 'R\$ ',
		useSymbolPadding: true,
		thousandSeparator: ThousandSeparator.Period,
		mantissaLength: 2
	);

	static String toCurrency(double value) {
		return toCurrencyString(
			value.toStringAsFixed(2),
			leadingSymbol: 'R\$ ',
			useSymbolPadding: true,
			thousandSeparator: ThousandSeparator.Period,
			mantissaLength: 2
		);
	}
}
