import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/usecases/get_oficina_store_list_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceStoreViewModel extends FutureViewModel<void> {
	final GetOficinaStoreListUseCase _getStoreListUseCase =
		getIt<GetOficinaStoreListUseCase>();

	final ReactiveValue<AppState<List<Store>>> _storesState =
		ReactiveValue<AppState<List<Store>>>(AppState.initial());
	ReactiveValue<AppState<List<Store>>> get storesState => _storesState;

	final ReactiveValue<Store?> _selectedStore = ReactiveValue<Store?>(null);
	ReactiveValue<Store?> get selectedStore => _selectedStore;

	final TextEditingController _searchController = TextEditingController();
	TextEditingController get searchController => _searchController;

	void selectStore(Store store) {
		_selectedStore.value = store;
		notifyListeners();
	}

	@override
	Future<void> futureToRun() async {
		_storesState.value = AppState.loading();
		final Either<Failure, List<Store>> result = await _getStoreListUseCase.run(
			const NoParams()
		);
		result.fold((failure) => _storesState.value = AppState.error(failure), (
			stores
		) {
			if (stores.isEmpty) {
				_storesState.value = AppState.empty();

				return;
			}

			_storesState.value = AppState.success(stores);
		});
		notifyListeners();
	}

	@override
	void dispose() {
		_searchController.dispose();
		super.dispose();
	}
}
