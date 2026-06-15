import '../../core/typedefs/types_defs.dart';
import '../../domain/models/student_entity.dart';

abstract interface class IStudentRepository {
  Future<ListStudentResult> getAllStudents();
  Future<StudentResult> getStudentById(String id);
  Future<StudentResult> saveStudent(Student student);
  Future<StudentResult> updateStudent(Student student);
  Future<StudentResult> deleteStudent(String id);
}
