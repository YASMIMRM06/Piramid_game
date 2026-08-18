import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'core/di/dependency_injection.dart';
import 'core/mock/mock_students.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'data/services/student_sqlite_service.dart';
import 'presentation/controllers/student_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o sqflite_common_ffi para Windows / Linux / Web
  if (!kIsWeb) {
    sqfliteFfiInit();
  }
  databaseFactory = databaseFactoryFfi;

  setupInjection();

  // Carrega tema salvo
  try {
    final themeController = injector.get<ThemeController>();
    await themeController.loadTheme();
  } catch (e) {
    debugPrint('[main] Erro ao carregar tema: $e');
  }

  // Seed: insere mocks se o banco estiver vazio
  try {
    await _seedMockDataIfNeeded();
  } catch (e) {
    debugPrint('[main] Erro ao inserir mock: $e');
  }

  runApp(const PiramidGameApp());
}

class PiramidGameApp extends StatelessWidget {
  const PiramidGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = injector.get<ThemeController>();

    return Watch(
      (_) => MaterialApp.router(
        title: 'PiramidGame IFPR-Pgua',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeController.themeMode.value,
        routerConfig: appRouter,
      ),
    );
  }
}

/// Insere mocks apenas se o banco estiver vazio
Future<void> _seedMockDataIfNeeded() async {
  final service = StudentSQLiteService();
  final result  = await service.getAllStudents();

  final temDados = result.fold(
    onSuccess: (list) => list.isNotEmpty,
    onFailure: (_)    => false,
  );

  if (temDados) {
    debugPrint('[seed] Dados já existem, pulando seed.');
    return;
  }

  debugPrint('[seed] Banco vazio — inserindo ${MockStudents.all.length} mocks...');
  for (final student in MockStudents.all) {
    await service.saveStudent(student);
  }
  debugPrint('[seed] Mocks inseridos.');

  final viewModel = injector.get<StudentViewModel>();
  await viewModel.commands.fetchStudents();
  await Future.delayed(const Duration(milliseconds: 200));
}