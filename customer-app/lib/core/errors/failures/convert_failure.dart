import 'package:aride/core/errors/failure.dart';

class ConvertFailure extends Failure {
	const ConvertFailure([
		super.message = 'Failed to convert data',
		super.code
	]);
}
