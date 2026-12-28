// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'auto_router.dart';

/// generated route for
/// [LogicNote]
class LogicNoteRoute extends PageRouteInfo<LogicNoteRouteArgs> {
  LogicNoteRoute({Key? key, NoteModel? note, List<PageRouteInfo>? children})
    : super(
        LogicNoteRoute.name,
        args: LogicNoteRouteArgs(key: key, note: note),
        initialChildren: children,
      );

  static const String name = 'LogicNoteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LogicNoteRouteArgs>(
        orElse: () => const LogicNoteRouteArgs(),
      );
      return LogicNote(key: args.key, note: args.note);
    },
  );
}

class LogicNoteRouteArgs {
  const LogicNoteRouteArgs({this.key, this.note});

  final Key? key;

  final NoteModel? note;

  @override
  String toString() {
    return 'LogicNoteRouteArgs{key: $key, note: $note}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LogicNoteRouteArgs) return false;
    return key == other.key && note == other.note;
  }

  @override
  int get hashCode => key.hashCode ^ note.hashCode;
}

/// generated route for
/// [NoteDetailScreen]
class NoteDetailRoute extends PageRouteInfo<NoteDetailRouteArgs> {
  NoteDetailRoute({
    Key? key,
    required NoteModel note,
    List<PageRouteInfo>? children,
  }) : super(
         NoteDetailRoute.name,
         args: NoteDetailRouteArgs(key: key, note: note),
         initialChildren: children,
       );

  static const String name = 'NoteDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoteDetailRouteArgs>();
      return NoteDetailScreen(key: args.key, note: args.note);
    },
  );
}

class NoteDetailRouteArgs {
  const NoteDetailRouteArgs({this.key, required this.note});

  final Key? key;

  final NoteModel note;

  @override
  String toString() {
    return 'NoteDetailRouteArgs{key: $key, note: $note}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NoteDetailRouteArgs) return false;
    return key == other.key && note == other.note;
  }

  @override
  int get hashCode => key.hashCode ^ note.hashCode;
}

/// generated route for
/// [NoteScreen]
class NoteRoute extends PageRouteInfo<void> {
  const NoteRoute({List<PageRouteInfo>? children})
    : super(NoteRoute.name, initialChildren: children);

  static const String name = 'NoteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NoteScreen();
    },
  );
}

/// generated route for
/// [OnBoardPage]
class OnBoardRoute extends PageRouteInfo<void> {
  const OnBoardRoute({List<PageRouteInfo>? children})
    : super(OnBoardRoute.name, initialChildren: children);

  static const String name = 'OnBoardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnBoardPage();
    },
  );
}
