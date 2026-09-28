import 'package:aride/core/errors/failure.dart';

class AppState<T> {
	final AppStateType state;
	final T? data;
	final Failure? failure;

	const AppState._({required this.state, this.data, this.failure});

	factory AppState.success(T data) {
		return AppState._(state: AppStateType.success, data: data);
	}

	factory AppState.error(Failure failure) {
		return AppState._(
			state: AppStateType.error,
			failure: failure
		);
	}

	factory AppState.empty() {
		return const AppState._(state: AppStateType.empty);
	}

	factory AppState.loading() {
		return const AppState._(state: AppStateType.loading);
	}

	factory AppState.initial() {
		return const AppState._(state: AppStateType.initial);
	}

	bool get isSuccess => state == AppStateType.success;
	bool get isError => state == AppStateType.error;
	bool get isEmpty => state == AppStateType.empty;
	bool get isLoading => state == AppStateType.loading;
	bool get isInitial => state == AppStateType.initial;
}

enum AppStateType { success, error, empty, loading, initial }
