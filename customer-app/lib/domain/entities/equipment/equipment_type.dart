import 'package:aride/l10n/app_localizations.dart';

class EquipmentType {
	final int id;
	final String labelKey;

	const EquipmentType({
		required this.id,
		required this.labelKey
	});

	String getLabel(AppLocalizations l10n) {
		switch (labelKey) {
			case 'registerVehicleTypeBicycle':
				return l10n.registerVehicleTypeBicycle;
			case 'registerVehicleTypeEBike':
				return l10n.registerVehicleTypeEBike;
			case 'registerVehicleTypeSelfPropelled':
				return l10n.registerVehicleTypeSelfPropelled;
			case 'registerVehicleTypeMoped':
				return l10n.registerVehicleTypeMoped;
			default:
				return labelKey;
		}
	}
}
