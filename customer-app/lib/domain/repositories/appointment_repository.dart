import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/schedule_service_request.dart';
import 'package:aride/domain/entities/service_appointment.dart';
import 'package:aride/domain/entities/store.dart';

abstract class AppointmentRepository {
	Future<List<AvailableSlot>> getAvailableSlots({
		required Store store,
		required DateTime date
	});

	Future<void> submitScheduleService({
		required ScheduleServiceRequest request
	});

	Future<List<ServiceAppointment>> getAppointments();

	Future<void> cancelAppointment(String appointmentId);

	Future<void> respondReschedule({
		required String appointmentId,
		required bool accept
	});
}
