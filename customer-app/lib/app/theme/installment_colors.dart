import 'package:flutter/material.dart';

class InstallmentColors {
	final Color paid, paidBackground, paidBorder;
	final Color pending, pendingBackground, pendingBorder;
	final Color overdue, overdueBackground, overdueBorder;

	const InstallmentColors({
		required this.paid,
		required this.paidBackground,
		required this.paidBorder,
		required this.pending,
		required this.pendingBackground,
		required this.pendingBorder,
		required this.overdue,
		required this.overdueBackground,
		required this.overdueBorder
	});
}
