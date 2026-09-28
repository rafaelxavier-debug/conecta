import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/motochefe_config.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/enums/environment.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/itens/service_item.dart';
import 'package:aride/presentation/components/sections/services_section.dart';

void main() {
	setUpAll(() {
		if (!getIt.isRegistered<AppConfig>()) {
			getIt.registerSingleton<AppConfig>(MotochefeConfig(Environment.homolog));
		}
	});
	testWidgets('ServiceItem displays label and responds to tap', (
		tester,
	) async {
		var tapped = false;

		await tester.pumpWidget(
			MaterialApp(
				home: Scaffold(
					body: ServiceItem(
						icon: Icons.near_me_outlined,
						label: 'Rastreamento',
						onTap: () => tapped = true,
					),
				),
			),
		);
		await tester.pumpAndSettle();

		expect(find.text('Rastreamento'), findsOneWidget);
		expect(find.byIcon(Icons.near_me_outlined), findsOneWidget);

		await tester.tap(find.byType(ServiceItem));
		expect(tapped, isTrue);
	});

	testWidgets('ServicesSection renders all items and handles clicks', (
		tester,
	) async {
		var contractsCount = 0;
		var trackingCount = 0;
		var scheduleCount = 0;
		var eclubCount = 0;

		final config = MotochefeConfig(Environment.homolog);

		await tester.pumpWidget(
			MaterialApp(
				locale: const Locale('pt'),
				localizationsDelegates: const [
					AppLocalizations.delegate,
					GlobalMaterialLocalizations.delegate,
					GlobalWidgetsLocalizations.delegate,
					GlobalCupertinoLocalizations.delegate,
				],
				supportedLocales: AppLocalizations.supportedLocales,
				home: Scaffold(
					body: SingleChildScrollView(
						child: ServicesSection(
							appConfig: config,
							onContracts: () => contractsCount++,
							onTracking: () => trackingCount++,
							onSchedule: () => scheduleCount++,
							onEclub: () => eclubCount++,
						),
					),
				),
			),
		);
		await tester.pumpAndSettle();

		expect(find.byType(ServiceItem), findsNWidgets(4));

		final trackingItem = find.widgetWithText(ServiceItem, 'Rastreamento');
		expect(trackingItem, findsOneWidget);

		await tester.tap(trackingItem);
		expect(trackingCount, 1);

		final scheduleItem = find.widgetWithText(ServiceItem, 'Agendar\nserviço');
		expect(scheduleItem, findsOneWidget);

		await tester.tap(scheduleItem);
		expect(scheduleCount, 1);

		final items = tester.widgetList<ServiceItem>(find.byType(ServiceItem));
		final firstWidth = tester.getSize(find.byWidget(items.first)).width;
		expect(firstWidth, greaterThanOrEqualTo(56.0));
		for (final item in items) {
			final size = tester.getSize(find.byWidget(item));
			expect(size.width, firstWidth);
		}
	});

	testWidgets('ServiceItem adapts dynamically to long single words without overflow', (
		tester,
	) async {
		await tester.pumpWidget(
			MaterialApp(
				home: Scaffold(
					body: SingleChildScrollView(
						scrollDirection: Axis.horizontal,
						child: Row(
							children: [
								ServiceItem(
									icon: Icons.star,
									label: 'Clube',
									onTap: () {},
								),
								ServiceItem(
									icon: Icons.track_changes,
									label: 'Rastreamento',
									onTap: () {},
								),
								ServiceItem(
									icon: Icons.inventory_2,
									label: 'Meus Produtos',
									onTap: () {},
								),
								ServiceItem(
									icon: Icons.account_balance,
									label: 'FinanciamentoExclusivo',
									onTap: () {},
								),
							],
						),
					),
				),
			),
		);
		await tester.pumpAndSettle();

		expect(tester.takeException(), isNull);
		expect(find.text('Clube'), findsOneWidget);
		expect(find.text('Rastreamento'), findsOneWidget);
		expect(find.text('Meus Produtos'), findsOneWidget);
		expect(find.text('FinanciamentoExclusivo'), findsOneWidget);
	});

	testWidgets('ServicesSection renders in SingleChildScrollView with proper spacing', (
		tester,
	) async {
		await tester.binding.setSurfaceSize(const Size(800, 600));
		addTearDown(() => tester.binding.setSurfaceSize(null));

		final config = MotochefeConfig(Environment.homolog);

		await tester.pumpWidget(
			MaterialApp(
				locale: const Locale('pt'),
				localizationsDelegates: const [
					AppLocalizations.delegate,
					GlobalMaterialLocalizations.delegate,
					GlobalWidgetsLocalizations.delegate,
					GlobalCupertinoLocalizations.delegate,
				],
				supportedLocales: AppLocalizations.supportedLocales,
				home: Scaffold(
					body: SingleChildScrollView(
						child: ServicesSection(
							appConfig: config,
							onContracts: () {},
							onTracking: () {},
							onSchedule: () {},
							onEclub: () {},
						),
					),
				),
			),
		);
		await tester.pumpAndSettle();

		final items = tester.widgetList<ServiceItem>(find.byType(ServiceItem));
		expect(items.length, 4);

		final firstItemRect = tester.getRect(find.byWidget(items.first));
		expect(firstItemRect.left, greaterThanOrEqualTo(0.0));
	});
}
