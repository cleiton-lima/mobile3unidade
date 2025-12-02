class Abono {
  final int? id;
  final int usuarioId;
  final int empresaId;
  final DateTime dataSolicitacao;
  final DateTime dataInicio;
  final DateTime dataFim;
  final String motivo;
  final String? mensagem;
  final String? caminhoAnexo; // Caminho da foto no celular
  final String status; // 'PENDENTE', 'APROVADO', 'REJEITADO'

  Abono({
    this.id,
    required this.usuarioId,
    required this.empresaId,
    required this.dataSolicitacao,
    required this.dataInicio,
    required this.dataFim,
    required this.motivo,
    this.mensagem,
    this.caminhoAnexo,
    this.status = 'PENDENTE',
  });

  Map<String, dynamic> toMap() {
    return {
      'id_abono': id,
      'id_usuario': usuarioId,
      'id_empresa': empresaId,
      'data_solicitacao': dataSolicitacao.toIso8601String(),
      'data_inicio_abono': dataInicio.toIso8601String(), // Atenção ao nome da coluna no DB
      'data_fim_abono': dataFim.toIso8601String(),
      'motivo': motivo,
      'mensagem': mensagem,
      'caminho_anexo': caminhoAnexo,
      'status': status,
    };
  }

  factory Abono.fromMap(Map<String, dynamic> map) {
    return Abono(
      id: map['id_abono'],
      usuarioId: map['id_usuario'],
      empresaId: map['id_empresa'],
      dataSolicitacao: DateTime.parse(map['data_solicitacao']),
      dataInicio: DateTime.parse(map['data_inicio_abono']),
      dataFim: DateTime.parse(map['data_fim_abono']),
      motivo: map['motivo'],
      mensagem: map['mensagem'],
      caminhoAnexo: map['caminho_anexo'],
      status: map['status'],
    );
  }
}