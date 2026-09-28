import 'package:flutter/material.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';
import 'package:aride/core/extensions/vehicle_label_extension.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ServiceAppointment {
	static const String _statusPending = 'pendente',
		_statusScheduled = 'agendado',
		_statusInProgress = 'em_andamento',
		_statusDone = 'concluido',
		_statusCanceled = 'cancelado';

	final String id, storeName, serviceName, vehicleLabel, dateTime, status,
		notes, rescheduleProposal;

	bool get hasRescheduleProposal => rescheduleProposal.isNotEmpty;

	bool get isPending => status == _statusPending;

	bool get isConfirmed => status == _statusScheduled;

	bool get isCanceled => status == _statusCanceled;

	bool get isDone => status == _statusDone || status == _statusInProgress;

	bool get canCancel => isPending || isConfirmed || hasRescheduleProposal;

	Color get statusBackground {
		if (hasRescheduleProposal) return AppColors.yellowTint;
		if (isConfirmed) return AppColors.greenTint;

		return AppColors.lightGrayFill;
	}

	Color get statusForeground {
		if (hasRescheduleProposal) return AppColors.black;
		if (isConfirmed) return AppColors.alertGreen;
		if (isCanceled) return AppColors.textSecondary;

		return AppColors.black;
	}

	ServiceAppointment({
		required this.id,
		required this.storeName,
		required this.serviceName,
		required this.vehicleLabel,
		required this.dateTime,
		required this.status,
		required this.notes,
		required this.rescheduleProposal
	});

	factory ServiceAppointment.fromJson(Map<String, dynamic> json) {
		return ServiceAppointment(
			id: json.getString('id'),
			storeName: json.getString('loja_nome'),
			serviceName: json.getString('servico_nome'),
			vehicleLabel: json.vehicleLabel('veiculo'),
			dateTime: json.getString('data_hora'),
			status: json.getString('status'),
			notes: json.getString('observacoes'),
			rescheduleProposal: json.getString('reagendamento_proposto_para')
		);
	}

	String getServiceLabel(AppLocalizations l10n) => serviceName.isNotEmpty ?
		serviceName :
		l10n.scheduleServiceHistoryAppointmentLabel;

	String getStatusLabel(AppLocalizations l10n) {
		if (hasRescheduleProposal) {
			return l10n.scheduleServiceAppointmentStatusReschedule;
		}

		if (isConfirmed) return l10n.scheduleServiceAppointmentStatusConfirmed;
		if (isCanceled) return l10n.scheduleServiceAppointmentStatusCanceled;

		return l10n.scheduleServiceAppointmentStatusPending;
	}
}
