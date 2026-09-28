import 'dart:async';

import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failures/eclub_session_failure.dart';

import 'package:aride/data/network/providers/token_provider.dart';

import 'package:aride/presentation/enums/eclub_bridge_event.dart';
import 'package:aride/presentation/models/eclub_bridge_message.dart';
import 'package:aride/presentation/pages/eclub/eclub_token_script.dart';

class EClubWebViewModel extends BaseViewModel {
	static const Duration _initTimeout = Duration(seconds: 15);

	static const String _timeoutMessage = 'Club initialization timeout',
		_loadMessage = 'Club session unavailable',
		_genericMessage = 'Club session error';

	final TokenProvider _tokenProvider = getIt<TokenProvider>();

	final ReactiveValue<AppState<String>> _sessionState =
		ReactiveValue<AppState<String>>(AppState.initial());
	ReactiveValue<AppState<String>> get sessionState => _sessionState;

	final ReactiveValue<bool> loadEclub = ReactiveValue<bool>(false);

	String? _tokenScript;
	String? get tokenScript => _tokenScript;

	void Function()? onNavigateBack;

	Timer? _timeoutTimer;

	Future<void> startSession() async {
		_setSessionState(AppState.loading());

		_timeoutTimer?.cancel();
		_timeoutTimer = Timer(_initTimeout, _onTimeout);

		final String? token = await _fetchToken();

		if (token == null) {
			onLoadFailed();

			return;
		}

		_tokenScript = EClubTokenScript.build(token);
		loadEclub.value = true;
		notifyListeners();
	}

	void _setSessionState(AppState<String> state) {
		_sessionState.value = state;
		notifyListeners();
	}

	void _onTimeout() {
		_setSessionState(
			AppState.error(
				const EClubSessionFailure(_timeoutMessage, EClubSessionFailure.timeoutCode)
			)
		);
	}

	Future<String?> _fetchToken() async {
		try {
			return await _tokenProvider.getValidAccessToken(false);
		} catch (_) {
			return null;
		}
	}

	void acknowledgeLoadEclub() {
		loadEclub.value = false;
	}

	void onLoadFailed() {
		_timeoutTimer?.cancel();

		_setSessionState(
			AppState.error(
				const EClubSessionFailure(_loadMessage, EClubSessionFailure.loadCode)
			)
		);
	}

	void onBridgeMessage(String raw) {
		final EClubBridgeMessage? message = EClubBridgeMessage.parse(raw);
		if (message == null) return;

		switch (message.event) {
			case EClubBridgeEvent.authenticated:
				_onAuthenticated(message);
			case EClubBridgeEvent.authFailed:
			case EClubBridgeEvent.error:
				_onFailure(message);
			case EClubBridgeEvent.navigateBack:
				onNavigateBack?.call();
		}
	}

	void _onAuthenticated(EClubBridgeMessage message) {
		_timeoutTimer?.cancel();

		final Object? userRef = message.data['userRef'];

		_setSessionState(AppState.success((userRef is String) ? userRef : ''));
	}

	void _onFailure(EClubBridgeMessage message) {
		_timeoutTimer?.cancel();

		_setSessionState(
			AppState.error(
				EClubSessionFailure(
					message.errorDescription ?? _genericMessage,
					message.errorCode
				)
			)
		);
	}

	@override
	void dispose() {
		_timeoutTimer?.cancel();
		super.dispose();
	}
}
