import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_filex/open_filex.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failures/convert_failure.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';
import 'package:aride/domain/entities/invoice_store_data.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/term.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_types_usecase.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_models_usecase.dart';
import 'package:aride/domain/usecases/vehicle/register_vehicle_usecase.dart';
import 'package:aride/domain/usecases/vehicle/read_invoice_usecase.dart';
import 'package:aride/domain/usecases/get_store_list_usecase.dart';
import 'package:aride/domain/usecases/term/get_terms_usecase.dart';

import 'package:aride/presentation/enums/register_vehicle_step.dart';
import 'package:aride/presentation/models/register_vehicle_data.dart';
import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/year_utils.dart';

class RegisterVehicleViewModel extends FutureViewModel<void> {
	final GetEquipmentTypesUseCase _getEquipmentTypesUseCase =
			getIt<GetEquipmentTypesUseCase>();
	final GetEquipmentModelsUseCase _getEquipmentModelsUseCase =
			getIt<GetEquipmentModelsUseCase>();
	final RegisterVehicleUseCase _registerVehicleUseCase =
			getIt<RegisterVehicleUseCase>();
	final ReadInvoiceUseCase _readInvoiceUseCase = getIt<ReadInvoiceUseCase>();
	final GetStoreListUseCase _getStoreListUseCase = getIt<GetStoreListUseCase>();
	final GetTermsUseCase _getTermsUseCase = getIt<GetTermsUseCase>();
	final ImagePicker _imagePicker = ImagePicker();

	final TextEditingController purchaseDateController = TextEditingController();
	final TextEditingController purchaseCnpjController = TextEditingController();
	final TextEditingController valueController = TextEditingController();
	final TextEditingController chassiController = TextEditingController();
	final TextEditingController batteryModelController = TextEditingController();
	final TextEditingController batterySerialNumberController = TextEditingController();
	final TextEditingController nameController = TextEditingController();

	final ReactiveValue<RegisterVehicleStep> _currentStep =
			ReactiveValue<RegisterVehicleStep>(RegisterVehicleStep.vehicleType);
	ReactiveValue<RegisterVehicleStep> get currentStep => _currentStep;

	final ReactiveValue<AppState<RegisterVehicleData>> _pageState =
			ReactiveValue<AppState<RegisterVehicleData>>(AppState.initial());
	ReactiveValue<AppState<RegisterVehicleData>> get pageState => _pageState;

	final ReactiveValue<AppState<Unit>> _registerState =
			ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get registerState => _registerState;

	final ReactiveValue<bool> _showInfoScreen = ReactiveValue<bool>(true);
	ReactiveValue<bool> get showInfoScreen => _showInfoScreen;

	final ReactiveValue<bool> _isNewVehicle = ReactiveValue<bool>(true);
	ReactiveValue<bool> get isNewVehicle => _isNewVehicle;

	final ReactiveValue<bool> _hasInvoice = ReactiveValue<bool>(true);
	ReactiveValue<bool> get hasInvoice => _hasInvoice;

	final ReactiveValue<bool> _isReadingDocument = ReactiveValue<bool>(false);
	ReactiveValue<bool> get isReadingDocument => _isReadingDocument;

	final ReactiveValue<String?> _invoiceFilePath = ReactiveValue<String?>(null);
	ReactiveValue<String?> get invoiceFilePath => _invoiceFilePath;

	final ReactiveValue<bool> _invoiceOcrFailed = ReactiveValue<bool>(false);
	ReactiveValue<bool> get invoiceOcrFailed => _invoiceOcrFailed;

	final ReactiveValue<bool> _cameraPermissionDenied = ReactiveValue<bool>(false);
	ReactiveValue<bool> get cameraPermissionDenied => _cameraPermissionDenied;

	final ReactiveValue<bool> _areTermsAccepted = ReactiveValue<bool>(false);
	ReactiveValue<bool> get areTermsAccepted => _areTermsAccepted;

