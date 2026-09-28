class GetAddressPositionRequest {
	final int idPosition;
	final double latitude, longitude;

	const GetAddressPositionRequest({
		required this.idPosition,
		required this.latitude,
		required this.longitude
	});

	Map<String, dynamic> toJson() => {
		'idPosition': idPosition,
		'latitude': latitude,
		'longitude': longitude
	};
}
