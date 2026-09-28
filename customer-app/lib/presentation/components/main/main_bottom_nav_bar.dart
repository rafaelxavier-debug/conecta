import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/models/navbar_item.dart';
import 'package:aride/presentation/enums/home_fragment.dart';
import 'package:aride/presentation/components/config_based_layout.dart';

class MainBottomNavBar extends StatelessWidget {
	final AppConfig appConfig;
	final HomeFragment currentContentState;
	final List<NavBarItem> items;
	final double height;

	const MainBottomNavBar({
		super.key,
		required this.appConfig,
		required this.currentContentState,
		required this.items,
		this.height = 83
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: EdgeInsets.only(
				bottom: MediaQuery.of(context).padding.bottom
			),
			child: Container(
				height: height,
				decoration: const BoxDecoration(
					color: Colors.white,
					border: Border(
						top: BorderSide(
							color: AppColors.navBarBorder,
							width: 1
						)
					)
				),
				child: Row(
					children: List.generate(items.length, (index) {
						final NavBarItem item = items[index];
						final bool isActive =
							item.state == currentContentState;

						return Expanded(
							child: InkWell(
								onTap: () => item.onTap(item.state),
								child: ConfigBasedLayout(
									appConfig: appConfig,
									aride: _buildArideItem(item, isActive),
									motochefe: _buildMotochefeItem(item, isActive)
								)
							)
						);
					})
				)
			)
		);
	}

	Widget _buildArideItem(NavBarItem item, bool isActive) {
		return Stack(
			clipBehavior: Clip.none,
			children: [
				Center(
					child: Column(
						mainAxisSize: MainAxisSize.min,
						children: [
							SvgPicture.asset(
								item.icon,
								width: item.size,
								height: item.size,
								colorFilter: ColorFilter.mode(
									isActive ? 
										AppColors.primary : 
										AppColors.navBarIcon,
									BlendMode.srcIn
								)
							),

							SpacerHeights.h8,

							Text(
								item.label,
								style: TextStyles.bottomNavTextStyle.copyWith(
									color: isActive ? 
										AppColors.primary : 
										AppColors.navBarIcon,
										fontSize: 9
								)
							)
						]
					)
				),

				if (isActive)
				Positioned(
					top: 0,
					left: 0,
					right: 0,
					child: Center(
						child: Container(
							width: 82,
							height: 3,
							decoration: BoxDecoration(
								color: AppColors.primary,
								borderRadius: BorderRadius.circular(20)
							)
						)
					)
				)
			]
		);
	}

	Widget _buildMotochefeItem(NavBarItem item, bool isActive) {
		return Center(
			child: Column(
				mainAxisSize: MainAxisSize.min,
				children: [
					CircleAvatar(
						radius: 20,
						backgroundColor:
							isActive ? 
								AppColors.primary : 
								Colors.transparent,
						child: SvgPicture.asset(
							item.icon,
							width: item.size,
							height: item.size,
							colorFilter: ColorFilter.mode(
								isActive ? 
									AppColors.colorIconNavbar : 
									AppColors.navBarIcon,
								BlendMode.srcIn
							)
						)
					),

					SpacerHeights.h8,

					Text(
						item.label,
						style: TextStyles.navLabel
					)
				]
			)
		);
	}
}
