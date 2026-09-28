import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

import 'package:aride/app/config/motochefe_config.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/enums/environment.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/enums/tracking_history_preset.dart';
import 'package:aride/presentation/models/tracking_history_date_range.dart';
import 'package:aride/presentation/models/tracking_history_sheet_style.dart';
import 'package:aride/presentation/models/tracking_map_data.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_bottom_sheet.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_calendar_sheet.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_empty_state.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_error_state.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_filter_sheet.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_map.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_page.dart';

void main() {
	test('history page accepts the selected vehicle', () {
		final TrackingHistoryPage page = TrackingHistoryPage(
			vehicle: TrackingPositionItem(positionId: 1),
		);

		expect(page.vehicle.positionId, 1);
	});

	testWidgets('renders grouped history cards and opens period options', (
		tester,
	) async {
		HistoryPositionItem? pressedPosition;
		final DraggableScrollableController sheetController =
				DraggableScrollableController();
		addTearDown(sheetController.dispose);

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
					body: Stack(
						children: [
							TrackingHistoryBottomSheet(
								vehicleName: 'Moto 1',
								periodLabel: 'Hoje',
								primaryColor: Colors.amber,
								initialHeightFactor: 0.60,
								controller: sheetController,
								history: const [
									TrackingHistoryDay(
										date: '2026-05-25',
										positions: [
											HistoryPositionItem(
												id: 1,
												address: 'Rua Ator Paulo Gustavo',
												speed: 35,
												time: '09:01:55',
												statusIcon: 'shield',
											),
										],
									),
								],
								selectedPositionId: 1,
								onPeriodPressed: () {
									showTrackingHistoryFilterSheet(
										context: tester.element(find.text('Hoje')),
										activePreset: TrackingHistoryPreset.today,
										primaryColor: Colors.amber,
										borderRadius: 24,
									);
								},
								onPositionPressed: (position) => pressedPosition = position,
							),
						],
					),
				),
			),
		);

		expect(find.text('25/05/2026'), findsOneWidget);
		expect(find.text('Rua Ator Paulo Gustavo'), findsOneWidget);
		expect(find.text('35 km/h'), findsOneWidget);
		final Finder selectedCard = find.byKey(
			const ValueKey<String>('tracking-history-position-2026-05-25-1-0'),
		);
		final Material selectedCardMaterial = tester.widget<Material>(
			find.descendant(of: selectedCard, matching: find.byType(Material)).first,
		);
		final RoundedRectangleBorder selectedShape =
				selectedCardMaterial.shape! as RoundedRectangleBorder;

		expect(selectedShape.side.color, Colors.amber);
		expect(selectedShape.side.width, 2);

		final Future<void> expandSheet = sheetController.animateTo(
			1,
			duration: const Duration(milliseconds: 1),
			curve: Curves.linear,
		);
		await tester.pumpAndSettle();
		await expandSheet;
		expect(sheetController.size, 1);

		await tester.tap(find.text('Rua Ator Paulo Gustavo'));
		await tester.pumpAndSettle();

		expect(pressedPosition?.id, 1);
		expect(sheetController.size, closeTo(0.60, 0.001));

		await tester.tap(find.text('Hoje'));
		await tester.pumpAndSettle();

		expect(find.text('Últimos 3 dias'), findsOneWidget);
		expect(find.text('Selecionar data específica'), findsOneWidget);
	});

	testWidgets(
		'keeps the selected card visible with a pinned header after collapsing',
		(tester) async {
			final DraggableScrollableController sheetController =
					DraggableScrollableController();
			addTearDown(sheetController.dispose);
			HistoryPositionItem? pressedPosition;
			final List<HistoryPositionItem> positions = List.generate(
				20,
				(index) => HistoryPositionItem(
					id: index + 1,
					address: 'Endereço ${index + 1}',
					latitude: -22.9,
					longitude: -43.2,
					time: '12:00:00',
				),
			);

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
						body: TrackingHistoryBottomSheet(
							vehicleName: 'Moto 1',
							periodLabel: 'Hoje',
							primaryColor: Colors.amber,
							initialHeightFactor: 0.60,
							controller: sheetController,
							history: [
								TrackingHistoryDay(date: '2026-05-25', positions: positions),
							],
							onPeriodPressed: () {},
							onPositionPressed: (position) => pressedPosition = position,
						),
					),
				),
			);

			final Future<void> expandSheet = sheetController.animateTo(
				1,
				duration: const Duration(milliseconds: 1),
				curve: Curves.linear,
			);
			await tester.pumpAndSettle();
			await expandSheet;

			final CustomScrollView scrollView = tester.widget<CustomScrollView>(
				find.byType(CustomScrollView),
			);
			await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
			await tester.pumpAndSettle();

			expect(scrollView.controller!.offset, greaterThan(0));

			await tester.tap(find.textContaining('Endereço').hitTestable().first);
			await tester.pumpAndSettle();

			expect(pressedPosition, isNotNull);
			expect(sheetController.size, closeTo(0.60, 0.001));
			expect(scrollView.controller!.offset, greaterThan(0));
			expect(
				find.text('Endereço ${pressedPosition!.id}').hitTestable(),
				findsOneWidget,
			);
			expect(find.text('Moto 1').hitTestable(), findsOneWidget);

			await tester.drag(
				find.byKey(const ValueKey<String>('tracking-history-drag-handle')),
				const Offset(0, -400),
			);
			await tester.pumpAndSettle();

			expect(sheetController.size, closeTo(1, 0.001));
			expect(scrollView.controller!.offset, greaterThan(0));
		},
	);

	testWidgets('history map displays only the selected vehicle marker', (
		tester,
	) async {
		const HistoryPositionItem position = HistoryPositionItem(
			id: 1,
			latitude: -22.8944,
			longitude: -43.1033,
		);
		HistoryPositionItem? selectedPosition = position;
		late StateSetter updateState;

		await tester.pumpWidget(
			MaterialApp(
				home: StatefulBuilder(
					builder: (context, setState) {
						updateState = setState;

						return TrackingHistoryMap(
							appConfig: MotochefeConfig(Environment.homolog),
							sheetInitialHeightFactor: 0.60,
							mapData: const TrackingMapData(
								initialZoom: 13,
								lightMapColorMatrix: [
									1,
									0,
									0,
									0,
									0,
									0,
									1,
									0,
									0,
									0,
									0,
									0,
									1,
									0,
									0,
									0,
									0,
									0,
									1,
									0,
								],
								tileUrlTemplate: '',
								tileCacheNamespace: 'tracking-history-selection-test',
							),
							history: const [
								TrackingHistoryDay(date: '2026-05-25', positions: [position]),
							],
							selectedPosition: selectedPosition,
						);
					},
				),
			),
		);
		await tester.pump();

		expect(
			find.byKey(const ValueKey<String>('tracking-history-selected-position')),
			findsOneWidget,
		);

		updateState(() => selectedPosition = null);
		await tester.pump();

		expect(
			find.byKey(const ValueKey<String>('tracking-history-selected-position')),
			findsNothing,
		);
	});

	testWidgets('loads missing addresses only for mounted history cards', (
		tester,
	) async {
		final Set<int> requestedIds = {};
		final Map<int, String> resolvedAddresses = {};
		late StateSetter updateState;
		final List<HistoryPositionItem> positions = List.generate(
			40,
			(index) => HistoryPositionItem(
				id: index + 1,
				latitude: -22.9 + index / 1000,
				longitude: -43.2 + index / 1000,
				speed: 20,
				time: '09:01:55',
			),
		);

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
					body: StatefulBuilder(
						builder: (context, setState) {
							updateState = setState;

							return Stack(
								children: [
									TrackingHistoryBottomSheet(
										vehicleName: 'Moto 1',
										periodLabel: 'Hoje',
										primaryColor: Colors.amber,
										initialHeightFactor: 0.60,
										history: [
											TrackingHistoryDay(
												date: '2026-05-25',
												positions: positions,
											),
										],
										resolvedAddressFor: (positionId) =>
												resolvedAddresses[positionId],
										onAddressNeeded: (position) {
											requestedIds.add(position.id);
										},
										onPeriodPressed: () {},
									),
								],
							);
						},
					),
				),
			),
		);
		await tester.pump();

		expect(find.text('Carregando...'), findsWidgets);
		expect(requestedIds, isNotEmpty);
		expect(requestedIds.length, lessThan(positions.length));

		final int firstRequestedId = requestedIds.first;
		updateState(() {
			resolvedAddresses[firstRequestedId] = 'Endereço carregado';
		});
		await tester.pump();

		expect(find.text('Endereço carregado'), findsOneWidget);
	});

	testWidgets('renders the empty history state below the period filter', (
		tester,
	) async {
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
					body: Stack(
						children: [
							TrackingHistoryBottomSheet(
								vehicleName: 'Moto 1',
								periodLabel: '05/04/2026 - 17/04/2026',
								primaryColor: Colors.amber,
								initialHeightFactor: 0.60,
								history: const [],
								statusContent: const TrackingHistoryEmptyState(
									description: 'Sem registros no período.',
								),
								onPeriodPressed: () {},
							),
						],
					),
				),
			),
		);

		expect(find.text('Sem posições neste período'), findsOneWidget);
		expect(find.text('Sem registros no período.'), findsOneWidget);
		expect(
			tester.getTopLeft(find.text('05/04/2026 - 17/04/2026')).dy,
			lessThan(tester.getTopLeft(find.text('Moto 1')).dy),
		);
	});

	testWidgets('renders the error history state and retries', (tester) async {
		bool retried = false;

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
					body: Stack(
						children: [
							TrackingHistoryBottomSheet(
								vehicleName: 'Moto 1',
								periodLabel: 'Hoje',
								primaryColor: Colors.amber,
								initialHeightFactor: 0.60,
								history: const [],
								statusContent: TrackingHistoryErrorState(
									primaryColor: Colors.amber,
									onRetry: () => retried = true,
								),
								onPeriodPressed: () {},
							),
						],
					),
				),
			),
		);

		expect(find.text('Não foi possível carregar'), findsOneWidget);
		expect(
			find.text('Verifique sua conexão e tente novamente.'),
			findsOneWidget,
		);

		await tester.tap(find.text('Tentar novamente'));

		expect(retried, isTrue);
	});

	testWidgets('does not select today when custom period is active', (
		tester,
	) async {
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
				home: Builder(
					builder: (context) => Scaffold(
						body: Center(
							child: ElevatedButton(
								onPressed: () => showTrackingHistoryFilterSheet(
									context: context,
									activePreset: TrackingHistoryPreset.custom,
									primaryColor: Colors.amber,
									borderRadius: 24,
								),
								child: const Text('Abrir períodos'),
							),
						),
					),
				),
			),
		);

		await tester.tap(find.text('Abrir períodos'));
		await tester.pumpAndSettle();

		final Iterable<Radio<TrackingHistoryPreset>> radios = tester
				.widgetList<Radio<TrackingHistoryPreset>>(
					find.byType(Radio<TrackingHistoryPreset>),
				);

		expect(radios, hasLength(4));
		expect(
			radios.every((radio) => radio.groupValue == TrackingHistoryPreset.custom),
			isTrue,
		);
	});

	testWidgets(
		'calendar highlights inclusive range and selects month and year',
		(tester) async {
			await tester.pumpWidget(
				MaterialApp(
					locale: const Locale('pt', 'BR'),
					localizationsDelegates: const [
						AppLocalizations.delegate,
						GlobalMaterialLocalizations.delegate,
						GlobalWidgetsLocalizations.delegate,
						GlobalCupertinoLocalizations.delegate,
					],
					supportedLocales: AppLocalizations.supportedLocales,
					home: Builder(
						builder: (context) => Scaffold(
							body: Center(
								child: ElevatedButton(
									onPressed: () {
										showTrackingHistoryCalendarSheet(
											context: context,
											activeRange: TrackingHistoryDateRange(
												start: DateTime(2026, 4, 5),
												end: DateTime(2026, 4, 17),
											),
											style: const TrackingHistorySheetStyle(
												primaryColor: Colors.amber,
												borderRadius: 24,
											),
											lastDate: DateTime(2026, 8, 20),
										);
									},
									child: const Text('Abrir calendário'),
								),
							),
						),
					),
				),
			);

			await tester.tap(find.text('Abrir calendário'));
			await tester.pumpAndSettle();

			final Finder startDay = find.byKey(
				const ValueKey<String>('tracking-history-day-2026-4-5'),
			);
			final Finder startRange = find.byKey(
				const ValueKey<String>('tracking-history-range-2026-4-5'),
			);
			final Finder middleRange = find.byKey(
				const ValueKey<String>('tracking-history-range-2026-4-6'),
			);
			final Finder endDay = find.byKey(
				const ValueKey<String>('tracking-history-day-2026-4-17'),
			);
			final Finder endRange = find.byKey(
				const ValueKey<String>('tracking-history-range-2026-4-17'),
			);

			expect(tester.getTopLeft(startRange).dx, tester.getCenter(startDay).dx);
			expect(tester.getTopRight(endRange).dx, tester.getCenter(endDay).dx);
			expect(tester.getSize(middleRange).width, tester.getSize(startDay).width);

			await tester.tap(find.text('Abril 2026'));
			await tester.pumpAndSettle();

			expect(find.text('Janeiro'), findsOneWidget);
			expect(find.text('Dezembro'), findsOneWidget);

			await tester.tap(
				find.byKey(const ValueKey<String>('tracking-history-month-2026-3')),
			);
			await tester.pumpAndSettle();

			expect(find.text('Março 2026'), findsOneWidget);

			await tester.tap(
				find.byKey(const ValueKey<String>('tracking-history-day-2026-3-5')),
			);
			await tester.tap(find.byIcon(Icons.chevron_right));
			await tester.pumpAndSettle();

			final InkWell maximumEndDate = tester.widget<InkWell>(
				find.byKey(const ValueKey<String>('tracking-history-day-2026-4-5')),
			);
			final InkWell dateAfterMaximum = tester.widget<InkWell>(
				find.byKey(const ValueKey<String>('tracking-history-day-2026-4-6')),
			);

			expect(maximumEndDate.onTap, isNotNull);
			expect(dateAfterMaximum.onTap, isNull);
		},
	);

	testWidgets('history map fits the complete route at a closer zoom', (
		tester,
	) async {
		const LatLng firstPoint = LatLng(-22.8944, -43.1033);
		const LatLng lastPoint = LatLng(-22.8947, -43.1037);

		await tester.pumpWidget(
			MaterialApp(
				home: TrackingHistoryMap(
					appConfig: MotochefeConfig(Environment.homolog),
					sheetInitialHeightFactor: 0.60,
					mapData: const TrackingMapData(
						initialZoom: 13,
						lightMapColorMatrix: [
							1,
							0,
							0,
							0,
							0,
							0,
							1,
							0,
							0,
							0,
							0,
							0,
							1,
							0,
							0,
							0,
							0,
							0,
							1,
							0,
						],
						tileUrlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
						tileCacheNamespace: 'tracking-history-test',
					),
					history: const [
						TrackingHistoryDay(
							date: '2026-05-25',
							positions: [
								HistoryPositionItem(
									id: 1,
									latitude: -22.8944,
									longitude: -43.1033,
								),
								HistoryPositionItem(
									id: 2,
									latitude: -22.8947,
									longitude: -43.1037,
								),
							],
						),
					],
				),
			),
		);

		final FlutterMap map = tester.widget<FlutterMap>(find.byType(FlutterMap));
		final FitBounds cameraFit = map.options.initialCameraFit! as FitBounds;

		expect(cameraFit.bounds.contains(firstPoint), isTrue);
		expect(cameraFit.bounds.contains(lastPoint), isTrue);
		expect(cameraFit.maxZoom, 18);
		expect(
			cameraFit.padding.bottom,
			tester.getSize(find.byType(FlutterMap)).height * 0.60 + 32,
		);
	});

	testWidgets(
		'history map fits Brazil above the sheet when there is no route',
		(tester) async {
			await tester.pumpWidget(
				MaterialApp(
					home: TrackingHistoryMap(
						appConfig: MotochefeConfig(Environment.homolog),
						sheetInitialHeightFactor: 0.60,
						mapData: const TrackingMapData(
							initialZoom: 13,
							lightMapColorMatrix: [
								1,
								0,
								0,
								0,
								0,
								0,
								1,
								0,
								0,
								0,
								0,
								0,
								1,
								0,
								0,
								0,
								0,
								0,
								1,
								0,
							],
							tileUrlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
							tileCacheNamespace: 'tracking-history-test',
						),
						history: const [],
					),
				),
			);

			final FlutterMap map = tester.widget<FlutterMap>(find.byType(FlutterMap));

			final FitBounds cameraFit = map.options.initialCameraFit! as FitBounds;

			expect(cameraFit.bounds.contains(const LatLng(-33.75, -73.99)), isTrue);
			expect(cameraFit.bounds.contains(const LatLng(5.27, -34.79)), isTrue);
			expect(
				cameraFit.padding.bottom,
				tester.getSize(find.byType(FlutterMap)).height * 0.60 + 32,
			);
		},
	);
}
