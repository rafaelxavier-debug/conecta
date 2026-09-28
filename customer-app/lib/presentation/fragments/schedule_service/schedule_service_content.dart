import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/utils/noop.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/next_revision.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_type_card.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:flutter_svg/svg.dart';

import 'package:aride/utils/date_format_utils.dart';

class ScheduleServiceContent extends StatelessWidget {
	final AppLocalizations l10n;
	final AppConfig appConfig;
	final List<ServiceType> types;
	final ServiceType? selected;
	final void Function(ServiceType) onSelect;
	final VoidCallback onOthers;
	final VoidCallback onNext;
	final VoidCallback onHistory, onAppointments, onOpenOrders, onQuotes;
	final NextRevision? nextRevision;

	const ScheduleServiceContent({
		super.key,
		required this.l10n,
		required this.appConfig,
		required this.types,
		required this.selected,
		required this.onSelect,
		required this.onOthers,
		required this.onNext,
		required this.onHistory,
		required this.onAppointments,
		required this.onOpenOrders,
		required this.onQuotes,
		this.nextRevision
	});

	bool get _isOtherSelected => selected?.isOther ?? false;
	bool get _hasSelection => selected != null;

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 16),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					SpacerHeights.h24,

					if (nextRevision != null) ...[
						_nextRevisionBanner(),

						SpacerHeights.h12
					],

					_shortcutGrid(),

					SpacerHeights.h24,

					Text(
						l10n.scheduleServiceTitle.toUpperCase(),
						style: TextStyles.eyebrow()
					),

					SpacerHeights.h12,

					Expanded(
						child: SingleChildScrollView(
							child: _serviceTypeGrid()
						)
					),

					SpacerHeights.h12,

					_nextButton(),

					SpacerHeights.h24
				]
			)
		);
	}

	Widget _nextRevisionBanner() {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.all(14),
			decoration: BoxDecoration(
				color: AppColors.yellowTint,
				borderRadius: BorderRadius.circular(14),
				border: Border.all(color: AppColors.yellow100)
			),
			child: Row(
				children: [
					const Icon(
						Icons.event_available_outlined,
						size: 20,
						color: AppColors.black
					),

					SpacerWidths.w12,

					Expanded(
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									l10n.scheduleServiceNextRevisionTitle,
									style: TextStyles.meta(color: AppColors.black)
								),

								Text(
									DateFormatUtils.toDateBr(
										nextRevision!.suggestedDate
									),
									style: TextStyles.cardHeading()
								)
							]
						)
					)
				]
			)
		);
	}

	Widget _shortcutGrid() {
		return Column(
			children: [
				Row(
					children: [
						Expanded(
							child: _shortcutTile(
								iconWidget: SvgPicture.asset('assets/icons/schedule.svg', width: 20, height: 20),
								label: l10n.scheduleServiceShortcutAppointments,
								onTap: onAppointments
							)
						),

						SpacerWidths.w12,

						Expanded(
							child: _shortcutTile(
								iconWidget: const Icon(
									Icons.request_quote_outlined,
									size: 20,
									color: AppColors.black
								),
								label: l10n.scheduleServiceShortcutQuotes,
								onTap: onQuotes
							)
						)
					]
				),

				SpacerHeights.h12,

				Row(
					children: [
						Expanded(
							child: _shortcutTile(
								iconWidget: const Icon(
									Icons.build_circle_outlined,
									size: 20,
									color: AppColors.black
								),
								label: l10n.scheduleServiceShortcutOpenOrders,
								onTap: onOpenOrders
							)
						),

						SpacerWidths.w12,

						Expanded(
							child: _shortcutTile(
								iconWidget: const Icon(
									Icons.history,
									size: 20,
									color: AppColors.black
								),
								label: l10n.scheduleServiceShortcutHistory,
								onTap: onHistory
							)
						)
					]
				),

				SpacerHeights.h12,

				_shortcutTile(
					iconWidget: SvgPicture.asset('assets/icons/support.svg', width: 20, height: 20),
					label: l10n.scheduleServiceShortcutSupport,
					onTap: doNothing
				)
			]
		);
	}

	Widget _shortcutTile({
		required Widget iconWidget,
		required String label,
		required VoidCallback onTap
	}) {
		return GestureDetector(
			onTap: onTap,
			child: Container(
				padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
				decoration: BoxDecoration(
					color: AppColors.white,
					borderRadius: BorderRadius.circular(14),
					boxShadow: MarketplaceStyles.cardShadow
				),
				child: Row(
					children: [
						Container(
							width: 36,
							height: 36,
							decoration: const BoxDecoration(
								color: AppColors.yellowTint,
								shape: BoxShape.circle
							),
							child: Center(child: iconWidget)
						),

						SpacerWidths.w12,

						Expanded(
							child: Text(
								label,
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.meta(
									color: AppColors.black
								).copyWith(fontWeight: FontWeight.w600)
							)
						),

						const Icon(
							Icons.chevron_right,
							size: 18,
							color: AppColors.textSecondary
						)
					]
				)
			)
		);
	}

	Widget _serviceTypeGrid() {
		final int rowCount = (types.length / 2).ceil();

		return Column(
			children: List.generate(rowCount, (rowIndex) {
				final int firstIndex = rowIndex * 2;
				final int secondIndex = firstIndex + 1;

				return Padding(
					padding: const EdgeInsets.only(bottom: 12),
					child: Row(
						children: [
							Expanded(
								child: ScheduleServiceTypeCard(
									type: types[firstIndex],
									isSelected: selected?.id == types[firstIndex].id,
									onTap: () => _handleTap(types[firstIndex])
								)
							),

							SpacerWidths.w12,

							Expanded(
								child: secondIndex < types.length
									? ScheduleServiceTypeCard(
										type: types[secondIndex],
										isSelected: selected?.id == types[secondIndex].id,
										onTap: () => _handleTap(types[secondIndex])
									)
									: const SizedBox.shrink()
							)
						]
					)
				);
			})
		);
	}

	void _handleTap(ServiceType type) {
		if (type.isOther) {
			onOthers();
		} else {
			onSelect(type);
		}
	}

	Widget _nextButton() {
		final bool enabled = _hasSelection && !_isOtherSelected;

		return MainAppButton(
			label: l10n.scheduleServiceButtonNext,
			onPressed: enabled ? onNext : doNothing,
			backgroundColor: enabled ? AppColors.primary : AppColors.border,
			textColor: AppColors.black,
			borderRadius: 24,
			type: MainButtonType.large
		);
	}
}
