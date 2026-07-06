import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/models/student_entity.dart';
import '../../controllers/student_viewmodel.dart';
import '../../widgets/star_rating_widget.dart';

class StudentFormView extends StatefulWidget {
  final StudentViewModel viewModel;
  final Student? studentToEdit;

  const StudentFormView({
    super.key,
    required this.viewModel,
    this.studentToEdit,
  });

  @override
  State<StudentFormView> createState() => _StudentFormViewState();
}

class _StudentFormViewState extends State<StudentFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _apelidoController = TextEditingController();

  Curso _cursoSelecionado = Curso.tads;
  int _turmaSelecionada = 2024;
  DateTime _dataNascimento = DateTime(2000, 1, 1);

  // 15 critérios
  int _resenha = 1;
  int _presencaVip = 1;
  int _aura = 1;
  int _modoParceiro = 1;
  int _carisma = 1;
  int _humor = 1;
  int _energiaGrupo = 1;
  int _criatividade = 1;
  int _modoAtleta = 1;
  int _talentosPalco = 1;
  int _dripEscolar = 1;
  int _coracaoDorama = 1;
  int _queridinhoProfessores = 1;
  int _cerebroTurbo = 1;
  int _caosControlado = 1;

  bool get _isEditing => widget.studentToEdit != null;

  @override
  void initState() {
    super.initState();
    final s = widget.studentToEdit;
    if (s != null) {
      _nomeController.text = s.nome;
      _apelidoController.text = s.apelido;
      _cursoSelecionado = s.curso;
      _turmaSelecionada = s.turmaAno;
      _dataNascimento = s.dataNascimento;
      _resenha = s.resenha;
      _presencaVip = s.presencaVip;
      _aura = s.aura;
      _modoParceiro = s.modoParceiro;
      _carisma = s.carisma;
      _humor = s.humor;
      _energiaGrupo = s.energiaGrupo;
      _criatividade = s.criatividade;
      _modoAtleta = s.modoAtleta;
      _talentosPalco = s.talentosPalco;
      _dripEscolar = s.dripEscolar;
      _coracaoDorama = s.coracaoDorama;
      _queridinhoProfessores = s.queridinhoProfessores;
      _cerebroTurbo = s.cerebroTurbo;
      _caosControlado = s.caosControlado;
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _apelidoController.dispose();
    super.dispose();
  }

  Student _buildStudent() {
    return Student(
      id: _isEditing ? widget.studentToEdit!.id : const Uuid().v4(),
      nome: _nomeController.text.trim(),
      apelido: _apelidoController.text.trim(),
      curso: _cursoSelecionado,
      turmaAno: _turmaSelecionada,
      dataNascimento: _dataNascimento,
      resenha: _resenha,
      presencaVip: _presencaVip,
      aura: _aura,
      modoParceiro: _modoParceiro,
      carisma: _carisma,
      humor: _humor,
      energiaGrupo: _energiaGrupo,
      criatividade: _criatividade,
      modoAtleta: _modoAtleta,
      talentosPalco: _talentosPalco,
      dripEscolar: _dripEscolar,
      coracaoDorama: _coracaoDorama,
      queridinhoProfessores: _queridinhoProfessores,
      cerebroTurbo: _cerebroTurbo,
      caosControlado: _caosControlado,
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final student = _buildStudent();

    final result = _isEditing
        ? await widget.viewModel.commands.editStudent(student)
        : await widget.viewModel.commands.addStudent(student);

    if (!mounted) return;

    result.fold(
      onSuccess: (_) {
        widget.viewModel.commands.fetchRanking();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                _isEditing
                    ? 'Aluno atualizado com sucesso!'
                    : 'Aluno cadastrado com sucesso!',
              ),
              backgroundColor: Colors.green.shade600,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        context.pop();
      },
      onFailure: (err) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(err.msg),
              backgroundColor: Colors.red.shade600,
              behavior: SnackBarBehavior.floating,
            ),
          );
      },
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataNascimento,
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _dataNascimento = picked);
  }

  int get _nivelLendaPreview =>
      _resenha + _presencaVip + _aura + _modoParceiro + _carisma +
      _humor + _energiaGrupo + _criatividade + _modoAtleta + _talentosPalco +
      _dripEscolar + _coracaoDorama + _queridinhoProfessores + _cerebroTurbo +
      _caosControlado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Aluno' : 'Novo Aluno'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: AppSpacing.paddingMd,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Dados básicos ---
              Text('Dados do Aluno',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: AppSpacing.sm),

              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                    labelText: 'Nome *', prefixIcon: Icon(Icons.person_outline)),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nome é obrigatório' : null,
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: AppSpacing.sm),

              TextFormField(
                controller: _apelidoController,
                decoration: const InputDecoration(
                    labelText: 'Apelido',
                    prefixIcon: Icon(Icons.badge_outlined)),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: AppSpacing.sm),

              // Curso
              DropdownButtonFormField<Curso>(
                value: _cursoSelecionado,
                decoration: const InputDecoration(
                    labelText: 'Curso',
                    prefixIcon: Icon(Icons.school_outlined)),
                items: Curso.values
                    .map((c) => DropdownMenuItem(
                        value: c, child: Text(c.displayName)))
                    .toList(),
                onChanged: (v) => setState(() => _cursoSelecionado = v!),
              ),
              const SizedBox(height: AppSpacing.sm),

              // Turma/Ano
              DropdownButtonFormField<int>(
                value: _turmaSelecionada,
                decoration: const InputDecoration(
                    labelText: 'Turma/Ano',
                    prefixIcon: Icon(Icons.calendar_today_outlined)),
                items: List.generate(2026 - 1998 + 1, (i) => 1998 + i)
                    .map((y) =>
                        DropdownMenuItem(value: y, child: Text('$y')))
                    .toList(),
                onChanged: (v) => setState(() => _turmaSelecionada = v!),
              ),
              const SizedBox(height: AppSpacing.sm),

              // Data de nascimento
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.cake_outlined),
                title: const Text('Data de Nascimento'),
                subtitle: Text(
                    DateFormat('dd/MM/yyyy').format(_dataNascimento)),
                trailing: const Icon(Icons.edit_calendar_outlined),
                onTap: _pickDate,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  side: BorderSide(color: Colors.grey.shade400),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // --- Critérios ---
              Text('Critérios de Popularidade',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: AppSpacing.xs),
              Text('Avalie de 1 a 5 estrelas em cada critério',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: AppSpacing.sm),

              Card(
                child: Padding(
                  padding: AppSpacing.paddingMd,
                  child: Column(
                    children: [
                      CriterioRow(label: 'Resenha', value: _resenha,
                          onChanged: (v) => setState(() => _resenha = v)),
                      CriterioRow(label: 'Presença VIP', value: _presencaVip,
                          onChanged: (v) => setState(() => _presencaVip = v)),
                      CriterioRow(label: 'Aura', value: _aura,
                          onChanged: (v) => setState(() => _aura = v)),
                      CriterioRow(label: 'Modo Parceiro', value: _modoParceiro,
                          onChanged: (v) => setState(() => _modoParceiro = v)),
                      CriterioRow(label: 'Carisma Natural', value: _carisma,
                          onChanged: (v) => setState(() => _carisma = v)),
                      CriterioRow(label: 'Humor de Milhões', value: _humor,
                          onChanged: (v) => setState(() => _humor = v)),
                      CriterioRow(label: 'Energia de Grupo', value: _energiaGrupo,
                          onChanged: (v) => setState(() => _energiaGrupo = v)),
                      CriterioRow(label: 'Criatividade Caótica', value: _criatividade,
                          onChanged: (v) => setState(() => _criatividade = v)),
                      CriterioRow(label: 'Modo Atleta', value: _modoAtleta,
                          onChanged: (v) => setState(() => _modoAtleta = v)),
                      CriterioRow(label: 'Talento de Palco', value: _talentosPalco,
                          onChanged: (v) => setState(() => _talentosPalco = v)),
                      CriterioRow(label: 'Drip Escolar', value: _dripEscolar,
                          onChanged: (v) => setState(() => _dripEscolar = v)),
                      CriterioRow(label: 'Coração de Dorama', value: _coracaoDorama,
                          onChanged: (v) => setState(() => _coracaoDorama = v)),
                      CriterioRow(label: 'Queridinho dos Professores', value: _queridinhoProfessores,
                          onChanged: (v) => setState(() => _queridinhoProfessores = v)),
                      CriterioRow(label: 'Cérebro Turbo', value: _cerebroTurbo,
                          onChanged: (v) => setState(() => _cerebroTurbo = v)),
                      CriterioRow(label: 'Caos Controlado', value: _caosControlado,
                          onChanged: (v) => setState(() => _caosControlado = v)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Preview Nível Lenda
              Container(
                width: double.infinity,
                padding: AppSpacing.paddingMd,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🏆 Nível Lenda: ',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('$_nivelLendaPreview pontos',
                        style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 18)),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _save,
                  icon: Icon(_isEditing ? Icons.save_outlined : Icons.add),
                  label: Text(_isEditing ? 'Salvar alterações' : 'Cadastrar aluno'),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}