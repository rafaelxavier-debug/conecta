import 'dart:async';

import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/usecases/get_benefits_list_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';

class EquipmentDetailViewModel extends FutureViewModel<void> {
	final GetBenefitsListUseCase _getBenefitsListUseCase;

	final ReactiveValue<AppState<List<Benefits>>> _benefitsState = 
		ReactiveValue<AppState<List<Benefits>>>(AppState.initial());
	ReactiveValue<AppState<List<Benefits>>> get benefitsState => _benefitsState;

	EquipmentDetailViewModel({
		required GetBenefitsListUseCase getBenefitsListUseCase
	}) : _getBenefitsListUseCase = getBenefitsListUseCase;

	@override
	Future<void> futureToRun() async {
		await _fetchBenefitsList();
	}

	Future<void> _fetchBenefitsList() async {
		_setState(AppState.loading());

		final Either<Failure, List<Benefits>> result = await runBusyFuture(
			_getBenefitsListUseCase.run(NoParams())
		);

		result.fold(
			(failure) => _setState(AppState.error(failure)),
			(benefits) => _setState(AppState.success(benefits))
		);
	}

	void _setState(AppState<List<Benefits>> newState) {
		_benefitsState.value = newState;
		notifyListeners();
	}
	
}
