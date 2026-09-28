import 'package:flutter_map/flutter_map.dart';

class HistoryCameraFitOptions {
	final double mapHeight, sheetInitialHeightFactor;
	final LatLngBounds fallbackBounds;
	final double maxZoom;

	const HistoryCameraFitOptions({
		required this.mapHeight,
		required this.sheetInitialHeightFactor,
		required this.fallbackBounds,
		required this.maxZoom
	});
}
