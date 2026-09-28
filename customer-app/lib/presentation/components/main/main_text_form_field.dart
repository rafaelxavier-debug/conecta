import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class MainTextFormField extends StatelessWidget {
	final TextEditingController controller;
	final String label;
	final double borderRadius;
	final bool unfocusOnTapOutside, obscureText;
	final TextInputType keyboardType;
	final Color borderColorError;
	final Widget? prefixIcon;
	final String? Function(String?)? validator;
	final Widget? suffixIcon;
	final TextInputAction? textInputAction;
	final ValueChanged<String>? onFieldSubmitted, onChanged;
	final String? errorText, hintText;
	final Color? cursorColor, labelColor;
	final List<TextInputFormatter>? inputFormatters;
	final FocusNode? focusNode;
	final int? maxLines;

	const MainTextFormField({
		super.key,
		required this.controller,
		required this.label,
		required this.borderRadius,
		this.validator,
		this.suffixIcon,
		this.keyboardType = TextInputType.text,
		this.obscureText = false,
		this.borderColorError = Colors.red,
		this.textInputAction,
		this.onFieldSubmitted,
		this.onChanged,
		this.errorText,
		this.hintText,
		this.cursorColor,
		this.labelColor,
		this.inputFormatters,
		this.focusNode,
		this.unfocusOnTapOutside = false,
		this.prefixIcon,
		this.maxLines = 1,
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

				TextFormField(
			controller: controller,
				focusNode: focusNode,
				keyboardType: keyboardType,
				obscureText: obscureText,
				maxLines: maxLines,
				validator: validator,
					cursorColor: cursorColor,
					textInputAction: textInputAction,
					onFieldSubmitted: onFieldSubmitted,
					onChanged: onChanged,
					style: TextStyles.inputText,
					inputFormatters: inputFormatters,
					onTapOutside: unfocusOnTapOutside ? 
						(_) => FocusScope.of(context).unfocus() : null,
					decoration: InputDecoration(
						hintText: hintText,
						errorText: errorText,
						errorStyle: TextStyles.inputError,
						suffixIcon: suffixIcon,
						prefixIcon: prefixIcon,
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
						border: OutlineInputBorder(
							borderRadius: BorderRadius.circular(borderRadius),
							borderSide: BorderSide(
								color: AppColors.darkBorder,
								width: 1
							)
						)
					)
				)
			]
		);
	}
}
