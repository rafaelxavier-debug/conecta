import 'package:aride/domain/entities/store.dart';

abstract class StoreRepository {
	Future<List<Store>> getStoreList();
}
