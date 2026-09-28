import 'package:flutter/material.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/presentation/components/vehicle/vehicle_informations_card.dart';
import 'package:aride/presentation/pages/coverage/coverage_contract_card.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageMotochefeHeader extends StatelessWidget {
	final Vehicle? vehicle;
	final Contract contract;

	const CoverageMotochefeHeader({
		super.key,
		this.vehicle,
		required this.contract,
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				if (vehicle != null) ...[
					VehicleInformationsCard(
						vehicle: vehicle!,
						linkDownloadContract: contract.linkDownloadContract,
					),

					const Divider(
						height: 24,
						thickness: 1,
						color: AppColors.inputBorder,
					),
				],

				CoverageContractCard(
					contract: contract,
					nextReview: vehicle?.nextReview ?? '',
				),
			],
		);
	}
}
