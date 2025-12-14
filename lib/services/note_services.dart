import '../models/note.dart';

class NoteService {
  //in memory list of notes
  List<Note> _notes = [];

  //get all the notes
  List<Note> getNote() {
    return _notes;
  }

  //add new note
  void addNote(Note note) {
    _notes.add(note);
  }

  void deleteNote(int index) {
    _notes.removeAt(index);
  }

  void updateNote(String id, Note updateNote) {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index] == updateNote;
    }
  }

  Note? getNoteById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
