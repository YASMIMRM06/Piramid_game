import 'package:go_router/go_router.dart';

import '../../core/di/dependency_injection.dart';
import '../../domain/models/student_entity.dart';
import '../../presentation/controllers/student_viewmodel.dart';
import '../../presentation/views/about/about_view.dart';
import '../../presentation/views/ranking/ranking_view.dart';
import '../../presentation/views/splash/splash_view.dart';
import '../../presentation/views/student/home_view.dart';
import '../../presentation/views/student/student_detail_view.dart';
import '../../presentation/views/student/student_form_view.dart';

class AppRoutes {
  static const splash = '/';
  static const home = '/home';
  static const ranking = '/ranking';
  static const about = '/about';
  static const studentForm = '/student/form';
  static const studentDetail = '/student/detail';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => HomeView(
        viewModel: injector.get<StudentViewModel>(),
      ),
    ),
    GoRoute(
      path: AppRoutes.ranking,
      builder: (context, state) => RankingView(
        viewModel: injector.get<StudentViewModel>(),
      ),
    ),
    GoRoute(
      path: AppRoutes.about,
      builder: (context, state) => const AboutView(),
    ),
    GoRoute(
      path: AppRoutes.studentForm,
      builder: (context, state) {
        final student = state.extra as Student?;
        return StudentFormView(
          viewModel: injector.get<StudentViewModel>(),
          studentToEdit: student,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.studentDetail,
      builder: (context, state) {
        final student = state.extra as Student;
        return StudentDetailView(
          viewModel: injector.get<StudentViewModel>(),
          student: student,
        );
      },
    ),
  ],
);
