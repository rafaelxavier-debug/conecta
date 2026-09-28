import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/presentation/models/my_contracts_data.dart';
import 'package:aride/domain/usecases/get_benefits_list_usecase.dart';
import 'package:aride/domain/usecases/vehicle/get_vehicles_list_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';

class MyContractsViewModel extends FutureViewModel<void> {
	final GetVehiclesListUseCase _getVehiclesListUseCase;
	final GetBenefitsListUseCase _getBenefitsListUseCase;

	final ReactiveValue<AppState<MyContractsData>> _myContractsState =
		ReactiveValue<AppState<MyContractsData>>(AppState.initial());
	ReactiveValue<AppState<MyContractsData>> get myContractsState =>
		_myContractsState;

	List<Vehicle> _vehicles = List.empty();
	List<Benefits> _benefits = List.empty();

	MyContractsViewModel({
		required GetVehiclesListUseCase getVehiclesListUseCase,
		required GetBenefitsListUseCase getBenefitsListUseCase
	}) : _getVehiclesListUseCase = getVehiclesListUseCase,
		_getBenefitsListUseCase = getBenefitsListUseCase;

	@override
	Future<void> futureToRun() async {
		_myContractsState.value = AppState.loading();

		final bool hasVehiclesSuccess = await _fetchVehicles(),
			hasBenefitsSuccess = await _fetchBenefits();

		if (!hasVehiclesSuccess && !hasBenefitsSuccess) return;

		_dealData();
	}

	Future<bool> _fetchVehicles() async {
		final Either<Failure, List<Vehicle>> result = await runBusyFuture(
			_getVehiclesListUseCase.run(NoParams())
		);

		return result.fold(
			(failure) {
				_myContractsState.value = AppState.error(failure);

				return false;
			},
			(vehicles) {
				_vehicles = vehicles;

				return true;
			}
		);
	}

	Future<bool> _fetchBenefits() async {
		final Either<Failure, List<Benefits>> result = await runBusyFuture(
			_getBenefitsListUseCase.run(NoParams())
		);

		return result.fold(
			(failure) {
				_myContractsState.value = AppState.error(failure);

				return false;
			},
			(benefits) {
				_benefits = benefits;

				return true;
			}
		);
	}

	void _dealData() {
		final MyContractsData data = MyContractsData(
			vehicles: _vehicles,
			benefits: _benefits,
			contracts: []
		);

		_myContractsState.value = AppState.success(data);
	}
}
