import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failures/convert_failure.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';
import 'package:aride/presentation/models/update_vehicle_data.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/domain/usecases/equipment/get_equipment_types_usecase.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_models_usecase.dart';
import 'package:aride/domain/usecases/vehicle/update_vehicle_usecase.dart';

import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/year_utils.dart';
import 'package:aride/utils/noop.dart';

class UpdateVehicleViewModel extends FutureViewModel<void> {
  final GetEquipmentTypesUseCase _getEquipmentTypesUseCase;
  final GetEquipmentModelsUseCase _getEquipmentModelsUseCase;
  final UpdateVehicleUseCase _updateVehicleDataUseCase;

  final TextEditingController _chassiController = TextEditingController();
  TextEditingController get chassiController => _chassiController;

  final TextEditingController _valueController = TextEditingController();
  TextEditingController get valueController => _valueController;

  final TextEditingController _batteryModelController = TextEditingController();
  TextEditingController get batteryModelController => _batteryModelController;

  final TextEditingController _batterySerialNumberController =
      TextEditingController();
  TextEditingController get batterySerialNumberController =>
      _batterySerialNumberController;

  final TextEditingController _nameController = TextEditingController();
  TextEditingController get nameController => _nameController;

  final ReactiveValue<EquipmentType?> _selectedType =
      ReactiveValue<EquipmentType?>(null);
  ReactiveValue<EquipmentType?> get selectedType => _selectedType;

  final ReactiveValue<EquipmentModel?> _selectedModel =
      ReactiveValue<EquipmentModel?>(null);
  ReactiveValue<EquipmentModel?> get selectedModel => _selectedModel;

  final ReactiveValue<String?> _selectedYearOfManufacture =
      ReactiveValue<String?>(null);
  ReactiveValue<String?> get selectedYearOfManufacture =>
      _selectedYearOfManufacture;

  final ReactiveValue<List<String>> _yearsOfManufacture =
      ReactiveValue<List<String>>([]);
  ReactiveValue<List<String>> get yearsOfManufacture => _yearsOfManufacture;

  final ReactiveValue<double> _progress = ReactiveValue<double>(0.0);
  ReactiveValue<double> get progress => _progress;

  final ReactiveValue<AppState<UpdateVehicleData>> _pageState =
      ReactiveValue<AppState<UpdateVehicleData>>(AppState.initial());
  ReactiveValue<AppState<UpdateVehicleData>> get pageState => _pageState;

  final ReactiveValue<AppState<Unit>> _updateState =
      ReactiveValue<AppState<Unit>>(AppState.initial());
  ReactiveValue<AppState<Unit>> get updateState => _updateState;

  Vehicle? _selectedVehicle;

  List<EquipmentType> _equipmentTypes = List.empty();
  List<EquipmentModel> _equipmentModels = List.empty();

  UpdateVehicleViewModel({
    required GetEquipmentTypesUseCase getEquipmentTypesUseCase,
    required GetEquipmentModelsUseCase getEquipmentModelsUseCase,
    required UpdateVehicleUseCase updateVehicleDataUseCase,
  }) : _getEquipmentTypesUseCase = getEquipmentTypesUseCase,
       _getEquipmentModelsUseCase = getEquipmentModelsUseCase,
       _updateVehicleDataUseCase = updateVehicleDataUseCase;

  @override
  Future<void> futureToRun() async {
    _yearsOfManufacture.value = YearUtils.getYearsList();

    await _fetchEquipmentTypes();
  }

  Future<void> _fetchEquipmentTypes() async {
    _pageState.value = AppState.loading();

    final Either<Failure, List<EquipmentType>> result = await runBusyFuture(
      _getEquipmentTypesUseCase.run(NoParams()),
    );

    result.fold(
      (failure) {
        _pageState.value = AppState.error(failure);
      },
      (types) {
        _equipmentTypes = types;

        _dealFetchSuccess();
      },
    );
  }

  void _dealFetchSuccess() {
    final UpdateVehicleData data = UpdateVehicleData(
      equipmentTypes: _equipmentTypes,
      equipmentModels: _equipmentModels,
    );
    _pageState.value = AppState.success(data);
  }

