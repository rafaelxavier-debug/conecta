import 'package:aride/data/models/request/get_address_positions_request.dart';
import 'package:aride/data/models/request/get_history_position_request.dart';

import 'package:aride/domain/entities/tracking/position_address.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

abstract class TrackingRepository {
	Future<List<TrackingPositionItem>> getLastPositions();
	Future<List<TrackingHistoryDay>> getHistoryPosition(GetHistoryPositionRequest request);
	Future<List<PositionAddress>> getAddressPositions(List<GetAddressPositionRequest> requests);
}
