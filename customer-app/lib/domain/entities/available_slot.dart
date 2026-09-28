class AvailableSlot {
	final String time;
	// ISO 8601 completo (com fuso) do horário, vindo da API de oficina. Usado
	// para montar o agendamento sem recombinar data + hora.
	final String dateTime;
	final bool available;

	const AvailableSlot({
		this.time = '',
		this.dateTime = '',
		this.available = true
	});

	factory AvailableSlot.fromJson(Map<String, dynamic> json) {
		return AvailableSlot(
			time: json['time'] as String? ?? '',
			dateTime: json['dateTime'] as String? ?? '',
			available: json['available'] as bool? ?? true
		);
	}
}
