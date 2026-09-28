import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class MaskUtils {
	static final MaskTextInputFormatter birthDate = MaskTextInputFormatter(
		mask: '##/##/####',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter phone = MaskTextInputFormatter(
		mask: '(##) #####-####',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter cpf = MaskTextInputFormatter(
		mask: '###.###.###-##',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter cardMonthYear = MaskTextInputFormatter(
		mask: '##/##',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter cvv = MaskTextInputFormatter(
		mask: '###',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter cardNumber = MaskTextInputFormatter(
		mask: '#### #### #### ####',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter zipCode = MaskTextInputFormatter(
		mask: '#####-###',
		filter: {'#': RegExp(r'[0-9]')}
	);

	static final MaskTextInputFormatter cnpj = MaskTextInputFormatter(
		mask: '##.###.###/####-##',
		filter: {'#': RegExp(r'[0-9]')}
	);
}
