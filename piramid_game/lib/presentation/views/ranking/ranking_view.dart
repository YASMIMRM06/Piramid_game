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

        return CustomScrollView(
          slivers: [
            // ── Pódio top 3 ──────────────────────────────────────
            if (ranking.length >= 3)
              SliverToBoxAdapter(
                child: _PodiumSection(ranking: ranking),
              ),

            // ── Separador ────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Text(
                      ranking.length >= 3
                          ? 'Outros participantes'
                          : 'Classificação',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Lista a partir do 4º (ou todos se < 3) ───────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final startIndex = ranking.length >= 3 ? 3 : 0;
                    final student = ranking[startIndex + i];
                    final position = startIndex + i + 1;
                    return _RankingListTile(
                      position: position,
                      student: student,
                    );
                  },
                  childCount: ranking.length >= 3
                      ? ranking.length - 3
                      : ranking.length,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Pódio visual para 1º, 2º e 3º
// ─────────────────────────────────────────────────────────────
class _PodiumSection extends StatelessWidget {
  final List<Student> ranking;
  const _PodiumSection({required this.ranking});

  @override
  Widget build(BuildContext context) {
    final first = ranking[0];
    final second = ranking[1];
    final third = ranking[2];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            '🏆 Top 3 - Nível Lenda',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // 2º lugar
              Expanded(child: _PodiumSlot(position: 2, student: second, height: 90)),
              const SizedBox(width: 8),
              // 1º lugar — mais alto
              Expanded(child: _PodiumSlot(position: 1, student: first, height: 120)),
              const SizedBox(width: 8),
              // 3º lugar
              Expanded(child: _PodiumSlot(position: 3, student: third, height: 70)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PodiumSlot extends StatelessWidget {
  final int position;
  final Student student;
  final double height;

  const _PodiumSlot({
    required this.position,
    required this.student,
    required this.height,
  });

  Color get _color {
    if (position == 1) return AppColors.gold;
    if (position == 2) return AppColors.silver;
    return AppColors.bronze;
  }

  String get _emoji {
    if (position == 1) return '🥇';
    if (position == 2) return '🥈';
    return '🥉';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Avatar
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _color,
            border: Border.all(color: Colors.white, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: _color.withOpacity(0.5),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              student.nome[0].toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          student.nome.split(' ').first,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
        Text(
          '${student.nivelLenda} pts',
          style: TextStyle(
            color: _color,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        // Coluna do pódio
        Container(
          height: height,
          decoration: BoxDecoration(
            color: _color.withOpacity(0.25),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: _color.withOpacity(0.6), width: 1.5),
          ),
          child: Center(
            child: Text(
              _emoji,
              style: const TextStyle(fontSize: 28),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Card para posições 4+ 
// ─────────────────────────────────────────────────────────────
class _RankingListTile extends StatelessWidget {
  final int position;
  final Student student;

  const _RankingListTile({required this.position, required this.student});

  @override
  Widget build(BuildContext context) {
    final percent = student.nivelLenda / 75.0; // máx = 75 pts

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Número da posição
          SizedBox(
            width: 32,
            child: Text(
              '${position}º',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 10),
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primary.withOpacity(0.15),
            child: Text(
              student.nome[0].toUpperCase(),
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Nome + barra de progresso
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.nome,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '"${student.apelido}" · ${student.curso.displayName} ${student.turmaAno}',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
                const SizedBox(height: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percent,
                    minHeight: 5,
                    backgroundColor: AppColors.primary.withOpacity(0.12),
                    valueColor: const AlwaysStoppedAnimation(AppColors.primaryLight),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Pontuação
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${student.nivelLenda}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const Text(
                'pts',
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}