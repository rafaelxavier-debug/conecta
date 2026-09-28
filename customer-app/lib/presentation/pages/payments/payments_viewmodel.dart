import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';

import 'package:aride/domain/usecases/contract/get_contract_invoices_list_usecase.dart';
import 'package:aride/domain/usecases/contract/get_qrcode_pix_usecase.dart';
import 'package:aride/domain/usecases/contract/get_my_contract_by_hashid_usecase.dart';

import 'package:aride/utils/noop.dart';

class PaymentsScreenData {
	final Contract contract;
	final List<ContractInvoice> invoices;

	const PaymentsScreenData({
		required this.contract,
		required this.invoices,
	});
}

class PaymentsViewModel extends BaseViewModel {
	final GetContractInvoicesListUsecase _getInvoicesUseCase;
	final GeneratePixChargeUseCase _generatePixUseCase;
	final GetMyContractByHashIdUseCase _getContractUseCase;

	final ReactiveValue<AppState<PaymentsScreenData>> _screenState =
		ReactiveValue<AppState<PaymentsScreenData>>(AppState.initial());
	ReactiveValue<AppState<PaymentsScreenData>> get screenState => _screenState;

	final ReactiveValue<AppState<String>> _pixState =
		ReactiveValue<AppState<String>>(AppState.initial());
	ReactiveValue<AppState<String>> get pixState => _pixState;

	PaymentsViewModel({
		required GetContractInvoicesListUsecase getInvoicesUseCase,
		required GeneratePixChargeUseCase generatePixUseCase,
		required GetMyContractByHashIdUseCase getContractUseCase
	}) : _getInvoicesUseCase = getInvoicesUseCase,
		_generatePixUseCase = generatePixUseCase,
		_getContractUseCase = getContractUseCase;

	Future<void> fetchPayments(String contractHashId) async {
		_screenState.value = AppState.loading();

		final Either<Failure, Contract> contractResult = await runBusyFuture(
			_getContractUseCase.run(
				GetMyContractByHashIdParams(contractHashId: contractHashId),
			),
		);

		if (contractResult.isLeft()) {
			contractResult.fold(
				(f) => _screenState.value = AppState.error(f),
				(_) => doNothing()
			);

			return;
		}

		final Contract contract = contractResult.getOrElse(() => Contract());

		final Either<Failure, List<ContractInvoice>> invoicesResult = await runBusyFuture(
			_getInvoicesUseCase.run(
				ContractInvoicesListParams(contractHash: contractHashId),
			),
		);

		invoicesResult.fold(
			(failure) => _screenState.value = AppState.error(failure),
			(invoices) => _screenState.value = AppState.success(
				PaymentsScreenData(contract: contract, invoices: invoices),
			),
		);
	}

	Future<void> generatePix(String invoiceId) async {
		_pixState.value = AppState.loading();

		final GeneratePixChargeParams params = GeneratePixChargeParams(
			invoiceId: invoiceId
		);
		final Either<Failure, String> result = await runBusyFuture(
			_generatePixUseCase.run(params)
		);

		result.fold(
			(failure) => _pixState.value = AppState.error(failure),
			(qr) => _pixState.value = AppState.success(qr)
		);
	}
}
