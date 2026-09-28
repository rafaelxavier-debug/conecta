abstract class NotificationConsentRepository {
	Future<bool> hasNotificationConsentBeenShown(String userId);
	Future<bool> markNotificationConsentAsShown(String userId);
}
