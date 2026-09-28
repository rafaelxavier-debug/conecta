import 'package:aride/domain/entities/contract/contract_invoice.dart';

abstract class PaymentRepository {
	Future<List<ContractInvoice>> getListContractInvoices(String contractHash);
}
