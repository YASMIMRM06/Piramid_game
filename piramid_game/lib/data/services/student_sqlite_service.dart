import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/failure/failure.dart';
import '../../core/patterns/result.dart';
import '../../core/typedefs/types_defs.dart';
import '../../domain/models/student_entity.dart';
import '../../domain/models/student_mapper.dart';
import 'student_local_storage_interface.dart';

final class StudentSQLiteService implements IStudentLocalStorage {
  static const _dbName    = 'piramid_game.db';
  static const _dbVersion = 1;
  static const _tableName = 'students';

  Database? _db;

  // ── Abre o banco — cria a tabela se não existir ──────────────
  Future<Database> _open() async {
    if (_db != null && _db!.isOpen) return _db!;

    final dbPath = join(await getDatabasesPath(), _dbName);

    _db = await openDatabase(
      dbPath,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS $_tableName (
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
        ''');
      },
      // onOpen roda sempre que o banco já existe — checa e recria se sumiu
      onOpen: (db) async {
        final tables = await db.rawQuery(
          "SELECT name FROM sqlite_master WHERE type='table' AND name='$_tableName'",
        );
        if (tables.isEmpty) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS $_tableName (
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
          ''');
        }
      },
    );

    return _db!;
  }

  // ── CRUD ─────────────────────────────────────────────────────

  @override
  Future<ListStudentResult> getAllStudents() async {
    try {
      final db   = await _open();
      final rows = await db.query(_tableName, orderBy: 'nome ASC');

      if (rows.isEmpty) return Error(EmptyResultFailure());

      final students = rows.map(StudentMapper.fromMap).toList();
      return Success(students);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao obter alunos: $e'));
    }
  }

  @override
  Future<StudentResult> getStudentById(String id) async {
    try {
      final db   = await _open();
      final rows = await db.query(
        _tableName,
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

  @override
  Future<StudentResult> saveStudent(Student student) async {
    try {
      final db = await _open();
      await db.insert(
        _tableName,
        StudentMapper.toMap(student),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return Success(student);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao salvar aluno: $e'));
    }
  }

  @override
  Future<StudentResult> updateStudent(Student student) async {
    try {
      final db = await _open();
      final count = await db.update(
        _tableName,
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

  @override
  Future<StudentResult> deleteStudent(String id) async {
    try {
      final db     = await _open();
      final target = await getStudentById(id);

      return await target.fold(
        onSuccess: (student) async {
          await db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
          return Success(student);
        },
        onFailure: (f) async => Error(f),
      );
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao remover aluno: $e'));
    }
  }
}