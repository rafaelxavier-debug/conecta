import 'package:aride/domain/constants/string_constants.dart';

class TrackingMapData {
	final double initialZoom;
	final List<double> lightMapColorMatrix;
	final String tileUrlTemplate;
	final String tileCacheNamespace;

	const TrackingMapData({
		required this.initialZoom,
		required this.lightMapColorMatrix,
		required this.tileUrlTemplate,
		required this.tileCacheNamespace
	});

	const TrackingMapData.initial()
		: this(
			initialZoom: 13,
			lightMapColorMatrix: const [
				0.089292,
				0.300384,
				0.030324,
				0,
				145,
				0.089292,
				0.300384,
				0.030324,
				0,
				145,
				0.089292,
				0.300384,
				0.030324,
				0,
				145,
				0,
				0,
				0,
				1,
				0
			],
			tileUrlTemplate: StringConstants.openStreetMapTileUrlTemplate,
			tileCacheNamespace: StringConstants.openStreetMapTileCacheNamespace
			);
}
