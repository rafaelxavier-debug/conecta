import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/term_of_use.dart';
import 'package:aride/domain/usecases/term/accept_term_usecase.dart';
import 'package:aride/domain/usecases/term/get_general_term_usecase.dart';
import 'package:aride/domain/usecases/auth/logout_user_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';

class TermsOfUseViewModel extends BaseViewModel {
	final GetGeneralTermUseCase _getGeneralTermUseCase;
	final AcceptTermUseCase _acceptTermUseCase;
	final LogoutUserUseCase _logoutUserUseCase;

	final ReactiveValue<AppState<TermOfUser>> _termsState = 
		ReactiveValue<AppState<TermOfUser>>(AppState.loading());
	ReactiveValue<AppState<TermOfUser>> get termsState => _termsState;

	final ReactiveValue<AppState<Unit>> _acceptTermState = 
		ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get acceptTermState => _acceptTermState;

	final ReactiveValue<AppState<Unit>> _logoutState = 
		ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get logoutState => _logoutState;

	final ReactiveValue<bool> _canAccept = ReactiveValue<bool>(false);
	ReactiveValue<bool> get canAccept => _canAccept;

	TermsOfUseViewModel({
		required GetGeneralTermUseCase getGeneralTermUseCase,
		required AcceptTermUseCase acceptTermUseCase,
		required LogoutUserUseCase logoutUserUseCase
	}) : _getGeneralTermUseCase = getGeneralTermUseCase,
		_acceptTermUseCase = acceptTermUseCase,
		_logoutUserUseCase = logoutUserUseCase;

	Future<void> fetchTerm() async {
		_termsState.value = AppState.loading();
		notifyListeners();

		final Either<Failure, TermOfUser> result = await runBusyFuture(
			_getGeneralTermUseCase.run(NoParams())
		);

		result.fold(
			(failure) {
				_termsState.value = AppState.error(failure);
				notifyListeners();
			},
			(termOfUser) {
				_termsState.value = AppState.success(termOfUser);
				notifyListeners();
			}
		);
	}

	void handleScroll(double currentPixels, double maxExtent) {
		if (currentPixels >= maxExtent - 100 && !_canAccept.value) {
			_canAccept.value = true;
			notifyListeners();
		}
	}

	Future<void> acceptTerm(TermOfUser term) async {
		_acceptTermState.value = AppState.loading();
		notifyListeners();
		
		final Either<Failure, Unit> result = await runBusyFuture(
			_acceptTermUseCase.run(term.id)
		);

		result.fold(
			(failure) {
				_acceptTermState.value = AppState.error(failure);
				notifyListeners();
			},
			(_) {
				_acceptTermState.value = AppState.success(unit);
				notifyListeners();
			}
		);
	}

	Future<void> cancelAndLogout() async {
		_logoutState.value = AppState.loading();
		notifyListeners();

		final Either<Failure, Unit> result = await runBusyFuture(
			_logoutUserUseCase.run(NoParams())
		);

		result.fold(
			(failure) {
				_logoutState.value = AppState.error(failure);
				notifyListeners();
			},
			(_) {
				_logoutState.value = AppState.success(unit);
				notifyListeners();
			}
		);
	}
}
