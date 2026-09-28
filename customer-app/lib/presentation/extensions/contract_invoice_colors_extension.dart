import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:flutter/material.dart';

extension ContractInvoiceColorsExtension on ContractInvoice {
	Color resolveBorderColor(AppConfig config, {Color? override}) {
		if (override != null) return Colors.transparent;

		if (isOverdue) return config.installmentColors.overdueBorder;
		if (isPending) return config.installmentColors.pendingBorder;

		return config.installmentColors.paidBorder;
	}

	Color resolveBackgroundColor(AppConfig config, {Color? override}) {
		if (override != null) return Colors.transparent;

		if (isOverdue) return config.installmentColors.overdueBackground;
		if (isPending) return config.installmentColors.pendingBackground;

		return config.installmentColors.paidBackground;
	}

	Color resolveMainColor(AppConfig config) {
		if (isOverdue) return config.installmentColors.overdue;
		if (isPending) return config.installmentColors.pending;
		
		return config.installmentColors.paid;
	}
}
