import 'package:aride/domain/entities/zipcode_address.dart';

abstract class ZipCodeRepository {
	Future<ZipCodeAddress> getZipCode(String zipcode);
}
