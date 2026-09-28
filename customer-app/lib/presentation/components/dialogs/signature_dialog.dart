import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class SignatureDialog extends StatefulWidget {
	final String title;

	const SignatureDialog({
		super.key,
		required this.title
	});

	@override
	State<SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<SignatureDialog> {
	static const double _boardHeight = 180;

	final GlobalKey _boardKey = GlobalKey();
	final List<List<Offset>> _strokes = <List<Offset>>[];

	bool get _hasSignature => _strokes.any((List<Offset> stroke) => stroke.length > 1);

	void _start(Offset point) {
		setState(() => _strokes.add(<Offset>[point]));
	}

	void _extend(Offset point) {
		setState(() => _strokes.last.add(point));
	}

	void _clear() {
		setState(_strokes.clear);
	}

	Future<void> _confirm() async {
		final RenderObject? board = _boardKey.currentContext?.findRenderObject();

		if (board is! RenderBox) return;

		final Size size = board.size;
		final ui.PictureRecorder recorder = ui.PictureRecorder();
		final Canvas canvas = Canvas(recorder)
			..drawRect(
				Offset.zero & size,
				Paint()..color = AppColors.white
			);

		_SignaturePainter(strokes: _strokes).paint(canvas, size);

		final ui.Image image = await recorder
			.endRecording()
			.toImage(size.width.round(), size.height.round());
		final ByteData? png = await image.toByteData(
			format: ui.ImageByteFormat.png
		);

		if (!mounted || png == null) return;

		Navigator.of(context).pop(png.buffer.asUint8List());
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return AlertDialog(
			backgroundColor: AppColors.white,
			title: Text(widget.title, style: TextStyles.cardHeading()),
			content: Column(
				mainAxisSize: MainAxisSize.min,
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Text(
						l10n.signatureDialogHint,
						style: TextStyles.meta()
					),

					SpacerHeights.h12,

					_board(),

					SpacerHeights.h8,

					MainAppButton(
						label: l10n.signatureDialogClear,
						onPressed: _clear,
						textColor: AppColors.black,
						borderColor: AppColors.inputBorder,
						borderRadius: 24,
						type: MainButtonType.small,
						fontSize: 12,
						width: null
					)
				]
			),
			actions: [
				MainAppButton(
					label: l10n.signatureDialogCancel,
					onPressed: () => Navigator.of(context).pop(),
					textColor: AppColors.black,
					borderColor: AppColors.inputBorder,
					borderRadius: 24,
					type: MainButtonType.small,
					fontSize: 12,
					width: null
				),

				SpacerWidths.w8,

				MainAppButton(
					label: l10n.signatureDialogConfirm,
					onPressed: _hasSignature ? _confirm : () {},
					backgroundColor: _hasSignature
						? AppColors.yellow100
						: AppColors.lightGrayFill,
					textColor: _hasSignature ? AppColors.black : AppColors.textGrey,
					borderRadius: 24,
					type: MainButtonType.small,
					fontSize: 12,
					width: null
				)
			]
		);
	}

	Widget _board() {
		return GestureDetector(
			onPanStart: (DragStartDetails details) => _start(details.localPosition),
			onPanUpdate: (DragUpdateDetails details) => _extend(details.localPosition),
			child: Container(
				key: _boardKey,
				height: _boardHeight,
				width: double.infinity,
				decoration: BoxDecoration(
					color: AppColors.white,
					borderRadius: BorderRadius.circular(14),
					border: Border.all(color: AppColors.inputBorder)
				),
				child: CustomPaint(
					painter: _SignaturePainter(strokes: _strokes)
				)
			)
		);
	}
}

class _SignaturePainter extends CustomPainter {
	final List<List<Offset>> strokes;

	const _SignaturePainter({ required this.strokes });

	@override
	void paint(Canvas canvas, Size size) {
		final Paint pen = Paint()
			..color = AppColors.black
			..strokeWidth = 2.5
			..strokeCap = StrokeCap.round
			..style = PaintingStyle.stroke;

		for (final List<Offset> stroke in strokes) {
			for (int i = 0; i < stroke.length - 1; i++) {
				canvas.drawLine(stroke[i], stroke[i + 1], pen);
			}
		}
	}

	@override
	bool shouldRepaint(_SignaturePainter oldDelegate) => true;
}
