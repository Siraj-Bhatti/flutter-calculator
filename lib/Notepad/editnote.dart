import 'package:flutter/material.dart';

import '../main.dart';

class EditNote extends StatefulWidget {
  final Map<String, dynamic> note;

  EditNote({required this.note});

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  TextEditingController title = TextEditingController();
  TextEditingController description = TextEditingController();

  @override
  void initState() {
    super.initState();

    title.text = widget.note['title'];
    description.text = widget.note['description'];
  }

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Note'), backgroundColor: Colors.blue),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: description,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (title.text.trim().isEmpty) return;

                await db.update(
                  'notes',
                  {'title': title.text, 'description': description.text},
                  where: 'id = ?',
                  whereArgs: [widget.note['id']],
                );

                if (!mounted) return;
                Navigator.pop(context);
              },
              child: Text('Update Note'),
            ),
          ],
        ),
      ),
    );
  }
}