  void fillVehicleData(Vehicle vehicle) {
    if (_selectedVehicle?.vehicleId == vehicle.vehicleId) return;

    _selectedVehicle = vehicle;

    _chassiController.text = vehicle.chassiNumber;
    _valueController.text = CurrencyUtils.toCurrency(
      vehicle.price,
    );
    _batteryModelController.text = vehicle.batteryModel;
    _batterySerialNumberController.text = vehicle.batterySerialNumber;
    _nameController.text = vehicle.name;

    _selectedYearOfManufacture.value = vehicle.yearOfManufacture.toString();

    _selectEquipmentTypeById(vehicle.equipmentTypeId);
    notifyListeners();
  }

  void _selectEquipmentTypeById(int id) {
    try {
      final EquipmentType equipmentType = _equipmentTypes.firstWhere(
        (element) => element.id == id,
      );

      setEquipmentType(equipmentType);
    } catch (e) {
      doNothing();
    }
  }

  void setEquipmentType(EquipmentType? value) {
    _selectedType.value = value;
    _selectedModel.value = null;

    _fetchEquipmentModels();
    notifyListeners();
  }

  Future<void> _fetchEquipmentModels() async {
    final int typeId = _selectedType.value?.id ?? 0;
    final EquipmentModelsParams params = EquipmentModelsParams(typeId: typeId);
    final Either<Failure, List<EquipmentModel>> result = await runBusyFuture(
      _getEquipmentModelsUseCase.run(params),
    );

    result.fold(
      (failure) {
        _pageState.value = AppState.error(failure);
      },
      (types) {
        _equipmentModels = types;

        if (_selectedVehicle != null) {
          _selectEquipmentModelByName(_selectedVehicle!.modelName);
        }
        _dealFetchSuccess();
      },
    );
  }

  void _selectEquipmentModelByName(String model) {
    try {
      final EquipmentModel equipmentModel = _equipmentModels.firstWhere(
        (element) => element.name == model,
      );

      setEquipmentModel(equipmentModel);
    } catch (e) {
      doNothing();
    }
  }

  void setEquipmentModel(EquipmentModel? value) {
    _selectedModel.value = value;

    notifyListeners();
  }

  void setYearOfManufacture(String? value) {
    _selectedYearOfManufacture.value = value;

    notifyListeners();
  }

  Future<void> update() async {
    _updateState.value = AppState.loading();

    try {
      final UpdateVehicleParams params = _getUpdateParams();
      final Either<Failure, Unit> result = await runBusyFuture(
        _updateVehicleDataUseCase.run(params),
      );

      result.fold(
        (failure) => _updateState.value = AppState.error(failure),
        (response) => _updateState.value = AppState.success(response),
      );
    } catch (error) {
      final Failure failure = ErrorHandler.handle(error);

      _updateState.value = AppState.error(failure);
    }
  }

  UpdateVehicleParams _getUpdateParams() {
    try {
      final double price = _valueController.text.toCurrencyDouble();
      final String modelId = (_selectedModel.value?.id).orEmpty(),
          chassiNumber = _chassiController.text.trim(),
          yearOfManufactureString =
              _selectedYearOfManufacture.value.orEmpty().trim(),
          batteryModel = _batteryModelController.text.trim(),
          batterySerialNumber = _batterySerialNumberController.text.trim(),
          name = _nameController.text.trim();
      final int typeId = _selectedType.value?.id ?? 0,
          yearOfManufacture = int.parse(yearOfManufactureString);

      return UpdateVehicleParams(
        typeId: typeId,
        yearOfManufacture: yearOfManufacture,
        price: price,
        vehicleId: _selectedVehicle?.vehicleId ?? '',
        modelId: modelId,
        chassiNumber: chassiNumber,
        batteryModel: batteryModel,
        batterySerialNumber: batterySerialNumber,
        name: name,
      );
    } catch (error) {
      throw ConvertFailure();
    }
  }

  @override
  void dispose() {
    _chassiController.dispose();
    _valueController.dispose();
    _batteryModelController.dispose();
    _batterySerialNumberController.dispose();
    _nameController.dispose();
    super.dispose();
  }
}
