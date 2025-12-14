

import 'package:flutter/material.dart';
import '../models/note.dart';
import '../screens/add_note_screen.dart';
import '../services/note_services.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NoteService _noteService = NoteService();

  @override
  Widget build(BuildContext context) {
    void _addNewNote() {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => NoteEditorScreen(
                  note: null,
                  onSave: (newNote) {
                    setState(() {
                      _noteService.addNote(newNote);
                    });
                  })));
    }

    void _editNote(Note note) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => NoteEditorScreen(
                  note: note,
                  onSave: (updateNote) {
                    setState(() {
                      _noteService.updateNote(note.id, updateNote);
                    });
                  })));
    }

    void _deleteNote(int index) {
      setState(() {
        _noteService.deleteNote(index);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('My notes'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _noteService.getNote().isEmpty
          ? Center(
              child: Text('no notes yet :( '),
            )
          : ListView.builder(
              itemCount: _noteService.getNote().length,
              itemBuilder: (context, index) {
                final note = _noteService.getNote()[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 1,
                  child: ListTile(
                    tileColor: Colors.grey[200],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    title: Text(
                      note.title,
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      note.content,
                      style: TextStyle(
                        color: Color(0xff5e9ccf),
                        fontSize: 13,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => _editNote(note),
                          icon: Icon(
                            Icons.edit,
                            color: Colors.blue,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _deleteNote(index),
                          icon: Icon(
                            Icons.delete,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewNote,
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}
