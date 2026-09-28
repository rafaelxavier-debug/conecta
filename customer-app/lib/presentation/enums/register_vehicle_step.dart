enum RegisterVehicleStep {
	vehicleType,
	purchaseData,
	vehicleDetails,
	battery,
	name,
	terms
}

extension RegisterVehicleStepExtension on RegisterVehicleStep {
	int get progressIndex {
		switch (this) {
			case RegisterVehicleStep.vehicleType:
				return 1;
			case RegisterVehicleStep.purchaseData:
				return 2;
			case RegisterVehicleStep.vehicleDetails:
				return 3;
			case RegisterVehicleStep.battery:
				return 4;
			case RegisterVehicleStep.name:
				return 5;
			case RegisterVehicleStep.terms:
				return 6;
		}
	}
}
