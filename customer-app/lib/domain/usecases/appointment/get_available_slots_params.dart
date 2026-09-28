import 'package:aride/domain/entities/store.dart';

class GetAvailableSlotsParams {
	final Store store;
	final DateTime date;

	const GetAvailableSlotsParams({
		required this.store,
		required this.date
	});
}
