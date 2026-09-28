import 'package:aride/core/errors/failure.dart';

class NetworkFailure extends Failure {
	const NetworkFailure(super.message, [super.code]);
}
