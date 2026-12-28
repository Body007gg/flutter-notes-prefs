import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';
import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/widgets/app_button.dart';

@RoutePage()
class NoteDetailScreen extends StatelessWidget {
  const NoteDetailScreen({super.key, required this.note});

  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutralBackground,
      appBar: AppBar(
        backgroundColor: AppColors.neutralBackground,
        title: const Text('Заметка'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(note.title, style: TextStyle(fontSize: 30, fontWeight: .w800)),
            const SizedBox(height: 12),
            Text(note.subtitle),
            const Spacer(),
            AppButton(
              text: 'Удалить',
              color: AppColors.stateDanger,
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text(
                      'Удаление',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: .w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    content: const Text(
                      'Вы точно хотите удалить?',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            AutoRouter.of(dialogContext).pop(false),
                        child: Icon(Icons.close, color: AppColors.stateDanger),
                      ),
                      TextButton(
                        onPressed: () => AutoRouter.of(dialogContext).pop(true),
                        child: Icon(
                          Icons.check,
                          color: AppColors.secondaryMint,
                        ),
                      ),
                    ],
                  ),
                );

                if (confirmed == true && context.mounted) {
                  context.router.pop(true);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
