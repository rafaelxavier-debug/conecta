import 'package:flutter/material.dart';

import 'package:aride/presentation/models/start_data.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/components/cards/contract_information_card.dart';
import 'package:aride/presentation/components/sections/benefits_section.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/app/config/app_config.dart';

class StartArideContent extends StatelessWidget {
	final AppConfig appConfig;
	final StartData data;

	const StartArideContent({
		super.key,
		required this.appConfig,
		required this.data
	});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			child: Column(
				children: [
					SpacerHeights.h24,

					BenefitsSection(benefitsList: data.benefits, appConfig: appConfig),

					...data.contracts.map(
						(contract) => Padding(
							padding: const EdgeInsets.symmetric(horizontal: 16.0),
							child: ContractInformationCard(
								appConfig: appConfig,
								contract: contract,
								showVirtualPlateWidget: true,
								onTapPayments: () => context.pushPayments(contract: contract),
								onTapCoverages: () => context.pushCoverage(contract: contract)
							)
						)
					),

					SpacerHeights.h48
				]
			)
		);
	}
}
