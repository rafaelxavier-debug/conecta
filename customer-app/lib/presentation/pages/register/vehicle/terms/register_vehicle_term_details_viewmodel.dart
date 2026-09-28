import 'package:stacked/stacked.dart';

class RegisterVehicleTermDetailsViewModel extends BaseViewModel {
	final ReactiveValue<bool> _canAccept = ReactiveValue<bool>(false);
	ReactiveValue<bool> get canAccept => _canAccept;

	void setCanAccept(bool value) {
		if (_canAccept.value != value) {
			_canAccept.value = value;
			notifyListeners();
		}
	}
}
