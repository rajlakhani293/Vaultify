class NoteData {
  String title;
  List<String> messages;

  NoteData({this.title = '', List<String>? messages})
      : messages = messages ?? [];
}
