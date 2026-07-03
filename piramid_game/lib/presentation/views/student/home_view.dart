import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../domain/models/student_entity.dart';
import '../../controllers/student_viewmodel.dart';

class HomeView extends StatefulWidget {
  final StudentViewModel viewModel;
  const HomeView({super.key, required this.viewModel});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.viewModel.commands.fetchStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeController = injector.get<ThemeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('PiramidGame IFPR-Pgua'),
        actions: [
          Watch((_) => IconButton(
                icon: Icon(themeController.isLightMode.value
                    ? Icons.dark_mode_outlined
                    : Icons.light_mode_outlined),
                tooltip: 'Alternar tema',
                onPressed: themeController.toggleTheme,
              )),
          IconButton(
            icon: const Icon(Icons.leaderboard_outlined),
            tooltip: 'Ranking',
            onPressed: () => context.push(AppRoutes.ranking),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Sobre o App',
            onPressed: () => context.push(AppRoutes.about),
          ),
        ],
      ),
      body: Watch((_) {
        final state = widget.viewModel.studentState;
        if (state.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final students = state.students.value;
        if (students.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🏫', style: TextStyle(fontSize: 64)),
                const SizedBox(height: AppSpacing.md),
                Text('Nenhum aluno cadastrado ainda.',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                Text('Toque no + para adicionar o primeiro!',
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: AppSpacing.paddingMd.copyWith(bottom: 96),
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            return _StudentCard(
              student: student,
              onTap: () =>
                  context.push(AppRoutes.studentDetail, extra: student),
              onEdit: () =>
                  context.push(AppRoutes.studentForm, extra: student),
              onDelete: () => _confirmDelete(context, student),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => context.push(AppRoutes.studentForm),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _confirmDelete(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remover aluno'),
        content: Text(
            'Deseja remover ${student.nome} (${student.apelido}) do ranking?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              widget.viewModel.commands.removeStudent(student.id);
            },
            child: const Text('Remover'),
          ),
        ],
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final Student student;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _StudentCard({
    required this.student,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Text(
            student.nome.isNotEmpty ? student.nome[0].toUpperCase() : '?',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(student.nome,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(
            '${student.apelido} · ${student.curso.displayName} ${student.turmaAno}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${student.nivelLenda}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: AppColors.primary)),
                const Text('pts',
                    style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'delete') onDelete();
              },
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'edit', child: Text('Editar')),
                const PopupMenuItem(
                    value: 'delete',
                    child: Text('Remover',
                        style: TextStyle(color: Colors.red))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}