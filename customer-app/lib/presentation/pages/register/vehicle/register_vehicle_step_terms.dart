import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/term.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/pages/register/vehicle/terms/register_vehicle_term_details.dart';
import 'package:aride/presentation/pages/register/vehicle/terms/register_vehicle_terms_viewmodel.dart';
import 'package:aride/presentation/components/term_card.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class RegisterVehicleStepTerms extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController nameController;
	final List<Term> terms;
	final Function(GlobalKey<FormState>) onDone;
	final Function(bool) onTermsChanged;

	const RegisterVehicleStepTerms({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.nameController,
		required this.terms,
		required this.onDone,
		required this.onTermsChanged
	});

	Future<void> _handleTermTap(
		BuildContext context, 
		Term term, 
		RegisterVehicleStepTermsViewModel viewModel
	) async {
		final bool? isAccepted = await Navigator.of(context).push(
			MaterialPageRoute(
				builder: (_) => RegisterVehicleTermDetails(
					term: term, 
					appConfig: appConfig
				)
			)
		);

		if (isAccepted == true) {
			viewModel.toggleTerm(term.id, true);
			onTermsChanged(viewModel.allMandatoryAccepted);
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<RegisterVehicleStepTermsViewModel>.reactive(
			viewModelBuilder: () => RegisterVehicleStepTermsViewModel(
				terms: terms
			),
			onViewModelReady: (model) {
				WidgetsBinding.instance.addPostFrameCallback((_) {
					onTermsChanged(model.allMandatoryAccepted);
				});
			},
			builder: (context, model, child) {
				final AppLocalizations l10n = AppLocalizations.of(context)!;

				return Padding(
					padding: const EdgeInsets.only(bottom: 12),
					child: Form(
						key: formKey,
						child: FormField<bool>(
							initialValue: false,
							validator: (_) {
								if (!model.allMandatoryAccepted) {
									return l10n.registerVehicleValidatorMandatoryTerms;
								}
								
								return null;
							},
							builder: (formFieldState) {
								return ListView(
									physics: const BouncingScrollPhysics(),
									children: [
										_buildHeader(context, l10n),

										SpacerHeights.h24,

										for (int i = 0; i < terms.length; i++) ...[
											TermCard(
												title: terms[i].title,
												isMandatory: terms[i].isMandatory,
												isChecked: model.acceptedTermIds.value.contains(terms[i].id),
												onChanged: (value) {
													if (value == true) {
														_handleTermTap(context, terms[i], model);
													} else {
														model.toggleTerm(terms[i].id, false);
														onTermsChanged(model.allMandatoryAccepted);
													}
												},
												onTapLink: () => _handleTermTap(context, terms[i], model),
											),

											if (i < terms.length - 1) SpacerHeights.h16,
										]
									]
								);
							}
						)
					)
				);
			}
		);
	}

	Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
		return Column(
			children: [
				Text(
					l10n.registerVehicleTermsTitle,
					textAlign: TextAlign.center,
					style: TextStyles.h4
				),

				SpacerHeights.h16,

				Text(
					l10n.registerVehicleTermsDescription,
					textAlign: TextAlign.center,
					style: TextStyles.bodyMRegular.copyWith(
						color: AppColors.black
					)
				),

				SpacerHeights.h16,

				SizedBox(
					height: 5,
					child: OverflowBox(
						minWidth: MediaQuery.of(context).size.width,
						maxWidth: MediaQuery.of(context).size.width,
						child: Container(
							height: 5,
							color: AppColors.primary
						)
					)
				)
			]
		);
	}
}
