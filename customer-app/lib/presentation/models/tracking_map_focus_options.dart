import 'package:flutter_map/flutter_map.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

class TrackingMapFocusOptions {
	final MapController mapController;
	final List<TrackingPositionItem> positions;
	final int? selectedPositionId;
	final double maxZoom;
	final bool Function() isMounted;

	const TrackingMapFocusOptions({
		required this.mapController,
		required this.positions,
		required this.selectedPositionId,
		required this.maxZoom,
		required this.isMounted
	});
}