	final ReactiveValue<List<Term>> _terms = ReactiveValue<List<Term>>([]);
	ReactiveValue<List<Term>> get terms => _terms;

	final ReactiveValue<bool> _hasTerms = ReactiveValue<bool>(true);
	ReactiveValue<bool> get hasTerms => _hasTerms;

	bool _termsLoaded = false;

	final ReactiveValue<EquipmentType?> _selectedType = ReactiveValue<EquipmentType?>(null);
	ReactiveValue<EquipmentType?> get selectedType => _selectedType;

	final ReactiveValue<EquipmentModel?> _selectedModel = ReactiveValue<EquipmentModel?>(null);
	ReactiveValue<EquipmentModel?> get selectedModel => _selectedModel;

	final ReactiveValue<String?> _selectedYear = ReactiveValue<String?>(null);
	ReactiveValue<String?> get selectedYear => _selectedYear;

	final ReactiveValue<List<String>> _years = ReactiveValue<List<String>>([]);
	ReactiveValue<List<String>> get years => _years;

	List<EquipmentType> _equipmentTypes = List.empty();
	List<EquipmentModel> _equipmentModels = List.empty();
	List<Store> _stores = List.empty();
	bool _storeLockedByInvoice = false;
	int? _pendingEquipmentModelId;
	Store? _selectedStore;
	RegisterVehicleData _registerData = const RegisterVehicleData(
		equipmentTypes: [],
		equipmentModels: []
	);

	bool get storeLockedByInvoice => _storeLockedByInvoice;

	bool get isLastStep {
		if (_currentStep.value == RegisterVehicleStep.terms) {
			return true;
		}

		if (_currentStep.value == RegisterVehicleStep.name && !_hasTerms.value) {
			return true;
		}

		return false;
	}

	bool get isButtonEnabled {
		if (_currentStep.value == RegisterVehicleStep.terms) {
			return _areTermsAccepted.value;
		}

		if (_currentStep.value == RegisterVehicleStep.vehicleType) {
			return !_hasInvoice.value || _invoiceFilePath.value != null;
		}

		return true;
	}

	int get progressStep {
		if (_showInfoScreen.value) {
			return 0;
		}

		return _currentStep.value.progressIndex;
	}

	@override
	Future<void> futureToRun() async {
		_pageState.value = AppState.loading();
		_years.value = YearUtils.getYearsList();

		final List<Either<Failure, List<Object>>> results = await Future.wait([
			_getEquipmentTypesUseCase.run(NoParams()),
			_getStoreListUseCase.run(NoParams())
		]);

		final Either<Failure, List<EquipmentType>> typesResult =
				results[0] as Either<Failure, List<EquipmentType>>;

		final Either<Failure, List<Store>> storesResult =
				results[1] as Either<Failure, List<Store>>;

		typesResult.fold(
			(failure) => _pageState.value = AppState.error(failure),
			(types) => _equipmentTypes = types
		);

		storesResult.fold(
			(failure) {
				if (!_pageState.value.isError) {
					_pageState.value = AppState.error(failure);
				}
			},
			(stores) => _stores = stores
		);

		if (!_pageState.value.isError) {
			_updatePageSuccess();
		}
	}

	Future<void> _fetchStores() async {
		final Either<Failure, List<Store>> result = await runBusyFuture(
			_getStoreListUseCase.run(NoParams())
		);

		result.fold(
			(failure) {
				_pageState.value = AppState.error(failure);
			},
			(stores) {
				_stores = stores;
				_updatePageSuccess();
			}
		);
	}

	void _updatePageSuccess() {
		_registerData = _registerData.copyWith(
			equipmentTypes: _equipmentTypes,
			equipmentModels: _equipmentModels,
			stores: _stores,
			selectedStore: _selectedStore
		);
		_pageState.value = AppState.success(_registerData);

		notifyListeners();
	}

	void startRegistration() {
		_showInfoScreen.value = false;
		notifyListeners();
	}

