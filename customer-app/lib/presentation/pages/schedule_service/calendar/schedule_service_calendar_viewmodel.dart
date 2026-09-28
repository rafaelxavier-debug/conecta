import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/data/network/providers/token_provider.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/session_user.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/store_service.dart';
import 'package:aride/domain/usecases/appointment/get_available_slots_params.dart';
import 'package:aride/domain/usecases/appointment/get_available_slots_usecase.dart';
import 'package:aride/domain/usecases/schedule_service/get_store_services_params.dart';
import 'package:aride/domain/usecases/schedule_service/get_store_services_usecase.dart';

class ScheduleServiceCalendarViewModel extends BaseViewModel {
	final GetAvailableSlotsUseCase _getSlotsUseCase =
		getIt<GetAvailableSlotsUseCase>();

	final GetStoreServicesUseCase _getStoreServicesUseCase =
		getIt<GetStoreServicesUseCase>();

	final TokenProvider _tokenProvider = getIt<TokenProvider>();

	final ReactiveValue<Store?> _selectedStore = ReactiveValue<Store?>(null);
	ReactiveValue<Store?> get selectedStore => _selectedStore;

	final ReactiveValue<DateTime> _selectedDate = ReactiveValue<DateTime>(
		DateTime.now()
	);
	ReactiveValue<DateTime> get selectedDate => _selectedDate;

	final ReactiveValue<AvailableSlot?> _selectedSlot =
		ReactiveValue<AvailableSlot?>(null);
	ReactiveValue<AvailableSlot?> get selectedSlot => _selectedSlot;

	final ReactiveValue<AppState<List<AvailableSlot>>> _slotsState =
		ReactiveValue<AppState<List<AvailableSlot>>>(AppState.initial());
	ReactiveValue<AppState<List<AvailableSlot>>> get slotsState => _slotsState;

	final ReactiveValue<List<StoreService>> _storeServices =
		ReactiveValue<List<StoreService>>(<StoreService>[]);
	ReactiveValue<List<StoreService>> get storeServices => _storeServices;

	bool get canBook =>
		_selectedStore.value != null && _selectedSlot.value != null;

	void setStore(Store store) {
		_selectedStore.value = store;
		_selectedSlot.value = null;
		_storeServices.value = <StoreService>[];
		notifyListeners();
		_fetchSlots();
		_fetchStoreServices(store);
	}

	Future<void> _fetchSlots() async {
		final Store? store = _selectedStore.value;
		if (store == null) return;

		_slotsState.value = AppState.loading();
		notifyListeners();

		final Either<Failure, List<AvailableSlot>> result = await _getSlotsUseCase
			.run(GetAvailableSlotsParams(store: store, date: _selectedDate.value));

		result.fold((failure) => _slotsState.value = AppState.error(failure), (
			slots
		) {
			if (slots.isEmpty) {
				_slotsState.value = AppState.empty();

				return;
			}

			_slotsState.value = AppState.success(slots);
		});
		notifyListeners();
	}

	Future<void> _fetchStoreServices(Store store) async {
		if (store.id.isEmpty) return;

		final Either<Failure, List<StoreService>> result =
			await _getStoreServicesUseCase.run(
				GetStoreServicesParams(storeId: store.id)
			);

		result.fold(
			(failure) => _storeServices.value = <StoreService>[],
			(services) => _storeServices.value = services
		);
		notifyListeners();
	}

	void selectDate(DateTime date) {
		_selectedDate.value = date;
		_selectedSlot.value = null;
		notifyListeners();
		if (_selectedStore.value != null) {
			_fetchSlots();
		}
	}

	void selectSlot(AvailableSlot slot) {
		_selectedSlot.value = slot;
		notifyListeners();
	}

	Future<SessionUser?> currentUser() async {
		final String? token = await _tokenProvider.getValidAccessToken(false);
		if (token == null) return null;

		return SessionUser.fromToken(token);
	}
}
