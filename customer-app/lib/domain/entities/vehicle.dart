import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Vehicle {
	final String vehicleId, equipmentTypeName, serialNumber, chassiNumber, batteryModel, 
		batterySerialNumber, name, modelName, licensePlate, warranty, nextReview, 
		nameUserManual, imgUrl, color;
	final int equipmentTypeId, equipmentModelId, colorId, yearOfManufacture, ownerId;
	final double price;

	const Vehicle({
		this.vehicleId = '',
		this.equipmentTypeName = '',
		this.serialNumber = '',
		this.chassiNumber = '',
		this.batteryModel = '',
		this.batterySerialNumber = '',
		this.name = '',
		this.modelName = '',
		this.licensePlate = '',
		this.warranty = '',
		this.nextReview = '',
		this.nameUserManual = '',
		this.imgUrl = '',
		this.color = '',
		this.equipmentTypeId = 0,
		this.equipmentModelId = 0,
		this.colorId = 0,
		this.yearOfManufacture = 0,
		this.ownerId = 0,
		this.price = 0
	});

	factory Vehicle.fromMap(Map<String, dynamic> json) {
		return Vehicle(
			vehicleId: json.getString('vehicle_id'),
			equipmentTypeId: json.getInt('equipment_type_id'),
			equipmentTypeName: json.getString('equipment_type_name'),
			equipmentModelId: json.getInt('model_id'),
			colorId: json.getInt('color_id'),
			serialNumber: json.getString('serial_number'),
			chassiNumber: json.getString('chassi_number'),
			yearOfManufacture: json.getInt('year_of_manufacture'),
			price: json.getDouble('price'),
			batteryModel: json.getString('battery_model'),
			batterySerialNumber: json.getString('battery_serial_number'),
			name: json.getString('name'),
			ownerId: json.getInt('owner_id'),
			modelName: json.getString('model_name'),
			licensePlate: json.getString('license_plate'),
			warranty: json.getString('warranty'),
			nextReview: json.getString('next_review'),
			nameUserManual: json.getString('name_user_manual'),
			imgUrl: json.getString('img_url'),
			color: json.getString('color')
		);
	}

	Map<String, dynamic> toMap() {
		return {
			'vehicle_id': vehicleId,
			'equipment_type_id': equipmentTypeId,
			'equipment_type_name': equipmentTypeName,
			'model_id': equipmentModelId,
			'color_id': colorId,
			'serial_number': serialNumber,
			'chassi_number': chassiNumber,
			'year_of_manufacture': yearOfManufacture,
			'price': price,
			'battery_model': batteryModel,
			'battery_serial_number': batterySerialNumber,
			'name': name,
			'owner_id': ownerId,
			'model_name': modelName,
			'license_plate': licensePlate,
			'warranty': warranty,
			'next_review': nextReview,
			'name_user_manual': nameUserManual,
			'img_url': imgUrl,
			'color': color
		};
	}
}
