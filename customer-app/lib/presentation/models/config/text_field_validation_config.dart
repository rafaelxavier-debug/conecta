class TextFieldValidationConfig {
	final String emptyMessage, invalidMessage, shortMessage;
	final RegExp pattern;
	final int minLength;

	const TextFieldValidationConfig({
		required this.emptyMessage,
		required this.invalidMessage,
		required this.shortMessage,
		required this.pattern,
		required this.minLength
	});
}
