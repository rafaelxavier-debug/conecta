import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';

abstract class UseCase<Output, Input> {
	const UseCase();

	Future<Either<Failure, Output>> run(Input params);
}

class NoParams {
	const NoParams();
}
