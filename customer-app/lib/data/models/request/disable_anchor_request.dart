class DisableAnchorRequest {
	final String unitTrackerIntegrationCode;
	final int typeUnitTracker, trackerOrder;

	DisableAnchorRequest({
		required this.unitTrackerIntegrationCode,
		required this.typeUnitTracker,
		required this.trackerOrder
	});
}
