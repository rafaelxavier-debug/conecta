import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:aride/domain/repositories/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
	final DioApiClient _client;

	PaymentRepositoryImpl(this._client);

	@override
	Future<List<ContractInvoice>> getListContractInvoices(String contractHash) async {

		final response = await _client.get(
			'v2/Contracts/$contractHash/invoices',
		);
		if (response.statusCode == 200) {
			final data = response.data;

			if (data.containsKey('data')) {
				final list = data['data'];

				if (list is List) {
					return list
						.map((item) => ContractInvoice.fromJson(item as Map<String, dynamic>))
						.toList();
				}

				throw Exception('Unexpected response format');
			}

			return List.empty();
		}

		throw Exception('Invalid response from server');
	}

	

}
