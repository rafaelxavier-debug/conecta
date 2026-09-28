import 'package:aride/presentation/enums/support_type.dart';

class SupportContact {
	final SupportType type;
	final String? value;

	const SupportContact({
		required this.type,
		this.value
	});
}
