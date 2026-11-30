import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:utils_component/utils_component.dart';

import 'package:knote/config/assets.dart';
import 'package:knote/data/services/firestore_service.dart';
import 'package:knote/domain/models/folder.dart';
import 'package:knote/domain/models/note.dart';
import 'package:knote/domain/models/user_preferences.dart';
import 'package:knote/ui/auth/bloc/authentication_bloc.dart';
import 'package:knote/ui/core/localization/l10n.dart';
import 'package:knote/ui/core/preferences_scope.dart';
import 'package:knote/ui/core/themes/app_colors.dart';
import 'package:knote/ui/core/themes/app_theme.dart';
import 'package:knote/ui/core/themes/styles.dart';
import 'package:knote/ui/core/widgets/app_icons.dart';
import 'package:knote/ui/core/widgets/responsive.dart';
import 'package:knote/ui/core/widgets/undo_snack_bar.dart';
import 'package:knote/ui/notes/widgets/note_card.dart';
import 'package:knote/ui/notes/widgets/note_editor_page.dart';
import 'package:knote/ui/notes/widgets/note_folders.dart';
import 'package:knote/ui/notes/widgets/note_text.dart';
import 'package:knote/utils/save_in_background.dart';

class NotesPage extends StatefulWidget {
  static const routeName = "home";

  /// Defaults to the signed-in user's [FirestoreService]; tests pass a fake.
  final FirestoreService? firebaseManager;

