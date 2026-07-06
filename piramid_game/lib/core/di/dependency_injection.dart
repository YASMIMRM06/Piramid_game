import 'package:auto_injector/auto_injector.dart';

import '../../data/repositories/student_repository_impl.dart';
import '../../data/repositories/student_repository_interface.dart';
import '../../data/repositories/theme_repository_impl.dart';
import '../../data/repositories/theme_repository_interface.dart';
import '../../data/services/student_local_storage_interface.dart';
import '../../data/services/student_shared_preferences_impl.dart';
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
  // ── Theme service ──────────────────────────────────────────────
  injector.addSingleton<IThemeLocalStorage>(
      ThemeSharedPreferencesService.new);

  // ── Theme repository ───────────────────────────────────────────
  injector.addSingleton<IThemeRepository>(ThemeRepositoryImpl.new);

  // ── Theme use cases ────────────────────────────────────────────
  injector.addSingleton<IGetThemeUseCase>(GetThemeUseCaseImpl.new);
  injector.addSingleton<ISaveThemeUseCase>(SaveThemeUseCaseImpl.new);

  // ── Theme facade ───────────────────────────────────────────────
  injector.addSingleton<IThemeFacadeUseCases>(ThemeFacadeUseCasesImpl.new);

  // ── Theme controller (viewmodel; depende apenas da facade) ──────
  injector.addSingleton<ThemeController>(ThemeController.new);

  // ── Student service ────────────────────────────────────────────
  injector.addSingleton<IStudentLocalStorage>(
      StudentSharedPreferencesService.new);

  // ── Repositories ───────────────────────────────────────────────
  injector.addSingleton<IStudentRepository>(StudentRepositoryImpl.new);

  // ── Student use cases ──────────────────────────────────────────
  injector.addSingleton<IGetAllStudentsUseCase>(GetAllStudentsUseCaseImpl.new);
  injector.addSingleton<IGetStudentByIdUseCase>(GetStudentByIdUseCaseImpl.new);
  injector.addSingleton<ISaveStudentUseCase>(SaveStudentUseCaseImpl.new);
  injector.addSingleton<IUpdateStudentUseCase>(UpdateStudentUseCaseImpl.new);
  injector.addSingleton<IDeleteStudentUseCase>(DeleteStudentUseCaseImpl.new);
  injector.addSingleton<IGetRankingUseCase>(GetRankingUseCaseImpl.new);

  // ── Facade ─────────────────────────────────────────────────────
  injector.addSingleton<IStudentFacadeUseCases>(StudentFacadeUseCasesImpl.new);

  // ── ViewModel ──────────────────────────────────────────────────
  injector.addSingleton<StudentViewModel>(StudentViewModel.new);

  injector.commit();
}