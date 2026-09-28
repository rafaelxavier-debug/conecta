import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/presentation/models/history_camera_fit_options.dart';
import 'package:aride/presentation/models/tracking_map_focus_options.dart';

class TrackingMapUtils {
	static const double _markerSize = 40;

	static List<LatLng> getMarkerPoints(List<TrackingPositionItem> positions) {
		return getValidPositions(positions)
			.map((position) => LatLng(position.latitude, position.longitude))
			.toList();
	}

	static List<TrackingPositionItem> getValidPositions(List<TrackingPositionItem> positions) {
		return positions.where(hasValidCoordinates).toList();
	}

	static bool hasValidCoordinates(TrackingPositionItem position) {
		return position.latitude.isFinite &&
			position.longitude.isFinite &&
			position.latitude >= -90 &&
			position.latitude <= 90 &&
			position.longitude >= -180 &&
			position.longitude <= 180;
	}

	static bool hasValidHistoryCoordinates(HistoryPositionItem position) {
		return position.latitude.isFinite &&
			position.longitude.isFinite &&
			position.latitude >= -90 &&
			position.latitude <= 90 &&
			position.longitude >= -180 &&
			position.longitude <= 180;
	}

	static List<Marker> getMarkers(
		List<TrackingPositionItem> positions,
		ValueChanged<TrackingPositionItem> onPositionSelected
	) {
		return getValidPositions(positions)
			.map((position) => getMarker(position, onPositionSelected))
			.toList();
	}

	static Marker getMarker(
		TrackingPositionItem position,
		ValueChanged<TrackingPositionItem> onPositionSelected
	) {
		return Marker(
			point: LatLng(position.latitude, position.longitude),
			width: _markerSize,
			height: _markerSize,
			alignment: Alignment.topCenter,
			child: GestureDetector(
				behavior: HitTestBehavior.opaque,
				onTap: () => onPositionSelected(position),
				child: Image.asset(
					StringConstants.vehicleMarkerAsset,
					width: _markerSize,
					height: _markerSize,
					fit: BoxFit.contain,
					filterQuality: FilterQuality.high,
					cacheWidth: 120
				)
			)
		);
	}

	static int getMapKey(List<LatLng> markerPoints) {
		return Object.hashAll(markerPoints);
	}

	static void focusSelectedPositionOrBounds(TrackingMapFocusOptions options) {
		if (options.selectedPositionId == null) {
			focusBounds(options, getMarkerPoints(options.positions));

			return;
		}

		final TrackingPositionItem? selectedPosition = getSelectedPosition(
			options.positions,
			options.selectedPositionId
		);

		if (selectedPosition == null) return;

		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (!options.isMounted()) return;

			options.mapController.move(
				LatLng(selectedPosition.latitude, selectedPosition.longitude),
				options.maxZoom
			);
		});
	}

	static void focusBounds(TrackingMapFocusOptions options, List<LatLng> markerPoints) {
		final CameraFit? cameraFit = getCameraFit(markerPoints, maxZoom: options.maxZoom);
		if (cameraFit == null) return;

		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (!options.isMounted()) return;

			options.mapController.fitCamera(cameraFit);
		});
	}

	static CameraFit? getCameraFit(List<LatLng> markerPoints, {required double maxZoom}) {
		if (markerPoints.isEmpty) return null;

		return CameraFit.bounds(
			bounds: LatLngBounds.fromPoints(markerPoints),
			padding: const EdgeInsets.all(48),
			maxZoom: maxZoom
		);
	}

	static CameraFit? getHistoryCameraFit(List<LatLng> points, HistoryCameraFitOptions options) {
		if (!options.mapHeight.isFinite || options.mapHeight <= 0) return null;

		final double sheetHeight = options.mapHeight * options.sheetInitialHeightFactor;

		return CameraFit.bounds(
			bounds: points.isEmpty ? options.fallbackBounds : LatLngBounds.fromPoints(points),
			padding: EdgeInsets.fromLTRB(32, 32, 32, sheetHeight + 32),
			maxZoom: options.maxZoom
		);
	}

	static TrackingPositionItem? getSelectedPosition(
		List<TrackingPositionItem> positions,
		int? selectedPositionId
	) {
		if (selectedPositionId == null) return null;

		for (final TrackingPositionItem position in positions) {
			if (!hasValidCoordinates(position)) continue;
			if (position.positionId != selectedPositionId) continue;

			return position;
		}

		return null;
	}
}
