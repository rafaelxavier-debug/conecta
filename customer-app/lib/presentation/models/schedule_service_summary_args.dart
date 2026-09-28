import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/vehicle.dart';

class ScheduleServiceSummaryArgs {
	final ServiceType serviceType;
	final Store store;
	final DateTime date;
	final AvailableSlot slot;
	final Vehicle vehicle;
	final String km, observations, customerName, phone, email;

	const ScheduleServiceSummaryArgs({
		required this.serviceType,
		required this.store,
		required this.date,
		required this.slot,
		required this.vehicle,
		required this.km,
		required this.observations,
		required this.customerName,
		required this.phone,
		required this.email
	});
}
