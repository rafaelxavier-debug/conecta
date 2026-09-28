import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/core/errors/failures/eclub_session_failure.dart';
import 'package:aride/core/errors/failures/session_expired_failure.dart';
import 'package:aride/data/network/providers/token_provider.dart';
import 'package:aride/data/network/validators/token_validator.dart';
import 'package:aride/presentation/pages/eclub/eclub_webview_viewmodel.dart';

class _FakeTokenProvider extends TokenProvider {
	final String? token;
	final bool throwsSessionExpired;

	_FakeTokenProvider({this.token, this.throwsSessionExpired = false})
		: super(
				validator: TokenValidator(),
				getSessionBuilder: () => throw UnimplementedError(),
				refreshTokenBuilder: () => throw UnimplementedError(),
				generateClientCredentialBuilder: () => throw UnimplementedError(),
				logoutUserBuilder: () => throw UnimplementedError()
			);

	@override
	Future<String?> getValidAccessToken(bool skipAuthCheck) async {
		if (throwsSessionExpired) throw SessionExpiredFailure();

		return token;
	}
}

void main() {
	const String authenticatedRaw =
		'{"source":"host-eclub-bridge","name":"ECLUB_AUTHENTICATED","data":{"userRef":"abc-123"}}';

	const String authFailedRaw =
		'{"source":"host-eclub-bridge","name":"ECLUB_AUTH_FAILED","data":{"error":"Token invalido","code":"INVALID_TOKEN"}}';

	const String errorRaw =
		'{"source":"host-eclub-bridge","name":"ECLUB_ERROR","data":{"message":"Falha critica"}}';

	const String navigateBackRaw =
		'{"source":"host-eclub-bridge","name":"ECLUB_NAVIGATE_BACK_TO_SUPER_APP"}';

	void registerTokenProvider({String? token, bool throwsSessionExpired = false}) {
		GetIt.instance.registerSingleton<TokenProvider>(
			_FakeTokenProvider(token: token, throwsSessionExpired: throwsSessionExpired)
		);
	}

	tearDown(() => GetIt.instance.unregister<TokenProvider>());

	group('EClubWebViewModel', () {
		test('starts with initial session state and no load event', () {
			registerTokenProvider(token: 'jwt-1');

			final EClubWebViewModel viewModel = EClubWebViewModel();

			expect(viewModel.sessionState.value.isInitial, isTrue);
			expect(viewModel.loadEclub.value, isFalse);

			viewModel.dispose();
		});

		test('startSession with token → loading, script built and load event emitted', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();

				expect(viewModel.sessionState.value.isLoading, isTrue);
				expect(viewModel.tokenScript, contains('"jwt-1"'));
				expect(viewModel.loadEclub.value, isTrue);

				viewModel.acknowledgeLoadEclub();
				expect(viewModel.loadEclub.value, isFalse);

				viewModel.dispose();
			});
		});

		test('startSession without session token → load error, no load event', () {
			registerTokenProvider(token: null);

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();

				expect(viewModel.sessionState.value.isError, isTrue);
				expect(viewModel.sessionState.value.failure!.code, EClubSessionFailure.loadCode);
				expect(viewModel.loadEclub.value, isFalse);

				async.elapse(const Duration(seconds: 20));
				expect(viewModel.sessionState.value.failure!.code, EClubSessionFailure.loadCode);

				viewModel.dispose();
			});
		});

		test('startSession with expired session → load error', () {
			registerTokenProvider(throwsSessionExpired: true);

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();

				expect(viewModel.sessionState.value.isError, isTrue);
				expect(viewModel.sessionState.value.failure!.code, EClubSessionFailure.loadCode);

				viewModel.dispose();
			});
		});

		test('authenticated message sets success with userRef', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();
				viewModel.onBridgeMessage(authenticatedRaw);

				expect(viewModel.sessionState.value.isSuccess, isTrue);
				expect(viewModel.sessionState.value.data, 'abc-123');

				viewModel.dispose();
			});
		});

		test('auth failed message sets error with bridge failure', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();
				viewModel.onBridgeMessage(authFailedRaw);

				expect(viewModel.sessionState.value.isError, isTrue);
				expect(viewModel.sessionState.value.failure, isA<EClubSessionFailure>());
				expect(viewModel.sessionState.value.failure!.message, 'Token invalido');
				expect(viewModel.sessionState.value.failure!.code, 'INVALID_TOKEN');

				viewModel.dispose();
			});
		});

		test('generic error message sets error state', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();
				viewModel.onBridgeMessage(errorRaw);

				expect(viewModel.sessionState.value.isError, isTrue);
				expect(viewModel.sessionState.value.failure!.message, 'Falha critica');

				viewModel.dispose();
			});
		});

		test('navigate back message invokes callback without changing state', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				bool navigated = false;

				final EClubWebViewModel viewModel = EClubWebViewModel()
					..onNavigateBack = (() => navigated = true)
					..startSession();

				async.flushMicrotasks();
				viewModel
					..onBridgeMessage(authenticatedRaw)
					..onBridgeMessage(navigateBackRaw);

				expect(navigated, isTrue);
				expect(viewModel.sessionState.value.isSuccess, isTrue);

				viewModel.dispose();
			});
		});

		test('unparseable message keeps current state', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();
				viewModel.onBridgeMessage('garbage');

				expect(viewModel.sessionState.value.isLoading, isTrue);

				viewModel.dispose();
			});
		});

		test('session times out after 15 seconds without authentication', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.elapse(const Duration(seconds: 15));

				expect(viewModel.sessionState.value.isError, isTrue);
				expect(viewModel.sessionState.value.failure, isA<EClubSessionFailure>());
				expect(viewModel.sessionState.value.failure!.code, EClubSessionFailure.timeoutCode);

				viewModel.dispose();
			});
		});

		test('authentication before timeout cancels the timeout', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.elapse(const Duration(seconds: 10));
				viewModel.onBridgeMessage(authenticatedRaw);
				async.elapse(const Duration(seconds: 20));

				expect(viewModel.sessionState.value.isSuccess, isTrue);

				viewModel.dispose();
			});
		});

		test('startSession after failure restarts loading and emits load again', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.elapse(const Duration(seconds: 15));
				expect(viewModel.sessionState.value.isError, isTrue);

				viewModel
					..acknowledgeLoadEclub()
					..startSession();
				async.flushMicrotasks();

				expect(viewModel.sessionState.value.isLoading, isTrue);
				expect(viewModel.loadEclub.value, isTrue);

				viewModel.dispose();
			});
		});

		test('onLoadFailed sets error state with load code', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();
				viewModel.onLoadFailed();

				expect(viewModel.sessionState.value.isError, isTrue);
				expect(viewModel.sessionState.value.failure!.code, EClubSessionFailure.loadCode);

				viewModel.dispose();
			});
		});

		test('session state changes notify listeners', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				int notifications = 0;

				final EClubWebViewModel viewModel = EClubWebViewModel()
					..addListener(() => notifications++)
					..startSession();

				async.flushMicrotasks();
				viewModel.onBridgeMessage(authenticatedRaw);

				expect(notifications, greaterThanOrEqualTo(2));

				viewModel.dispose();
			});
		});

		test('dispose cancels pending timeout without state change', () {
			registerTokenProvider(token: 'jwt-1');

			fakeAsync((async) {
				final EClubWebViewModel viewModel = EClubWebViewModel()
					..startSession();

				async.flushMicrotasks();
				viewModel.dispose();

				async.elapse(const Duration(seconds: 20));

				expect(viewModel.sessionState.value.isLoading, isTrue);
			});
		});
	});
}
