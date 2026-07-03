import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals_flutter/signals_flutter.dart';

import 'core/di/dependency_injection.dart';
import 'core/mock/mock_students.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'data/services/student_shared_preferences_impl.dart';
import 'presentation/controllers/student_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupInjection();

  // Carrega tema salvo
  try {
    final themeController = injector.get<ThemeController>();
    await themeController.loadTheme();
  } catch (e) {
    debugPrint('[main] Erro ao carregar tema: $e');
  }

  // Seed: verifica direto no SharedPreferences, sem depender de signal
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

/// Lê direto do SharedPreferences (sem signal) para decidir se insere mocks.
Future<void> _seedMockDataIfNeeded() async {
  // Checa se já existe dado salvo
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString('students');
  final temDados = raw != null && raw.isNotEmpty && raw != '[]';

  if (temDados) {
    debugPrint('[seed] Dados já existem, pulando seed.');
    return;
  }

  debugPrint('[seed] Storage vazio — inserindo ${MockStudents.all.length} mocks...');

  final service = StudentSharedPreferencesService();
  for (final student in MockStudents.all) {
    await service.saveStudent(student);
  }

  debugPrint('[seed] Mocks inseridos com sucesso.');

  // Agora carrega no ViewModel para a UI já ver na primeira tela
  final viewModel = injector.get<StudentViewModel>();
  await viewModel.commands.fetchStudents();
  await Future.delayed(const Duration(milliseconds: 200));
}