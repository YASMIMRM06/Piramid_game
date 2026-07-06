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

  const Student({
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
  })  : assert(resenha >= 1 && resenha <= 5,
            'Resenha deve estar entre 1 e 5 estrelas'),
        assert(presencaVip >= 1 && presencaVip <= 5,
            'Presença VIP deve estar entre 1 e 5 estrelas'),
        assert(aura >= 1 && aura <= 5, 'Aura deve estar entre 1 e 5 estrelas'),
        assert(modoParceiro >= 1 && modoParceiro <= 5,
            'Modo Parceiro deve estar entre 1 e 5 estrelas'),
        assert(carisma >= 1 && carisma <= 5,
            'Carisma deve estar entre 1 e 5 estrelas'),
        assert(
            humor >= 1 && humor <= 5, 'Humor deve estar entre 1 e 5 estrelas'),
        assert(energiaGrupo >= 1 && energiaGrupo <= 5,
            'Energia de Grupo deve estar entre 1 e 5 estrelas'),
        assert(criatividade >= 1 && criatividade <= 5,
            'Criatividade deve estar entre 1 e 5 estrelas'),
        assert(modoAtleta >= 1 && modoAtleta <= 5,
            'Modo Atleta deve estar entre 1 e 5 estrelas'),
        assert(talentosPalco >= 1 && talentosPalco <= 5,
            'Talentos de Palco deve estar entre 1 e 5 estrelas'),
        assert(dripEscolar >= 1 && dripEscolar <= 5,
            'Drip Escolar deve estar entre 1 e 5 estrelas'),
        assert(coracaoDorama >= 1 && coracaoDorama <= 5,
            'Coração de Dorama deve estar entre 1 e 5 estrelas'),
        assert(queridinhoProfessores >= 1 && queridinhoProfessores <= 5,
            'Queridinho dos Professores deve estar entre 1 e 5 estrelas'),
        assert(cerebroTurbo >= 1 && cerebroTurbo <= 5,
            'Cérebro Turbo deve estar entre 1 e 5 estrelas'),
        assert(caosControlado >= 1 && caosControlado <= 5,
            'Caos Controlado deve estar entre 1 e 5 estrelas');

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