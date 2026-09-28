import 'package:flutter/material.dart';

import 'package:aride/presentation/pages/home/home_viewmodel.dart';
import 'package:aride/presentation/enums/home_fragment.dart';

class HomeDefinition {
    final HomeFragment initialFragment;
    final Map<HomeFragment, Widget Function(BuildContext, HomeViewModel)> builders;
    final Map<HomeFragment, String? Function(dynamic l10n)> titles;
	final bool showFloatingBottomAppBar;

    const HomeDefinition({
        required this.initialFragment,
        required this.builders,
        required this.titles,
		required this.showFloatingBottomAppBar,
    });
}
