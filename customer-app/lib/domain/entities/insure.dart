import 'package:aride/domain/entities/risk_address.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';

class InsuredItem {
	String typeInsuredItem, manufacturer, model, serialNumber,
		equipmentType, licensePlate;
	int yearOfManufacture;
	double insuredAmount, totalValueAccessories;
	int equipmentMaterialType, internationalCoverage, equipmentTypeId;
	bool isNew, hasInvoice, participatesCompetition;
	RiskAddress? riskAddress;

	InsuredItem({
		this.typeInsuredItem = '',
		this.manufacturer = '',
		this.model = '',
		this.serialNumber = '',
		this.equipmentType = '',
		this.licensePlate = '',
		this.yearOfManufacture = 0,
		this.insuredAmount = 0.0,
		this.totalValueAccessories = 0.0,
		this.equipmentMaterialType = 0,
		this.internationalCoverage = 0,
		this.equipmentTypeId = 0,
		this.isNew = false,
		this.hasInvoice = false,
		this.participatesCompetition = false,
		this.riskAddress
	});

	factory InsuredItem.fromJson(Map<String, dynamic>? json) {
		if (json == null) return InsuredItem();

		return InsuredItem(
			typeInsuredItem: json.getString('type_insured_item'),
			manufacturer: json.getString('manufacturer'),
			model: json.getString('model'),
			serialNumber: json.getString('serial_number'),
			equipmentType: json.getString('equipment_type'),
			licensePlate: json.getString('license_plate'),
			insuredAmount: json.getDouble('insured_amount'),
			totalValueAccessories: json.getDouble('total_value_accessories'),
			yearOfManufacture: json.getInt('year_of_manufacture'),
			equipmentMaterialType: json.getInt('equipment_material_type'),
			internationalCoverage: json.getInt('international_coverage'),
			equipmentTypeId: json.getInt('equipment_type_id'),
			isNew: json.getBool('is_new'),
			hasInvoice: json.getBool('has_invoice'),
			participatesCompetition: json.getBool('participates_competition'),
			riskAddress: RiskAddress.fromJson(json['risk_address'])
		);
	}
}
