import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageExpandableDescription extends StatefulWidget {
	final String description;
	final int trimLines;

	const CoverageExpandableDescription({
		super.key,
		required this.description,
		this.trimLines = 2
	});

	@override
	State<CoverageExpandableDescription> createState() => _CoverageExpandableDescriptionState();
}

class _CoverageExpandableDescriptionState extends State<CoverageExpandableDescription> {
	final ValueNotifier<bool> _isExpanded = ValueNotifier<bool>(false);
	late final TapGestureRecognizer _tapRecognizer;

	@override
	void initState() {
		super.initState();
		_tapRecognizer = TapGestureRecognizer()
			..onTap = () => _isExpanded.value = !_isExpanded.value;
	}

	@override
	void dispose() {
		_tapRecognizer.dispose();
		_isExpanded.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		final TextStyle textStyle = TextStyles.bodySmall(
			color: AppColors.grey150
		).copyWith(
			fontSize: 12,
			fontWeight: FontWeight.w500
		);
		final TextStyle linkStyle = TextStyles.bodySmall(
			color: AppColors.black
		).copyWith(
			fontSize: 12,
			fontWeight: FontWeight.w700,
			decoration: TextDecoration.underline
		);

		return LayoutBuilder(builder: (context, constraints) {
			final painter = TextPainter(
				text: TextSpan(text: widget.description, style: textStyle),
				textDirection: Directionality.of(context),
				maxLines: widget.trimLines
			)..layout(maxWidth: constraints.maxWidth);
			final bool exceeds = painter.didExceedMaxLines;
			painter.dispose();

			if (!exceeds) {
				return Text(
					widget.description,
					textAlign: TextAlign.justify,
					style: textStyle
				);
			}

			int low = 0, high = widget.description.length, cut = 0;
			while (low <= high) {
				final mid = (low + high) ~/ 2;
				final p = TextPainter(
					text: TextSpan(
						text: '${widget.description.substring(0, mid).trimRight()}... ',
						style: textStyle,
						children: [
							TextSpan(
								text: l10n.seeMore,
								style: linkStyle
							)
						]
					),
					textDirection: Directionality.of(context),
					maxLines: widget.trimLines
				)..layout(maxWidth: constraints.maxWidth);
				if (!p.didExceedMaxLines) { cut = mid; low = mid + 1; } else { high = mid - 1; }
				p.dispose();
			}

			return ValueListenableBuilder<bool>(
				valueListenable: _isExpanded,
				builder: (context, expanded, _) => Text.rich(
					TextSpan(
						text: expanded ?
							'${widget.description} ' :
							'${widget.description.substring(0, cut).trimRight()}... ',
						style: textStyle,
						children: [
							TextSpan(
								text: expanded ? l10n.seeLess : l10n.seeMore,
								style: linkStyle,
								recognizer: _tapRecognizer
							)
						]
					),
					textAlign: TextAlign.justify
				)
			);
		});
	}
}
