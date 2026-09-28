import 'package:aride/core/extensions/safe_parsing_extension.dart';

class TermOfUser {
	final int id;
	final String organizationId, termType, title, 
		content, createDate, updateDate;
	final int version;
	final bool isMandatory, active;

	const TermOfUser({
		this.id = 0,
		this.organizationId = '',
		this.termType = '',
		this.title = '',
		this.content = '',
		this.createDate = '',
		this.updateDate = '',
		this.version = 1,
		this.isMandatory = false,
		this.active = false
	});

	factory TermOfUser.fromMap(Map<String, dynamic> json) {
		return TermOfUser(
			id: json.getInt('id'),
			organizationId: json.getString('organizationId'),
			termType: json.getString('termType'),
			title: json.getString('title'),
			content: json.getString('content'),
			createDate: json.getString('createDate'),
			updateDate: json.getString('updateDate'),
			version: json.getInt('version'),
			isMandatory: json.getBool('required'),
			active: json.getBool('active')
		);
	}

	Map<String, dynamic> toMap() {
		return {
			'id': id,
			'organizationId': organizationId,
			'termType': termType,
			'title': title,
			'content': content,
			'createDate': createDate,
			'updateDate': updateDate,
			'version': version,
			'required': isMandatory,
			'active': active
		};
	}
}
