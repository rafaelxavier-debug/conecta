import 'package:aride/domain/entities/card.dart';
import 'package:aride/domain/entities/club_cover.dart';
import 'package:aride/domain/entities/insure.dart';
import 'package:aride/domain/entities/plan.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Contract {
	String contractId, contractCode, termOfContract, 
		contractGeneralStatus, paymentStatus,
		linkDownloadContract, licensePlate;
	int contractGeneralStatusId, paymentStatusId;
	InsuredItem? insuredItem;
	Plan? plan;
	Card? card;

	Contract({
		this.contractId = '',
		this.contractCode = '',
		this.termOfContract = '',
		this.contractGeneralStatus = '',
		this.paymentStatus = '',
		this.linkDownloadContract = '',
		this.licensePlate = '',
		this.contractGeneralStatusId = 0,
		this.paymentStatusId = 0,
		this.insuredItem,
		this.plan,
		this.card,
	});

	factory Contract.fromJson(Map<String, dynamic>? json) {
		if (json == null) return Contract();

		final Plan plan = Plan.fromJson(json['plan'] as Map<String, dynamic>?);
		if (!plan.hasClub && json.getBool('has_club')) {
			plan.hasClub = true;
		}
		if (plan.clubName.isEmpty && json.getString('club_name').isNotEmpty) {
			plan.clubName = json.getString('club_name');
		}
		if (plan.clubDescription.isEmpty && json.getString('club_description').isNotEmpty) {
			plan.clubDescription = json.getString('club_description');
		}
		if (plan.clubCovers.isEmpty && json['club_covers'] is List) {
			plan.clubCovers = (json['club_covers'] as List)
				.map((e) => ClubCover.fromJson(e as Map<String, dynamic>?))
				.toList();
		}

		return Contract(
			contractId: json.getString('contract_id'),
			contractCode: json.getString('contract_code'),
			termOfContract: json.getString('term_of_contract'),
			contractGeneralStatus: json.getString('contract_general_status'),
			linkDownloadContract: json.getString('link_download_contract'),
			paymentStatus: json.getString('payment_status'),
			licensePlate: json.getString('license_plate'),
			contractGeneralStatusId: json.getInt('contract_general_status_id'),
			paymentStatusId: json.getInt('payment_status_id'),
			insuredItem: InsuredItem.fromJson(json['insured_item']),
			plan: plan,
			card: Card.fromJson(json['card']),
		);
	}

	String getStatus() => contractGeneralStatus.toLowerCase();

	bool get isActive => getStatus() == 'ativo';
	bool get isCanceled => getStatus() == 'cancelado';
	bool get isExpired => getStatus() == 'expirado';
	bool get isPending => getStatus() == 'pendente';
	bool get isSuspended => getStatus() == 'suspenso';

	bool get isPaymentPaid => paymentStatus.toLowerCase() == 'pago';
	bool get isPaymentPending => paymentStatus.toLowerCase() == 'pendente';
	bool get isPaymentOverdue => paymentStatus.toLowerCase() == 'vencido';
}
