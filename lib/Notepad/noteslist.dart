import 'package:flutter/material.dart';

import '../main.dart';

import 'package:flutter_application/Notepad/addnote.dart';
import 'package:flutter_application/Notepad/editnote.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
    getNotes();
  }

  void getNotes() async {
    var data = await db.query('notes');

    if (!mounted) return;

    setState(() {
      notes = data;
    });
  }

  void deleteNote(int id) async {
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);

    getNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notepad'), backgroundColor: Colors.blue),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(notes[index]['title']),
              subtitle: Text(notes[index]['description']),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditNote(note: notes[index]),
                  ),
                );

                getNotes();
              },
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () {
                  deleteNote(notes[index]['id']);
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNote()),
          );

          getNotes();
        },
      ),
    );
  }
}
