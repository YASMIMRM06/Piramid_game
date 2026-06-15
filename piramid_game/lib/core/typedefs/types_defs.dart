import '../failure/failure.dart';
import '../patterns/result.dart';
import '../../domain/models/student_entity.dart';

// typedefs para Result
typedef StudentResult = Result<Student, Failure>;
typedef ListStudentResult = Result<List<Student>, Failure>;
typedef VoidResult = Result<void, Failure>;

// typedefs para parâmetros
typedef NoParams = ();
typedef StudentIdParams = ({String id});
typedef StudentParams = ({Student student});
