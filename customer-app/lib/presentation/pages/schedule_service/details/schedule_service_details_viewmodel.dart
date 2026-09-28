import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/usecases/vehicle/get_vehicles_list_usecase.dart';

class ScheduleServiceDetailsViewModel extends FutureViewModel<void> {
	final GetVehiclesListUseCase _getVehiclesListUseCase =
		getIt<GetVehiclesListUseCase>();

	final ServiceType serviceType;

	ScheduleServiceDetailsViewModel({required this.serviceType});

	final ReactiveValue<List<Vehicle>> _vehicles = ReactiveValue<List<Vehicle>>(
		[]
	);
	ReactiveValue<List<Vehicle>> get vehicles => _vehicles;

	final ReactiveValue<Vehicle?> _selectedVehicle = ReactiveValue<Vehicle?>(
		null
	);
	ReactiveValue<Vehicle?> get selectedVehicle => _selectedVehicle;

	final TextEditingController _kmController = TextEditingController();
	TextEditingController get kmController => _kmController;

	final TextEditingController _observationsController = TextEditingController();
	TextEditingController get observationsController => _observationsController;

	void selectVehicle(Vehicle? vehicle) {
		_selectedVehicle.value = vehicle;
		notifyListeners();
	}

	@override
	Future<void> futureToRun() async {
		final Either<Failure, List<Vehicle>> result = await _getVehiclesListUseCase
			.run(const NoParams());
		result.fold((failure) {}, (list) {
			_vehicles.value = list;
			notifyListeners();
		});
	}

	@override
	void dispose() {
		_kmController.dispose();
		_observationsController.dispose();
		super.dispose();
	}
}
