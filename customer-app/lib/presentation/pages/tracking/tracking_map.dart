import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/presentation/models/tracking_map_data.dart';
import 'package:aride/presentation/models/tracking_map_focus_options.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/utils/tracking_map_utils.dart';

class TrackingMapCallbacks {
	final VoidCallback onRefreshPressed;
	final ValueChanged<TrackingPositionItem> onPositionSelected;

	const TrackingMapCallbacks({
		required this.onRefreshPressed,
		required this.onPositionSelected
	});
}

class TrackingMap extends StatefulWidget {
	final AppConfig appConfig;
	final TrackingMapData mapData;
	final List<TrackingPositionItem> positions;
	final int? selectedPositionId;
	final int selectedPositionVersion;
	final double heightFactor, sheetInitialHeightFactor;
	final TrackingMapCallbacks callbacks;

	const TrackingMap({
		super.key,
		required this.appConfig,
		required this.mapData,
		required this.positions,
		required this.selectedPositionId,
		required this.selectedPositionVersion,
		required this.heightFactor,
		required this.sheetInitialHeightFactor,
		required this.callbacks
	});

	@override
	State<TrackingMap> createState() => _TrackingMapState();
}

class _TrackingMapState extends State<TrackingMap> {
	late final MapController _mapController;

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
	void didUpdateWidget(covariant TrackingMap oldWidget) {
		super.didUpdateWidget(oldWidget);

		if (oldWidget.selectedPositionVersion == widget.selectedPositionVersion) {
			return;
		}

		TrackingMapUtils.focusSelectedPositionOrBounds(
			TrackingMapFocusOptions(
				mapController: _mapController,
				positions: widget.positions,
				selectedPositionId: widget.selectedPositionId,
				maxZoom: widget.mapData.initialZoom,
				isMounted: () => mounted
			)
		);
	}

	@override
	Widget build(BuildContext context) {
		final List<LatLng> markerPoints = TrackingMapUtils.getMarkerPoints(
			widget.positions,
		);

		return LayoutBuilder(
			builder: (context, constraints) {
				return FractionallySizedBox(
					heightFactor: widget.heightFactor,
					widthFactor: 1,
					child: Stack(
						children: [
							FlutterMap(
								mapController: _mapController,
								key: ValueKey<int>(TrackingMapUtils.getMapKey(markerPoints)),
								options: MapOptions(
									initialCameraFit: TrackingMapUtils.getCameraFit(
										markerPoints,
										maxZoom: widget.mapData.initialZoom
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
												colorFilter: ColorFilter.matrix(
													widget.mapData.lightMapColorMatrix,
												),
												child: tileWidget
											);
										},
										tileProvider: NetworkTileProvider(
											headers: {
												'User-Agent':
													'${widget.appConfig.appName} '
													'(+${widget.appConfig.website})'
											},
											cachingProvider: BuiltInMapCachingProvider.getOrCreateInstance(
												tileKeyGenerator: (url) =>
													BuiltInMapCachingProvider.uuidTileKeyGenerator(
														'$url|'
														'${widget.mapData.tileCacheNamespace}'
													)
											)
										)
									),

									MarkerLayer(
										markers: TrackingMapUtils.getMarkers(
											widget.positions,
											widget.callbacks.onPositionSelected
										)
									)
								]
							),

							Positioned(
								right: 24,
								bottom: 24 +
									constraints.maxHeight * 
									(widget.heightFactor - widget.sheetInitialHeightFactor),
								child: _buildMapButton(
									icon: Icons.autorenew,
									onPressed: widget.callbacks.onRefreshPressed
								)
							)
						]
					)
				);
			}
		);
	}

	Widget _buildMapButton({
		required IconData icon,
		required VoidCallback onPressed
	}) {
		return ConstrainedBox(
			constraints: const BoxConstraints.tightFor(
				width: 40,
				height: 40
			),
			child: Material(
				color: AppColors.white,
				shape: const CircleBorder(
					side: BorderSide(
						color: AppColors.trackingMapControlBorder,
						width: 2
					),
				),
				child: IconButton(
					onPressed: onPressed,
					padding: EdgeInsets.zero,
					constraints: const BoxConstraints.tightFor(
						width: 40,
						height: 40
					),
					icon: Icon(icon),
					iconSize: 24,
					color: AppColors.trackingMapControlIcon
				)
			)
		);
	}
}
