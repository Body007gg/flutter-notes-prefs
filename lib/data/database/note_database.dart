import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

const String noteDatabaseName = 'NoteDataBase.db';
const String _notesTable = 'notes';

final class NoteDatabase {
  NoteDatabase({DatabaseFactory? factory, this.databasePath})
    : _factory = factory ?? databaseFactory;

  final DatabaseFactory _factory;
  final String? databasePath;

  late final Future<Database> _database = _openDatabase();

  Future<Database> _openDatabase() async {
    final path =
        databasePath ??
        join(await _factory.getDatabasesPath(), noteDatabaseName);

    return _factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE $_notesTable (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT NOT NULL,
              subtitle TEXT NOT NULL
            )
          ''');
        },
      ),
    );
  }

  Future<List<NoteModel>> getNotes() async {
    final db = await _database;
    final rows = await db.query(_notesTable, orderBy: 'id ASC');

    return rows
        .map(
          (row) => NoteModel(
            id: row['id'] as int,
            title: row['title'] as String,
            subtitle: row['subtitle'] as String,
          ),
        )
        .toList();
  }

  Future<NoteModel> insertNote(NoteModel note) async {
    final db = await _database;
    final id = await db.insert(_notesTable, {
      'title': note.title,
      'subtitle': note.subtitle,
    });

    return note.copyWithId(id);
  }

  Future<void> deleteNote(int id) async {
    final db = await _database;
    await db.delete(_notesTable, where: 'id = ?', whereArgs: [id]);
  }
}
