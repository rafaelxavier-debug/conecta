// ignore_for_file: unused_field, unused_element
import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/repositories/service_type_repository.dart';

class ServiceTypeRepositoryImpl implements ServiceTypeRepository {
	static const String _urlServiceTypes = 'v1/service-types';

	final DioApiClient _client;

	ServiceTypeRepositoryImpl(this._client);

	@override
	Future<List<ServiceType>> getServiceTypes() async {
		// Categorias de serviço são uma lista fixa por design: a categoria escolhida
		// vai como metadado no agendamento (não há endpoint de categorias na API de
		// oficina). O pequeno delay preserva o skeleton da UI.
		await Future<void>.delayed(const Duration(seconds: 1));

		return const [
			ServiceType(id: 1, name: 'Revisão', iconCode: 'build'),
			ServiceType(id: 2, name: 'Conserto/Mecânica', iconCode: 'handyman'),
			ServiceType(id: 3, name: 'Garantia', iconCode: 'verified'),
			ServiceType(id: 4, name: 'Outros', iconCode: 'more_horiz', isOther: true)
		];
	}

	@override
	Future<List<ServiceType>> getOtherServiceTypes() async {
		// Lista fixa por design (ver getServiceTypes): a categoria vai como metadado
		// no agendamento, sem endpoint dedicado.
		await Future<void>.delayed(const Duration(seconds: 1));

		return const [
			ServiceType(id: 5, name: 'Revisão', iconCode: ''),
			ServiceType(id: 6, name: 'Conserto/Mecânica', iconCode: ''),
			ServiceType(id: 7, name: 'Garantia', iconCode: ''),
			ServiceType(id: 8, name: 'Recall', iconCode: ''),
			ServiceType(id: 9, name: 'Funilaria e Pintura', iconCode: ''),
			ServiceType(id: 10, name: 'Acessórios', iconCode: ''),
			ServiceType(id: 11, name: 'Retorno/Avaliação', iconCode: '')
		];
	}

	List<ServiceType> _parseServiceTypes(dynamic data) {
		if (data is Map<String, dynamic> && data.containsKey('data')) {
			final list = data['data'];

			if (list is List) {
				return list
					.map((item) => ServiceType.fromJson(item as Map<String, dynamic>))
					.toList();
			}
		}

		throw Exception('Unexpected response format');
	}
}
