import 'dart:async';

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_models_usecase.dart';

class EquipmentViewModel extends FutureViewModel<void> {
	final GetEquipmentModelsUseCase _getEquipmentModelsUseCase;

	final TextEditingController _searchController = TextEditingController();
	TextEditingController get searchController => _searchController;

	final ReactiveValue<AppState<List<EquipmentModel>>> equipmentState = 
		ReactiveValue<AppState<List<EquipmentModel>>>(AppState.empty());

  	List<EquipmentModel> _allModels = [];
	Timer? _debounce;

	EquipmentViewModel({
		required GetEquipmentModelsUseCase getEquipmentModelsUseCase
	}) : _getEquipmentModelsUseCase = getEquipmentModelsUseCase;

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
			equipmentState.value = AppState.success(List.from(_allModels));
		} else {
			equipmentState.value = AppState.loading();

			final String query = newSearch.toLowerCase().trim();
			final List<String> terms = query.split(RegExp(r'\s+'));
			final List<EquipmentModel> filtered = _allModels.where((equipament) {
				return terms.every(equipament.searchableText.contains);
			}).toList();

			equipmentState.value = AppState.success(filtered);
		}

		notifyListeners();
	}

	@override
	Future<void> futureToRun() async {
		await _fetchEquipmentsList();
	}

	Future<void> _fetchEquipmentsList() async {
		equipmentState.value = AppState.loading();

		final EquipmentModelsParams params = EquipmentModelsParams(
			typeId: null
		);
		final Either<Failure, List<EquipmentModel>> result = await runBusyFuture(
			_getEquipmentModelsUseCase.run(params)
		);

		result.fold(
			(failure) => equipmentState.value = AppState.error(failure),
			(equipaments) {
				_allModels = equipaments;
				equipmentState.value = AppState.success(equipaments);
			}
		);
	}

	@override
	void dispose() {
		_debounce?.cancel();
		super.dispose();
	}
}
