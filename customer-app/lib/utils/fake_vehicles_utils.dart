import 'package:aride/domain/entities/vehicle.dart';

class FakeVehiclesUtils {
	static List<Vehicle> generate(int count) {
		return List.generate(
			count,
			(i) => Vehicle()
		);
	}
}
