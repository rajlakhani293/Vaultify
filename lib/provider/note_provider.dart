import 'package:flutter/material.dart';
import 'package:vaultify/widgets/side_menu/note_data.dart';

class NoteProvider with ChangeNotifier {
  final List<NoteData> _notes = [NoteData()];
  int _selectedIndex = 0;
  bool _noteStarted = false;

  List<NoteData> get notes => _notes;
  int get selectedIndex => _selectedIndex;
  List<String> get currentNote => _notes[_selectedIndex].messages;

  // ✅ Start new note only if first message is typed
  void startNoteIfTyping(String message) {
    if (_noteStarted) return;
    if (currentNote.isEmpty && message.trim().isNotEmpty) {
      _noteStarted = true;
      _notes[_selectedIndex].messages.add(message);
      notifyListeners();
    }
  }

  // ✅ Add message to current note
  void addMessageToCurrentNote(String message) {
    _noteStarted = true;
    _notes[_selectedIndex].messages.add(message);
    notifyListeners();
  }

  // ✅ Remove message from current note
  void removeMessageFromCurrentNote(String message) {
    _notes[_selectedIndex].messages.remove(message);
    if (_notes[_selectedIndex].messages.isEmpty) _noteStarted = false;
    notifyListeners();
  }

  // ✅ Create new note only if current note has content
  void createNewNoteIfCurrentHasContent() {
    if (_notes[_selectedIndex].messages.isNotEmpty) {
      _notes.add(NoteData());
      _selectedIndex = _notes.length - 1;
      _noteStarted = false;
      notifyListeners();
    }
  }

  // ✅ Switch note
  void selectNote(int index) {
    _selectedIndex = index;
    _noteStarted = _notes[index].messages.isNotEmpty;
    notifyListeners();
  }

  // ✅ Delete entire note
  void deleteNoteAt(int index) {
    if (index >= 0 && index < _notes.length) {
      _notes.removeAt(index);
      if (_selectedIndex >= _notes.length) {
        _selectedIndex = _notes.length - 1;
      }
      _noteStarted = currentNote.isNotEmpty;
      notifyListeners();
    }
  }

  // ✅ Rename note title only (without touching message content)
  void renameNoteTitle(int index, String newTitle) {
    if (index >= 0 && index < _notes.length) {
      _notes[index].title = newTitle.trim();
      notifyListeners();
    }
  }

  // ✅ Delete message from a specific note
  void deleteMessageFromNote(int noteIndex, String message) {
    if (noteIndex >= 0 && noteIndex < _notes.length) {
      _notes[noteIndex].messages.remove(message);
      notifyListeners();
    }
  }

  // ✅ Smart note title generator
  String getNoteTitle(int index) {
    final note = _notes[index];

    // Priority to manually set title
    if (note.title.trim().isNotEmpty) return note.title;

    final messages = note.messages;
    if (messages.isEmpty) return '';

    final first = messages.first.trim().toLowerCase();

    if (first.startsWith('[image]') || first.startsWith('[gallery]')) return 'Image';
    if (first.startsWith('[video]')) return 'Video';
    if (first.startsWith('[audio]')) return 'Audio';
    if (first.startsWith('[file]')) return 'File';

    return messages.first.length > 25
        ? '${messages.first.substring(0, 25)}...'
        : messages.first;
  }

  // ✅ Check if current note has any content
  bool currentNoteHasContent() => currentNote.isNotEmpty;
}


