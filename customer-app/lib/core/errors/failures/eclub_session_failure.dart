import 'package:aride/core/errors/failure.dart';

class EClubSessionFailure extends Failure {
	static const String timeoutCode = 'TIMEOUT',
		loadCode = 'LOAD';

	const EClubSessionFailure(super.message, [super.code]);
}
