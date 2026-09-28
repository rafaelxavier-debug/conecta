import 'package:flutter/material.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';
import 'package:aride/domain/entities/service_quote_item.dart';
import 'package:aride/domain/entities/service_quote_media.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ServiceQuote {
	static const String _statusSent = 'enviado',
		_statusApproved = 'aprovado';

	final String id, storeName, vehicle, status, mechanicNotes, clientNotes,
		serviceOrderId, sentAt, answeredAt;
	final double totalValue;
	final List<ServiceQuoteItem> items;
	final List<ServiceQuoteMedia> medias;

	bool get isWaitingAnswer => status == _statusSent;

	bool get isApproved => status == _statusApproved;

	Color get statusBackground {
		if (isWaitingAnswer) return AppColors.yellowTint;
		if (isApproved) return AppColors.greenTint;

		return AppColors.lightGrayFill;
	}

	Color get statusForeground {
		if (isWaitingAnswer) return AppColors.black;
		if (isApproved) return AppColors.alertGreen;

		return AppColors.textSecondary;
	}

	ServiceQuote({
		required this.id,
		required this.storeName,
		required this.vehicle,
		required this.status,
		required this.mechanicNotes,
		required this.clientNotes,
		required this.serviceOrderId,
		required this.sentAt,
		required this.answeredAt,
		required this.totalValue,
		required this.items,
		required this.medias
	});

	factory ServiceQuote.fromJson(Map<String, dynamic> json) {
		return ServiceQuote(
			id: json.getString('id'),
			storeName: json.getString('loja_nome'),
			vehicle: json.getString('veiculo'),
			status: json.getString('status'),
			mechanicNotes: json.getString('obs_mecanico'),
			clientNotes: json.getString('obs_cliente'),
			serviceOrderId: json.getString('os_id'),
			sentAt: json.getString('enviado_em'),
			answeredAt: json.getString('respondido_em'),
			totalValue: json.getDouble('valor_total'),
			items: _items(json['itens']),
			medias: _medias(json['midias'])
		);
	}

	static List<ServiceQuoteItem> _items(dynamic items) {
		if (items is! List) return <ServiceQuoteItem>[];

		return items
			.whereType<Map<String, dynamic>>()
			.map(ServiceQuoteItem.fromJson)
			.toList();
	}

	static List<ServiceQuoteMedia> _medias(dynamic medias) {
		if (medias is! List) return <ServiceQuoteMedia>[];

		return medias
			.whereType<Map<String, dynamic>>()
			.map(ServiceQuoteMedia.fromJson)
			.toList();
	}

	String getStatusLabel(AppLocalizations l10n) {
		if (isWaitingAnswer) return l10n.scheduleServiceQuoteStatusWaiting;
		if (isApproved) return l10n.scheduleServiceQuoteStatusApproved;

		return l10n.scheduleServiceQuoteStatusRefused;
	}
}