  const NotesPage({super.key, this.firebaseManager});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> with TickerProviderStateMixin {
  late AnimationController _animCtrl;

  /// The layout chosen here, shown at once while the preference is saved
  /// (and kept when nothing stores preferences, e.g. in widget tests).
  NotesLayout? _layout;

  /// Whether notes are shown as a grid (as many columns as fit, two at
  /// least) rather than a list.
  bool get multiple =>
      (_layout ?? PreferencesScope.of(context).notesLayout) == NotesLayout.grid;
  late final FirestoreService _firebaseManager;
  late final Stream<List<NoteModel>> _notes;
  late final Stream<List<NoteFolder>> _folders;

  /// The folder whose notes are shown, or null for all notes.
  String? _folderId;

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  String get _query => _searchController.text.trim();

  /// Narrowest a card of the grid gets before a column is dropped.
  static const _minGridCardWidth = 220.0;

  void _clearSearch() {
    _searchController.clear();
    _searchFocus.unfocus();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    _firebaseManager = widget.firebaseManager ??
        FirestoreService.user(
            BlocProvider.of<AuthenticationBloc>(context).state.user);
    _notes = _firebaseManager.watchNotes();
    _folders = _firebaseManager.watchFolders();

    _animCtrl = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this);
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // While searching, back clears the search instead of leaving the app.
    return PopScope(
      canPop: _query.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _clearSearch();
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          // The app name sits at the start, as in other note apps.
          centerTitle: false,
          leading: AppIcon(
            AppIcons.home,
            color: AppColors.of(context).text,
          ),
          title: const Text(
            'KNOTE',
            style: TextStyle(
              fontSize: 22,
              color: StyleAppTheme.darkText,
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: [
            IconButton(
              tooltip: multiple
                  ? context.l10n.notesListView
                  : context.l10n.notesGridView,
              icon: AppIcon(
                multiple ? AppIcons.grid : AppIcons.list,
                color: AppColors.of(context).text,
              ),
              onPressed: () {
                final layout = multiple ? NotesLayout.list : NotesLayout.grid;
                setState(() => _layout = layout);
                PreferencesScope.update(context,
                    PreferencesScope.of(context).copyWith(notesLayout: layout));
              },
            ),
          ],
          bottom: PreferredSize(
            preferredSize: AppBar().preferredSize,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CenteredContent(
                  child: Card(
                child: Row(
                  children: [
                    IconButton(
                      tooltip: context.l10n.notesSearch,
                      icon: const AppIcon(AppIcons.search),
                      onPressed: _searchFocus.requestFocus,
                    ),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        focusNode: _searchFocus,
                        key: const Key('homePage_search_textField'),
                        textInputAction: TextInputAction.search,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration.collapsed(
                            hintText: context.l10n.notesSearchHint),
                      ),
                    ),
                    if (_query.isNotEmpty)
                      IconButton(
                        key: const Key('homePage_search_clear'),
                        tooltip: context.l10n.notesClearSearch,
                        icon: const AppIcon(AppIcons.close),
                        onPressed: _clearSearch,
                      ),
                  ],
                ),
              )),
            ),
          ),
        ),
        floatingActionButton: BooleanBuilder(
          condition: () {
            return BlocProvider.of<AuthenticationBloc>(context)
                .state
                .isAuthenticated;
          },
          ifTrue: FloatingActionButton(
            tooltip: context.l10n.notesNew,
            child: const AppIcon(AppIcons.add),
            // A note written while a folder is shown goes in that folder.
            onPressed: () => GoRouter.of(context).pushNamed(
              NoteEditorPage.routeName,
              queryParameters: {
                if (_folderId != null) NoteEditorPage.folderParam: _folderId!,
              },
            ),
          ),
          ifFalse: const SizedBox.shrink(),
        ),
        body: StreamBuilder<List<NoteFolder>>(
          stream: _folders,
          builder: (context, snapshot) {
            final folders = snapshot.data ?? const <NoteFolder>[];
            // A folder deleted (here or on another device) shows all notes.
            final folderId =
                folders.any((f) => f.id == _folderId) ? _folderId : null;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: FolderBar(
                    folders: folders,
                    selectedId: folderId,
                    onSelected: (id) => setState(() => _folderId = id),
                    onCreate: () async {
                      final folder =
                          await createFolder(context, _firebaseManager);
                      if (folder != null && mounted) {
                        setState(() => _folderId = folder.id);
                      }
                    },
                    onFolderMenu: (folder) => showFolderMenu(
                      context,
                      service: _firebaseManager,
                      folder: folder,
                      onDeleted: () {
                        if (_folderId == folder.id) {
                          setState(() => _folderId = null);
                        }
                      },
                    ),
                  ),
                ),
                Expanded(child: _buildNoteList(folderId)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNoteList(String? folderId) {
    return StreamBuilder<List<NoteModel>>(
      stream: _notes,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _Message(
            icon: AppIcons.warning,
            text: context.l10n.notesLoadError,
          );
        }
        if (!snapshot.hasData) return const CircularProgressMultiBar();

        final allNotes = snapshot.data!;
        if (allNotes.isEmpty) {
          return _Message(
            icon: AppIcons.newNote,
            text: context.l10n.notesEmpty,
          );
        }
        final inFolder = folderId == null
            ? allNotes
            : allNotes.where((note) => note.folderId == folderId).toList();
        if (inFolder.isEmpty) {
          return _Message(
            icon: AppIcons.folder,
            text: context.l10n.folderEmpty,
          );
        }
        final data = searchNotes(inFolder, _query);
        if (data.isEmpty) {
          return _Message(
            icon: AppIcons.search,
            text: context.l10n.notesNoMatch(_query),
          );
        }
        return LayoutBuilder(builder: (context, constraints) {
          // The list is one readable column; the grid fills the window with
          // as many columns as fit, two at least (a phone in portrait).
          final padding = centeredPadding(
            constraints.maxWidth,
            maxWidth: multiple ? ContentWidths.wide : ContentWidths.reading,
            gutter: 12,
            bottom: fabClearance,
          );
          final columns = multiple
              ? math.max(
                  2,
                  (constraints.maxWidth - padding.horizontal) ~/
                      _minGridCardWidth)
              : 1;
          final now = DateTime.now();
          final count = data.length;
          var index = 0;
          // One header and grid per month, newest first.
          return CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            slivers: [
              for (final group in groupNotesByMonth(data)) ...[
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                      padding.left + 4, 16, padding.right, 8),
                  sliver: SliverToBoxAdapter(
                    child: Semantics(
                      header: true,
                      child: Text(
                        noteMonthLabel(context.l10n, group.month, now),
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding:
                      EdgeInsets.only(left: padding.left, right: padding.right),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: 4.0,
                      crossAxisSpacing: 4.0,
                      mainAxisExtent: multiple ? 132 : 116,
                    ),
                    delegate: SliverChildListDelegate([
                      for (final note in group.notes)
                        _buildNoteTile(note, index++, count),
                    ]),
                  ),
                ),
              ],
              SliverPadding(padding: EdgeInsets.only(bottom: padding.bottom)),
            ],
          );
        });
      },
    );
  }

  Widget _buildNoteTile(NoteModel note, int index, int count) {
    final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animCtrl,
        curve: Interval(
          (1 / count) * index,
          1.0,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );
    _animCtrl.forward();
    return HomeListView(
      key: ValueKey(note.id),
      changeRatio: multiple,
      animation: animation,
      animationController: _animCtrl,
      listData: NoteCard(
        color: Color(note.colorValue),
        changeInList: !multiple,
        note: note,
      ),
      onLongPress: () => showModalBottomSheet(
        context: context,
        builder: (context) => _buildBottomMenu(note),
      ),
      onTap: () => GoRouter.of(context).pushNamed(
        NoteEditorPage.routeName,
        extra: note,
      ),
    );
  }

  Widget _buildBottomMenu(NoteModel note) {
    final l10n = context.l10n;
    final title = note.title?.isNotEmpty == true ? note.title! : l10n.untitled;
    // Scrolls rather than overflowing on small screens.
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Image.asset(
              AppAssets.logo_1,
              height: 30,
            ),
            title: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          const Divider(),
          ListTile(
            key: const Key('noteMenu_moveToFolder'),
            leading: AppIcon(
              AppIcons.folder,
              color: Theme.of(context).iconTheme.color,
            ),
            title: Text(l10n.noteMoveToFolder),
            onTap: () {
              Navigator.of(context).pop();
              moveNoteToPickedFolder(
                context,
                service: _firebaseManager,
                noteId: note.id,
                title: title,
                currentFolderId: note.folderId,
              );
            },
          ),
          ListTile(
            leading: AppIcon(
              AppIcons.archive,
              color: Theme.of(context).iconTheme.color,
            ),
            title: Text(l10n.noteArchive),
            onTap: () {
              saveInBackground(
                  () => _firebaseManager.archiveNote(
                      noteId: note.id, archived: true),
                  failureMessage: l10n.noteArchiveFailed);
              Navigator.of(context).pop();
              showUndoSnackBar(
                l10n.noteArchived(title),
                onUndo: () => saveInBackground(
                    () => _firebaseManager.archiveNote(
                        noteId: note.id, archived: false),
                    failureMessage: l10n.noteUnarchiveFailed),
              );
            },
          ),
          ListTile(
              leading: AppIcon(
                AppIcons.trash,
                color: Theme.of(context).iconTheme.color,
              ),
              title: Text(l10n.noteMoveToBin),
              onTap: () {
                saveInBackground(
                    () => _firebaseManager.deleteNote(noteId: note.id),
                    failureMessage: l10n.noteMoveToBinFailed);
                Navigator.of(context).pop();
                showUndoSnackBar(
                  l10n.noteMovedToBin(title),
                  onUndo: () => saveInBackground(
                      () =>
                          _firebaseManager.restoreDeletedNote(noteId: note.id),
                      failureMessage: l10n.noteRestoreFailed),
                );
              }),
        ],
      ),
    );
  }
}

