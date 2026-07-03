import '../../core/failure/failure.dart';
import '../../core/typedefs/types_defs.dart';
import '../../core/patterns/result.dart';
import '../../data/repositories/student_repository_interface.dart';
import 'student_usecases_interfaces.dart';

final class GetAllStudentsUseCaseImpl implements IGetAllStudentsUseCase {
  final IStudentRepository _repository;
  GetAllStudentsUseCaseImpl({required IStudentRepository repository})
      : _repository = repository;

  @override
  Future<ListStudentResult> call(NoParams params) =>
      _repository.getAllStudents();
}

final class GetStudentByIdUseCaseImpl implements IGetStudentByIdUseCase {
  final IStudentRepository _repository;
  GetStudentByIdUseCaseImpl({required IStudentRepository repository})
      : _repository = repository;

  @override
  Future<StudentResult> call(StudentIdParams params) =>
      _repository.getStudentById(params.id);
}

final class SaveStudentUseCaseImpl implements ISaveStudentUseCase {
  final IStudentRepository _repository;
  SaveStudentUseCaseImpl({required IStudentRepository repository})
      : _repository = repository;

  @override
  Future<StudentResult> call(StudentParams params) {
    final student = params.student;

    // Validações de negócio — retornam Result.Error em vez de lançar exceção
    if (student.nome.trim().isEmpty) {
      return Future.value(Error(InputFailure('Nome do aluno é obrigatório.')));
    }
    if (student.turmaAno < 1998 || student.turmaAno > 2026) {
      return Future.value(Error(InputFailure('Turma/ano deve estar entre 1998 e 2026.')));
    }
    for (final v in student.criterios) {
      if (v < 1 || v > 5) {
        return Future.value(Error(InputFailure('Cada critério deve ter nota entre 1 e 5.')));
      }
    }

    return _repository.saveStudent(student);
  }
}

final class UpdateStudentUseCaseImpl implements IUpdateStudentUseCase {
  final IStudentRepository _repository;
  UpdateStudentUseCaseImpl({required IStudentRepository repository})
      : _repository = repository;

  @override
  Future<StudentResult> call(StudentParams params) {
    final student = params.student;

    if (student.nome.trim().isEmpty) {
      return Future.value(Error(InputFailure('Nome do aluno é obrigatório.')));
    }
    if (student.turmaAno < 1998 || student.turmaAno > 2026) {
      return Future.value(Error(InputFailure('Turma/ano deve estar entre 1998 e 2026.')));
    }
    for (final v in student.criterios) {
      if (v < 1 || v > 5) {
        return Future.value(Error(InputFailure('Cada critério deve ter nota entre 1 e 5.')));
      }
    }

    return _repository.updateStudent(student);
  }
}

final class DeleteStudentUseCaseImpl implements IDeleteStudentUseCase {
  final IStudentRepository _repository;
  DeleteStudentUseCaseImpl({required IStudentRepository repository})
      : _repository = repository;

  @override
  Future<StudentResult> call(StudentIdParams params) =>
      _repository.deleteStudent(params.id);
}

/// Ordena os alunos pelo Nível Lenda em ordem decrescente
final class GetRankingUseCaseImpl implements IGetRankingUseCase {
  final IStudentRepository _repository;
  GetRankingUseCaseImpl({required IStudentRepository repository})
      : _repository = repository;

  @override
  Future<ListStudentResult> call(NoParams params) async {
    final result = await _repository.getAllStudents();
    return result.fold(
      onSuccess: (students) {
        final sorted = [...students]
          ..sort((a, b) => b.nivelLenda.compareTo(a.nivelLenda));
        return Success(sorted);
      },
      onFailure: (f) => Error(f),
    );
  }
}