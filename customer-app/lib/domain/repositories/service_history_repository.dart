import 'package:aride/domain/entities/next_revision.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/domain/entities/service_order_details.dart';

abstract class ServiceHistoryRepository {
	Future<List<ServiceHistoryItem>> getHistory();
	Future<List<ServiceHistoryItem>> getOpenServiceOrders();
	Future<ServiceOrderDetails> getServiceOrder(String id);
	Future<NextRevision> getNextRevision(String vehicleRef);
}
