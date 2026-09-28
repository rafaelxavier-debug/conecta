import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Term {
	final String title, content;
	final bool isMandatory;
	final int id;

	const Term({
		this.id = 0,
		this.title = '',
		this.content = '',
		this.isMandatory = false
	});

	factory Term.fromMap(Map<String, dynamic> json) {
		return Term(
			id: json.getInt('id'),
			title: json.getString('title'),
			content: json.getString('content'),
			isMandatory: json.getBool('required')
		);
	}

	Map<String, dynamic> toMap() {
		return {
			'id': id,
			'title': title,
			'content': content,
			'is_mandatory': isMandatory
		};
	}
}
