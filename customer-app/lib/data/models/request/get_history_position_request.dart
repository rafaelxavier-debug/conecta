class GetHistoryPositionRequest {
	final int trackedUnitType;
	final String trackedUnitIntegrationCode, startDatePosition, endDatePosition;

	GetHistoryPositionRequest({
		required this.trackedUnitType,
		required this.trackedUnitIntegrationCode,
		required this.startDatePosition,
		required this.endDatePosition
	});
}
