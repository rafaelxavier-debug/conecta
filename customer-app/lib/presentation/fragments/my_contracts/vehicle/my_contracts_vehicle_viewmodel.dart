import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/app/service/vehicles_service.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/usecases/get_my_contracts_list_by_vehicle_usecase.dart';
import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/usecases/get_benefits_list_usecase.dart';

import 'package:aride/presentation/models/my_contracts_data.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/core/errors/failure.dart';

class MyContractsVehicleViewModel extends FutureViewModel<void> {
	final GetMyContractsListByVehicleUseCase _getMyContractsListByVehicleUsecase =
		getIt<GetMyContractsListByVehicleUseCase>();
	final GetBenefitsListUseCase _getBenefitsListUseCase =
		getIt<GetBenefitsListUseCase>();
	final VehiclesService _vehiclesService = getIt<VehiclesService>();

	final ReactiveValue<AppState<MyContractsData>> _myContractsState =
		ReactiveValue<AppState<MyContractsData>>(AppState.initial());
	ReactiveValue<AppState<MyContractsData>> get myContractsState =>
		_myContractsState;

	final Vehicle vehicle;

	List<Vehicle> get allVehicles => _vehiclesService.vehicles.isNotEmpty ?
		_vehiclesService.vehicles :
		[vehicle];

	List<Contract> _contracts = List.empty();
	List<Benefits> _benefits = List.empty();

	MyContractsVehicleViewModel({required this.vehicle});

	@override
	Future<void> futureToRun() async {
		_myContractsState.value = AppState.loading();

		final bool hasContractsSuccess = await _fetchMyContracts(),
			hasBenefitsSuccess = await _fetchBenefits();

		if (!hasContractsSuccess && !hasBenefitsSuccess) return;

		_dealData();
	}

	Future<bool> _fetchMyContracts() async {
		final GetMyContractsListByVehicleParams params =
			GetMyContractsListByVehicleParams(serialNumber: vehicle.serialNumber);
		final Either<Failure, List<Contract>> result = await runBusyFuture(
			_getMyContractsListByVehicleUsecase.run(params)
		);

		return result.fold(
			(failure) {
				_myContractsState.value = AppState.error(failure);

				return false;
			},
			(contracts) {
				_contracts = contracts;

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
			vehicles: [],
			benefits: _benefits,
			contracts: _contracts
		);

		_myContractsState.value = AppState.success(data);
	}
}
