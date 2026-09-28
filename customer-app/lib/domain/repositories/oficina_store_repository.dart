import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/store_service.dart';

abstract class OficinaStoreRepository {
	Future<List<Store>> getOficinaStores();
	Future<List<StoreService>> getStoreServices(String storeId);
}
