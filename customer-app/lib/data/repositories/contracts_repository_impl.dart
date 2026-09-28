import 'package:aride/data/mappers/error_mapper.dart';
import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';

class ContractsRepositoryImpl implements ContractsRepository {
	static const String _urlContracts = 'v2/customers/me/contracts',
		_urlContractCard = 'v2/Contracts/',
		_urlContractsMe = 'v2/customers/me/contracts/',
		_urlContractProducts = 'v2/contracts/';

	final DioApiClient _client;

	ContractsRepositoryImpl(this._client);

	@override
	Future<List<Contract>> getMyContractsListByVehicle(String serialNumber) async {
		final dynamic response = await _client.get(
			'$_urlContracts?serialNumber=$serialNumber'
		);

		if (response.statusCode == 200) {
			final dynamic data = response.data;

			if (data is Map<String, dynamic> && data.containsKey('data')) {
				final dynamic list = data['data'];

				if (list is List) {
					return list
						.map((item) => Contract.fromJson(item as Map<String, dynamic>))
						.toList();
				}
			}
		
			throw Exception('Unexpected response format in status 200');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	@override
	Future<Contract> getMyContractByHashId(String contractHashId) async {
		final dynamic response = await _client.get(
			'$_urlContractsMe$contractHashId'
		);

		if (response.statusCode == 200) {
			final dynamic data = response.data;

			if (data is Map<String, dynamic> &&
				data.containsKey('data') && 
				data['data'] is Map<String, dynamic>
			) {
				return Contract.fromJson(data['data'] as Map<String, dynamic>);
			}

			throw Exception('Unexpected response format in status 200');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	@override
	Future<Contract> setContractCard({
		required String contractHash,
		required String cardId
	}) async {
		final dynamic response = await _client.patch(
			'$_urlContractCard$contractHash/card',
			data: { 'card_id': cardId }
		);

		final int code = response.statusCode ?? 0;
		if (code == 200 || code == 201) {
			final dynamic data = response.data;

			if (data is Map<String, dynamic> &&
				data.containsKey('data') && 
				data['data'] is Map<String, dynamic>
			) {
				return Contract.fromJson(data['data'] as Map<String, dynamic>);
			}

			throw Exception('Unexpected response format in status $code');
		}

		final String errorMessage = ErrorMapper.getErrorMessage(
			response.data,
			code
		);

		throw Exception(errorMessage);
	}
	
	@override
	Future<List<Contract>> getMyContractsList() async {
		final dynamic response = await _client.get(
			_urlContractsMe
		);

		if (response.statusCode == 200) {
			final dynamic data = response.data;

			if (data is Map<String, dynamic> && data.containsKey('data')) {
				final dynamic list = data['data'];

				if (list is List) {
					return list
						.map((item) => Contract.fromJson(item as Map<String, dynamic>))
						.toList();
				}
			}
		
			throw Exception('Unexpected response format in status 200');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	@override
	Future<List<ContractProduct>> getContractProducts(String contractHashId) async {
		final dynamic response = await _client.get(
			'$_urlContractProducts$contractHashId/products'
		);

		if (response.statusCode == 200) {
			final dynamic data = response.data;

			if (data is Map<String, dynamic> && data.containsKey('data')) {
				final dynamic list = data['data'];

				if (list is List) {
					return list
							.map(
								(item) => ContractProduct.fromJson(
									item as Map<String, dynamic>?,
								),
							)
							.toList();
				}
			}

			throw Exception('Unexpected response format in status 200');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}
}
