enum StoreType {
	proprio,
	franqueado,
	unknown
}

extension StoreTypeX on StoreType {
	static StoreType fromString(String? value) {
		switch (value) {
			case 'Próprio':
				return StoreType.proprio;
			case 'Franqueado':
				return StoreType.franqueado;
			default:
				return StoreType.unknown;
		}
	}

	String get value {
		switch (this) {
			case StoreType.proprio:
				return 'Próprio';
			case StoreType.franqueado:
				return 'Franqueado';
			default:
				return 'Unknown';
		}
	}
}
