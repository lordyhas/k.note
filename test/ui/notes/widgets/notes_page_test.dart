import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:knote/data/repositories/auth_repository.dart';
import 'package:knote/data/services/firestore_service.dart';
import 'package:knote/domain/models/folder.dart';
import 'package:knote/domain/models/note.dart';
import 'package:knote/domain/models/user.dart';
import 'package:knote/domain/models/user_preferences.dart';
import 'package:knote/ui/auth/bloc/authentication_bloc.dart';
import 'package:knote/ui/core/preferences_scope.dart';
import 'package:knote/ui/notes/widgets/notes_page.dart';
import 'package:knote/utils/save_in_background.dart';

import '../../../helpers/localized_app.dart';

const _user = User(id: 'user-1', email: 'a@b.c', name: null, photoMail: null);

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late FirestoreService manager;
  late AuthenticationBloc authBloc;

  setUp(() async {
    final authRepository = MockAuthRepository();
    when(() => authRepository.currentUser).thenReturn(_user);
    when(() => authRepository.user).thenAnswer((_) => const Stream.empty());
    authBloc = AuthenticationBloc(authRepository: authRepository);

    manager = FirestoreService.user(_user, FakeFirebaseFirestore());
    await manager.addNoteInCloud(
        note: NoteModel(id: 'n1', title: 'Été à Paris', text: 'Le Louvre'));
    await manager.addNoteInCloud(
        note: NoteModel(id: 'n2', title: 'Groceries', text: 'Milk'));
  });

  tearDown(() => authBloc.close());

  Future<void> pumpPage(WidgetTester tester) async {
    await tester.pumpWidget(BlocProvider.value(
      value: authBloc,
      child: localizedApp(
        scaffoldMessengerKey: appMessengerKey,
        home: NotesPage(firebaseManager: manager),
      ),
    ));
    await tester.pump(); // first snapshot
    await tester.pump(const Duration(seconds: 1)); // cards fade in
  }

  Finder searchField() => find.byKey(const Key('homePage_search_textField'));

  testWidgets('filters notes while typing, ignoring accents', (tester) async {
    await pumpPage(tester);
    expect(find.text('Groceries'), findsOneWidget);

    await tester.enterText(searchField(), 'ete');
    await tester.pump();

    expect(find.text('Été à Paris'), findsOneWidget);
    expect(find.text('Groceries'), findsNothing);
  });

  testWidgets('shows notes under a header per month', (tester) async {
    final now = DateTime.now();
    await manager.addNoteInCloud(
        note: NoteModel(id: 'n3', title: 'Recent', modificationTime: now));
    await manager.addNoteInCloud(
        note: NoteModel(
            id: 'n4',
            title: 'Old',
            modificationTime: DateTime(now.year - 1, 3, 10)));
    await pumpPage(tester);

    expect(find.text('This month'), findsOneWidget);
    expect(find.text('Mar ${now.year - 1}'), findsOneWidget);
    // The notes from setUp have no date.
    expect(find.text('No date'), findsOneWidget);
    expect(tester.getTopLeft(find.text('This month')).dy,
        lessThan(tester.getTopLeft(find.text('Recent')).dy));
  });

  testWidgets('says when nothing matches, and clears the search',
      (tester) async {
    await pumpPage(tester);

    await tester.enterText(searchField(), 'zzz');
    await tester.pump();
    expect(find.text('No notes match "zzz"'), findsOneWidget);

    await tester.tap(find.byKey(const Key('homePage_search_clear')));
    await tester.pump();
    expect(find.text('Groceries'), findsOneWidget);
    expect(find.text('Été à Paris'), findsOneWidget);
  });

  testWidgets('back clears the search before leaving', (tester) async {
    await pumpPage(tester);

    await tester.enterText(searchField(), 'milk');
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pump();

    expect(find.text('Été à Paris'), findsOneWidget);
    expect(find.byType(NotesPage), findsOneWidget);
  });

  testWidgets('a note moved to the bin can be restored with Undo',
      (tester) async {
    await pumpPage(tester);

    // The card's InkWell is stacked over its text and takes the gesture.
    await tester.longPress(find.text('Groceries'), warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Move to bin'));
    await tester.pumpAndSettle();

    expect(find.text('Groceries'), findsNothing);
    expect(find.text('"Groceries" moved to the bin'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('Groceries'), findsOneWidget);
    expect(await manager.getAllDeletedNoteInCloud(), isEmpty);
  });

  testWidgets('follows the layout preference, and the toggle saves it',
      (tester) async {
    final saved = <UserPreferences>[];
    await tester.pumpWidget(PreferencesScope(
      preferences: const UserPreferences(notesLayout: NotesLayout.grid),
      onChanged: (preferences) async => saved.add(preferences),
      child: BlocProvider.value(
        value: authBloc,
        child: localizedApp(
          scaffoldMessengerKey: appMessengerKey,
          home: NotesPage(firebaseManager: manager),
        ),
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // In a grid, the toggle offers the list.
    expect(find.byTooltip('List view'), findsOneWidget);
    await tester.tap(find.byTooltip('List view'));
    await tester.pump();

    expect(saved.single.notesLayout, NotesLayout.list);
    expect(find.byTooltip('Grid view'), findsOneWidget);
  });

  group('folders', () {
    // Travel (n1) > Paris > Louvre; Recipes, at the top level.
    setUp(() async {
      await manager.saveFolder(const NoteFolder(id: 'f1', name: 'Travel'));
      await manager.saveFolder(
          const NoteFolder(id: 'f2', name: 'Paris', parentId: 'f1'));
      await manager.saveFolder(
          const NoteFolder(id: 'f3', name: 'Louvre', parentId: 'f2'));
      await manager.saveFolder(const NoteFolder(id: 'r', name: 'Recipes'));
      await manager.moveNoteToFolder(noteId: 'n1', folderId: 'f1');
    });

    /// The open folder, as the router would hold it.
    late ValueNotifier<String?> openFolder;

    Future<void> pumpFolders(WidgetTester tester, {String? folderId}) async {
      openFolder = ValueNotifier(folderId);
      await tester.pumpWidget(BlocProvider.value(
        value: authBloc,
        child: localizedApp(
          scaffoldMessengerKey: appMessengerKey,
          home: ValueListenableBuilder<String?>(
            valueListenable: openFolder,
            builder: (context, id, _) => NotesPage(
              key: ValueKey(id),
              firebaseManager: manager,
              folderId: id,
              onOpenFolder: (id) => openFolder.value = id,
            ),
          ),
        ),
      ));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    Finder tile(String id) => find.byKey(ValueKey('folderTile_$id'));

    Future<void> openMenu(WidgetTester tester, String id) async {
      await tester.longPress(tile(id));
      await tester.pumpAndSettle();
    }

    testWidgets('the top level shows its folders and every note',
        (tester) async {
      await pumpFolders(tester);

      expect(tile('f1'), findsOneWidget);
      expect(tile('r'), findsOneWidget);
      expect(tile('f2'), findsNothing);
      // Travel holds one note.
      expect(find.descendant(of: tile('f1'), matching: find.text('1')),
          findsOneWidget);
      expect(find.text('Été à Paris'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.byKey(const Key('folderBreadcrumb')), findsNothing);
    });

    testWidgets('a folder shows its subfolders and its own notes',
        (tester) async {
      await pumpFolders(tester);

      await tester.tap(tile('f1'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(openFolder.value, 'f1');
      expect(tile('f2'), findsOneWidget);
      expect(tile('r'), findsNothing);
      expect(find.text('Été à Paris'), findsOneWidget);
      expect(find.text('Groceries'), findsNothing);
      expect(find.byKey(const Key('folderBreadcrumb')), findsOneWidget);
    });

    testWidgets('the breadcrumb and back go up the tree', (tester) async {
      await pumpFolders(tester, folderId: 'f3');

      // All notes > Travel > Paris > Louvre.
      expect(find.byKey(const ValueKey('breadcrumb_f1')), findsOneWidget);
      expect(find.byKey(const ValueKey('breadcrumb_f2')), findsOneWidget);
      expect(find.text('No notes in this folder yet.'), findsOneWidget);

      await tester.tap(find.byKey(const Key('folder_back')));
      await tester.pump();
      expect(openFolder.value, 'f2');
      await tester.pump(); // Paris's page gets the folders

      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(openFolder.value, 'f1');
      await tester.pump(); // Travel's page gets the folders

      await tester.tap(find.byTooltip('All notes'));
      await tester.pump();
      expect(openFolder.value, isNull);
    });

    testWidgets('a search looks in every folder', (tester) async {
      await pumpFolders(tester, folderId: 'r');

      await tester.enterText(searchField(), 'ete');
      await tester.pump();

      expect(find.text('Été à Paris'), findsOneWidget);
      expect(find.byKey(const Key('notes_newFolder')), findsNothing);
    });

    testWidgets('a folder is created in the open folder', (tester) async {
      await pumpFolders(tester, folderId: 'f2');

      await tester.tap(find.byKey(const Key('notes_newFolder')));
      await tester.pumpAndSettle();
      await tester.enterText(
          find.byKey(const Key('folderName_textField')), '  Musée ');
      await tester.pump(); // enables Save
      await tester.tap(find.byKey(const Key('folderName_save')));
      await tester.pumpAndSettle();

      final created = (await manager.watchFolders().first)
          .singleWhere((f) => f.name == 'Musée');
      expect(created.parentId, 'f2');
      expect(tile(created.id), findsOneWidget);
    });

    testWidgets('no folder can be created at the fifth level', (tester) async {
      await manager
          .saveFolder(const NoteFolder(id: 'f4', name: 'Wing', parentId: 'f3'));
      await manager
          .saveFolder(const NoteFolder(id: 'f5', name: 'Room', parentId: 'f4'));

      await pumpFolders(tester, folderId: 'f4');
      expect(find.byKey(const Key('notes_newFolder')), findsOneWidget);

      openFolder.value = 'f5';
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('notes_newFolder')), findsNothing);
    });

    testWidgets('a note can be moved to a subfolder, with Undo',
        (tester) async {
      await pumpFolders(tester);

      await tester.longPress(find.text('Groceries'), warnIfMissed: false);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('noteMenu_moveToFolder')));
      await tester.pumpAndSettle();
      // The picker lists every level.
      expect(find.byKey(const ValueKey('folderPicker_f3')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('folderPicker_f2')));
      await tester.pumpAndSettle();

      expect(find.text('"Groceries" moved to Paris'), findsOneWidget);
      expect((await manager.getNoteInCloud(noteId: 'n2'))!.folderId, 'f2');

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect((await manager.getNoteInCloud(noteId: 'n2'))!.folderId, isNull);
    });

    testWidgets('a folder moves, but not into its own subfolders',
        (tester) async {
      await pumpFolders(tester, folderId: 'f1');

      await openMenu(tester, 'f2');
      await tester.tap(find.byKey(const Key('folderMenu_move')));
      await tester.pumpAndSettle();

      // Paris can't go into itself or Louvre.
      await tester.tap(find.byKey(const ValueKey('folderPicker_f3')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('folderPicker_f3')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('folderPicker_r')));
      await tester.pumpAndSettle();

      expect(find.text('"Paris" moved to Recipes'), findsOneWidget);
      final folders = await manager.watchFolders().first;
      expect(folders.firstWhere((f) => f.id == 'f2').parentId, 'r');
      expect(tile('f2'), findsNothing);
    });

    testWidgets('deleting a folder moves what it holds up one level',
        (tester) async {
      await manager.moveNoteToFolder(noteId: 'n2', folderId: 'f2');
      await pumpFolders(tester, folderId: 'f1');

      await openMenu(tester, 'f2');
      await tester.tap(find.byKey(const Key('folderMenu_delete')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('folderDelete_confirm')));
      await tester.pumpAndSettle();

      expect(tile('f2'), findsNothing);
      // Louvre and Groceries are now in Travel.
      expect(tile('f3'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect((await manager.getNoteInCloud(noteId: 'n2'))!.folderId, 'f1');
    });

    testWidgets('a deleted open folder sends back to all notes',
        (tester) async {
      await pumpFolders(tester, folderId: 'r');

      await manager.deleteFolder(folderId: 'r');
      await tester.pump();
      await tester.pump();

      expect(openFolder.value, isNull);
    });
  });
}
