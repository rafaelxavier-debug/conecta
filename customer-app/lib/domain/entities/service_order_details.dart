import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/domain/entities/service_order_checklist_item.dart';
import 'package:aride/domain/entities/service_order_item.dart';

class ServiceOrderDetails {
	final String id, storeName, status, problemDescription, diagnosis,
		openedAt, concludedAt;
	final double totalValue;
	final List<ServiceOrderItem> items;
	final List<ServiceOrderChecklistItem> checklist;

	ServiceOrderDetails({
		required this.id,
		required this.storeName,
		required this.status,
		required this.problemDescription,
		required this.diagnosis,
		required this.openedAt,
		required this.concludedAt,
		required this.totalValue,
		required this.items,
		required this.checklist
	});

	factory ServiceOrderDetails.fromJson(Map<String, dynamic> json) {
		return ServiceOrderDetails(
			id: json.getString('id'),
			storeName: json.getString('loja_nome'),
			status: json.getString('status'),
			problemDescription: json.getString('descricao_problema'),
			diagnosis: json.getString('diagnostico'),
			openedAt: json.getString('data_abertura'),
			concludedAt: json.getString('data_conclusao'),
			totalValue: json.getDouble('valor_total'),
			items: _items(json['itens']),
			checklist: _checklist(json['checklist'])
		);
	}

	static List<ServiceOrderItem> _items(dynamic items) {
		if (items is! List) return <ServiceOrderItem>[];

		return items
			.whereType<Map<String, dynamic>>()
			.map(ServiceOrderItem.fromJson)
			.toList();
	}

	static List<ServiceOrderChecklistItem> _checklist(dynamic checklist) {
		if (checklist is! List) return <ServiceOrderChecklistItem>[];

		return checklist
			.whereType<Map<String, dynamic>>()
			.map(ServiceOrderChecklistItem.fromJson)
			.toList();
	}
}
