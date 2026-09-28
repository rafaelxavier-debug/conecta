import 'package:aride/presentation/enums/home_fragment.dart';

class NavBarItem {
	final String icon, label;
	final HomeFragment state;
	final Function(HomeFragment) onTap;
	final double size;

	NavBarItem({
		required this.icon,
		required this.label,
		required this.state,
		required this.onTap,
		this.size = 26
	});
}
