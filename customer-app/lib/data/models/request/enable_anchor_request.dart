class EnableAnchorRequest {
	final String unitTrackerIntegrationCode;
	final int tolerance, typeUnitTracker, trackerOrder;

	EnableAnchorRequest({
		required this.unitTrackerIntegrationCode,
		required this.tolerance,
		required this.typeUnitTracker,
		required this.trackerOrder
	});
}
