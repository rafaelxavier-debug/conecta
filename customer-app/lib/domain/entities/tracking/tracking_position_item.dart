import 'package:aride/core/extensions/safe_parsing_extension.dart';

class TrackingPositionItem {
	final int positionId, trackerSlot, eventId, speed;
	final String trackedUnitIntegrationCode,
		trackedUnit,
		eventDate,
		updateDate,
		address,
		eventName,
		name,
		lastUpdatedAt,
		trackerUnitIntegrationCode;
	final bool isIgnitionOn, isGpsValid;
	final double latitude, longitude, backupBatteryLevel, odometer;
	final int? batteryPercent, speedKmh, odometerKm;
	final bool hasTelemetry, isSafeZoneEnabled;
	final int safeZoneRadiusMeters, trackerUnitType, trackerOrder;

	TrackingPositionItem({
		this.positionId = 0,
		this.trackerSlot = 0,
		this.eventId = 0,
		this.speed = 0,
		this.trackedUnitIntegrationCode = '',
		this.trackedUnit = '',
		this.eventDate = '',
		this.updateDate = '',
		this.address = '',
		this.eventName = '',
		this.name = '',
		this.lastUpdatedAt = '',
		this.trackerUnitIntegrationCode = '',
		this.isIgnitionOn = false,
		this.isGpsValid = false,
		this.latitude = 0,
		this.longitude = 0,
		this.backupBatteryLevel = 0,
		this.odometer = 0,
		this.batteryPercent,
		this.speedKmh,
		this.odometerKm,
		this.hasTelemetry = true,
		// TODO: Implementar valor real quando disponível na API.
		this.isSafeZoneEnabled = false,
		// TODO: Implementar valor real quando disponível na API.
		this.safeZoneRadiusMeters = 50,
		// TODO: Implementar valor real quando disponível na API.
		this.trackerUnitType = 1,
		this.trackerOrder = 0
	});

	factory TrackingPositionItem.fromJson(Map<String, dynamic>? json) {
		if (json == null) return TrackingPositionItem();

		return TrackingPositionItem(
			positionId: json.getInt('id_position'),
			trackerSlot: json.getInt('tracker_slot'),
			eventId: json.getInt('id_event'),
			speed: json.getInt('speed'),
			trackedUnitIntegrationCode: json.getString(
				'tracked_unit_integration_code'
			),
			trackedUnit: json.getString('tracked_unit'),
			eventDate: json.getString('event_date'),
			updateDate: json.getString('update_date'),
			address: json.getString('address'),
			eventName: json.getString('event_name'),
			name: json.getString('tracked_unit'),
			lastUpdatedAt: _getLastUpdatedAt(json),
			trackerUnitIntegrationCode: json.getString(
				'tracked_unit_integration_code'
			),
			isIgnitionOn: json.getBool('ignition'),
			isGpsValid: json.getBool('valid_gps'),
			latitude: json.getDouble('latitude'),
			longitude: json.getDouble('longitude'),
			backupBatteryLevel: json.getDouble('backup_battery_level'),
			odometer: json.getDouble('odometer'),
			batteryPercent: json.getDouble('backup_battery_level').toIntOrNull(),
			speedKmh: json.getInt('speed'),
			odometerKm: json.getDouble('odometer').toIntOrNull(),
			hasTelemetry: json.getBool('valid_gps'),
			trackerUnitType: _getTrackerUnitType(json),
			trackerOrder: json.getInt('tracker_slot')
		);
	}

	String get displayName => name.isNotEmpty ? name : trackedUnit;

	static String _getLastUpdatedAt(Map<String, dynamic> json) {
		final String updateDate = json.getString('update_date');

		return updateDate.isEmpty ? json.getString('event_date') : updateDate;
	}

	static int _getTrackerUnitType(Map<String, dynamic> json) {
		final int trackedUnitType = json.getInt('tracked_unit_type');
		if (trackedUnitType != 0) return trackedUnitType;

		final int trackedUnitTypeId = json.getInt('id_tracked_unit_type');

		return trackedUnitTypeId == 0 ? 1 : trackedUnitTypeId;
	}
}
