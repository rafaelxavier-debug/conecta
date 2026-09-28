import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/failures/eclub_session_failure.dart';

extension FailureExtension on Failure {
	bool get isTimeoutCode => code == EClubSessionFailure.timeoutCode;
}
