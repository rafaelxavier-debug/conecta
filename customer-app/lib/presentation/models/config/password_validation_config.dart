class PasswordValidationConfig {
	final bool hasMinLength, hasUppercase, hasLowercase, hasNumber, hasSpecial;

	const PasswordValidationConfig({
		required this.hasMinLength,
		required this.hasUppercase,
		required this.hasLowercase,
		required this.hasNumber,
		required this.hasSpecial
	});
}
