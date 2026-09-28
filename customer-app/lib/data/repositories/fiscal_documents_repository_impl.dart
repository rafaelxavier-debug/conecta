import 'dart:io';
import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';

import 'package:aride/core/errors/failures/server_failure.dart';
import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/invoice_store_data.dart';
import 'package:aride/domain/repositories/fiscal_documents_repository.dart';

class FiscalDocumentsRepositoryImpl implements FiscalDocumentsRepository {
	static const String _urlFiscalDocuments = 'v1/fiscal-documents';
	static const int _pollIntervalSec = 10, _maxPollAttempts = 10;

	final DioApiClient _client;

	FiscalDocumentsRepositoryImpl(this._client);

	@override
	Future<InvoiceStoreData> readInvoice(File file) async {
		final Uint8List bytes = await file.readAsBytes();

		final String base64Content = base64Encode(bytes),
			fileName = file.path.split('/').last,
			contentType = _resolveContentType(fileName);

		final uploadResponse = await _client.post(
			_urlFiscalDocuments,
			data: {
				'file_base64': base64Content,
				'file_name': fileName,
				'content_type': contentType
			}
		);

		if (uploadResponse.statusCode != 200 && uploadResponse.statusCode != 201) {
			throw Exception('Invalid response from server');
		}

		final uploadData = uploadResponse.data as Map<String, dynamic>;
		final String documentId = uploadData['document_id'] as String;

		return _pollForResult(documentId);
	}

	String _resolveContentType(String fileName) {
		final String ext = fileName.split('.').last.toLowerCase();

		return switch (ext) {
			'pdf' => 'application/pdf',
			'png' => 'image/png',
			'heic' => 'image/heic',
			_ => 'image/jpeg'
		};
	}

	Future<InvoiceStoreData> _pollForResult(String documentId) async {
		for (int i = 0; i < _maxPollAttempts; i++) {
			await Future.delayed(const Duration(seconds: _pollIntervalSec));

			final statusResponse = await _client.get('$_urlFiscalDocuments/$documentId');

			if (statusResponse.statusCode != 200) {
				throw Exception('Invalid response from server');
			}

			final data = statusResponse.data as Map<String, dynamic>;
			final doc = data['data'] as Map<String, dynamic>?;
			if (doc == null) continue;

			final String status = doc['status'] as String? ?? '';

			log('FiscalDocument: status=$status attempt=${i + 1}');

			if (status == 'processed') {
				final extracted = doc['extracted_data'] as Map<String, dynamic>? ?? {};
				final String? shoppingStoreId = doc['shopping_store_id'] as String?;
						
				return InvoiceStoreData.fromMap(
					extracted,
					documentId: documentId,
					shoppingStoreId: shoppingStoreId
				);
			}

			if (status == 'failed') {
				throw ServerFailure('Falha no processamento da nota fiscal');
			}
		}

		throw ServerFailure('Tempo limite de processamento excedido');
	}
}
