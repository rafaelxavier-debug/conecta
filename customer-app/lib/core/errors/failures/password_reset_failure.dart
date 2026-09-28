import 'package:aride/core/errors/failure.dart';

class PasswordResetFailure extends Failure {
	const PasswordResetFailure([
		super.message = 'Unable to send password recovery email',
		super.code
	]);
}
