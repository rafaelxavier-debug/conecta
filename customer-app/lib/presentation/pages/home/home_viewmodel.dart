import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/service/selected_vehicle_service.dart';
import 'package:aride/di/injection.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/failures/no_vehicle_selected_failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/presentation/enums/home_fragment.dart';

import 'package:aride/utils/noop.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/entities/session_user.dart';
import 'package:aride/domain/usecases/auth/get_session_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/usecases/auth/logout_user_usecase.dart';
import 'package:aride/domain/usecases/auth/generate_client_credential_usecase.dart';

class HomeViewModel extends BaseViewModel {
	final LogoutUserUseCase _logoutUserUseCase = getIt<LogoutUserUseCase>();
	final GenerateClientCredentialUseCase _generateClientCredentialUseCase = 
		getIt<GenerateClientCredentialUseCase>();
	final GetSessionUseCase _getSessionUseCase = getIt<GetSessionUseCase>();
	final SelectedVehicleService _selectedVehicleService =
		getIt<SelectedVehicleService>();

	final ReactiveValue<HomeFragment> _homeFragment = 
		ReactiveValue<HomeFragment>(HomeFragment.start);
	ReactiveValue<HomeFragment> get homeFragment => _homeFragment;

	final ReactiveValue<AppState<Unit>> _logoutState = 
		ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get logoutState => _logoutState;

	final ReactiveValue<AppState<Vehicle>> _contractsNavState =
		ReactiveValue<AppState<Vehicle>>(AppState.initial());
	ReactiveValue<AppState<Vehicle>> get contractsNavState => _contractsNavState;

	Vehicle? _selectedVehicle;
	Vehicle? get selectedVehicle => _selectedVehicle;

	bool _isClientCredential = true;
	bool get isClientCredential => _isClientCredential;

	SessionUser? _sessionUser;
	SessionUser? get sessionUser => _sessionUser;

	final List<HomeFragment> _fragmentHistory = [HomeFragment.start];

	void setFragment(HomeFragment fragment) {
		if (_fragmentHistory.isEmpty || _fragmentHistory.last != fragment) {
			_fragmentHistory.add(fragment);
			_homeFragment.value = fragment;
			notifyListeners();
		}
	}

	void setSelectedVehicle(Vehicle vehicle) {
		_selectedVehicle = vehicle;
	}

	void changeContractsVehicle(Vehicle vehicle) {
		_selectedVehicle = vehicle;
		notifyListeners();
	}

	void navigateToMyContracts() {
		final Vehicle? vehicle = _selectedVehicleService.vehicle;

		if (vehicle == null) {
			_contractsNavState.value = AppState.error(const NoVehicleSelectedFailure());
			notifyListeners();

			return;
		}

		_contractsNavState.value = AppState.success(vehicle);
		notifyListeners();
	}

	void goBack() {
		if (_fragmentHistory.length <= 1) return;

		_fragmentHistory.removeLast();
		_homeFragment.value = _fragmentHistory.last;

		notifyListeners();
	}

	Future<void> logout() async {
		_logoutState.value = AppState.loading();

		try {
			final Either<Failure, Unit> logoutResult = await runBusyFuture(
				_logoutUserUseCase.run(NoParams())
			);

			if (logoutResult.isLeft()) {
				logoutResult.fold(
					(failure) => _logoutState.value = AppState.error(failure),
					(_) => doNothing()
				);
				
				return;
			}

			final Either<Failure, AuthSession> clientResult = await runBusyFuture(
				_generateClientCredentialUseCase.run(NoParams())
			);

			clientResult.fold(
				(failure) => _logoutState.value = AppState.error(failure),
				(_) => _logoutState.value = AppState.success(unit)
			);
		} catch (error) {
			_logoutState.value = AppState.error(ErrorHandler.handle(error));
		}
	}

	Future<void> loadSession() async {
		final Either<Failure, AuthTokens?> result = await runBusyFuture(
			_getSessionUseCase.run(NoParams())
		);

		result.fold(
			(_) {
				_isClientCredential = true;
				_sessionUser = null;
			},
			(tokens) {
				_isClientCredential = tokens?.isClientCredential == true;

				if (_isClientCredential == false && tokens != null) {
					_sessionUser = SessionUser.fromToken(tokens.accessToken);
				} else {
					_sessionUser = null;
				}
			}
		);
	}

	void clearContractsNavState() {
		_contractsNavState.value = AppState.initial();
	}

	@override
	void dispose() {
		_fragmentHistory
			..clear()
			..add(HomeFragment.start);
		_homeFragment.value = HomeFragment.start;

		super.dispose();
	}
}
