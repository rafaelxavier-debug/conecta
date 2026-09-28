import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_appointment.dart';
import 'package:aride/domain/usecases/appointment/cancel_appointment_params.dart';
import 'package:aride/domain/usecases/appointment/cancel_appointment_usecase.dart';
import 'package:aride/domain/usecases/appointment/get_appointments_usecase.dart';
import 'package:aride/domain/usecases/appointment/respond_reschedule_params.dart';
import 'package:aride/domain/usecases/appointment/respond_reschedule_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceAppointmentsViewModel extends FutureViewModel<void> {
	final GetAppointmentsUseCase _getAppointmentsUseCase =
		getIt<GetAppointmentsUseCase>();
	final CancelAppointmentUseCase _cancelAppointmentUseCase =
		getIt<CancelAppointmentUseCase>();
	final RespondRescheduleUseCase _respondRescheduleUseCase =
		getIt<RespondRescheduleUseCase>();

	final ReactiveValue<AppState<List<ServiceAppointment>>> _appointmentsState =
		ReactiveValue<AppState<List<ServiceAppointment>>>(AppState.initial());
	ReactiveValue<AppState<List<ServiceAppointment>>> get appointmentsState =>
		_appointmentsState;

	final ReactiveValue<AppState<void>> _actionState =
		ReactiveValue<AppState<void>>(AppState.initial());
	ReactiveValue<AppState<void>> get actionState => _actionState;

	@override
	Future<void> futureToRun() => runBusyFuture(loadAppointments());

	Future<void> loadAppointments() async {
		_appointmentsState.value = AppState.loading();

		final Either<Failure, List<ServiceAppointment>> result =
			await _getAppointmentsUseCase.run(const NoParams());

		result.fold(
			(failure) => _appointmentsState.value = AppState.error(failure),
			(appointments) => _appointmentsState.value = appointments.isEmpty ?
				AppState.empty() :
				AppState.success(appointments)
		);
		notifyListeners();
	}

	Future<void> cancel(String appointmentId) {
		return _runAction(
			_cancelAppointmentUseCase.run(
				CancelAppointmentParams(appointmentId: appointmentId)
			)
		);
	}

	Future<void> _runAction(Future<Either<Failure, void>> action) async {
		_actionState.value = AppState.loading();

		final Either<Failure, void> result = await runBusyFuture(action);

		result.fold(
			(failure) => _actionState.value = AppState.error(failure),
			(_) => _actionState.value = AppState.success(null)
		);

		return loadAppointments();
	}

	Future<void> respondReschedule({
		required String appointmentId,
		required bool accept
	}) {
		return _runAction(
			_respondRescheduleUseCase.run(
				RespondRescheduleParams(
					appointmentId: appointmentId,
					accept: accept
				)
			)
		);
	}
}