class HomeListView extends StatelessWidget {
  const HomeListView(
      {super.key,
      required this.listData,
      this.onTap,
      this.changeRatio = false,
      this.onLongPress,
      required this.animationController,
      required this.animation});

  final dynamic listData;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final AnimationController animationController;
  final Animation<double> animation;
  final bool changeRatio;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: animation,
          child: Transform(
            transform: Matrix4.translationValues(
                0.0, 30 * (1.0 - animation.value), 0.0),
            child: AspectRatio(
              aspectRatio: changeRatio ? 1 / 3 : 1.5,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppTheme.surfaceRadius),
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: <Widget>[
                    /*Image.asset(
                      listData.imagePath,
                      fit: BoxFit.cover,
                    ),*/
                    listData,
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        splashColor: Colors.grey.withValues(alpha: 0.2),
                        borderRadius:
                            BorderRadius.circular(AppTheme.surfaceRadius),
                        onTap: onTap,
                        onLongPress: onLongPress,
                        // With a mouse, a right click opens the same menu.
                        onSecondaryTap: onLongPress,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A centered icon and sentence for empty, no-result and error states.
class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text});

  final AppIcons icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(icon,
                size: 80,
                color: AppColors.of(context).text.withValues(alpha: 0.54)),
            const SizedBox(height: 12.0),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
