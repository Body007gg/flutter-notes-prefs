class NoteModel {
  final int? id;
  final String title;
  final String subtitle;

  NoteModel({this.id, required this.title, required this.subtitle});

  NoteModel copyWithId(int id) {
    return NoteModel(id: id, title: title, subtitle: subtitle);
  }
}
