import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/components/sections/section_title.dart';
import 'package:aride/presentation/components/itens/service_item.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ServicesSection extends StatelessWidget {
	static const double _circleDiameter = 56.0;
	static const double _defaultLeftMargin = 24.0;
	static const double _itemTextPadding = 16.0;

	final AppConfig appConfig;
	final VoidCallback onContracts, onTracking, onSchedule, onEclub;

	const ServicesSection({
		super.key,
		required this.appConfig,
		required this.onContracts,
		required this.onTracking,
		required this.onSchedule,
		required this.onEclub
	});

	Widget get _checklistIcon => SvgPicture.asset(
		'assets/icons/checklist.svg',
		width: 18,
		height: 18,
		colorFilter: ColorFilter.mode(AppColors.black, BlendMode.srcIn)
	);

	double _measureWidth(BuildContext context, List<String> labels) {
		final textScaler = MediaQuery.textScalerOf(context);
		double maxWidth = _circleDiameter;
		for (final label in labels) {
			final painter = TextPainter(
				text: TextSpan(text: label, style: TextStyles.serviceItemTitle),
				textDirection: TextDirection.ltr,
				textScaler: textScaler
			)..layout();
			if (painter.width > maxWidth) maxWidth = painter.width;
		}

		return maxWidth + _itemTextPadding;
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;
		final List<String> labels = [
			l10n.eclubTitle,
			l10n.homeServicesInsurance,
			l10n.homeServicesTracking,
			l10n.homeServicesSchedule
		];
		final double itemWidth = _measureWidth(context, labels);
		final double leftPadding = math.max(
			0.0,
			_defaultLeftMargin - (itemWidth - _circleDiameter) / 2.0
		);

		return Column(
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				SectionTitle(title: l10n.homeServices),

				SpacerHeights.h16,

				SingleChildScrollView(
					scrollDirection: Axis.horizontal,
					padding: EdgeInsets.fromLTRB(leftPadding, 0, 24, 0),
					child: Row(
						crossAxisAlignment: CrossAxisAlignment.start,
						mainAxisAlignment: MainAxisAlignment.center,
						mainAxisSize: MainAxisSize.min,
						children: [
							ServiceItem(
								icon: Icons.loyalty_outlined,
								label: l10n.eclubTitle,
								onTap: onEclub,
								width: itemWidth
							),

							ServiceItem(
								iconWidget: _checklistIcon,
								label: l10n.homeServicesInsurance,
								onTap: onContracts,
								width: itemWidth
							),

							ServiceItem(
								icon: Icons.near_me_outlined,
								label: l10n.homeServicesTracking,
								onTap: onTracking,
								width: itemWidth
							),

							ServiceItem(
								icon: Icons.calendar_today_outlined,
								label: l10n.homeServicesSchedule,
								onTap: onSchedule,
								width: itemWidth
							)
						]
					)
				),

				SpacerHeights.h6
			]
		);
	}
}
