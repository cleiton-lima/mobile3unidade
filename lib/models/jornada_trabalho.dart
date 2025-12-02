class JornadaTrabalho {
  final int? id;
  final int usuarioId;
  final String diaSemana; // 'SEG', 'TER', etc.
  final String horasPrevistas; // Ex: '08:00:00'
  final String entradaPrevista; // Ex: '08:00:00'
  final String saidaIntervaloPrevista; // Ex: '12:00:00'
  final String voltaIntervaloPrevista; // Ex: '13:00:00'
  final String saidaPrevista; // Ex: '17:00:00'
  final bool ativa; // SQLite: 0 ou 1

  JornadaTrabalho({
    this.id,
    required this.usuarioId,
    required this.diaSemana,
    this.horasPrevistas = '08:00:00',
    this.entradaPrevista = '08:00:00',
    this.saidaIntervaloPrevista = '12:00:00',
    this.voltaIntervaloPrevista = '13:00:00',
    this.saidaPrevista = '17:00:00',
    this.ativa = true,
  });

  factory JornadaTrabalho.fromMap(Map<String, dynamic> map) {
    return JornadaTrabalho(
      id: map['id_jornada'],
      usuarioId: map['id_usuario'],
      diaSemana: map['dia_semana'],
      horasPrevistas: map['horas_previstas'],
      entradaPrevista: map['entrada_prevista'],
      saidaIntervaloPrevista: map['saida_intervalo_prevista'],
      voltaIntervaloPrevista: map['volta_intervalo_prevista'],
      saidaPrevista: map['saida_prevista'],
      ativa: map['ativa'] == 1, // Converte 1 para true
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_jornada': id,
      'id_usuario': usuarioId,
      'dia_semana': diaSemana,
      'horas_previstas': horasPrevistas,
      'entrada_prevista': entradaPrevista,
      'saida_intervalo_prevista': saidaIntervaloPrevista,
      'volta_intervalo_prevista': voltaIntervaloPrevista,
      'saida_prevista': saidaPrevista,
      'ativa': ativa ? 1 : 0, // Converte true para 1
    };
  }
}