	Future<void> nextStep() async {
		switch (_currentStep.value) {
			case RegisterVehicleStep.vehicleType:
				await _handleVehicleTypeNext();

			case RegisterVehicleStep.purchaseData:
				_setStep(RegisterVehicleStep.vehicleDetails);

			case RegisterVehicleStep.vehicleDetails:
				_setStep(RegisterVehicleStep.battery);

			case RegisterVehicleStep.battery:
				_setStep(RegisterVehicleStep.name);

			case RegisterVehicleStep.name:
				await _handleNameNext();

			case RegisterVehicleStep.terms:
				await _register();
		}
	}

	Future<void> _handleNameNext() async {
		if (!_termsLoaded) {
			final int typeId = _selectedType.value?.id ?? 0;
			await runBusyFuture(_fetchTerms(typeId));
		}

		if (_hasTerms.value) {
			_setStep(RegisterVehicleStep.terms);
		} else {
			await _register();
		}
	}

	Future<void> _handleVehicleTypeNext() async {
		if (_stores.isEmpty) {
			await _fetchStores();
			if (_stores.isEmpty) return;
		}

		if (_hasInvoice.value && _invoiceFilePath.value != null) {
			await _readInvoice();

			return;
		}

		_setStep(RegisterVehicleStep.purchaseData);
	}

	Future<void> _readInvoice() async {
		_isReadingDocument.value = true;

		_clearInvoiceData();
		notifyListeners();

		final File file = File(_invoiceFilePath.value!);
		final Either<Failure, InvoiceStoreData> result = await runBusyFuture(
			_readInvoiceUseCase.run(ReadInvoiceParams(file: file))
		);

		result.fold(
			(failure) {
				_isReadingDocument.value = false;
				_invoiceOcrFailed.value = true;

				_updatePageSuccess();
				_setStep(RegisterVehicleStep.purchaseData);
			},
			(storeData) {
				_registerData = _registerData.copyWith(invoiceStoreData: storeData);
				purchaseCnpjController.text = storeData.cnpj;

				_tryAutoSelectStore(storeData.shoppingStoreId);

				if (storeData.issueDate.isNotEmpty) {
					purchaseDateController.text = _formatIssueDate(storeData.issueDate);
				}

				if (storeData.productValue > 0) {
					valueController.text = CurrencyUtils.toCurrency(storeData.productValue);
				}

				if (storeData.chassis.isNotEmpty) {
					chassiController.text = storeData.chassis;
				}

				if (storeData.manufactureYear > 0) {
					final String year = storeData.manufactureYear.toString();
					if (_years.value.contains(year)) {
						_selectedYear.value = year;
					}
				}

				if (storeData.equipmentTypeId > 0) {
					final Iterable<EquipmentType> typeMatches = _equipmentTypes.where(
						(t) => t.id == storeData.equipmentTypeId
					);

					if (typeMatches.isNotEmpty) {
						_pendingEquipmentModelId = storeData.equipmentModelId > 0 ?
							storeData.equipmentModelId :
							null;
						_selectedType.value = typeMatches.first;
						_selectedModel.value = null;

						unawaited(_fetchTerms(typeMatches.first.id));
						_fetchEquipmentModels();
					}
				}

				_isReadingDocument.value = false;

				_updatePageSuccess();
				_setStep(RegisterVehicleStep.purchaseData);
			}
		);
	}

	void _clearInvoiceData() {
		_registerData = _registerData.copyWith(
			clearInvoiceStoreData: true,
			clearSelectedStore: true
		);
		_selectedStore = null;
		_storeLockedByInvoice = false;
		_selectedYear.value = null;
		_pendingEquipmentModelId = null;
		_selectedType.value = null;
		_selectedModel.value = null;

		purchaseCnpjController.clear();
		purchaseDateController.clear();
		valueController.clear();
		chassiController.clear();
	}

	void setStore(Store? value) {
		if (_storeLockedByInvoice) return;

		_selectedStore = value;
		_updatePageSuccess();
	}

