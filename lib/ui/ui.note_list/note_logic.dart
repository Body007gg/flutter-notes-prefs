import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';
import 'package:flutterhomework3notes/data/data.local/pref.dart';
import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/widgets/app_button.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/widgets/custom_text_field.dart';
import 'package:google_fonts/google_fonts.dart';

// import 'package:flutterhomework3notes/Button/widgetButton.dart';

class LogicNote extends StatefulWidget {
  const LogicNote({super.key});

  @override
  State<LogicNote> createState() => _LogicNoteState();
}

class _LogicNoteState extends State<LogicNote> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final Pref _pref = Pref();

  @override
  void initState() {
    initPref();
    super.initState();
  }

  void initPref() async {
    await _pref.init();
    final String? textTitle = _pref.getText();
    titleController.text = textTitle ?? '';
    final String? textDesc = _pref.getDesc();
    descController.text = textDesc ?? '';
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
          'Новая задача',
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
            onPressed: () => Navigator.of(context).pop(),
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
              _pref.SaveText(value ?? '');
            },
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Описание',
            hint: 'Добавьте описание задачи',
            controller: descController,
            maxLines: 5,
            onChange: (value) {
              _pref.SaveDesc(value ?? '');
            },
          ),
          SizedBox(height: 320),
          AppButton(
            text: 'Добавить',
            onPressed: () {
              Navigator.pop(
                context,
                NoteModel(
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
