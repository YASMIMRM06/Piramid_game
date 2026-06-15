import 'student_entity.dart';

class StudentMapper {
  static Map<String, dynamic> toMap(Student student) {
    return {
      'id': student.id,
      'nome': student.nome,
      'apelido': student.apelido,
      'curso': student.curso.name,
      'turmaAno': student.turmaAno,
      'dataNascimento': student.dataNascimento.toIso8601String(),
      'resenha': student.resenha,
      'presencaVip': student.presencaVip,
      'aura': student.aura,
      'modoParceiro': student.modoParceiro,
      'carisma': student.carisma,
      'humor': student.humor,
      'energiaGrupo': student.energiaGrupo,
      'criatividade': student.criatividade,
      'modoAtleta': student.modoAtleta,
      'talentosPalco': student.talentosPalco,
      'dripEscolar': student.dripEscolar,
      'coracaoDorama': student.coracaoDorama,
      'queridinhoProfessores': student.queridinhoProfessores,
      'cerebroTurbo': student.cerebroTurbo,
      'caosControlado': student.caosControlado,
    };
  }

  static Student fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'] as String,
      nome: map['nome'] as String,
      apelido: map['apelido'] as String,
      curso: Curso.values.byName(map['curso'] as String),
      turmaAno: map['turmaAno'] as int,
      dataNascimento: DateTime.parse(map['dataNascimento'] as String),
      resenha: map['resenha'] as int,
      presencaVip: map['presencaVip'] as int,
      aura: map['aura'] as int,
      modoParceiro: map['modoParceiro'] as int,
      carisma: map['carisma'] as int,
      humor: map['humor'] as int,
      energiaGrupo: map['energiaGrupo'] as int,
      criatividade: map['criatividade'] as int,
      modoAtleta: map['modoAtleta'] as int,
      talentosPalco: map['talentosPalco'] as int,
      dripEscolar: map['dripEscolar'] as int,
      coracaoDorama: map['coracaoDorama'] as int,
      queridinhoProfessores: map['queridinhoProfessores'] as int,
      cerebroTurbo: map['cerebroTurbo'] as int,
      caosControlado: map['caosControlado'] as int,
    );
  }
}
