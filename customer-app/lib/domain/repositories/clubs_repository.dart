import 'package:aride/domain/entities/benefits.dart';

abstract class ClubsRepository {
	Future<List<Benefits>> getBenefits();
}
