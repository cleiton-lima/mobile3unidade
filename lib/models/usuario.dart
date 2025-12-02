class Usuario {
  final int? id;
  final String nome;
  final String matricula;
  final String email;

  Usuario({
    this.id,
    required this.nome,
    required this.matricula,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_usuario': id,
      'nome': nome,
      'matricula': matricula,
      'email': email,
      // Senha e outros campos omitidos para simplicidade visual
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id_usuario'],
      nome: map['nome'],
      matricula: map['matricula'],
      email: map['email'],
    );
  }
}