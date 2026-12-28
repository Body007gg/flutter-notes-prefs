import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:flutterhomework3notes/ui/main_note/note.dart';
import 'package:flutterhomework3notes/ui/on_board/on_board_page.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/note_detail_screen.dart';
import 'package:flutterhomework3notes/ui/ui.note_list/note_logic.dart';

part 'auto_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({required this.onboardingSeen});

  final bool onboardingSeen;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnBoardRoute.page, initial: !onboardingSeen),
    AutoRoute(page: NoteRoute.page, initial: onboardingSeen),
    AutoRoute(page: NoteDetailRoute.page),
    AutoRoute(page: LogicNoteRoute.page),
  ];
}
