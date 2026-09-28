class CoverageContractInfo {
	final String contractNumber;
	final bool isActive;
	final String validityPeriod;
	final String? nextReview;

	const CoverageContractInfo({
		required this.contractNumber,
		required this.isActive,
		required this.validityPeriod,
		this.nextReview,
	});
}
