import 'package:equatable/equatable.dart';

enum Curso {
  info,
  mec,
  mamb,
  prod,
  tads,
  tga;

  String get displayName {
    switch (this) {
      case Curso.info:
        return 'INFO';
      case Curso.mec:
        return 'MEC';
      case Curso.mamb:
        return 'MAMB';
      case Curso.prod:
        return 'PROD';
      case Curso.tads:
        return 'TADS';
      case Curso.tga:
        return 'TGA';
    }
  }
}

class Student extends Equatable {
  final String id;
  final String nome;
  final String apelido;
  final Curso curso;
  final int turmaAno;
  final DateTime dataNascimento;

  // 15 critérios de popularidade (1 a 5 estrelas cada)
  final int resenha;
  final int presencaVip;
  final int aura;
  final int modoParceiro;
  final int carisma;
  final int humor;
  final int energiaGrupo;
  final int criatividade;
  final int modoAtleta;
  final int talentosPalco;
  final int dripEscolar;
  final int coracaoDorama;
  final int queridinhoProfessores;
  final int cerebroTurbo;
  final int caosControlado;

  Student({
    required this.id,
    required this.nome,
    required this.apelido,
    required this.curso,
    required this.turmaAno,
    required this.dataNascimento,
    required this.resenha,
    required this.presencaVip,
    required this.aura,
    required this.modoParceiro,
    required this.carisma,
    required this.humor,
    required this.energiaGrupo,
    required this.criatividade,
    required this.modoAtleta,
    required this.talentosPalco,
    required this.dripEscolar,
    required this.coracaoDorama,
    required this.queridinhoProfessores,
    required this.cerebroTurbo,
    required this.caosControlado,
  }) {
    _validate();
  }

  void _validate() {
    if (nome.trim().isEmpty) {
      throw ArgumentError('Nome do aluno é obrigatório.');
    }
    if (turmaAno < 1998 || turmaAno > 2026) {
      throw ArgumentError('Turma/ano deve estar entre 1998 e 2026.');
    }
    for (final v in criterios) {
      if (v < 1 || v > 5) {
        throw ArgumentError('Cada critério deve ter nota entre 1 e 5.');
      }
    }
  }

  /// Lista de todos os critérios para facilitar iteração
  List<int> get criterios => [
        resenha,
        presencaVip,
        aura,
        modoParceiro,
        carisma,
        humor,
        energiaGrupo,
        criatividade,
        modoAtleta,
        talentosPalco,
        dripEscolar,
        coracaoDorama,
        queridinhoProfessores,
        cerebroTurbo,
        caosControlado,
      ];

  /// Soma de todos os critérios — pontuação final (15 a 75)
  int get nivelLenda => criterios.fold(0, (sum, v) => sum + v);

  Student copyWith({
    String? id,
    String? nome,
    String? apelido,
    Curso? curso,
    int? turmaAno,
    DateTime? dataNascimento,
    int? resenha,
    int? presencaVip,
    int? aura,
    int? modoParceiro,
    int? carisma,
    int? humor,
    int? energiaGrupo,
    int? criatividade,
    int? modoAtleta,
    int? talentosPalco,
    int? dripEscolar,
    int? coracaoDorama,
    int? queridinhoProfessores,
    int? cerebroTurbo,
    int? caosControlado,
  }) {
    return Student(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      apelido: apelido ?? this.apelido,
      curso: curso ?? this.curso,
      turmaAno: turmaAno ?? this.turmaAno,
      dataNascimento: dataNascimento ?? this.dataNascimento,
      resenha: resenha ?? this.resenha,
      presencaVip: presencaVip ?? this.presencaVip,
      aura: aura ?? this.aura,
      modoParceiro: modoParceiro ?? this.modoParceiro,
      carisma: carisma ?? this.carisma,
      humor: humor ?? this.humor,
      energiaGrupo: energiaGrupo ?? this.energiaGrupo,
      criatividade: criatividade ?? this.criatividade,
      modoAtleta: modoAtleta ?? this.modoAtleta,
      talentosPalco: talentosPalco ?? this.talentosPalco,
      dripEscolar: dripEscolar ?? this.dripEscolar,
      coracaoDorama: coracaoDorama ?? this.coracaoDorama,
      queridinhoProfessores:
          queridinhoProfessores ?? this.queridinhoProfessores,
      cerebroTurbo: cerebroTurbo ?? this.cerebroTurbo,
      caosControlado: caosControlado ?? this.caosControlado,
    );
  }

  @override
  List<Object?> get props => [
        id,
        nome,
        apelido,
        curso,
        turmaAno,
        dataNascimento,
        resenha,
        presencaVip,
        aura,
        modoParceiro,
        carisma,
        humor,
        energiaGrupo,
        criatividade,
        modoAtleta,
        talentosPalco,
        dripEscolar,
        coracaoDorama,
        queridinhoProfessores,
        cerebroTurbo,
        caosControlado,
      ];

  @override
  String toString() =>
      'Student(id: $id, nome: $nome, curso: ${curso.displayName}, '
      'turmaAno: $turmaAno, nivelLenda: $nivelLenda)';
}
