import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/domain/entities/support/support.dart';
import 'package:aride/domain/entities/support/support_card_contact.dart';
import 'package:aride/domain/entities/support/support_contact.dart';

import 'package:aride/presentation/enums/support_type.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/components/cards/support_card.dart';
import 'package:aride/presentation/components/cards/support_header_card.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/cards/support_row_card.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/extensions/support_type_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/support/support_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class SupportFragment extends StatefulWidget {
	const SupportFragment({super.key});

	@override
	State<SupportFragment> createState() => _SupportFragmentState();
}

class _SupportFragmentState extends State<SupportFragment> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<SupportViewModel>.reactive(
			viewModelBuilder: () => getIt<SupportViewModel>(),
			builder: (context, model, child) {
				return Scaffold(
					backgroundColor: AppColors.background,
					body: SafeArea(
						child: StateHandler<List<Support>>(
							state: model.supportState.value,
							emptyMessage: AppLocalizations.of(context)!.supportEmpty,
							toastBackgroundColor: appConfig.primaryColor,
							toastTextColor: appConfig.onPrimaryColor,
							contentBuilder: (supportList) {
								return Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										ConfigBasedLayout(
											appConfig: appConfig,
											aride: Padding(
												padding: const EdgeInsets.symmetric(
													horizontal: 24,
													vertical: 16,
												),
												child: Text(
													AppLocalizations.of(context)!.supportDescription,
													style: TextStyles.bodySmall(color: AppColors.black),
													textAlign: TextAlign.center,
												),
											),
											motochefe: Padding(
												padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
												child: Center(
													child: ConstrainedBox(
														constraints: const BoxConstraints.tightFor(
															width: 317,
														),
														child: Text(
															AppLocalizations.of(context)!.supportDescription,
															style: TextStyles.bodyMRegular.copyWith(
																color: Colors.black,
																fontSize: 12,
															),
															textAlign: TextAlign.center,
														),
													),
												),
											),
										),

										Expanded(child: _supportListView(supportList)),
									],
								);
							},
						),
					),
				);
			},
		);
	}

	Widget _supportListView(List<Support> supportList) {
		return ListView(
			padding: const EdgeInsets.only(bottom: 16),
			children: [
				ConfigBasedLayout(
					appConfig: appConfig,
					aride: SpacerHeights.h0,
					motochefe: SupportHeaderCard(onTap: _openSupportHeaderContact),
				),
				...supportList.map(
					(support) => ConfigBasedLayout(
						appConfig: appConfig,
						aride: _arideSupportCard(support),
						motochefe: _defaultSupportCard(support),
					),
				),
			],
		);
	}

	void _openSupportHeaderContact() {
		_openSupportContact(
			context: context,
			appConfig: appConfig,
			includeWhatsAppMessage: false,
			contact: const SupportContact(
				type: SupportType.whatsapp,
				value: '5521991893973',
			),
		);
	}

	Widget _arideSupportCard(Support support) {
		final bool hasContact = support.supportContactList.isNotEmpty;

		return SupportRowCard(
			title: support.title,
			subtitle: support.subtitle,
			contact: SupportCardContact(
				icon: hasContact
						? support.supportContactList.first.type.icon(
								color: AppColors.textButton,
								size: 20,
							)
						: Icon(Icons.support_agent, color: AppColors.textButton, size: 20),
				onTap: () {
					if (!hasContact) return;

					_openSupportContact(
						context: context,
						appConfig: appConfig,
						contact: support.supportContactList.first,
					);
				},
			),
			onTap: () {
				if (!hasContact) return;

				_openSupportContact(
					context: context,
					appConfig: appConfig,
					contact: support.supportContactList.first,
				);
			},
		);
	}

	Widget _defaultSupportCard(Support support) {
		return SupportCard(
			title: support.title,
			subtitle: support.subtitle,
			supportCardContactList: support.supportContactList
					.map(
						(item) => SupportCardContact(
							icon: item.type.icon(color: AppColors.textButton, size: 20),
							onTap: () {
								_openSupportContact(
									context: context,
									appConfig: appConfig,
									contact: item,
								);
							},
						),
					)
					.toList(),
		);
	}

	void _openSupportContact({
		required BuildContext context,
		required AppConfig appConfig,
		required SupportContact contact,
		bool includeWhatsAppMessage = true,
	}) {
		contact.type.open(
			context: context,
			appName: appConfig.appName,
			value: contact.value,
			includeWhatsAppMessage: includeWhatsAppMessage,
		);
	}
}
