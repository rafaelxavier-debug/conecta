import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';
import 'package:aride/domain/repositories/equipment_models_repository.dart';

class EquipmentModelsRepositoryImpl implements EquipmentModelsRepository {
	static const String _urlEquipmentModels = 'v2/equipment-models';

	final DioApiClient _client;	
	final String _manufacturerId;

	EquipmentModelsRepositoryImpl(this._client, this._manufacturerId);

	@override
	List<EquipmentType> getTypes() {
		return const [
			EquipmentType(id: 1, labelKey: 'registerVehicleTypeBicycle'),
			EquipmentType(id: 2, labelKey: 'registerVehicleTypeEBike'),
			EquipmentType(id: 3, labelKey: 'registerVehicleTypeSelfPropelled'),
			EquipmentType(id: 4, labelKey: 'registerVehicleTypeMoped')
		];
	}

	@override
	Future<List<EquipmentModel>> getModels(int? typeId) async {
		final response = await _client.get(
			_urlEquipmentModels,
			query: {
				'manufacturer_id': _manufacturerId,
				if (typeId != null) 'equipment_type_id': typeId
			}
		);
		if (response.statusCode == 200) {
			final data = response.data;

			if (data.containsKey('data')) {
				final list = data['data'];

				if (list is List) {
					return list
						.map((item) => EquipmentModel.fromMap(item as Map<String, dynamic>))
						.toList();
				}

				throw Exception('Unexpected response format');
			}

			return List.empty();
		}

		throw Exception('Invalid response from server');
	}
}
