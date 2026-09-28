import 'package:flutter/material.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';

class ServiceType {
	final int id;
	final String name, iconCode;
	final bool isOther;

	const ServiceType({
		this.id = 0,
		this.name = '',
		this.iconCode = '',
		this.isOther = false
	});

	factory ServiceType.fromJson(Map<String, dynamic> json) {
		return ServiceType(
			id: json.getInt('id'),
			name: json.getString('name'),
			iconCode: json.getString('icon_code'),
			isOther: json.getBool('is_other')
		);
	}

	IconData getIcon() {
		if (isOther) return Icons.more_horiz;

		final String normalizedName = name.normalize();

		if (normalizedName.contains('oleo') || normalizedName.contains('lubrif')) {
			return Icons.opacity;
		}

		if (normalizedName.contains('freio')) return Icons.album_outlined;
		if (normalizedName.contains('pneu') || normalizedName.contains('roda')) {
			return Icons.circle_outlined;
		}

		if (normalizedName.contains('revis') ||
			normalizedName.contains('manutencao')) {
			return Icons.fact_check_outlined;
		}

		if (normalizedName.contains('eletric') ||
			normalizedName.contains('bateria')) {
			return Icons.bolt;
		}

		if (normalizedName.contains('suspensao')) return Icons.height;
		if (normalizedName.contains('corrente') ||
			normalizedName.contains('relacao')) {
			return Icons.link;
		}

		if (normalizedName.contains('diagnost')) return Icons.search;
		if (normalizedName.contains('lavagem') ||
			normalizedName.contains('estetica')) {
			return Icons.water_drop_outlined;
		}

		return Icons.build_outlined;
	}
}