	bool storeFilterFn(Store store, String filter) {
		final String normalizedFilter = filter.toLowerCase();

		return store.tradeName.toLowerCase().contains(normalizedFilter) ||
				store.address.toLowerCase().contains(normalizedFilter);
	}

	void _tryAutoSelectStore(String? shoppingStoreId) {
		if (shoppingStoreId == null || shoppingStoreId.isEmpty) return;

		final Iterable<Store> matches = _stores.where(
			(s) => s.id == shoppingStoreId
		);

		if (matches.isNotEmpty) {
			_selectedStore = matches.first;
			_storeLockedByInvoice = true;
		}
	}

	void _setStep(RegisterVehicleStep step) {
		_currentStep.value = step;

		notifyListeners();
	}

	String _formatIssueDate(String rawDate) {
		try {
			final DateTime date = DateTime.parse(rawDate);

			return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
		} catch (_) {
			return rawDate;
		}
	}

	Future<void> _fetchEquipmentModels() async {
		final EquipmentModelsParams params = EquipmentModelsParams(typeId: _selectedType.value?.id ?? 0);
		final Either<Failure, List<EquipmentModel>> result = await runBusyFuture(
			_getEquipmentModelsUseCase.run(params)
		);

		result.fold(
			(failure) => _pageState.value = AppState.error(failure),
			(models) {
				_equipmentModels = models;

				if (_pendingEquipmentModelId != null) {
					final String idStr = _pendingEquipmentModelId.toString();
					_pendingEquipmentModelId = null;

					final Iterable<EquipmentModel> matches = _equipmentModels.where((m) => m.id == idStr);
					if (matches.isNotEmpty) {
						_selectedModel.value = matches.first;
					}
				}

				_updatePageSuccess();
			}
		);
	}

	Future<void> _register() async {
		_registerState.value = AppState.loading();

		try {
			final RegisterVehicleParams params = _buildRegisterParams();
			final Either<Failure, Unit> result = await runBusyFuture(_registerVehicleUseCase.run(params));

			result.fold(
				(failure) => _registerState.value = AppState.error(failure),
				(response) => _registerState.value = AppState.success(response)
			);
		} catch (error) {
			_registerState.value = AppState.error(ErrorHandler.handle(error));
		}
	}

	RegisterVehicleParams _buildRegisterParams() {
		try {
			return RegisterVehicleParams(
				typeId: _selectedType.value?.id ?? 0,
				price: valueController.text.toCurrencyDouble(),
				modelId: (_selectedModel.value?.id).orEmpty(),
				chassiNumber: chassiController.text.trim(),
				yearOfManufacture: _selectedYear.value.orEmpty().trim(),
				batteryModel: batteryModelController.text.trim(),
				batterySerialNumber: batterySerialNumberController.text.trim(),
				name: nameController.text.trim(),
				documentId: _registerData.invoiceStoreData?.documentId,
				shoppingStoreId: _selectedStore?.id
			);
		} catch (_) {
			throw ConvertFailure();
		}
	}

	bool goBack() {
		if (_showInfoScreen.value) return false;

		final RegisterVehicleStep step = _currentStep.value;
		if (step == RegisterVehicleStep.vehicleType) {
			_showInfoScreen.value = true;
			notifyListeners();

			return true;
		}

		final List<RegisterVehicleStep> steps = RegisterVehicleStep.values;
		final int idx = steps.indexOf(step);

		if (idx > 0) {
			_setStep(steps[idx - 1]);

			return true;
		}

		return false;
	}

	void setIsNewVehicle(bool value) {
		_isNewVehicle.value = value;

		if (!value && _hasInvoice.value) {
			_hasInvoice.value = false;
			_invoiceFilePath.value = null;

			_clearInvoiceData();
			_updatePageSuccess();

			return;
		}

		notifyListeners();
	}

