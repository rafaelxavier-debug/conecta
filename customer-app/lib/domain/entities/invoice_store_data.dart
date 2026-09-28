import 'package:aride/core/extensions/safe_parsing_extension.dart';

class InvoiceStoreData {
	final String cnpj, socialName, address, issueDate, recipientName,
		recipientCpfCnpj, productDescription, productCode, taxInvoiceAccessKey,
		model, chassis, serialNumber;
	final int equipmentTypeId, manufactureYear, equipmentModelId;
	final double productValue;
	final String? documentId, shoppingStoreId;

	const InvoiceStoreData({
		required this.cnpj,
		required this.socialName,
		required this.address,
		required this.issueDate,
		required this.recipientName,
		required this.recipientCpfCnpj,
		required this.productDescription,
		required this.productCode,
		required this.taxInvoiceAccessKey,
		required this.model,
		required this.chassis,
		required this.serialNumber,
		required this.equipmentTypeId,
		required this.manufactureYear,
		required this.equipmentModelId,
		required this.productValue,
		this.documentId,
		this.shoppingStoreId
	});

	factory InvoiceStoreData.fromMap(
		Map<String, dynamic> json, {
		String? documentId,
		String? shoppingStoreId
	}) {
		return InvoiceStoreData(
			cnpj: json.getString('issuer_cnpj'),
			socialName: json.getString('issuer_name'),
			address: json.getString('issuer_address'),
			issueDate: json.getString('issue_date'),
			recipientName: json.getString('recipient_name'),
			recipientCpfCnpj: json.getString('recipient_cpf_cnpj'),
			productDescription: json.getString('product_description'),
			productCode: json.getString('product_code'),
			taxInvoiceAccessKey: json.getString('tax_invoice_access_key'),
			model: json.getString('model'),
			chassis: json.getString('chassis'),
			serialNumber: json.getString('serial_number'),
			equipmentTypeId: json.getInt('equipment_type_id'),
			manufactureYear: json.getInt('manufacture_year'),
			equipmentModelId: json.getInt('equipment_model_id'),
			productValue: json.getDouble('product_value'),
			documentId: documentId,
			shoppingStoreId: shoppingStoreId
		);
	}
}
