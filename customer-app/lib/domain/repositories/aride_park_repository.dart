import 'package:aride/domain/entities/aride_park_benefits.dart';

abstract class ArideParkRepository {
	Future<List<ArideParkBenefits>> getArikeParkBenefictsList();
}
