import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';
import 'package:flutterhomework3notes/data/data.local/pref.dart';
import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/widgets/app_button.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/widgets/custom_text_field.dart';
import 'package:google_fonts/google_fonts.dart';

@RoutePage(name: 'LogicNoteRoute')
class LogicNote extends StatefulWidget {
  const LogicNote({super.key, this.note});

  final NoteModel? note;

  @override
  State<LogicNote> createState() => _LogicNoteState();
}

class _LogicNoteState extends State<LogicNote> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final Pref _pref = Pref();

  @override
  void initState() {
    super.initState();
    _initPref();
  }

  Future<void> _initPref() async {
    if (widget.note case final note?) {
      titleController.text = note.title;
      descController.text = note.subtitle;
      return;
    }

    await _pref.init();
    if (!mounted) return;
    setState(() {
      titleController.text = _pref.getText() ?? '';
      descController.text = _pref.getDesc() ?? '';
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutralBackground,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F3FF),
        centerTitle: true,
        title: Text(
          widget.note == null ? 'Новая задача' : 'Редактировать',
          style: GoogleFonts.manrope(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF24213F),
          ),
        ),
        leadingWidth: 84,
        leading: Padding(
          padding: const EdgeInsets.only(left: 24, top: 4, bottom: 4, right: 8),
          child: IconButton(
            onPressed: () => context.router.pop(),
            icon: const Icon(Icons.arrow_back_ios_new),
            iconSize: 18,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.neutralBackground,
              foregroundColor: AppColors.textPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: AppColors.neutralBorder),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20),
          AppTextField(
            label: 'Название',
            hint: 'Введите название',
            controller: titleController,
            onChange: (value) {
              if (widget.note == null) {
                _pref.SaveText(value ?? '');
              }
              setState(() {});
            },
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Описание',
            hint: 'Добавьте описание задачи',
            controller: descController,
            maxLines: 5,
            onChange: (value) {
              if (widget.note == null) {
                _pref.SaveDesc(value ?? '');
              }
            },
          ),
          SizedBox(height: 320),
          AppButton(
            text: widget.note == null ? 'Сохранить' : 'Изменить',
            onPressed: titleController.text.trim().isEmpty
                ? null
                : () {
                    context.router.pop(
                      NoteModel(
                        id: widget.note?.id,
                        title: titleController.text.trim(),
                        subtitle: descController.text.trim(),
                      ),
                    );
                  },
          ),
        ],
      ),
    );
  }
}
