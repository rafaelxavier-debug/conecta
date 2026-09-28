extension ErrorDataExtension on Map<String, dynamic> {
	static const String _defaultMessage = 'Unknown error',
		_defaultCode = 'unknown';

	({ String code, String message }) get getErrorData {
		final erros = this['errors'];

		if (erros is Map<String, dynamic>) {
			final String message = erros['message']?.toString() ?? _defaultMessage,
				code = erros['code']?.toString() ?? _defaultCode;

			return (code: code, message: message);
		}

		return (code: _defaultCode, message: _defaultMessage);
	}
}
