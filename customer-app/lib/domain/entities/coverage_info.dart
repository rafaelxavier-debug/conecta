import 'package:aride/domain/entities/coverage_vehicle_info.dart';
import 'package:aride/domain/entities/coverage_contract_info.dart';
import 'package:aride/domain/entities/coverage_club_section.dart';
import 'package:aride/domain/entities/coverage_insurance_item.dart';

class CoverageInfo {
	final CoverageVehicleInfo? vehicle;
	final CoverageContractInfo contract;
	final List<CoverageClubSection> clubSections;
	final List<CoverageInsuranceItem> insuranceItems;

	const CoverageInfo({
		this.vehicle,
		required this.contract,
		required this.clubSections,
		required this.insuranceItems,
	});
}
