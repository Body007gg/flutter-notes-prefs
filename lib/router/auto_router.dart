import 'package:auto_route/auto_route.dart';
import 'package:flutterhomework3notes/ui/main_note/note.dart';
import 'package:flutterhomework3notes/ui/on_board/on_board_page.dart';

part 'auto_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnBoardRoute.page, initial: true),
    AutoRoute(page: NoteRoute.page),
  ];
}
