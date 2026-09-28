import 'dart:io';

import 'package:aride/domain/entities/invoice_store_data.dart';

abstract class FiscalDocumentsRepository {
	Future<InvoiceStoreData> readInvoice(File file);
}
