import 'package:aride/domain/entities/support/support.dart';

abstract class SupportRepository {
	Future<List<Support>> getSupportList();
}
