import '../../core/typedefs/types_defs.dart';
import '../usecases/student_usecases_interfaces.dart';
import 'student_facade_usecases_interface.dart';

final class StudentFacadeUseCasesImpl implements IStudentFacadeUseCases {
  final IGetAllStudentsUseCase _getAllStudents;
  final IGetStudentByIdUseCase _getStudentById;
  final ISaveStudentUseCase _saveStudent;
  final IUpdateStudentUseCase _updateStudent;
  final IDeleteStudentUseCase _deleteStudent;
  final IGetRankingUseCase _getRanking;

  StudentFacadeUseCasesImpl({
    required IGetAllStudentsUseCase getAllStudentsUseCase,
    required IGetStudentByIdUseCase getStudentByIdUseCase,
    required ISaveStudentUseCase saveStudentUseCase,
    required IUpdateStudentUseCase updateStudentUseCase,
    required IDeleteStudentUseCase deleteStudentUseCase,
    required IGetRankingUseCase getRankingUseCase,
  })  : _getAllStudents = getAllStudentsUseCase,
        _getStudentById = getStudentByIdUseCase,
        _saveStudent = saveStudentUseCase,
        _updateStudent = updateStudentUseCase,
        _deleteStudent = deleteStudentUseCase,
        _getRanking = getRankingUseCase;

  @override
  Future<ListStudentResult> getAllStudents(NoParams params) =>
      _getAllStudents(params);

  @override
  Future<StudentResult> getStudentById(StudentIdParams params) =>
      _getStudentById(params);

  @override
  Future<StudentResult> saveStudent(StudentParams params) =>
      _saveStudent(params);

  @override
  Future<StudentResult> updateStudent(StudentParams params) =>
      _updateStudent(params);

  @override
  Future<StudentResult> deleteStudent(StudentIdParams params) =>
      _deleteStudent(params);

  @override
  Future<ListStudentResult> getRanking(NoParams params) =>
      _getRanking(params);
}
