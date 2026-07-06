import 'package:signals_flutter/signals_flutter.dart';

import '../../core/failure/failure.dart';
import '../../core/patterns/command.dart';
import '../../core/typedefs/types_defs.dart';
import '../../domain/models/student_entity.dart';
import '../commands/student_commands.dart';
import 'student_state_viewmodel.dart';

class StudentCommandsViewmodel {
  final StudentStateViewmodel state;

  final GetAllStudentsCommand _getAllStudentsCommand;
  final GetRankingCommand _getRankingCommand;
  final SaveStudentCommand _saveStudentCommand;
  final UpdateStudentCommand _updateStudentCommand;
  final DeleteStudentCommand _deleteStudentCommand;

  StudentCommandsViewmodel({
    required this.state,
    required GetAllStudentsCommand getAllStudentsCommand,
    required GetRankingCommand getRankingCommand,
    required SaveStudentCommand saveStudentCommand,
    required UpdateStudentCommand updateStudentCommand,
    required DeleteStudentCommand deleteStudentCommand,
  })  : _getAllStudentsCommand = getAllStudentsCommand,
        _getRankingCommand = getRankingCommand,
        _saveStudentCommand = saveStudentCommand,
        _updateStudentCommand = updateStudentCommand,
        _deleteStudentCommand = deleteStudentCommand {
    _observeGetAll();
    _observeGetRanking();
    _observeSave();
    _observeUpdate();
    _observeDelete();
  }

  // --- Getters expostos para a UI ---
  GetAllStudentsCommand get getAllStudentsCommand => _getAllStudentsCommand;
  GetRankingCommand get getRankingCommand => _getRankingCommand;
  SaveStudentCommand get saveStudentCommand => _saveStudentCommand;
  UpdateStudentCommand get updateStudentCommand => _updateStudentCommand;
  DeleteStudentCommand get deleteStudentCommand => _deleteStudentCommand;

  // --- Método genérico de observação ---
  void _observeCommand<T>(
    Command<T, Failure> command, {
    required void Function(T data) onSuccess,
    void Function(Failure err)? onFailure,
  }) {
    effect(() {
      if (command.isExecuting.value) return;
      final result = command.result.value;
      if (result == null) return;

      result.fold(
        onSuccess: (data) {
          state.clearMessage();
          onSuccess(data);
          command.clear();
        },
        onFailure: (err) {
          state.setMessage(err.msg);
          if (onFailure != null) onFailure(err);
          command.clear();
        },
      );
    });
  }

  // --- Observers específicos ---

  void _observeGetAll() {
    _observeCommand<List<Student>>(
      _getAllStudentsCommand,
      onSuccess: (students) => state.students.value = students,
    );
  }

  void _observeGetRanking() {
    _observeCommand<List<Student>>(
      _getRankingCommand,
      onSuccess: (students) => state.ranking.value = students,
    );
  }

  void _observeSave() {
    _observeCommand<Student>(
      _saveStudentCommand,
      onSuccess: (newStudent) {
        state.students.value = [...state.students.value, newStudent];
      },
    );
  }

  void _observeUpdate() {
    _observeCommand<Student>(
      _updateStudentCommand,
      onSuccess: (updated) {
        state.students.value = state.students.value
            .map((s) => s.id == updated.id ? updated : s)
            .toList();
      },
    );
  }

  void _observeDelete() {
    _observeCommand<Student>(
      _deleteStudentCommand,
      onSuccess: (deleted) {
        state.students.value =
            state.students.value.where((s) => s.id != deleted.id).toList();
        state.ranking.value =
            state.ranking.value.where((s) => s.id != deleted.id).toList();
      },
    );
  }

  // --- Métodos públicos chamados pela UI ---

  Future<void> fetchStudents() async {
    state.clearMessage();
    await _getAllStudentsCommand.executeWith(());
  }

  Future<void> fetchRanking() async {
    state.clearMessage();
    await _getRankingCommand.executeWith(());
  }

  Future<StudentResult> addStudent(Student student) async {
    state.clearMessage();
    return _saveStudentCommand.executeWith((student: student));
  }

  Future<StudentResult> editStudent(Student student) async {
    state.clearMessage();
    return _updateStudentCommand.executeWith((student: student));
  }

  Future<void> removeStudent(String id) async {
    state.clearMessage();
    await _deleteStudentCommand.executeWith((id: id));
  }
}
