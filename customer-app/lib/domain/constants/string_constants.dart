abstract class StringConstants {
	// region Regex
	static const String uppercaseRegex = r'[A-Z]',
		lowercaseRegex = r'[a-z]',
		numberRegex = r'\d',
		onlyNumberRegex = r'\D',
		currencyAllowedCharsRegex = r'[^0-9,\.]',
		specialCharRegex = r'[!@#\$&*~%^()_\-+=<>?/{}.,;:]',
		lettersWithSpacesRegex = r'^[A-Za-zÀ-ÿ\s]+$',
		zipCodeRegex = r'^\d{5}-\d{3}$',
		numericOnlyRegex = r'^\d+$',
		cardExpiryRegex = r'^\d{2}/\d{2}$',
		birthDateRegex = r'^\d{2}/\d{2}/\d{4}$',
		emailRegex = r"^[a-zA-Z0-9.!#%&'*+/=?^_`{|}~-]+@"
			r'[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?'
			r'(?:\.[a-zA-Z0-9-]+)+$';
	// endregion Regex

	// region Date
	static const String dateFormatBr = 'dd/MM/yyyy',
		dateTimeFormatBr = 'dd/MM/yyyy HH:mm',
		dateFormatIso = 'yyyy-MM-dd',
		dateTimeFormatIso = 'yyyy-MM-dd\'T\'HH:mm:ss';
	// endregion Date

	// region Accents and others
	static const String withAccent = 'áàâãäéèêëíìîïóòôõöúùûüç',
		withoutAccent = 'aaaaaeeeeiiiiooooouuuuc';
	// endregion Accents and others

	// region Symbols
	static const String dot = '.',
		comma = ',',
		slash = '/',
		questionMark = '?',
		empty = '';
	// endregion Symbols

	// region Others
	static const String male = 'm',
		female = 'f',
		masculine = 'Masculino',
		feminine = 'Feminino',
		phoneAssistance24h = '0800 799 9941',
		arideChatbot = 'https://aride.bitrix24.com.br/online/chatbot',
		arideParkList = 'http://google.com/maps/d/u/1/viewer?mid=1L74hLW85EgXp2ttyg-sksEHzfmFlYok',
		eclubHostPage = 'https://eclub.motochefeconecta.com.br/',
		menuEditVehicle = 'editVehicle',
		menuDeleteVehicle = 'deleteVehicle',
		productHashId = '0clWl',
		slideWelcome = 'welcome',
		slideContent = 'content',
		phoneHintMask = '(00) 00000-0000';
	// endregion Others

	// region Tracking
	static const String trackingApiClientInstanceName = 'trackingApiClient',
		openStreetMapTileUrlTemplate = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
		openStreetMapTileCacheNamespace = 'identified-client-v1',
		vehicleMarkerAsset = 'assets/icons/vehicle_marker.png';
	// endregion Tracking
}
