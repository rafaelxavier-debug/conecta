import 'package:aride/domain/entities/support/support.dart';

import 'package:aride/domain/repositories/support_repository.dart';

class SupportRepositoryImpl implements SupportRepository {
	final List<Support> supportList;

	SupportRepositoryImpl(this.supportList);

	@override
	Future<List<Support>> getSupportList() async {
		return supportList;
	}
}
