import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';
import 'package:aride/domain/entities/invoice_store_data.dart';
import 'package:aride/domain/entities/store.dart';

class RegisterVehicleData {
	final List<EquipmentType> equipmentTypes;
	final List<EquipmentModel> equipmentModels;
	final InvoiceStoreData? invoiceStoreData;
	final List<Store> stores;
	final Store? selectedStore;

	const RegisterVehicleData({
		required this.equipmentTypes,
		required this.equipmentModels,
		this.invoiceStoreData,
		this.stores = const [],
		this.selectedStore
	});

	RegisterVehicleData copyWith({
		List<EquipmentType>? equipmentTypes,
		List<EquipmentModel>? equipmentModels,
		InvoiceStoreData? invoiceStoreData,
		bool clearInvoiceStoreData = false,
		List<Store>? stores,
		Store? selectedStore,
		bool clearSelectedStore = false
	}) {
		return RegisterVehicleData(
			equipmentTypes: equipmentTypes ?? this.equipmentTypes,
			equipmentModels: equipmentModels ?? this.equipmentModels,
			invoiceStoreData: clearInvoiceStoreData ?
				null :
				(invoiceStoreData ?? this.invoiceStoreData),
			stores: stores ?? this.stores,
			selectedStore: clearSelectedStore ?
				null :
				(selectedStore ?? this.selectedStore)
		);
	}
}
