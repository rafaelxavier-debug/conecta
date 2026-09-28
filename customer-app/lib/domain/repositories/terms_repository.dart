import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/term.dart';
import 'package:aride/domain/entities/term_of_use.dart';

abstract class TermsRepository {
	Future<List<Term>> getOrganizationTerms(int equipmentType);
	Future<List<TermOfUser>> getUserTerms();
	Future<TermOfUser> getGeneralTerm();
   	Future<bool> checkAcceptance(int termId, int version);
	Future<Unit> acceptTerm(int termId);
}
