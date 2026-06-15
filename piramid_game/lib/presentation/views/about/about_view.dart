import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o App')),
      body: SingleChildScrollView(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const Text('🏆', style: TextStyle(fontSize: 64)),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'PiramidGame IFPR-Pgua',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Ranking de Popularidade dos Alunos',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _Section(
              icon: Icons.info_outline,
              title: 'Objetivo',
              content:
                  'O PiramidGame é um aplicativo desenvolvido em Flutter para fins didáticos. '
                  'Ele permite cadastrar alunos do IFPR – Campus Paranaguá e avaliá-los em '
                  'critérios descontraídos de convivência, destaque e participação na turma.',
            ),
            _Section(
              icon: Icons.school_outlined,
              title: 'Contexto',
              content:
                  'O app é voltado para o contexto institucional do IFPR – Campus Paranaguá, '
                  'abrangendo os cursos INFO, MEC, MAMB, PROD, TADS e TGA. '
                  'Cada aluno é vinculado ao seu curso e turma/ano (1998 a 2026).',
            ),
            _Section(
              icon: Icons.star_outline,
              title: 'Critérios de Popularidade',
              content:
                  'Cada aluno é avaliado em 15 critérios descontraídos: Resenha, Presença VIP, '
                  'Aura, Modo Parceiro, Carisma Natural, Humor de Milhões, Energia de Grupo, '
                  'Criatividade Caótica, Modo Atleta, Talento de Palco, Drip Escolar, '
                  'Coração de Dorama, Queridinho dos Professores, Cérebro Turbo e Caos Controlado. '
                  'Cada critério recebe nota de 1 a 5 estrelas.',
            ),
            _Section(
              icon: Icons.leaderboard_outlined,
              title: 'Nível Lenda',
              content:
                  'A soma das notas dos 15 critérios forma o Nível Lenda do aluno. '
                  'A pontuação varia de 15 (mínimo) a 75 (máximo). '
                  'O ranking é ordenado automaticamente do maior para o menor Nível Lenda.',
            ),
            _Section(
              icon: Icons.storage_outlined,
              title: 'Armazenamento',
              content:
                  'Todos os dados são armazenados localmente no dispositivo utilizando '
                  'SharedPreferences. Nenhuma informação é enviada para servidores externos.',
            ),
            _Section(
              icon: Icons.brightness_6_outlined,
              title: 'Tema Claro e Escuro',
              content:
                  'O aplicativo suporta alternância entre tema claro e tema escuro em '
                  'tempo de execução pelo ícone na barra superior.',
            ),
            const SizedBox(height: AppSpacing.xl),
            Container(
              width: double.infinity,
              padding: AppSpacing.paddingMd,
              decoration: BoxDecoration(
                color: color.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Text(
                'Desenvolvido na disciplina de Dispositivos Móveis\nTADS – IFPR Campus Paranaguá',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: color.onPrimaryContainer, fontSize: 13),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const _Section({
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            content,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}
