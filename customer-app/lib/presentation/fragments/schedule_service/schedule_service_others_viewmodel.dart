import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/usecases/schedule_service/get_other_service_types_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceOthersViewModel extends FutureViewModel<void> {
	final GetOtherServiceTypesUseCase _getOtherServiceTypesUseCase =
		getIt<GetOtherServiceTypesUseCase>();

	final ReactiveValue<AppState<List<ServiceType>>> othersState =
		ReactiveValue<AppState<List<ServiceType>>>(AppState.initial());

	final ReactiveValue<ServiceType?> selectedType =
		ReactiveValue<ServiceType?>(null);

	void selectType(ServiceType type) {
		selectedType.value = type;
		notifyListeners();
	}

	@override
	Future<void> futureToRun() async {
		othersState.value = AppState.loading();
		final Either<Failure, List<ServiceType>> result =
			await _getOtherServiceTypesUseCase.run(const NoParams());
		result.fold(
			(failure) => othersState.value = AppState.error(failure),
			(types) {
				if (types.isEmpty) {
					othersState.value = AppState.empty();
				} else {
					othersState.value = AppState.success(types);
				}
			}
		);
		notifyListeners();
	}
}
