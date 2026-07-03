import 'package:flutter/material.dart';

import '../../core/patterns/i_usecases.dart';
import '../../core/typedefs/types_defs.dart';
import '../../data/services/theme_local_storage_service.dart';

// ThemeResult está definido em theme_local_storage_service.dart
typedef ThemeModeParam = ({ThemeMode mode});

// --- interfaces ---

abstract interface class IGetThemeUseCase
    implements IUseCase<ThemeResult, NoParams> {}

abstract interface class ISaveThemeUseCase
    implements IUseCase<ThemeResult, ThemeModeParam> {}

// --- implementações ---

final class GetThemeUseCaseImpl implements IGetThemeUseCase {
  final IThemeLocalStorage _storage;
  GetThemeUseCaseImpl({required IThemeLocalStorage storage})
      : _storage = storage;

  @override
  Future<ThemeResult> call(NoParams params) => _storage.getTheme();
}

final class SaveThemeUseCaseImpl implements ISaveThemeUseCase {
  final IThemeLocalStorage _storage;
  SaveThemeUseCaseImpl({required IThemeLocalStorage storage})
      : _storage = storage;

  @override
  Future<ThemeResult> call(ThemeModeParam params) =>
      _storage.saveTheme(params.mode);
}