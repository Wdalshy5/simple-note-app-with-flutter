import 'dart:js';

import 'package:flutter/material.dart';
import '../services/note_services.dart';
import '../models/note.dart';

class NoteEditorScreen extends StatefulWidget {
  final Note? note;
  final Function(Note) onSave;

  NoteEditorScreen({
    this.note,
    required this.onSave,
  });

  @override
  _NoteEditorScreenState createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late TextEditingController _titleEditor;
  late TextEditingController _contentEditor;
  @override
  void initState() {
    super.initState();
    _titleEditor = TextEditingController(text: widget.note?.title ?? '');
    _contentEditor = TextEditingController(text: widget.note?.content ?? '');
  }

  @override
  Widget build(BuildContext context) {
    void _saveNote() {
      if (_titleEditor.text.isEmpty && _contentEditor.text.isEmpty) {
        Navigator.pop(context);
        return;
      }
      final now = DateTime.now();
      if (widget.note == null) {
        final newNote = Note(
            title: _titleEditor.text,
            content: _contentEditor.text,
            createdAt: now,
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            updatedAt: now);
        widget.onSave(newNote);
      } else {
        final updateNote = widget.note!.copyWith(
          title: _titleEditor.text,
          content: _contentEditor.text,
          updatedAt: now,
        );
        widget.onSave(updateNote);
      }
      Navigator.pop(context);
    }

    return Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: Text(widget.note == null ? 'New Note' : 'Edit Note'),
          actions: [IconButton(onPressed: _saveNote, icon: Icon(Icons.save))],
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _titleEditor,
                decoration: InputDecoration(
                  hintText: 'Title',
                  border: InputBorder.none,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Expanded(
                  child: TextField(
                controller: _contentEditor,
                decoration: InputDecoration(
                  hintText: 'start typing...',
                  border: InputBorder.none,
                ),
                maxLines: null,
                keyboardType: TextInputType.multiline,
              ))
            ],
          ),
        ));

    @override
    void dispose() {
      _titleEditor.dispose();
      _contentEditor.dispose();
      super.dispose();
    }
  }
}
