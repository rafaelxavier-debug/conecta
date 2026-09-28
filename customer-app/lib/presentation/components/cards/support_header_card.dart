import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/motochefe_colors.dart';

class SupportHeaderCard extends StatelessWidget {
	final VoidCallback onTap;

	const SupportHeaderCard({
		super.key,
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Padding(
			padding: const EdgeInsets.symmetric(
				horizontal: 24,
				vertical: 12
			),
			child: Material(
				key: const Key('support-header-card-surface'),
				color: Colors.white,
				shape: RoundedRectangleBorder(
					borderRadius: BorderRadius.circular(16),
					side: const BorderSide(color: Colors.black)
				),
				clipBehavior: Clip.antiAlias,
				child: Semantics(
					button: true,
					label: l10n.falaMotochefeCta,
					child: InkWell(
						excludeFromSemantics: true,
						onTap: onTap,
						child: Padding(
							padding: const EdgeInsets.symmetric(
								horizontal: 24,
								vertical: 16
							),
							child: Column(
								crossAxisAlignment: CrossAxisAlignment.stretch,
								children: [
									Row(
										mainAxisAlignment: MainAxisAlignment.center,
										children: [
											Image.asset(
												'assets/motochefe/ic_fala_motochefe.png',
												width: 75,
												height: 29,
												fit: BoxFit.cover
											),

											SpacerWidths.w15,

											Expanded(
												child: Text.rich(
													key: const Key('support-header-description'),
													TextSpan(
														style: TextStyles.bodyMRegular.copyWith(
															color: const Color(0xFF333333),
															height: 1.2
														),
														children: [
															TextSpan(text: l10n.falaMotochefePrefix),

															TextSpan(
																text: l10n.falaMotochefeDirectChannel,
																style: TextStyles.bodyMEmphasis.copyWith(
																	color: const Color(0xFF333333),
																	fontWeight: FontWeight.bold,
																	height: 1.2
																)
															),

															TextSpan(text: l10n.falaMotochefeMiddle),

															TextSpan(
																text: l10n.falaMotochefeBrand,
																style: TextStyles.bodyMEmphasis.copyWith(
																	color: const Color(0xFF333333),
																	fontWeight: FontWeight.bold,
																	height: 1.2
																)
															),

															TextSpan(text: l10n.falaMotochefeSuffix),

															TextSpan(
																text: l10n.falaMotochefeApp,
																style: TextStyles.bodyMEmphasis.copyWith(
																	color: const Color(0xFF333333),
																	fontWeight: FontWeight.bold,
																	height: 1.2
																)
															)
														]
													)
												)
											)
										]
									),

									SpacerHeights.h15,

									Container(
										key: const Key('support-header-cta'),
										height: 40,
										alignment: Alignment.center,
										decoration: BoxDecoration(
											color: MotochefeColors.primary,
											borderRadius: BorderRadius.circular(24)
										),
										child: Text(
											l10n.falaMotochefeCta,
											textAlign: TextAlign.center,
											style: TextStyles.button
										)
									),

									SpacerHeights.h15,

									Row(
										mainAxisAlignment: MainAxisAlignment.spaceBetween,
										children: [
											_TopicLabel(l10n.falaMotochefeTopicService),

											const _TopicDivider(),

											_TopicLabel(l10n.falaMotochefeTopicSuggestions),

											const _TopicDivider(),

											_TopicLabel(l10n.falaMotochefeTopicComplaints),

											const _TopicDivider(),

											_TopicLabel(l10n.falaMotochefeTopicPraise)
										]
									)
								]
							)
						)
					)
				)
			)
		);
	}
}

class _TopicLabel extends StatelessWidget {
	final String label;

	const _TopicLabel(this.label);

	@override
	Widget build(BuildContext context) {
		return Flexible(
			child: FittedBox(
				fit: BoxFit.scaleDown,
				child: Text(
					label,
					maxLines: 1,
					style: TextStyles.navLabel.copyWith(
						color: Colors.black,
						fontSize: 10,
						height: 1.1
					)
				)
			)
		);
	}
}

class _TopicDivider extends StatelessWidget {
	const _TopicDivider();

	@override
	Widget build(BuildContext context) {
		return Container(
			width: 2,
			height: 2,
			decoration: const BoxDecoration(
				color: Colors.black,
				shape: BoxShape.circle
			)
		);
	}
}
