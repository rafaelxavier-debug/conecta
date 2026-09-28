import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/usecases/contract/get_contract_products_usecase.dart';

class CoverageViewModel extends BaseViewModel {
	final GetContractProductsUseCase _getContractProductsUseCase =
			GetIt.instance<GetContractProductsUseCase>();

	final ReactiveValue<AppState<List<ContractProduct>>> _productsState =
			ReactiveValue<AppState<List<ContractProduct>>>(AppState.initial());
	ReactiveValue<AppState<List<ContractProduct>>> get productsState =>
			_productsState;

	Future<void> loadProducts(String contractHashId) async {
		_productsState.value = AppState.loading();
		notifyListeners();

		final result = await _getContractProductsUseCase.run(
			GetContractProductsParams(contractHashId: contractHashId),
		);

		result.fold(
			(failure) {
				_productsState.value = AppState.error(failure);
				notifyListeners();
			},
			(products) {
				_productsState.value = products.isEmpty
						? AppState.empty()
						: AppState.success(products);
				notifyListeners();
			},
		);
	}
}
