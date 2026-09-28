enum EClubBridgeEvent {
	authenticated('ECLUB_AUTHENTICATED'),
	authFailed('ECLUB_AUTH_FAILED'),
	navigateBack('ECLUB_NAVIGATE_BACK_TO_SUPER_APP'),
	error('ECLUB_ERROR');

	final String eventName;

	const EClubBridgeEvent(this.eventName);

	static EClubBridgeEvent? fromName(String name) {
		for (final EClubBridgeEvent event in EClubBridgeEvent.values) {
			if (event.eventName == name) return event;
		}

		return null;
	}
}
