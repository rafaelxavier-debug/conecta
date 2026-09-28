import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/entities/term_of_use.dart';
import 'package:aride/domain/usecases/term/check_term_usecase.dart';
import 'package:aride/domain/usecases/term/get_general_term_usecase.dart';
import 'package:aride/domain/usecases/auth/get_session_usecase.dart';
import 'package:aride/domain/usecases/onboarding/get_onboarding_status_usecase.dart';
import 'package:aride/domain/usecases/auth/generate_client_credential_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/presentation/enums/splash_redirect.dart';

import 'package:aride/data/network/providers/token_provider.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';

class SplashViewModel extends FutureViewModel<void> {
  final GetSessionUseCase _getSessionUseCase;
  final GenerateClientCredentialUseCase _generateClientCredentialUseCase;
  final GetOnboardingStatusUseCase _getOnboardingStatusUseCase;
  final GetGeneralTermUseCase _getGeneralTermUseCase;
  final CheckTermUseCase _checkTermStatusUseCase;
  final TokenProvider _tokenProvider;

  final ReactiveValue<AppState<SplashRedirect>> _splashState =
      ReactiveValue<AppState<SplashRedirect>>(AppState.initial());
  ReactiveValue<AppState<SplashRedirect>> get splashState => _splashState;

  bool _hasUserSession = false;

  SplashViewModel({
    required GetSessionUseCase getSessionUseCase,
    required GenerateClientCredentialUseCase generateClientCredentialUseCase,
    required GetOnboardingStatusUseCase getOnboardingStatusUseCase,
    required GetGeneralTermUseCase getGeneralTermUseCase,
    required CheckTermUseCase checkTermStatusUseCase,
    required TokenProvider tokenProvider,
  }) : _getSessionUseCase = getSessionUseCase,
       _generateClientCredentialUseCase = generateClientCredentialUseCase,
       _getOnboardingStatusUseCase = getOnboardingStatusUseCase,
       _getGeneralTermUseCase = getGeneralTermUseCase,
       _checkTermStatusUseCase = checkTermStatusUseCase,
       _tokenProvider = tokenProvider;

  @override
  Future<void> futureToRun() async {
    await _checkSession();
    await _fetchOnboardingStatus();
  }

  Future<void> _checkSession() async {
    final Either<Failure, AuthTokens?> result = await runBusyFuture(
      _getSessionUseCase.run(NoParams()),
    );

    await result.fold(
      (_) async {
        _hasUserSession = false;

        await _generateClientCredentials();
      },
      (tokens) async {
        _hasUserSession = tokens != null && tokens.isClientCredential == false;

        if (_hasUserSession) {
          await _getAccessToken();

          return;
        }

        await _generateClientCredentials();
      },
    );
  }

  Future<String?> _getAccessToken() async {
    try {
      return await _tokenProvider.getValidAccessToken(false);
    } catch (e) {
      _hasUserSession = false;

      return null;
    }
  }

  Future<void> _generateClientCredentials() async {
    await runBusyFuture(_generateClientCredentialUseCase.run(NoParams()));

    await _getAccessToken();
    _hasUserSession = false;
  }

  Future<void> _fetchOnboardingStatus() async {
    splashState.value = AppState.loading();

    final Either<Failure, bool> result = await runBusyFuture(
      _getOnboardingStatusUseCase.run(NoParams()),
    );

    result.fold(
      (failure) => splashState.value = AppState.error(failure),
      (displayed) => _dealOnboardingStatus(displayed),
    );
  }

  void _dealOnboardingStatus(bool displayed) {
    if (!displayed) {
      splashState.value = AppState.success(SplashRedirect.onboarding);

      return;
    }

    if (!_hasUserSession) {
      splashState.value = AppState.success(SplashRedirect.home);

      return;
    }

    _checkTermsAcceptance();
  }

  Future<void> _checkTermsAcceptance() async {
    final Either<Failure, TermOfUser> termResult = await runBusyFuture(
      _getGeneralTermUseCase.run(NoParams()),
    );

    termResult.fold(
      (failure) => splashState.value = AppState.success(SplashRedirect.home),
      (term) async {
        await _verifyTermStatus(term);
      },
    );
  }

  Future<void> _verifyTermStatus(TermOfUser term) async {
    final CheckTermStatusParams params = CheckTermStatusParams(
      termId: term.id,
      version: term.version,
    );
    final Either<Failure, bool> statusResult = await runBusyFuture(
      _checkTermStatusUseCase.run(params),
    );

    statusResult.fold(
      (failure) => splashState.value = AppState.success(SplashRedirect.home),
      (accepted) => splashState.value = AppState.success(
        accepted ? SplashRedirect.home : SplashRedirect.terms,
      ),
    );
  }
}
