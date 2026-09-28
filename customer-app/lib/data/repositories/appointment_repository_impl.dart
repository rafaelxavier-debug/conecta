import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/schedule_service_request.dart';
import 'package:aride/domain/entities/service_appointment.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
	static const String _urlAppointments = 'v1/app/agendamentos',
		_statusCanceled = 'cancelado',
		_rescheduleAccept = 'aceitar',
		_rescheduleRefuse = 'recusar';

	final DioApiClient _client;

	AppointmentRepositoryImpl(this._client);

	@override
	Future<List<AvailableSlot>> getAvailableSlots({
		required Store store,
		required DateTime date
	}) async {
		final response = await _client.get(
			'v1/app/lojas/${store.id}/horarios',
			query: { 'data': _formatDate(date) },
			skipAuthCheck: true
		);

		if (response.statusCode == 200 && response.data.containsKey('data')) {
			final slots = response.data['data']['horarios'];

			if (slots is List) {
				return slots
					.map((item) => _mapSlot(item as Map<String, dynamic>))
					.toList();
			}

			throw Exception('Unexpected response format');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	String _formatDate(DateTime date) {
		String two(int value) => value.toString().padLeft(2, '0');

		return '${date.year}-${two(date.month)}-${two(date.day)}';
	}

	AvailableSlot _mapSlot(Map<String, dynamic> json) {
		final String dateTime = json['data_hora'] as String? ?? '';

		return AvailableSlot(
			time: dateTime.length >= 16 ? dateTime.substring(11, 16) : '',
			dateTime: dateTime,
			available: json['disponivel'] as bool? ?? true
		);
	}

	@override
	Future<void> submitScheduleService({
		required ScheduleServiceRequest request
	}) async {
		await _client.post(_urlAppointments, data: request.toJson(), skipAuthCheck: true);
	}

	@override
	Future<List<ServiceAppointment>> getAppointments() async {
		final response = await _client.get(_urlAppointments);

		if (response.statusCode == 200 && response.data.containsKey('data')) {
			final dynamic list = response.data['data'];

			if (list is List) {
				return list
					.whereType<Map<String, dynamic>>()
					.map(ServiceAppointment.fromJson)
					.toList();
			}

			throw Exception('Unexpected response format');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	@override
	Future<void> cancelAppointment(String appointmentId) async {
		await _client.patch(
			'$_urlAppointments/$appointmentId',
			data: <String, dynamic>{ 'status': _statusCanceled }
		);
	}

	@override
	Future<void> respondReschedule({
		required String appointmentId,
		required bool accept
	}) async {
		await _client.patch(
			'$_urlAppointments/$appointmentId',
			data: <String, dynamic>{
				'reagendamento': accept ? _rescheduleAccept : _rescheduleRefuse
			}
		);
	}
}
