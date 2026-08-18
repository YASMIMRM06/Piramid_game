import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../core/failure/failure.dart';
import '../../core/patterns/result.dart';
import '../../core/typedefs/types_defs.dart';
import '../../domain/models/student_entity.dart';
import '../../domain/models/student_mapper.dart';
import 'student_local_storage_interface.dart';

final class StudentSQLiteService implements IStudentLocalStorage {
  static const _dbName    = 'piramid_game.db';
  static const _dbVersion = 1;
  static const _table     = 'students';

  Database? _db;

  static const _createTableSQL = '''
    CREATE TABLE IF NOT EXISTS $_table (
      id                    TEXT PRIMARY KEY,
      nome                  TEXT NOT NULL,
      apelido               TEXT NOT NULL,
      curso                 TEXT NOT NULL,
      turmaAno              INTEGER NOT NULL,
      dataNascimento        TEXT NOT NULL,
      resenha               INTEGER NOT NULL,
      presencaVip           INTEGER NOT NULL,
      aura                  INTEGER NOT NULL,
      modoParceiro          INTEGER NOT NULL,
      carisma               INTEGER NOT NULL,
      humor                 INTEGER NOT NULL,
      energiaGrupo          INTEGER NOT NULL,
      criatividade          INTEGER NOT NULL,
      modoAtleta            INTEGER NOT NULL,
      talentosPalco         INTEGER NOT NULL,
      dripEscolar           INTEGER NOT NULL,
      coracaoDorama         INTEGER NOT NULL,
      queridinhoProfessores INTEGER NOT NULL,
      cerebroTurbo          INTEGER NOT NULL,
      caosControlado        INTEGER NOT NULL
    )
  ''';

  // ── Abre o banco ─────────────────────────────────────────────
  // - Se o arquivo não existe: cria e executa CREATE TABLE
  // - Se já existe: conecta e verifica se a tabela existe;
  //   se não existir (corrupção / exclusão manual) recria
  Future<Database> _open() async {
    if (_db != null && _db!.isOpen) return _db!;

    final dbPath = join(await getDatabasesPath(), _dbName);

    _db = await openDatabase(
      dbPath,
      version: _dbVersion,
      onCreate: (db, _) async {
        await db.execute(_createTableSQL);
      },
      onOpen: (db) async {
        final rows = await db.rawQuery(
          "SELECT name FROM sqlite_master WHERE type='table' AND name='$_table'",
        );
        if (rows.isEmpty) {
          await db.execute(_createTableSQL);
        }
      },
    );

    return _db!;
  }

  // ── getAllStudents ─────────────────────────────────────────────
  @override
  Future<ListStudentResult> getAllStudents() async {
    try {
      final db   = await _open();
      final rows = await db.query(_table, orderBy: 'nome ASC');
      if (rows.isEmpty) return Error(EmptyResultFailure());
      return Success(rows.map(StudentMapper.fromMap).toList());
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao obter alunos: $e'));
    }
  }

  // ── getStudentById ─────────────────────────────────────────────
  @override
  Future<StudentResult> getStudentById(String id) async {
    try {
      final db   = await _open();
      final rows = await db.query(
        _table,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (rows.isEmpty) return Error(EmptyResultFailure('Aluno não encontrado.'));
      return Success(StudentMapper.fromMap(rows.first));
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao buscar aluno: $e'));
    }
  }

  // ── saveStudent ───────────────────────────────────────────────
  @override
  Future<StudentResult> saveStudent(Student student) async {
    try {
      final db = await _open();
      await db.insert(
        _table,
        StudentMapper.toMap(student),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return Success(student);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao salvar aluno: $e'));
    }
  }

  // ── updateStudent ─────────────────────────────────────────────
  @override
  Future<StudentResult> updateStudent(Student student) async {
    try {
      final db    = await _open();
      final count = await db.update(
        _table,
        StudentMapper.toMap(student),
        where: 'id = ?',
        whereArgs: [student.id],
      );
      if (count == 0) return Error(EmptyResultFailure('Aluno não encontrado.'));
      return Success(student);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao atualizar aluno: $e'));
    }
  }

  // ── deleteStudent ─────────────────────────────────────────────
  @override
  Future<StudentResult> deleteStudent(String id) async {
    try {
      final studentResult = await getStudentById(id);
      return studentResult.fold(
        onSuccess: (student) async {
          final db = await _open();
          await db.delete(_table, where: 'id = ?', whereArgs: [id]);
          return Success(student);
        },
        onFailure: (f) async => Error(f),
      );
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao remover aluno: $e'));
    }
  }
}