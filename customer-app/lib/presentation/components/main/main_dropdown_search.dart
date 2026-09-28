import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class MainDropdownSearch<T> extends StatelessWidget {
	final AppConfig appConfig;
	final String label, hintText, searchHintText, emptyText;
	final List<T> items;
	final DropdownSearchFilterFn<T>? filterFn;
	final T? selectedItem;
	final DropdownSearchCompareFn<T>? compareFn;
	final ValueChanged<T?>? onSelected;
	final DropdownSearchBuilder<T>? dropdownBuilder;
	final DropdownSearchPopupItemBuilder<T>? itemBuilder;
	final bool ignoring;

	const MainDropdownSearch({
		super.key,
		required this.appConfig,
		required this.label,
		required this.hintText,
		required this.searchHintText,
		required this.emptyText,
		required this.items,
		this.filterFn,
		this.selectedItem,
		this.compareFn,
		this.onSelected,
		this.dropdownBuilder,
		this.itemBuilder,
		this.ignoring = false,
	});

	OutlineInputBorder _border(Color color) => OutlineInputBorder(
		borderRadius: BorderRadius.circular(appConfig.borderRadius),
		borderSide: BorderSide(color: color, width: 1),
	);

	@override
	Widget build(BuildContext context) {
		final double radius = appConfig.borderRadius;

		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Text(label, style: TextStyles.bodySmall(color: AppColors.navBarTitle)),

				SpacerHeights.h8,

				IgnorePointer(
					ignoring: ignoring,
					child: DropdownSearch<T>(
						items: (_, __) => items,
						filterFn: filterFn,
						selectedItem: selectedItem,
						compareFn: compareFn,
						onSelected: ignoring ? null : onSelected,
						decoratorProps: DropDownDecoratorProps(
							decoration: InputDecoration(
								filled: true,
								fillColor: AppColors.white,
								hintText: hintText,
								hintStyle: TextStyles.bodySmall().copyWith(
									color: AppColors.textGrey,
								),
								contentPadding: const EdgeInsets.symmetric(
									vertical: 10,
									horizontal: 16,
								),
								enabledBorder: _border(AppColors.border),
								focusedBorder: _border(AppColors.darkBorder),
								errorBorder: _border(Colors.red),
								focusedErrorBorder: _border(Colors.red),
							),
						),
						dropdownBuilder: dropdownBuilder,
						popupProps: PopupProps.menu(
							showSearchBox: true,
							constraints: const BoxConstraints(maxHeight: 300),
							emptyBuilder: (_, __) => Padding(
								padding: const EdgeInsets.all(16),
								child: Text(
									emptyText,
									style: TextStyles.bodySmall().copyWith(
										color: AppColors.textGrey,
									),
								),
							),
					searchFieldProps: TextFieldProps(
						style: TextStyles.bodySmall(color: AppColors.black),
						cursorColor: appConfig.primaryColor,
						decoration: InputDecoration(
							hintText: searchHintText,
							hintStyle: TextStyles.bodySmall(color: AppColors.textGrey),
							prefixIcon: const Icon(
								Icons.search,
								size: 18,
								color: AppColors.textGrey,
							),
							prefixIconConstraints: const BoxConstraints(
								minWidth: 36,
								minHeight: 36,
							),
							isDense: true,
							filled: true,
							fillColor: AppColors.lightGrayFill,
							contentPadding: const EdgeInsets.symmetric(
								vertical: 8,
								horizontal: 12,
							),
							border: OutlineInputBorder(
								borderRadius: BorderRadius.circular(radius),
								borderSide: const BorderSide(color: AppColors.border),
							),
							enabledBorder: OutlineInputBorder(
								borderRadius: BorderRadius.circular(radius),
								borderSide: const BorderSide(color: AppColors.border),
							),
							focusedBorder: OutlineInputBorder(
								borderRadius: BorderRadius.circular(radius),
								borderSide: const BorderSide(color: AppColors.darkBorder),
							),
						),
					),
							itemBuilder: itemBuilder,
							menuProps: MenuProps(
								backgroundColor: AppColors.white,
								shape: RoundedRectangleBorder(
									borderRadius: BorderRadius.circular(radius),
								),
								elevation: 4,
							),
							fit: FlexFit.loose,
						),
					),
				),
			],
		);
	}
}
