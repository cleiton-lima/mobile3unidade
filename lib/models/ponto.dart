class Ponto {
  final int? id;
  final int usuarioId;
  final int empresaId;
  final DateTime dataHora;
  final String tipo; // 'ENTRADA', 'SAIDA_INT', 'VOLTA_INT', 'SAIDA'
  final double? latitude;
  final double? longitude;
  final bool sincronizado;
  final String? logDetalhes;

  Ponto({
    this.id,
    required this.usuarioId,
    required this.empresaId,
    required this.dataHora,
    required this.tipo,
    this.latitude,
    this.longitude,
    this.sincronizado = false,
    this.logDetalhes,
  });

  // Converte Objeto -> Map (Para salvar no SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id_ponto': id, // O SQLite ignora se for nulo e gera auto-incremento
      'id_usuario': usuarioId,
      'id_empresa': empresaId,
      'data_hora': dataHora.toIso8601String(), // Salva data como Texto
      'tipo': tipo,
      'latitude_reg': latitude,
      'longitude_reg': longitude,
      'sincronizado': sincronizado ? 1 : 0, // SQLite usa 1 ou 0 para booleano
      'log_detalhes': logDetalhes,
    };
  }

  // Converte Map -> Objeto (Para ler do SQLite e mostrar na tela)
  factory Ponto.fromMap(Map<String, dynamic> map) {
    return Ponto(
      id: map['id_ponto'],
      usuarioId: map['id_usuario'],
      empresaId: map['id_empresa'],
      dataHora: DateTime.parse(map['data_hora']), // Texto vira Data
      tipo: map['tipo'],
      latitude: map['latitude_reg'],
      longitude: map['longitude_reg'],
      sincronizado: map['sincronizado'] == 1,
      logDetalhes: map['log_detalhes'],
    );
  }
}