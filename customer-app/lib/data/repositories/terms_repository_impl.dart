import 'package:dartz/dartz.dart';

import 'package:aride/core/extensions/error_data_extension.dart';

import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/term_of_use.dart';
import 'package:aride/domain/entities/term.dart';
import 'package:aride/domain/repositories/terms_repository.dart';

class TermsRepositoryImpl implements TermsRepository {
	static const String _urlVehiclesTerm = 'v2/OrganizationTermsOfUse',
		_urlUserTerm = 'v2/OrganizationTermsOfUse/General',
		_urlGeneralTerm = 'v2/OrganizationTermsOfUse/general',
		_urlAcceptanceStatus = 'v2/OrganizationTermsOfUse/acceptance/status',
		_urlAcceptTerm = 'v2/OrganizationTermsOfUse/accept';

	final DioApiClient _client;

	TermsRepositoryImpl(this._client);

	@override
	Future<List<Term>> getOrganizationTerms(int equipmentType) async {
		final response = await _client.get(
			_urlVehiclesTerm,
			query: {
				'equipmentType': equipmentType
			}
		);

		if (response.statusCode == 200) {
			final data = response.data;

			if (data is List) {
				return data.map((item) => Term.fromMap(item)).toList();
			} 

			if (data.containsKey('data')) {
				final list = data['data'] as List;

				return list.map((item) => Term.fromMap(item)).toList();
			}
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<List<TermOfUser>> getUserTerms() async {
		final response = await _client.get(_urlUserTerm);

		if (response.statusCode == 200) {
			final data = response.data;

			if (data is List) {
				return data.map((item) => TermOfUser.fromMap(item)).toList();
			} 

			if (data.containsKey('data')) {
				final list = data['data'] as List;

				return list.map((item) => TermOfUser.fromMap(item)).toList();
			}
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<TermOfUser> getGeneralTerm() async {
		final response = await _client.get(_urlGeneralTerm);
		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			return TermOfUser.fromMap(data['data']);
		}

		if (data.containsKey('errors')) {
			final ({ String code, String message }) error = data.getErrorData;
			throw Exception('Error loading general term:: ${error.message}');
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<bool> checkAcceptance(int termId, int version) async {
		final response = await _client.get(
			_urlAcceptanceStatus,
			query: {
				'termId': termId,
				'version': version
			}
		);

		final data = response.data;

		if (data is bool) {
			return data;
		}

		if (data is Map<String, dynamic> && data.containsKey('data')) {
			return data['data']['hasAccepted'] as bool;
		}

		if (data is Map<String, dynamic> && data.containsKey('errors')) {
			throw Exception('Error check acceptance general term');
		}

		throw Exception('Invalid response format for acceptance status');
	}

	@override
	Future<Unit> acceptTerm(int termId) async {
		final response = await _client.post(
			_urlAcceptTerm,
			data: {
				'termId': termId,
				'vehicleId': null,
				'clientDocHash': null
			}
		);

		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			return unit;
		}

		if (data.containsKey('errors')) {
			throw Exception('Error accept term of use: ${data['errors']}');
		}

		throw Exception('Invalid response from server');
	}
}
