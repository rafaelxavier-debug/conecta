import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/models/navbar_item.dart';
import 'package:aride/presentation/pages/home/home_viewmodel.dart';
import 'package:aride/presentation/enums/home_fragment.dart';

class HomeNavBarItemsBuilder {
	static List<NavBarItem> build({
		required AppConfig appConfig,
		required HomeViewModel model,
		required AppLocalizations l10n,
	}) {
		if (appConfig is ArideConfig) {
			return [
				NavBarItem(
					icon: 'assets/icons/home_aride.svg',
					label: l10n.home,
					state: HomeFragment.start,
					onTap: model.setFragment,
					size: 18
				),
				NavBarItem(
					icon: 'assets/icons/support.svg',
					label: l10n.homeAssistance24h,
					state: HomeFragment.assistance,
					onTap: model.setFragment
				)
			];
		}

		return [
			NavBarItem(
				icon: 'assets/icons/home.svg',
				label: l10n.home,
				state: HomeFragment.start,
				onTap: model.setFragment,
				size: 18
			),
			NavBarItem(
				icon: 'assets/icons/services.svg',
				label: l10n.homeServices,
				state: HomeFragment.scheduleService,
				onTap: model.setFragment,
			),
			NavBarItem(
				icon: 'assets/icons/store.svg',
				label: l10n.homeStores,
				state: HomeFragment.stores,
				onTap: model.setFragment
			),
			NavBarItem(
				icon: 'assets/icons/support.svg',
				label: l10n.homeSupport,
				state: HomeFragment.support,
				onTap: model.setFragment
			)
		];
	}
}
