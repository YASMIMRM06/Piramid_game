// Teste de smoke do PiramidGame IFPR-Pgua.
//
// Verifica se o app sobe corretamente e exibe a tela de Splash,
// que é a rota inicial definida em AppRoutes.splash.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:piramid_game/core/di/dependency_injection.dart';
import 'package:piramid_game/main.dart';

void main() {
  setUpAll(() {
    // Simula um SharedPreferences vazio (sem alunos salvos) e monta o
    // grafo de dependências uma única vez para os testes deste arquivo.
    SharedPreferences.setMockInitialValues({});
    setupInjection();
  });

  testWidgets('App inicializa e exibe a tela de Splash',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PiramidGameApp());
    await tester.pump();

    expect(find.text('PiramidGame'), findsOneWidget);
    expect(find.text('IFPR – Campus Paranaguá'), findsOneWidget);
  });
}
