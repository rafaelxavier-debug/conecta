import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:flutter_markdown/flutter_markdown.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/term.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/pages/register/vehicle/terms/register_vehicle_term_details_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/utils/noop.dart';
import 'package:aride/di/injection.dart';

class RegisterVehicleTermDetails extends StatefulWidget {
	final Term term;
	final AppConfig appConfig;

	const RegisterVehicleTermDetails({
		super.key,
		required this.appConfig,
		required this.term
	});

	@override
	State<RegisterVehicleTermDetails> createState() => _RegisterVehicleTermDetailsState();
}

class _RegisterVehicleTermDetailsState extends State<RegisterVehicleTermDetails> {
	final ScrollController _scrollController = ScrollController();

	RegisterVehicleTermDetailsViewModel? _viewModel;

	@override
	void initState() {
		super.initState();

		_scrollController.addListener(_scrollListener);
		
		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (_scrollController.hasClients && 
				_scrollController.position.maxScrollExtent <= 0
			) {
				_viewModel?.setCanAccept(true);
			}
		});
	}

	void _scrollListener() {
		if (!(_viewModel?.canAccept.value == false) || !_scrollController.hasClients) return;

		final double maxScroll = _scrollController.position.maxScrollExtent,
			currentScroll = _scrollController.position.pixels;

		if (currentScroll >= (maxScroll * 0.90) || currentScroll >= (maxScroll - 30)) {
			_viewModel?.setCanAccept(true);
		}
	}

	void _acceptTerm() {
		if (_viewModel?.canAccept.value == true) {
			Navigator.of(context).pop(true);
		}
	}

	@override
	void dispose() {
		super.dispose();
		_scrollController.removeListener(_scrollListener);
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<RegisterVehicleTermDetailsViewModel>.reactive(
			viewModelBuilder: () => getIt<RegisterVehicleTermDetailsViewModel>(),
			onViewModelReady: (model) => _viewModel = model,
			builder: (context, model, child) {
				return Scaffold(
					appBar: MainAppBar(
						title: AppLocalizations.of(context)!.registerVehicleTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						child: Column(
							children: [
								_buildDarkHeader(context),
								Expanded(child: _buildContent()),
								_buildBottomButton(context)
							]
						)
					)
				);
			}
		);
	}

	Widget _buildDarkHeader(BuildContext context) {
		return Container(
			width: double.infinity,
			color: AppColors.backgroundTop,
			child: Column(
				children: [
					SpacerHeights.h24,

					Image.asset(
						widget.appConfig.logoPath, 
						fit: BoxFit.contain
					),

					SpacerHeights.h24,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 32.0),
						child: Text(
						   '${AppLocalizations.of(context)!.registerVehicleAcceptTermsLink}${widget.term.title}',
							textAlign: TextAlign.center,
							style: TextStyles.bodyMRegular
						)
					),

					SpacerHeights.h16,

					Container(
						height: 8,
						width: double.infinity,
						color: AppColors.primary
					)
				]
			)
		);
	}

	Widget _buildContent() {
		return Scrollbar(
			controller: _scrollController,
			thumbVisibility: true,
			child: Markdown(
				controller: _scrollController,
				data: widget.term.content,
				padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
				styleSheet: MarkdownStyleSheet(
					h1: TextStyles.h4.copyWith(
						color: Colors.black
					),
					h2: TextStyles.bodyMEmphasis.copyWith(
						color: Colors.black,
						height: 2.0)
					,
					p: TextStyles.bodyMRegular.copyWith(
						color: Colors.black87,
						height: 1.5
					),
					listBullet: const TextStyle(
						color: Colors.black87
					)
				)
			)
		);
	}

	Widget _buildBottomButton(BuildContext context) {
		final bool isActive = _viewModel?.canAccept.value ?? false;

		return Padding(
			padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
			child: MainAppButton(
				label: AppLocalizations.of(context)!.registerVehicleTermDetailsButtonAccept,
				onPressed: isActive ? 
					_acceptTerm : 
					doNothing,
				type: MainButtonType.none,
				backgroundColor: isActive ? 
					AppColors.primary : 
					AppColors.primaryDark,
				textColor: widget.appConfig.onPrimaryColor,
				borderRadius: 24,
				fontWeight: FontWeight.w600,
				fontSize: 14
			)
		);
	}
}
