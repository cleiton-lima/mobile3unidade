class Feriado {
  final int? id;
  final DateTime data; // No banco é TEXT (YYYY-MM-DD)
  final String nome;
  final String horasCompensadas; // Ex: '08:00:00'

  Feriado({
    this.id,
    required this.data,
    required this.nome,
    this.horasCompensadas = '08:00:00',
  });

  factory Feriado.fromMap(Map<String, dynamic> map) {
    return Feriado(
      id: map['id_feriado'],
      data: DateTime.parse(map['data_feriado']), // Converte string YYYY-MM-DD para DateTime
      nome: map['nome'],
      horasCompensadas: map['horas_compensadas'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_feriado': id,
      'data_feriado': data.toIso8601String().substring(0, 10), // Salva apenas YYYY-MM-DD
      'nome': nome,
      'horas_compensadas': horasCompensadas,
    };
  }
}