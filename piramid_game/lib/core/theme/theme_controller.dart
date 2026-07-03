import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../core/typedefs/types_defs.dart';
import '../../domain/usecases/theme_usecases.dart';

class ThemeController {
  final IGetThemeUseCase _getTheme;
  final ISaveThemeUseCase _saveTheme;

  ThemeController({
    required IGetThemeUseCase getThemeUseCase,
    required ISaveThemeUseCase saveThemeUseCase,
  })  : _getTheme = getThemeUseCase,
        _saveTheme = saveThemeUseCase;

  final themeMode = signal<ThemeMode>(ThemeMode.light);

  late final isLightMode = computed(() => themeMode.value == ThemeMode.light);

  /// Carrega a preferência salva ao iniciar o app.
  /// Chamado em main() antes do runApp().
  Future<void> loadTheme() async {
    // NoParams = () — passa a tuple vazia como valor
    final result = await _getTheme(const ());
    result.fold(
      onSuccess: (mode) => themeMode.value = mode,
      onFailure: (_) => themeMode.value = ThemeMode.light,
    );
  }

  /// Alterna o tema e persiste a escolha.
  Future<void> toggleTheme() async {
    final next = themeMode.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    themeMode.value = next;
    await _saveTheme((mode: next));
  }
}