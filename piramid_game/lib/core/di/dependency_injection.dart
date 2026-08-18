import 'package:auto_injector/auto_injector.dart';

import '../../data/repositories/student_repository_impl.dart';
import '../../data/repositories/student_repository_interface.dart';
import '../../data/repositories/theme_repository_impl.dart';
import '../../data/repositories/theme_repository_interface.dart';
import '../../data/services/student_local_storage_interface.dart';
import '../../data/services/student_sqlite_service.dart';
import '../../data/services/theme_local_storage_service.dart';
import '../../domain/facades/student_facade_usecases_impl.dart';
import '../../domain/facades/student_facade_usecases_interface.dart';
import '../../domain/facades/theme_facade_usecases_impl.dart';
import '../../domain/facades/theme_facade_usecases_interface.dart';
import '../../domain/usecases/student_usecases_impl.dart';
import '../../domain/usecases/student_usecases_interfaces.dart';
import '../../domain/usecases/theme_usecases.dart';
import '../../presentation/controllers/student_viewmodel.dart';
import '../theme/theme_controller.dart';

final injector = AutoInjector();

void setupInjection() {
  // ── Theme ──────────────────────────────────────────────────────
  injector.addSingleton<IThemeLocalStorage>(ThemeSharedPreferencesService.new);
  injector.addSingleton<IThemeRepository>(ThemeRepositoryImpl.new);
  injector.addSingleton<IGetThemeUseCase>(GetThemeUseCaseImpl.new);
  injector.addSingleton<ISaveThemeUseCase>(SaveThemeUseCaseImpl.new);
  injector.addSingleton<IThemeFacadeUseCases>(ThemeFacadeUseCasesImpl.new);
  injector.addSingleton<ThemeController>(ThemeController.new);

  // ── Student — agora usa SQLite ─────────────────────────────────
  injector.addSingleton<IStudentLocalStorage>(StudentSQLiteService.new);
  injector.addSingleton<IStudentRepository>(StudentRepositoryImpl.new);
  injector.addSingleton<IGetAllStudentsUseCase>(GetAllStudentsUseCaseImpl.new);
  injector.addSingleton<IGetStudentByIdUseCase>(GetStudentByIdUseCaseImpl.new);
  injector.addSingleton<ISaveStudentUseCase>(SaveStudentUseCaseImpl.new);
  injector.addSingleton<IUpdateStudentUseCase>(UpdateStudentUseCaseImpl.new);
  injector.addSingleton<IDeleteStudentUseCase>(DeleteStudentUseCaseImpl.new);
  injector.addSingleton<IGetRankingUseCase>(GetRankingUseCaseImpl.new);
  injector.addSingleton<IStudentFacadeUseCases>(StudentFacadeUseCasesImpl.new);
  injector.addSingleton<StudentViewModel>(StudentViewModel.new);

  injector.commit();
}