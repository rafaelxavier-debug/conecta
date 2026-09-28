import 'package:stacked/stacked.dart';

import 'package:aride/domain/usecases/onboarding/complete_onboarding_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class OnboardingViewModel extends BaseViewModel {
	final CompleteOnboardingUseCase _completeOnboardingUseCase;

	final ReactiveValue<int> currentPage = ReactiveValue<int>(0);

	OnboardingViewModel({
		required CompleteOnboardingUseCase completeOnboardingUseCase
	}) : _completeOnboardingUseCase = completeOnboardingUseCase;

	void setCurrentPage(int index) {
		currentPage.value = index;
		notifyListeners();
	}

	Future<void> completeOnboarding() async {
		await _completeOnboardingUseCase.run(NoParams());
	}
}
