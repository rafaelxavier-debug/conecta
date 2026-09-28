import 'package:aride/core/errors/failure.dart';

class ServerFailure extends Failure {
	const ServerFailure(super.message, [super.code]);
}
