import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/service/vehicles_service.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/usecases/get_my_contracts_list_usecase.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_models_usecase.dart';
import 'package:aride/domain/usecases/vehicle/get_vehicles_list_usecase.dart';
import 'package:aride/domain/usecases/get_benefits_list_usecase.dart';
import 'package:aride/domain/usecases/vehicle/delete_vehicle_usecase.dart';

import 'package:aride/presentation/models/start_data.dart';

class StartViewModel extends FutureViewModel<void> {
	final bool isAride;

	final GetVehiclesListUseCase _getVehiclesListUseCase = getIt<GetVehiclesListUseCase>();
	final GetEquipmentModelsUseCase _getEquipmentModelsUseCase = getIt<GetEquipmentModelsUseCase>();
	final GetBenefitsListUseCase _getBenefitsListUseCase = getIt<GetBenefitsListUseCase>();
	final DeleteVehicleUseCase _deleteVehicleUseCase = getIt<DeleteVehicleUseCase>();
	final GetMyContractsListUseCase _getMyContractsListUseCase = getIt<GetMyContractsListUseCase>();
	final VehiclesService _vehiclesService = getIt<VehiclesService>();

	final ReactiveValue<AppState<Unit>> _deleteState = ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get deleteState => _deleteState;

	final ReactiveValue<AppState<StartData>> _pageState = ReactiveValue<AppState<StartData>>(AppState.initial());
	ReactiveValue<AppState<StartData>> get pageState => _pageState;

	List<Vehicle> _vehicles = List.empty();
	List<EquipmentModel> _equipmentModels = List.empty();
	List<Benefits> _benefits = List.empty();
	List<Contract> _contracts = List.empty();

	StartViewModel({required this.isAride});

	@override
	Future<void> futureToRun() async {
		_pageState.value = AppState.loading();

		final List<bool> results = await Future.wait(
			isAride ? _loadAride() : _loadMotochefe()
		);

		if (!results.any((hasSuccess) => hasSuccess)) return;

		_dealPageData();
	}

	List<Future<bool>> _loadAride() => [
		_runRequest(
			_getMyContractsListUseCase.run(NoParams()),
			(data) => _contracts = data
		),
		_runRequest(
			_getBenefitsListUseCase.run(NoParams()),
			(data) => _benefits = data
		)
	];

	List<Future<bool>> _loadMotochefe() => [
		_runRequest(
			_getVehiclesListUseCase.run(NoParams()),
			(data) => _vehicles = data
		),
		_runRequest(
			_getEquipmentModelsUseCase.run(EquipmentModelsParams(typeId: null)),
			(data) => _equipmentModels = data
		),
		_runRequest(
			_getBenefitsListUseCase.run(NoParams()),
			(data) => _benefits = data
		)
	];

	Future<bool> _runRequest<T>(
		Future<Either<Failure, T>> future,
		void Function(T data) onSuccess
	) async {
		final result = await future;

		return result.fold(
			(failure) {
				_pageState.value = AppState.error(failure);

				return false;
			},
			(data) {
				onSuccess(data);

				return true;
			}
		);
	}

	void _dealPageData() {
		final StartData data = StartData(
			vehicles: _vehicles,
			equipmentModels: _equipmentModels,
			benefits: _benefits,
			contracts: _contracts
		);

		_pageState.value = AppState.success(data);
		_vehiclesService.setVehicles(_vehicles);

		notifyListeners();
	}

	Future<void> deleteVehicle(String vehicleId) async {
		_pageState.value = AppState.loading();
		_deleteState.value = AppState.loading();

		try {
			final DeleteVehicleParams params = DeleteVehicleParams(
				vehicleId: vehicleId
			);
			final Either<Failure, Unit> result = await runBusyFuture(
				_deleteVehicleUseCase.run(params)
			);

			result.fold(
				(failure) {
					_deleteState.value = AppState.error(failure);

					_dealPageData();
				},
				(response) {
					_deleteState.value = AppState.success(response);

					_dealDeleteSuccess();
				}
			);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);
			_deleteState.value = AppState.error(failure);

			_dealPageData();
		}
	}

	Future<void> _dealDeleteSuccess() async {
		_pageState.value = AppState.loading();

		final List<bool> results = await Future.wait([
			_runRequest(
				_getVehiclesListUseCase.run(NoParams()),
				(data) => _vehicles = data
			)
		]);

		if (!results.any((hasSuccess) => hasSuccess)) return;

		_dealPageData();
	}
}
