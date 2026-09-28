import 'package:flutter/material.dart';

class SnackBarConfig {
	final String? message;
	final Widget? content;
	final SnackBarBehavior? behavior;
	final EdgeInsetsGeometry? margin;
	final double? elevation;
	final Color? backgroundColor;

	const SnackBarConfig({
		this.message,
		this.content,
		this.behavior,
		this.margin,
		this.elevation,
		this.backgroundColor
	});
}
