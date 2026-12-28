import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/router/auto_router.dart';
import 'package:flutterhomework3notes/core/helper/date.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';
import 'package:flutterhomework3notes/data/database/note_database.dart';
import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:flutterhomework3notes/ui/ui.note_list/widgets/NoteCard.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  final List<NoteModel> notes = [];
  final NoteDatabase _noteDatabase = NoteDatabase();
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      final savedNotes = await _noteDatabase.getNotes();
      if (!mounted) return;
      setState(() {
        notes
          ..clear()
          ..addAll(savedNotes);
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  void _showSaveError(Object error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Не удалось сохранить задачу: $error')),
    );
  }

  Future<void> _editNote(NoteModel note) async {
    final editedNote = await context.router.push<NoteModel>(
      LogicNoteRoute(note: note),
    );
    if (editedNote == null) return;

    try {
      await _noteDatabase.updateNote(editedNote);
      if (!mounted) return;
      setState(() {
        final index = notes.indexWhere((savedNote) => savedNote.id == note.id);
        if (index != -1) notes[index] = editedNote;
      });
    } catch (error) {
      if (mounted) _showSaveError(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    now.month;
    now.day;
    return Scaffold(
      backgroundColor: AppColors.neutralBackground,
      appBar: AppBar(
        toolbarHeight: 100,
        centerTitle: false,
        title: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Число:${DateHelper.today()}',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: .w600,
                  color: AppColors.textSecondary,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Мои задачи',
                    style: GoogleFonts.manrope(
                      fontSize: 32,
                      fontWeight: .w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.neutralBorder,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${notes.length} задача',
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        color: AppColors.primaryAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        backgroundColor: AppColors.neutralBackground,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Не удалось загрузить задачи: $_loadError'),
                  TextButton(
                    onPressed: _loadNotes,
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            )
          : notes.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 125,
                    height: 125,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryAccentLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.assignment,
                      color: AppColors.primaryAccent,
                      size: 50,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 25),
                    child: Text(
                      'Пока нет задач',
                      style: GoogleFonts.manrope(
                        fontSize: 20,
                        fontWeight: .w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsGeometry.only(top: 0),
                    child: Text(
                      'Нажмите +, что бы добавить первую',
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: .w200,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(height: 200),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];

                return NoteCard(
                  note: note,
                  number: index + 1,
                  onTap: () async {
                    final delete = await context.router.push<bool>(
                      NoteDetailRoute(note: note),
                    );
                    if (delete == true) {
                      try {
                        final noteId = note.id;
                        if (noteId == null) {
                          throw StateError('Saved note is missing its ID');
                        }
                        await _noteDatabase.deleteNote(noteId);
                        if (!mounted) return;
                        setState(() {
                          notes.removeWhere(
                            (savedNote) => savedNote.id == noteId,
                          );
                        });
                      } catch (error) {
                        if (mounted) _showSaveError(error);
                      }
                    }
                  },
                  onLongPress: () => _editNote(note),
                );
              },
            ),

      //     return Card(
      //       child: ListTile(
      //         title: Text(
      //           note.title,
      //           style: GoogleFonts.manrope(
      //             fontSize: 20,
      //             fontWeight: .w700,
      //           ),
      //           maxLines: 1,
      //           overflow: TextOverflow.ellipsis,
      //         ),
      //         subtitle: Text(
      //           note.subtitle,
      //           maxLines: 2,
      //           overflow: TextOverflow.ellipsis,
      //         ),
      //       ),
      //     );

      //   },
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context.router.push<NoteModel>(LogicNoteRoute());
          if (result != null) {
            try {
              final savedNote = await _noteDatabase.insertNote(result);
              if (!mounted) return;
              setState(() {
                notes.add(savedNote);
              });
            } catch (error) {
              if (mounted) _showSaveError(error);
            }
          }
        },
        backgroundColor: AppColors.primaryAccent,
        elevation: 20,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: const Icon(Icons.add, color: AppColors.neutralBorder),
      ),
    );
  }
}
