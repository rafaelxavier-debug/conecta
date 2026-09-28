import 'package:aride/domain/entities/support/support_contact.dart';

class Support {
	final String title;
	final String? subtitle;
	final List<SupportContact> supportContactList;

	const Support({
		required this.title,
		this.subtitle,
		required this.supportContactList
	});
}