	void toggleHasInvoice(bool value) {
		_hasInvoice.value = value;

		if (!value) {
			_clearInvoiceData();
			_updatePageSuccess();

			return;
		}

		notifyListeners();
	}

	void setType(EquipmentType? value) {
		_selectedType.value = value;
		_selectedModel.value = null;

		if (value != null) {
			unawaited(_fetchTerms(value.id));
		}

		_fetchEquipmentModels();
		notifyListeners();
	}

	Future<void> _fetchTerms(int typeId) async {
		if (typeId <= 0) return;

		_termsLoaded = false;
		final Either<Failure, List<Term>> result = await _getTermsUseCase.run(typeId);

		result.fold(
			(failure) {
				_termsLoaded = true;
				_hasTerms.value = true;
				_terms.value = [];
			},
			(termsList) {
				_termsLoaded = true;
				_terms.value = termsList;
				_hasTerms.value = termsList.isNotEmpty;
			}
		);

		notifyListeners();
	}

	void setModel(EquipmentModel? value) {
		_selectedModel.value = value;

		notifyListeners();
	}

	void setYear(String? value) {
		_selectedYear.value = value;

		notifyListeners();
	}

	void setTermsAccepted(bool value) {
		_areTermsAccepted.value = value;

		notifyListeners();
	}

	void acknowledgeInvoiceOcrFailed() {
		_invoiceOcrFailed.value = false;
	}

	void acknowledgeCameraPermissionDenied() {
		_cameraPermissionDenied.value = false;
	}

	Future<void> pickFromCamera() async {
		try {
			final XFile? photo = await _imagePicker.pickImage(source: ImageSource.camera);

			if (photo != null) {
				_invoiceFilePath.value = photo.path;
				notifyListeners();
			}
		} on PlatformException catch (e) {
			if (e.code == 'camera_access_denied' ||
					e.code == 'camera_access_denied_without_prompt' ||
					e.code == 'photo_access_denied') {
				_cameraPermissionDenied.value = true;
			}
			log('pickFromCamera PlatformException: ${e.code} — ${e.message}');
		} catch (e) {
			log('pickFromCamera error: $e');
		}
	}

	Future<void> pickFromFile() async {
		try {
			FilePickerResult? result;

			try {
				result = await FilePicker.platform.pickFiles(
					type: FileType.custom,
					allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf', 'heic']
				);
			} on PlatformException catch (e) {
				log('pickFromFile custom type PlatformException: ${e.code} — ${e.message}');
				if (e.code == 'invalid_format_type') {
					result = await FilePicker.platform.pickFiles(type: FileType.any);
				} else {
					rethrow;
				}
			}

			if (result != null && result.files.single.path != null) {
				final String path = result.files.single.path!;
				final String ext = path.split('.').last.toLowerCase();
				const allowedExtensions = ['jpg', 'jpeg', 'png', 'pdf', 'heic', 'heif'];

				if (allowedExtensions.contains(ext)) {
					_invoiceFilePath.value = path;
					notifyListeners();
				} else {
					log('pickFromFile: unsupported file extension .$ext');
				}
			}
		} on PlatformException catch (e) {
			log('pickFromFile PlatformException: ${e.code} — ${e.message}');
		} catch (e) {
			log('pickFromFile error: $e');
		}
	}

	void removeInvoice() {
		_invoiceFilePath.value = null;

		_clearInvoiceData();
		_updatePageSuccess();
	}

	Future<void> viewInvoice() async {
		if (_invoiceFilePath.value == null) {
			return;
		}

		try {
			await OpenFilex.open(_invoiceFilePath.value!);
		} catch (e) {
			log('viewInvoice error: $e');
		}
	}

	@override
	void dispose() {
		purchaseDateController.dispose();
		purchaseCnpjController.dispose();
		valueController.dispose();
		chassiController.dispose();
		batteryModelController.dispose();
		batterySerialNumberController.dispose();
		nameController.dispose();
		super.dispose();
	}
}
