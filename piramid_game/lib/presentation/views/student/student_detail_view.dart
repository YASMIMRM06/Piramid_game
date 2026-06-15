import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/student_entity.dart';
import '../../controllers/student_viewmodel.dart';
import '../../widgets/star_rating_widget.dart';

class StudentDetailView extends StatelessWidget {
  final StudentViewModel viewModel;
  final Student student;

  const StudentDetailView({
    super.key,
    required this.viewModel,
    required this.student,
  });

  static const _criterioLabels = [
    'Resenha',
    'Presença VIP',
    'Aura',
    'Modo Parceiro',
    'Carisma Natural',
    'Humor de Milhões',
    'Energia de Grupo',
    'Criatividade Caótica',
    'Modo Atleta',
    'Talento de Palco',
    'Drip Escolar',
    'Coração de Dorama',
    'Queridinho dos Professores',
    'Cérebro Turbo',
    'Caos Controlado',
  ];

  @override
  Widget build(BuildContext context) {
    final criterios = student.criterios;

    return Scaffold(
      appBar: AppBar(
        title: Text(student.nome),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Editar',
            onPressed: () =>
                context.push(AppRoutes.studentForm, extra: student),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Card(
              child: Padding(
                padding: AppSpacing.paddingLg,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        student.nome[0].toUpperCase(),
                        style: const TextStyle(
                            fontSize: 28,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(student.nome,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          Text('"${student.apelido}"',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey)),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                              '${student.curso.displayName} · ${student.turmaAno}'),
                          Text(
                            DateFormat('dd/MM/yyyy')
                                .format(student.dataNascimento),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            // Nível Lenda
            Container(
              width: double.infinity,
              padding: AppSpacing.paddingMd,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Column(
                children: [
                  const Text('🏆',
                      style: TextStyle(fontSize: 36)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Nível Lenda',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white70),
                  ),
                  Text(
                    '${student.nivelLenda} pontos',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '(mín: 15 · máx: 75)',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.white54),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            Text('Critérios de Popularidade',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),

            const SizedBox(height: AppSpacing.sm),

            Card(
              child: Padding(
                padding: AppSpacing.paddingMd,
                child: Column(
                  children: List.generate(
                    _criterioLabels.length,
                    (i) => CriterioRow(
                      label: _criterioLabels[i],
                      value: criterios[i],
                      readOnly: true,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}
