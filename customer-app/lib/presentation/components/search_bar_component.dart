import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class SearchBarComponent extends StatelessWidget {
	final TextEditingController? controller;
	final Function(String)? onSearchPressed; 
	final ValueChanged<String>? onChanged;
	final String? hintText;

	const SearchBarComponent({
		super.key,
		this.controller,
		this.onSearchPressed,
		this.onChanged,
		this.hintText
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			padding: const EdgeInsets.all(16),
			child: SizedBox(
				height: 40,
				child:  TextField(
					controller: controller,
					onChanged: onChanged,
					textInputAction: TextInputAction.search,
					onSubmitted: (value) => onSearchPressed?.call(
						(controller?.text).orEmpty()
					),
					decoration: InputDecoration(
						hintStyle: TextStyles.body(
							fontSize: 12,
							color: AppColors.divider
						),
						hintText: hintText, 
						fillColor: AppColors.lightGrayFill,
						filled: true,
						border: OutlineInputBorder(
						borderRadius: BorderRadius.circular(12),
							borderSide: BorderSide.none
						),
						enabledBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(12),
							borderSide: BorderSide.none
						),
						focusedBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(12),
							borderSide: BorderSide.none
						),
						suffixIcon: IconButton(
							icon: const Icon(Icons.search),
							onPressed: () => onSearchPressed?.call(
								(controller?.text).orEmpty()
							)
						)
					)
				)
			)
		);
	}
}
