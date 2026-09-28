import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/usecases/get_store_list_usecase.dart';

class StoresViewModel extends FutureViewModel<void> {
	final GetStoreListUseCase _getStoreListUsecase;

	final TextEditingController _searchController = TextEditingController();
	TextEditingController get searchController => _searchController;

	final ReactiveValue<AppState<List<Store>>> storeState = 
		ReactiveValue<AppState<List<Store>>>(AppState.initial());

  	List<Store> _allStores = [];
	Timer? _debounce;

	StoresViewModel({
		required GetStoreListUseCase getStoreListUsecase
	}) : _getStoreListUsecase = getStoreListUsecase;

	void onSearchChanged(String text) {
		if (_debounce?.isActive ?? false) {
			_debounce!.cancel();
		}

		_debounce = Timer(
			const Duration(milliseconds: 400),
			() { _setSearch(text); }
		);
	}

	void _setSearch(String newSearch) {
		if (newSearch.isEmpty) {
			storeState.value = AppState.success(List.from(_allStores));
		} else {
			storeState.value = AppState.loading();

			final String query = newSearch.toLowerCase().trim();
			final List<String> terms = query.split(RegExp(r'\s+'));
			final List<Store> filtered = _allStores.where((store) {
				return terms.every(store.searchableText.contains);
			}).toList();

			storeState.value = AppState.success(filtered);
		}

		notifyListeners();
	}

	@override
	Future<void> futureToRun() async {
		await runBusyFuture(_fetchStores());
	}

	Future<void> _fetchStores() async {
		storeState.value = AppState.loading();

		final Either<Failure, List<Store>> result = await _getStoreListUsecase.run(
			NoParams()
		);
		
		result.fold(
			(failure) => storeState.value = AppState.error(failure),
			(stores) {
				_allStores = stores;
				storeState.value = AppState.success(stores);
			}
		);
	}

	@override
	void dispose() {
		_debounce?.cancel();
		super.dispose();
	}
}
