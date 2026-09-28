import 'package:aride/domain/entities/service_type.dart';

abstract class ServiceTypeRepository {
	Future<List<ServiceType>> getServiceTypes();
	Future<List<ServiceType>> getOtherServiceTypes();
}
