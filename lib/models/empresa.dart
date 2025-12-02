class Empresa {
  final int? id;
  final String nome;
  final double latitude;
  final double longitude;
  final int raioGeofence;

  Empresa({
    this.id,
    required this.nome,
    required this.latitude,
    required this.longitude,
    required this.raioGeofence,
  });

  // Map -> Objeto (Ler do SQLite)
  factory Empresa.fromMap(Map<String, dynamic> map) {
    return Empresa(
      id: map['id_empresa'],
      nome: map['nome'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      raioGeofence: map['raio_geofence'],
    );
  }

  // Objeto -> Map (Salvar no SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id_empresa': id,
      'nome': nome,
      'latitude': latitude,
      'longitude': longitude,
      'raio_geofence': raioGeofence,
    };
  }
}