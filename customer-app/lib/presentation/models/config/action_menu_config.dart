import 'package:flutter/material.dart';

class ActionMenuItemConfig {
	final IconData icon;
	final String text;
	final Color textColor;
	final Color? background;

	const ActionMenuItemConfig({
		required this.icon,
		required this.text,
		required this.textColor,
		this.background
	});
}
