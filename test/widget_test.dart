import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterhomework3notes/data/database/note_database.dart';
import 'package:flutterhomework3notes/data/data.local/pref.dart';
import 'package:flutterhomework3notes/main.dart';
import 'package:flutterhomework3notes/data/data.models/note_model.dart';
import 'package:flutterhomework3notes/router/auto_router.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpUntilFound(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 50 && finder.evaluate().isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  final visibleText = tester
      .widgetList<Text>(find.byType(Text))
      .map((widget) => widget.data ?? '')
      .join(' | ');
  expect(finder, findsOneWidget, reason: 'Visible text: $visibleText');
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  setUp(() async {
    final path = join(
      await databaseFactory.getDatabasesPath(),
      noteDatabaseName,
    );
    await databaseFactory.deleteDatabase(path);
  });

  test('notes persist across database instances and can be deleted', () async {
    final directory = await Directory.systemTemp.createTemp('notes_database_');
    final path = join(directory.path, noteDatabaseName);

    try {
      final firstDatabase = NoteDatabase(
        factory: databaseFactoryFfiNoIsolate,
        databasePath: path,
      );
      final savedNote = await firstDatabase.insertNote(
        NoteModel(title: 'Persistent note', subtitle: 'Stored locally'),
      );

      final reopenedDatabase = NoteDatabase(
        factory: databaseFactoryFfiNoIsolate,
        databasePath: path,
      );
      expect(await reopenedDatabase.getNotes(), [
        isA<NoteModel>()
            .having((note) => note.id, 'id', savedNote.id)
            .having((note) => note.title, 'title', 'Persistent note')
            .having((note) => note.subtitle, 'subtitle', 'Stored locally'),
      ]);

      await reopenedDatabase.updateNote(
        NoteModel(
          id: savedNote.id,
          title: 'Updated note',
          subtitle: 'Updated locally',
        ),
      );
      final updatedNotes = await reopenedDatabase.getNotes();
      expect(updatedNotes.single.title, 'Updated note');
      expect(updatedNotes.single.subtitle, 'Updated locally');

      await reopenedDatabase.deleteNote(savedNote.id!);
      expect(await reopenedDatabase.getNotes(), isEmpty);
    } finally {
      await databaseFactoryFfiNoIsolate.deleteDatabase(path);
      await directory.delete(recursive: true);
    }
  });

  testWidgets('skipping goes to the last page before finishing onboarding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final pref = Pref();
    await pref.init();

    await tester.pumpWidget(
      MyApp(appRouter: AppRouter(onboardingSeen: pref.getOnboarding())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Все задачи в одном месте'), findsOneWidget);
    await tester.tap(find.text('Пропустить'));
    await tester.pumpAndSettle();

    expect(find.text('Начните планировать'), findsOneWidget);
    expect(pref.getOnboarding(), isFalse);

    await tester.tap(find.text('Начать'));
    await _pumpUntilFound(tester, find.text('Пока нет задач'));
    expect(pref.getOnboarding(), isTrue);

    await tester.pumpWidget(
      MyApp(appRouter: AppRouter(onboardingSeen: pref.getOnboarding())),
    );
    await _pumpUntilFound(tester, find.text('Пока нет задач'));

    expect(find.text('Все задачи в одном месте'), findsNothing);
  });

  testWidgets('previously completed onboarding opens notes', (tester) async {
    tester.view.physicalSize = const Size(800, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({'Onboarding_seen': true});
    final pref = Pref();
    await pref.init();

    await tester.pumpWidget(
      MyApp(appRouter: AppRouter(onboardingSeen: pref.getOnboarding())),
    );
    await _pumpUntilFound(tester, find.text('Пока нет задач'));

    expect(find.text('Все задачи в одном месте'), findsNothing);
  });

  testWidgets('note routes return values through AutoRoute', (tester) async {
    tester.view.physicalSize = const Size(800, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(MyApp(appRouter: AppRouter(onboardingSeen: true)));
    await _pumpUntilFound(tester, find.text('Пока нет задач'));

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Новая задача'), findsOneWidget);
    final saveButton = find.widgetWithText(ElevatedButton, 'Сохранить');
    expect(tester.widget<ElevatedButton>(saveButton).onPressed, isNull);

    await tester.enterText(find.byType(TextField).at(0), 'Test task');
    await tester.pump();
    expect(tester.widget<ElevatedButton>(saveButton).onPressed, isNotNull);
    await tester.enterText(find.byType(TextField).at(1), 'Test description');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('1. Test task'), findsOneWidget);

    await tester.pumpWidget(MyApp(appRouter: AppRouter(onboardingSeen: true)));
    await _pumpUntilFound(tester, find.text('1. Test task'));

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Second task');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('2. Second task'), findsOneWidget);

    await tester.longPress(find.text('2. Second task'));
    await tester.pumpAndSettle();
    expect(find.text('Редактировать задачу'), findsOneWidget);
    expect(find.text('Изменить'), findsOneWidget);
    expect(find.text('Second task'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(0), 'Updated task');
    await tester.enterText(find.byType(TextField).at(1), 'Updated description');
    await tester.tap(find.text('Изменить'));
    await _pumpUntilFound(tester, find.text('2. Updated task'));
    expect(find.text('1. Test task'), findsOneWidget);

    await tester.pumpWidget(MyApp(appRouter: AppRouter(onboardingSeen: true)));
    await _pumpUntilFound(tester, find.text('2. Updated task'));
    await tester.tap(find.text('2. Updated task'));
    await tester.pumpAndSettle();
    expect(find.text('Updated description'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('1. Test task'));
    await tester.pumpAndSettle();
    expect(find.text('Заметка'), findsOneWidget);
    expect(find.text('Test description'), findsOneWidget);

    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.check));
    await tester.pumpAndSettle();
    expect(find.text('1. Updated task'), findsOneWidget);
  });
}
