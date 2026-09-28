import 'package:dartz/dartz.dart';

import 'package:aride/core/extensions/map_extension.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/repositories/user_repository.dart';

import 'package:aride/data/mappers/auth_mapper.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class RegisterUserParams {
	final String username, name, password, documentNumber, birthdate, mobilePhone, gender;
	final String? socialName;

	const RegisterUserParams({
		required this.username,
		required this.name,
		required this.password,
		required this.documentNumber,
		required this.birthdate,
		required this.mobilePhone,
		required this.gender,
		this.socialName
	});

	Map<String, dynamic> toJson() => {
		'username': username,
		'name': name,
		'password': password,
		'document_number': documentNumber,
		'birthdate': birthdate,
		'mobile_phone': mobilePhone,
		'gender': gender,
		'social_name': socialName
	}.emptyToNull();
}

class RegisterUserUseCase extends UseCase<AuthSession, RegisterUserParams> {
	final UserRepository userRepository;
	final AuthRepository authRepository;

	RegisterUserUseCase({
		required this.userRepository,
		required this.authRepository
	});

	@override
	Future<Either<Failure, AuthSession>> run(RegisterUserParams params) async {
		try {
			final AuthSession authSession = await userRepository.registerUser(
				params.toJson()
			);

			final AuthTokens tokens = AuthMapper.toTokens(authSession);
			await authRepository.saveTokens(tokens);

			return Right(authSession);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
