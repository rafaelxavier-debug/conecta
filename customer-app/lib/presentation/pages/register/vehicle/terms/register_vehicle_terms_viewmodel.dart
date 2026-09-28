import 'package:stacked/stacked.dart';

import 'package:aride/domain/entities/term.dart';

class RegisterVehicleStepTermsViewModel extends BaseViewModel {
	final List<Term> terms;

	final ReactiveValue<List<int>> _acceptedTermIds = ReactiveValue<List<int>>([]);
	ReactiveValue<List<int>> get acceptedTermIds => _acceptedTermIds;

	RegisterVehicleStepTermsViewModel({
		required this.terms
	});

	bool get allMandatoryAccepted {
		final Iterable<Term> mandatoryTerms = terms.where(
			(term) => term.isMandatory
		);

		return mandatoryTerms.every((term) => _acceptedTermIds.value.contains(term.id));
	}

	void toggleTerm(int termId, bool? isChecked) {
		if (isChecked != true) {
			_acceptedTermIds.value.remove(termId);
		} else if (!_acceptedTermIds.value.contains(termId)) {
			_acceptedTermIds.value.add(termId);
		}

		notifyListeners();
	}
}
