import 'package:flutter/material.dart';

class TrackingHistoryHeaderDelegate extends SliverPersistentHeaderDelegate {
	final double extent;
	final Widget child;

	const TrackingHistoryHeaderDelegate({
		required this.extent,
		required this.child
	});

	@override
	double get minExtent => extent;

	@override
	double get maxExtent => extent;

	@override
	Widget build(
		BuildContext context,
		double shrinkOffset,
		bool overlapsContent
	) {
		return child;
	}

	@override
	bool shouldRebuild(covariant TrackingHistoryHeaderDelegate oldDelegate) {
		return extent != oldDelegate.extent || child != oldDelegate.child;
	}
}
