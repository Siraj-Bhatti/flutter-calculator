import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'maptask.dart';

late Database db;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  db = await openDatabase(
    join(await getDatabasesPath(), 'notepad.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute(
        'CREATE TABLE notes(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT)',
      );
    },
  );

  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: const MapTask()));
}
