import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/repositories/invoices_repository.dart';

class InvoicesRepositoryImpl implements InvoicesRepository {
	final DioApiClient _client;

	InvoicesRepositoryImpl(this._client);

	@override
	Future<String> generatePixCharge(String invoiceId) async {
		final response = await _client.post(
			'v1/invoices/$invoiceId/charges/pix'
		);

		final data = response.data;

		if (data == null || !data.containsKey('qr_code')) {
			throw Exception('API returned invalid data for generating Pix charge');
		}

		return data['qr_code'] as String;
	}
}
