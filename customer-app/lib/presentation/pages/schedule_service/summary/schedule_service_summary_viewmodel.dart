import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/schedule_service_request.dart';
import 'package:aride/domain/usecases/appointment/submit_schedule_service_params.dart';
import 'package:aride/domain/usecases/appointment/submit_schedule_service_usecase.dart';

class ScheduleServiceSummaryViewModel extends BaseViewModel {
	final SubmitScheduleServiceUseCase _submitUseCase =
		getIt<SubmitScheduleServiceUseCase>();

	final ReactiveValue<bool> _notifyByWhatsapp = ReactiveValue<bool>(true);
	ReactiveValue<bool> get notifyByWhatsapp => _notifyByWhatsapp;

	final ReactiveValue<bool> _notifyByEmail = ReactiveValue<bool>(false);
	ReactiveValue<bool> get notifyByEmail => _notifyByEmail;

	final ReactiveValue<AppState<bool>> _submitState =
		ReactiveValue<AppState<bool>>(AppState.initial());
	ReactiveValue<AppState<bool>> get submitState => _submitState;

	final TextEditingController _phoneController = TextEditingController();
	TextEditingController get phoneController => _phoneController;

	void initialize(String phone) {
		_phoneController.text = phone;
	}

	void toggleWhatsapp() {
		_notifyByWhatsapp.value = !_notifyByWhatsapp.value;
		notifyListeners();
	}

	void toggleEmail() {
		_notifyByEmail.value = !_notifyByEmail.value;
		notifyListeners();
	}

	Future<void> submit(ScheduleServiceRequest request) async {
		_setSubmitState(AppState.loading());

		final Either<Failure, void> result = await runBusyFuture(
			_submitUseCase.run(SubmitScheduleServiceParams(request: request))
		);

		result.fold(
			(failure) => _setSubmitState(AppState.error(failure)),
			(_) => _setSubmitState(AppState.success(true))
		);
	}

	void _setSubmitState(AppState<bool> newState) {
		_submitState.value = newState;
		notifyListeners();
	}

	@override
	void dispose() {
		_phoneController.dispose();
		super.dispose();
	}
}
