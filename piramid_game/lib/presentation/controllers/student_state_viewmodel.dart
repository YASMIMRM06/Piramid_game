import 'package:signals_flutter/signals_flutter.dart';

import '../../domain/models/student_entity.dart';

class StudentStateViewmodel {
  /// Lista principal de alunos cadastrados
  final students = signal<List<Student>>([]);

  /// Lista do ranking (ordenada por nivelLenda)
  final ranking = signal<List<Student>>([]);

  /// Aluno selecionado para visualizar/editar
  final selectedStudent = signal<Student?>(null);

  /// Mensagem de erro ou aviso
  final message = signal<String?>(null);

  /// Indica se está carregando alguma operação
  final isLoading = signal<bool>(false);

  void clearMessage() => message.value = null;
  void setMessage(String msg) => message.value = msg;
  void setLoading(bool value) => isLoading.value = value;
}
