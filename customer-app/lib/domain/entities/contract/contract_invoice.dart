import 'dart:ui';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class ContractInvoice {
	String id, amount, dueAt, status;
	int statusId;

	ContractInvoice({
		this.id = '',
		this.amount = '',
		this.dueAt = '',
		this.status = '',
		this.statusId = 0,
	});

	factory ContractInvoice.fromJson(Map<String, dynamic>? json) {
		if (json == null) return ContractInvoice();

		return ContractInvoice(
			id: json.getString('id'),
			amount: json.getString('amount'),
			dueAt: json.getString('dueAt'),
			status: json.getString('status'),
			statusId: json.getInt('statusId')
		);
	}

	String getStatus() => status.toLowerCase();

	bool get isPaid => getStatus() == 'pago';
	bool get isPending => getStatus() == 'pendente';
	bool get isOverdue => getStatus() == 'parcela não processada';

	Color getColor(AppConfig appConfig) {
		if (isPaid) return AppColors.alertGreen;
		if (isPending) return appConfig.primaryColor;
		if (isOverdue) return AppColors.alertRed;

		return AppColors.black;
	}
}
