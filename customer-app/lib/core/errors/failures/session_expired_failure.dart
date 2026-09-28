import 'package:aride/core/errors/failure.dart';

class SessionExpiredFailure extends Failure {
	const SessionExpiredFailure([super.message = 'Session expired', super.code]);
}
