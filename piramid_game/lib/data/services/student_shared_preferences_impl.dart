import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/failure/failure.dart';
import '../../core/patterns/result.dart';
import '../../core/typedefs/types_defs.dart';
import '../../domain/models/student_entity.dart';
import '../../domain/models/student_mapper.dart';
import 'student_local_storage_interface.dart';

final class StudentSharedPreferencesService implements IStudentLocalStorage {
  static const String _storageKey = 'students';

  @override
  Future<ListStudentResult> getAllStudents() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final result = prefs.getString(_storageKey);

      if (result == null || result.isEmpty) {
        return Error(EmptyResultFailure());
      }

      final decoded = jsonDecode(result) as List<dynamic>;
      final students = decoded
          .map((e) => StudentMapper.fromMap(e as Map<String, dynamic>))
          .toList();

      return Success(students);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao obter alunos: $e'));
    }
  }

  @override
  Future<StudentResult> getStudentById(String id) async {
    try {
      final result = await getAllStudents();
      return result.fold(
        onSuccess: (students) {
          final found = students.where((s) => s.id == id).toList();
          if (found.isEmpty) return Error(EmptyResultFailure('Aluno não encontrado.'));
          return Success(found.first);
        },
        onFailure: (f) => Error(f),
      );
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao buscar aluno: $e'));
    }
  }

  @override
  Future<StudentResult> saveStudent(Student student) async {
    try {
      final currentResult = await getAllStudents();

      return await currentResult.fold(
        onSuccess: (students) async {
          final updated = [...students, student];
          await _persistStudents(updated);
          return Success(student);
        },
        onFailure: (failure) async {
          if (failure is EmptyResultFailure) {
            await _persistStudents([student]);
            return Success(student);
          }
          return Error(ApiLocalFailure());
        },
      );
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao salvar aluno: $e'));
    }
  }

  @override
  Future<StudentResult> updateStudent(Student student) async {
    try {
      final currentResult = await getAllStudents();

      return await currentResult.fold(
        onSuccess: (students) async {
          final updated = students.map((s) => s.id == student.id ? student : s).toList();
          await _persistStudents(updated);
          return Success(student);
        },
        onFailure: (f) async => Error(f),
      );
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao atualizar aluno: $e'));
    }
  }

  @override
  Future<StudentResult> deleteStudent(String id) async {
    try {
      final currentResult = await getAllStudents();

      return await currentResult.fold(
        onSuccess: (students) async {
          final target = students.where((s) => s.id == id).toList();
          if (target.isEmpty) return Error(EmptyResultFailure('Aluno não encontrado.'));
          final updated = students.where((s) => s.id != id).toList();
          await _persistStudents(updated);
          return Success(target.first);
        },
        onFailure: (f) async => Error(f),
      );
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao remover aluno: $e'));
    }
  }

  Future<void> _persistStudents(List<Student> students) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString =
        jsonEncode(students.map((s) => StudentMapper.toMap(s)).toList());
    await prefs.setString(_storageKey, jsonString);
  }
}
