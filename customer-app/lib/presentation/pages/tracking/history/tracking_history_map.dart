import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/presentation/models/history_camera_fit_options.dart';
import 'package:aride/presentation/models/tracking_map_data.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/tracking_map_utils.dart';

class TrackingHistoryMap extends StatefulWidget {
	final AppConfig appConfig;
	final TrackingMapData mapData;
	final double sheetInitialHeightFactor;
	final List<TrackingHistoryDay> history;
	final HistoryPositionItem? selectedPosition;

	const TrackingHistoryMap({
		super.key,
		required this.appConfig,
		required this.mapData,
		required this.sheetInitialHeightFactor,
		required this.history,
		this.selectedPosition
	});

	@override
	State<TrackingHistoryMap> createState() => _TrackingHistoryMapState();
}

class _TrackingHistoryMapState extends State<TrackingHistoryMap> {
	static const double _maximumRouteZoom = 18;
	static final LatLngBounds _brazilBounds = LatLngBounds(
		LatLng(-33.75, -73.99),
		LatLng(5.27, -34.79)
	);

	late final MapController _mapController;

	List<List<LatLng>> get _dayPoints => widget.history
		.map((day) => day.positions
			.where(TrackingMapUtils.hasValidHistoryCoordinates)
			.map((position) => LatLng(position.latitude, position.longitude))
			.toList())
		.where((points) => points.isNotEmpty)
		.toList();

	List<LatLng> get _allPoints => _dayPoints.expand((points) => points).toList();

	@override
	void initState() {
		super.initState();
		_mapController = MapController();
	}

	@override
	void dispose() {
		_mapController.dispose();
		super.dispose();
	}

	@override
	void didUpdateWidget(covariant TrackingHistoryMap oldWidget) {
		super.didUpdateWidget(oldWidget);

		if (oldWidget.history == widget.history) return;

		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (!mounted) return;

			final CameraFit? cameraFit = TrackingMapUtils.getHistoryCameraFit(
				_allPoints,
				HistoryCameraFitOptions(
					mapHeight: context.size?.height ?? 0,
					sheetInitialHeightFactor: widget.sheetInitialHeightFactor,
					fallbackBounds: _brazilBounds,
					maxZoom: _maximumRouteZoom
				)
			);
			if (cameraFit == null) return;

			_mapController.fitCamera(cameraFit);
		});
	}

	@override
	Widget build(BuildContext context) {
		return LayoutBuilder(
			builder: (context, constraints) {
				return FlutterMap(
					mapController: _mapController,
					options: MapOptions(
						initialCameraFit: TrackingMapUtils.getHistoryCameraFit(
							_allPoints,
							HistoryCameraFitOptions(
								mapHeight: constraints.maxHeight,
								sheetInitialHeightFactor: widget.sheetInitialHeightFactor,
								fallbackBounds: _brazilBounds,
								maxZoom: _maximumRouteZoom
							)
						),
						interactionOptions: const InteractionOptions(
							flags: InteractiveFlag.all
						)
					),
					children: [
						TileLayer(
							urlTemplate: widget.mapData.tileUrlTemplate,
							userAgentPackageName: widget.appConfig.clientId,
							tileBuilder: (context, tileWidget, _) {
								return ColorFiltered(
									colorFilter: ColorFilter.matrix(widget.mapData.lightMapColorMatrix),
									child: tileWidget
								);
							},
							tileProvider: NetworkTileProvider(
								headers: {
									'User-Agent': '${widget.appConfig.appName} (+${widget.appConfig.website})'
								},
								cachingProvider: BuiltInMapCachingProvider.getOrCreateInstance(
									tileKeyGenerator: (url) => BuiltInMapCachingProvider.uuidTileKeyGenerator(
										'$url|${widget.mapData.tileCacheNamespace}'
									)
								)
							)
						),

						PolylineLayer(
							polylines: _dayPoints
								.where((points) => points.length > 1)
								.map((points) => Polyline(points: points, color: AppColors.black, strokeWidth: 5))
								.toList()
						),

						if (widget.selectedPosition case final position?)
							MarkerLayer(
								markers: [
									Marker(
										point: LatLng(position.latitude, position.longitude),
										width: 48,
										height: 48,
										alignment: Alignment.topCenter,
										child: Image.asset(
											StringConstants.vehicleMarkerAsset,
											key: const ValueKey<String>('tracking-history-selected-position'),
											fit: BoxFit.contain,
											filterQuality: FilterQuality.high,
											cacheWidth: 120
										)
									)
								]
							)
					]
				);
			}
		);
	}
}
