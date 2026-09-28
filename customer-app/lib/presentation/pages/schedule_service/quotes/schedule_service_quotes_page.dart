import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/service_quote_card.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/pages/schedule_service/quotes/schedule_service_quotes_viewmodel.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_skeleton.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceQuotesPage extends StatefulWidget {
	const ScheduleServiceQuotesPage({super.key});

	@override
	State<ScheduleServiceQuotesPage> createState() =>
		_ScheduleServiceQuotesPageState();
}

class _ScheduleServiceQuotesPageState extends State<ScheduleServiceQuotesPage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceQuotesViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceQuotesViewModel(),
			builder: (context, model, child) {
				final AppState<List<ServiceQuote>> state = model.quotesState.value;

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceQuotesTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<List<ServiceQuote>>(
						state: state,
						emptyMessage: l10n.scheduleServiceQuotesEmpty,
						toastBackgroundColor: _appConfig.primaryColor,
						toastTextColor: _appConfig.onPrimaryColor,
						loadingWidget: const ScheduleServiceStoreSkeleton(),
						contentBuilder: (quotes) => _buildContent(quotes, model)
					)
				);
			}
		);
	}

	Widget _buildContent(
		List<ServiceQuote> quotes,
		ScheduleServiceQuotesViewModel model
	) {
		return ListView.builder(
			padding: const EdgeInsets.all(16),
			itemCount: quotes.length,
			itemBuilder: (context, index) => ServiceQuoteCard(
				quote: quotes[index],
				onTap: () async {
					await context.pushScheduleServiceQuoteDetails(
						quoteId: quotes[index].id
					);
					await model.loadQuotes();
				}
			)
		);
	}
}
