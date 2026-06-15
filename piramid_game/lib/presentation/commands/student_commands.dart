import '../../core/failure/failure.dart';
import '../../core/patterns/command.dart';
import '../../core/patterns/result.dart' as r;
import '../../core/typedefs/types_defs.dart';
import '../../domain/facades/student_facade_usecases_interface.dart';
import '../../domain/models/student_entity.dart';

final class GetAllStudentsCommand
    extends ParameterizedCommand<List<Student>, Failure, NoParams> {
  final IStudentFacadeUseCases _facade;
  GetAllStudentsCommand(this._facade);

  @override
  Future<ListStudentResult> execute() => _facade.getAllStudents(());
}

final class GetRankingCommand
    extends ParameterizedCommand<List<Student>, Failure, NoParams> {
  final IStudentFacadeUseCases _facade;
  GetRankingCommand(this._facade);

  @override
  Future<ListStudentResult> execute() => _facade.getRanking(());
}

final class SaveStudentCommand
    extends ParameterizedCommand<Student, Failure, StudentParams> {
  final IStudentFacadeUseCases _facade;
  SaveStudentCommand(this._facade);

  @override
  Future<StudentResult> execute() async {
    if (parameter == null) {
      return r.Error(InputFailure());
    }
    return _facade.saveStudent(parameter!);
  }
}

final class UpdateStudentCommand
    extends ParameterizedCommand<Student, Failure, StudentParams> {
  final IStudentFacadeUseCases _facade;
  UpdateStudentCommand(this._facade);

  @override
  Future<StudentResult> execute() async {
    if (parameter == null) {
      return r.Error(InputFailure());
    }
    return _facade.updateStudent(parameter!);
  }
}

final class DeleteStudentCommand
    extends ParameterizedCommand<Student, Failure, StudentIdParams> {
  final IStudentFacadeUseCases _facade;
  DeleteStudentCommand(this._facade);

  @override
  Future<StudentResult> execute() async {
    if (parameter == null || parameter!.id.isEmpty) {
      return r.Error(InputFailure());
    }
    return _facade.deleteStudent(parameter!);
  }
}