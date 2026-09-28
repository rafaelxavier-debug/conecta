import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/vehicle.dart';

class ScheduleServiceRequest {
	final ServiceType serviceType;
	final Store store;
	final DateTime date;
	final AvailableSlot slot;
	final Vehicle vehicle;
	final String km;
	final String observations;
	final String customerName;
	final bool notifyByWhatsapp;
	final bool notifyByEmail;
	final String phone;
	final String email;

	const ScheduleServiceRequest({
		required this.serviceType,
		required this.store,
		required this.date,
		required this.slot,
		required this.vehicle,
		required this.km,
		required this.observations,
		required this.customerName,
		required this.notifyByWhatsapp,
		required this.notifyByEmail,
		required this.phone,
		required this.email
	});

	// Contrato da nossa API de oficina (POST /v1/app/agendamentos).
	Map<String, dynamic> toJson() {
		final int? km = int.tryParse(this.km.replaceAll(RegExp(r'[^0-9]'), ''));

		return {
			'loja_id': store.id,
			'data_hora': slot.dateTime,
			'categoria': serviceType.name,
			'observacoes': observations,
			'cliente': {
				'nome': customerName,
				'email': email,
				'whatsapp': phone
			},
			'veiculo': {
				'external_ref': vehicle.vehicleId,
				'marca': 'MotoChefe',
				'modelo': vehicle.modelName,
				'placa': vehicle.licensePlate,
				'km': km
			},
			'confirmacao': {
				'canal': notifyByWhatsapp ? 'whatsapp' : 'email',
				'consentimento': notifyByWhatsapp || notifyByEmail
			}
		};
	}
}
