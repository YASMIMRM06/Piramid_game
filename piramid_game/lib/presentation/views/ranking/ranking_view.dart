import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/models/student_entity.dart';
import '../../controllers/student_viewmodel.dart';

class RankingView extends StatefulWidget {
  final StudentViewModel viewModel;
  const RankingView({super.key, required this.viewModel});

  @override
  State<RankingView> createState() => _RankingViewState();
}

class _RankingViewState extends State<RankingView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.viewModel.commands.fetchRanking();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ranking de Popularidade'),
      ),
      body: Watch((_) {
        final state = widget.viewModel.studentState;
        if (state.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final ranking = state.ranking.value;
        if (ranking.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('🏆', style: TextStyle(fontSize: 64)),
                SizedBox(height: 16),
                Text('Nenhum aluno no ranking ainda.'),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: AppSpacing.paddingMd,
          itemCount: ranking.length,
          itemBuilder: (context, index) {
            final student = ranking[index];
            return _RankingCard(position: index + 1, student: student);
          },
        );
      }),
    );
  }
}

class _RankingCard extends StatelessWidget {
  final int position;
  final Student student;

  const _RankingCard({required this.position, required this.student});

  Color get _medalColor {
    if (position == 1) return const Color(0xFFFFD700); // ouro
    if (position == 2) return const Color(0xFFC0C0C0); // prata
    if (position == 3) return const Color(0xFFCD7F32); // bronze
    return Colors.grey.shade400;
  }

  String get _medalEmoji {
    if (position == 1) return '🥇';
    if (position == 2) return '🥈';
    if (position == 3) return '🥉';
    return '🎖️';
  }

  @override
  Widget build(BuildContext context) {
    final isTop3 = position <= 3;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      elevation: isTop3 ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: isTop3
            ? BorderSide(color: _medalColor, width: 2)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.sm, horizontal: AppSpacing.md),
        child: Row(
          children: [
            // Posição / medalha
            SizedBox(
              width: 48,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_medalEmoji, style: const TextStyle(fontSize: 24)),
                  Text(
                    '${position}º',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: _medalColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            // Avatar
            CircleAvatar(
              backgroundColor:
                  isTop3 ? _medalColor : AppColors.primary.withOpacity(0.7),
              child: Text(
                student.nome[0].toUpperCase(),
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.nome,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    '"${student.apelido}" · ${student.curso.displayName} ${student.turmaAno}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            // Pontuação
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${student.nivelLenda}',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isTop3 ? _medalColor : AppColors.primary,
                  ),
                ),
                const Text(
                  'pts',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
