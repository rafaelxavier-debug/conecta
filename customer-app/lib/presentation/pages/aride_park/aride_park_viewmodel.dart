import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/domain/entities/aride_park_benefits.dart';
import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/presentation/models/aride_park_data.dart';
import 'package:aride/domain/usecases/get_aride_park_benefits_usecase.dart';
import 'package:aride/domain/usecases/get_benefits_list_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

class ArideParkViewModel extends FutureViewModel<void> {
	final GetArideParkBenefitsUseCase _getArideParkBenefitsListUseCase;
	final GetBenefitsListUseCase _getBenefitsListUseCase;

	final ReactiveValue<AppState<ArideParkData>> _arideParkState =
		ReactiveValue<AppState<ArideParkData>>(AppState.initial());
	ReactiveValue<AppState<ArideParkData>> get arideParkState => _arideParkState;

	List<ArideParkBenefits> _arideParkBenefits = List.empty();
	List<Benefits> _benefits = List.empty();

	bool isClient = false;

	ArideParkViewModel({
		required GetArideParkBenefitsUseCase getArideParkBenefitsListUseCase,
		required GetBenefitsListUseCase getBenefitsListUseCase
	}) : _getArideParkBenefitsListUseCase = getArideParkBenefitsListUseCase,
		_getBenefitsListUseCase = getBenefitsListUseCase;

	@override
	Future<void> futureToRun() async {
		_arideParkState.value = AppState.loading();

		await _fetchArideParkBenefits();
		await _fetchBenefits();

		_dealData();
	}

	Future<void> _fetchArideParkBenefits() async {
		final Either<Failure, List<ArideParkBenefits>> result = await runBusyFuture(
			_getArideParkBenefitsListUseCase.run(NoParams())
		);

		result.fold(
			(failure) => _arideParkState.value = AppState.error(failure),
			(arideParkBenefits) => _arideParkBenefits = arideParkBenefits
		);
	}

	Future<void> _fetchBenefits() async {
		final Either<Failure, List<Benefits>> result = await runBusyFuture(
			_getBenefitsListUseCase.run(NoParams())
		);

		result.fold(
			(failure) => _arideParkState.value = AppState.error(failure),
			(benefits) => _benefits = benefits
		);
	}

	void _dealData() {
		final ArideParkData data = ArideParkData(
			arideParkBenefits: _arideParkBenefits,
			benefits: _benefits
		);

		_arideParkState.value = AppState.success(data);
	}
}
