import 'dart:io';

import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/invoice_store_data.dart';
import 'package:aride/domain/repositories/fiscal_documents_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ReadInvoiceParams {
	final File file;

	const ReadInvoiceParams({
		required this.file
	});
}

class ReadInvoiceUseCase extends UseCase<InvoiceStoreData, ReadInvoiceParams> {
	final FiscalDocumentsRepository _repository;

	ReadInvoiceUseCase(this._repository);

	@override
	Future<Either<Failure, InvoiceStoreData>> run(ReadInvoiceParams params) async {
		try {
			final InvoiceStoreData data = await _repository.readInvoice(params.file);

			return Right(data);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
