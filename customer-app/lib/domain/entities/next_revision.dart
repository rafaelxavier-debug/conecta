import 'package:aride/core/extensions/safe_parsing_extension.dart';

class NextRevision {
	final String vehicleRef, lastRevision, suggestedDate, base;
	final int intervalMonths;

	bool get hasSuggestion => suggestedDate.isNotEmpty;

	NextRevision({
		required this.vehicleRef,
		required this.lastRevision,
		required this.suggestedDate,
		required this.base,
		required this.intervalMonths
	});

	factory NextRevision.fromJson(Map<String, dynamic> json) {
		return NextRevision(
			vehicleRef: json.getString('veiculo_ref'),
			lastRevision: json.getString('ultima_revisao'),
			suggestedDate: json.getString('proxima_revisao_sugerida'),
			base: json.getString('base'),
			intervalMonths: json.getInt('intervalo_meses')
		);
	}
}
