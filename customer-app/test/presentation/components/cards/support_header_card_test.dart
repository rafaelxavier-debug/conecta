import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aride/app/config/motochefe_config.dart';
import 'package:aride/domain/enums/environment.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/support_header_card.dart';
import 'package:aride/presentation/fragments/support/support_fragment.dart';

void main() {
	test('keeps all configured Motochefe support cards', () {
		final MotochefeConfig config = MotochefeConfig(Environment.homolog);

		expect(config.supportList.map((support) => support.title), [
			'Central de atendimento ao cliente Sura',
			'Atendimento MotoChefe',
			'Atendimento ao público SUSEP',
		]);
	});

	test(
		'support fragment can be constructed with the flavor card integration',
		() {
			expect(const SupportFragment(), isA<SupportFragment>());
		},
	);

	testWidgets('shows the support header content and handles a tap', (
		tester,
	) async {
		var tapCount = 0;
		await tester.binding.setSurfaceSize(const Size(390, 844));
		addTearDown(() => tester.binding.setSurfaceSize(null));

		await tester.pumpWidget(
			MaterialApp(
				localizationsDelegates: const [
					AppLocalizations.delegate,
					GlobalMaterialLocalizations.delegate,
					GlobalWidgetsLocalizations.delegate,
					GlobalCupertinoLocalizations.delegate,
				],
				supportedLocales: AppLocalizations.supportedLocales,
				home: Scaffold(
					body: ListView(
						children: [SupportHeaderCard(onTap: () => tapCount++)],
					),
				),
			),
		);
		await tester.pumpAndSettle();

		expect(find.text('Entrar em contato agora'), findsOneWidget);
		expect(find.text('ATENDIMENTO'), findsOneWidget);
		expect(find.text('SUGESTÕES'), findsOneWidget);
		expect(find.text('RECLAMAÇÕES'), findsOneWidget);
		expect(find.text('ELOGIOS'), findsOneWidget);
		final Image logo = tester.widget<Image>(find.byType(Image));
		expect(
			(logo.image as AssetImage).assetName,
			'assets/motochefe/ic_fala_motochefe.png',
		);
		expect(logo.width, 75);
		expect(logo.height, 29);

		final Material surface = tester.widget<Material>(
			find.byKey(const Key('support-header-card-surface')),
		);
		final RoundedRectangleBorder shape =
				surface.shape! as RoundedRectangleBorder;
		final BorderRadius borderRadius = shape.borderRadius.resolve(
			TextDirection.ltr,
		);
		expect(borderRadius.topLeft.x, 16);
		expect(shape.side.width, 1);

		final Text description = tester.widget<Text>(
			find.byKey(const Key('support-header-description')),
		);
		final TextSpan descriptionSpan = description.textSpan! as TextSpan;
		expect(descriptionSpan.style?.fontSize, 16);
		expect(descriptionSpan.style?.fontWeight, FontWeight.w400);
		expect(descriptionSpan.style?.height, 1.2);
		final List<InlineSpan> descriptionParts = descriptionSpan.children!;
		expect(
			(descriptionParts[1] as TextSpan).style?.fontWeight,
			FontWeight.w700,
		);
		expect(
			(descriptionParts[3] as TextSpan).style?.fontWeight,
			FontWeight.w700,
		);
		expect(
			(descriptionParts[5] as TextSpan).style?.fontWeight,
			FontWeight.w700,
		);

		final Text cta = tester.widget<Text>(find.text('Entrar em contato agora'));
		expect(cta.style?.fontSize, 14);
		expect(cta.style?.fontWeight, FontWeight.w600);
		expect(
			tester
					.getSize(find.byKey(const Key('support-header-card-surface')))
					.width,
			342,
		);
		expect(
			tester.getSize(find.byKey(const Key('support-header-cta'))).height,
			40,
		);

		final Text topic = tester.widget<Text>(find.text('ATENDIMENTO'));
		expect(topic.style?.fontSize, 10);
		expect(topic.style?.fontWeight, FontWeight.w600);
		await tester.tap(find.byType(SupportHeaderCard));

		expect(tapCount, 1);
	});
}
