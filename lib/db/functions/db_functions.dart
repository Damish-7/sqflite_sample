import 'package:flutter/material.dart';
import 'package:hive_db_sample/db/model/data_model.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

ValueNotifier<List<StudentModel>> studentListNotifier = ValueNotifier([]);

late Database _db;

Future<void> initializeDatabase() async {
  // Required for Windows
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  _db = await openDatabase(
    'student.db',
    version: 1,
    onCreate: (Database db, int version) async {
      await db.execute(
        'CREATE TABLE student (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, age TEXT)',
      );
    },
  );
}

Future<void> addStudent(StudentModel value) async {
  await _db.rawInsert(
    'INSERT INTO student (name, age) VALUES (?, ?)',
    [value.name, value.age],
  );
  getAllStudent();
}

Future<void> getAllStudent() async {
  final values = await _db.rawQuery('SELECT * FROM student');
  studentListNotifier.value.clear();

  for (var map in values) {
    final student = StudentModel.fromMap(map);
    studentListNotifier.value.add(student);
  }

  studentListNotifier.notifyListeners();
}

Future<void> deleteStudent(int id) async {
  await _db.rawDelete('DELETE FROM student WHERE id = ?', [id]);
  getAllStudent();
}
