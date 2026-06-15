import 'package:auto_injector/auto_injector.dart';

import '../../data/repositories/student_repository_impl.dart';
import '../../data/repositories/student_repository_interface.dart';
import '../../data/services/student_local_storage_interface.dart';
import '../../data/services/student_shared_preferences_impl.dart';
import '../../domain/facades/student_facade_usecases_impl.dart';
import '../../domain/facades/student_facade_usecases_interface.dart';
import '../../domain/usecases/student_usecases_impl.dart';
import '../../domain/usecases/student_usecases_interfaces.dart';
import '../../presentation/controllers/student_viewmodel.dart';
import '../theme/theme_controller.dart';

final injector = AutoInjector();

void setupInjection() {
  // Theme
  injector.addSingleton<ThemeController>(ThemeController.new);

  // Services
  injector.addSingleton<IStudentLocalStorage>(
      StudentSharedPreferencesService.new);

  // Repositories
  injector.addSingleton<IStudentRepository>(StudentRepositoryImpl.new);

  // Use Cases
  injector.addSingleton<IGetAllStudentsUseCase>(GetAllStudentsUseCaseImpl.new);
  injector.addSingleton<IGetStudentByIdUseCase>(GetStudentByIdUseCaseImpl.new);
  injector.addSingleton<ISaveStudentUseCase>(SaveStudentUseCaseImpl.new);
  injector.addSingleton<IUpdateStudentUseCase>(UpdateStudentUseCaseImpl.new);
  injector.addSingleton<IDeleteStudentUseCase>(DeleteStudentUseCaseImpl.new);
  injector.addSingleton<IGetRankingUseCase>(GetRankingUseCaseImpl.new);

  // Facade
  injector.addSingleton<IStudentFacadeUseCases>(StudentFacadeUseCasesImpl.new);

  // ViewModel
  injector.addSingleton<StudentViewModel>(StudentViewModel.new);

  injector.commit();
}
