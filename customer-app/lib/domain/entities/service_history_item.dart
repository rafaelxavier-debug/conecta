import 'package:flutter/material.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';
import 'package:aride/core/extensions/vehicle_label_extension.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ServiceHistoryItem {
	static const String _typeServiceOrder = 'os',
		_statusDoneAppointment = 'concluido',
		_statusDoneServiceOrder = 'concluida';

	final String type, id, status, storeName, serviceName, vehicleLabel, date;
	final double totalValue;

	bool get isServiceOrder => type == _typeServiceOrder;

	bool get isDone =>
		status == _statusDoneAppointment || status == _statusDoneServiceOrder;

	Color get statusBackground =>
		isDone ? AppColors.greenTint : AppColors.yellowTint;

	Color get statusForeground =>
		isDone ? AppColors.alertGreen : AppColors.black;

	ServiceHistoryItem({
		required this.type,
		required this.id,
		required this.status,
		required this.storeName,
		required this.serviceName,
		required this.vehicleLabel,
		required this.date,
		required this.totalValue
	});

	factory ServiceHistoryItem.fromJson(Map<String, dynamic> json) {
		return ServiceHistoryItem(
			type: json.getString('tipo'),
			id: json.getString('id'),
			status: json.getString('status'),
			storeName: json.getString('loja_nome'),
			serviceName: json.getString('servico_nome'),
			vehicleLabel: json.vehicleLabel('veiculo'),
			date: json.getString('data'),
			totalValue: json.getDouble('valor_total')
		);
	}

	String getStatusLabel(AppLocalizations l10n) => isDone ?
		l10n.scheduleServiceHistoryDone :
		l10n.scheduleServiceStatusInProgress;

	String getServiceLabel(AppLocalizations l10n) =>
		serviceName.isNotEmpty ? serviceName : _typeLabel(l10n);

	String _typeLabel(AppLocalizations l10n) => isServiceOrder ?
		l10n.scheduleServiceHistoryOrderLabel :
		l10n.scheduleServiceHistoryAppointmentLabel;
}
