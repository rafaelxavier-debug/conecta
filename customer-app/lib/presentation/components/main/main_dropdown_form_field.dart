import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class MainDropdownFormField<T> extends StatelessWidget {
	final String label;
	final double borderRadius;
	final Color borderColorError;

	final Color? labelColor;
	final String? errorText;

	final List<T> items;
	final T? value;
	final ValueChanged<T?>? onChanged;
	final String Function(T)? labelBuilder;
	final String? Function(T?)? validator;

	const MainDropdownFormField({
		super.key,
		required this.label,
		required this.borderRadius,
		required this.items,
		this.value,
		this.onChanged,
		this.labelBuilder,
		this.validator,
		this.borderColorError = Colors.red,
		this.labelColor,
		this.errorText
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Text(
					label,
					style: TextStyles.bodySmall(
						color: labelColor
					)
				),

				SpacerHeights.h8,

				DropdownButtonFormField<T>(
					initialValue: value,
					validator: validator,
					onChanged: onChanged,
					style: TextStyles.bodySmall().copyWith(
						color: AppColors.black
					),
					dropdownColor: AppColors.white,
					decoration: InputDecoration(
						errorText: errorText,
						errorStyle: TextStyles.inputError,
						filled: true,
						fillColor: AppColors.white,
						contentPadding: const EdgeInsets.symmetric(
							vertical: 10,
							horizontal: 16
						),
						enabledBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(borderRadius),
							borderSide: BorderSide(
								color: AppColors.border,
								width: 1
							)
						),
						focusedBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(borderRadius),
							borderSide: BorderSide(
								color: AppColors.darkBorder,
								width: 1
							)
						),
						errorBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(borderRadius),
							borderSide: BorderSide(
								color: borderColorError,
								width: 1
							)
						),
						focusedErrorBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(borderRadius),
							borderSide: BorderSide(
								color: borderColorError,
								width: 1
							)
						),
					),
					items: items.map(
						(option) {
							final String text = labelBuilder?.call(option) ?? option.toString();

							return DropdownMenuItem<T>(
								value: option,
								child: Text(
									text,
									style: TextStyles.bodySmall().copyWith(
										color: AppColors.black
									)
								)
							);
						}
					).toList(),
				)
			]
		);
	}
}
