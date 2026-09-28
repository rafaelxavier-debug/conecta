class NotificationConstants {
	static const String channelId = 'high_importance_channel',
		channelName = 'Notificações Importantes',
		channelDescription = 'Canal para notificações importantes do app',
		savedNotificationsKey = 'saved_notifications',
		androidIcon = '@mipmap/ic_launcher';

	static const bool iosPresentAlert = true,
		iosPresentBadge = true,
		iosPresentSound = true;

	static const int maxTokenRetryAttempts = 3;
}
