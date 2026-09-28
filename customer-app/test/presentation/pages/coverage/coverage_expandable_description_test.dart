import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/motochefe_config.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/enums/environment.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/pages/coverage/coverage_category_item_card.dart';
import 'package:aride/presentation/pages/coverage/coverage_expandable_description.dart';

void main() {
	setUpAll(() {
		if (!getIt.isRegistered<AppConfig>()) {
			getIt.registerSingleton<AppConfig>(MotochefeConfig(Environment.homolog));
		}
	});

	Widget buildTestableWidget(Widget child) {
		return MaterialApp(
			localizationsDelegates: const [
				AppLocalizations.delegate,
				GlobalMaterialLocalizations.delegate,
				GlobalWidgetsLocalizations.delegate,
				GlobalCupertinoLocalizations.delegate,
			],
			supportedLocales: AppLocalizations.supportedLocales,
			locale: const Locale('pt'),
			home: Scaffold(
				body: SizedBox(
					width: 500,
					child: child,
				),
			),
		);
	}

	testWidgets('renders short description without seeMore button', (tester) async {
		await tester.pumpWidget(
			buildTestableWidget(
				const CoverageExpandableDescription(
					description: 'Texto curto',
				),
			),
		);
		await tester.pumpAndSettle();

		expect(find.text('Texto curto'), findsOneWidget);
		expect(find.textContaining('Ver mais', findRichText: true), findsNothing);
		expect(find.textContaining('Ver menos', findRichText: true), findsNothing);
	});

	testWidgets('renders long description with inline seeMore and toggles expansion', (tester) async {
		const longText =
				'Esta é uma descrição extremamente longa sobre as coberturas do plano '
				'que certamente deve ocupar mais de duas linhas no layout de teste '
				'para acionar o botão de ver mais e permitir a expansão completa e detalhada.';

		await tester.pumpWidget(
			buildTestableWidget(
				const CoverageExpandableDescription(
					description: longText,
					trimLines: 2,
				),
			),
		);
		await tester.pumpAndSettle();

		expect(find.textContaining('Ver mais', findRichText: true), findsOneWidget);
		expect(find.textContaining('Ver menos', findRichText: true), findsNothing);

		Text textWidget = tester.widget<Text>(find.byType(Text).last);
		TextSpan span = textWidget.textSpan as TextSpan;
		TextSpan linkSpan = span.children!.last as TextSpan;
		(linkSpan.recognizer as TapGestureRecognizer).onTap?.call();
		await tester.pumpAndSettle();

		expect(find.textContaining('Ver menos', findRichText: true), findsOneWidget);
		expect(find.textContaining('Ver mais', findRichText: true), findsNothing);

		textWidget = tester.widget<Text>(find.byType(Text).last);
		span = textWidget.textSpan as TextSpan;
		linkSpan = span.children!.last as TextSpan;
		(linkSpan.recognizer as TapGestureRecognizer).onTap?.call();
		await tester.pumpAndSettle();

		expect(find.textContaining('Ver mais', findRichText: true), findsOneWidget);
		expect(find.textContaining('Ver menos', findRichText: true), findsNothing);
	});

	testWidgets('CoverageCategoryItemCard integrates CoverageExpandableDescription', (tester) async {
		var tapped = false;
		await tester.pumpWidget(
			buildTestableWidget(
				CoverageCategoryItemCard(
					categoryName: 'Guincho 24h',
					description: 'Serviço de reboque.',
					onTap: () => tapped = true,
				),
			),
		);
		await tester.pumpAndSettle();

		expect(find.text('Guincho 24h'), findsOneWidget);
		expect(find.text('Serviço de reboque.'), findsOneWidget);

		await tester.tap(find.text('Guincho 24h'));
		expect(tapped, isTrue);
	});
}
