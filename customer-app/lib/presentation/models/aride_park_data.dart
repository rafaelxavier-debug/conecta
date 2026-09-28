import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/entities/aride_park_benefits.dart';

class ArideParkData {
	List<ArideParkBenefits> arideParkBenefits;
	List<Benefits> benefits;

	ArideParkData({required this.arideParkBenefits, required this.benefits});
}
