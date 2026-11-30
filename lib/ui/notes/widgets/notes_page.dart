import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:utils_component/utils_component.dart';

import 'package:knote/config/assets.dart';
import 'package:knote/data/services/firestore_service.dart';
import 'package:knote/domain/models/folder.dart';
import 'package:knote/domain/models/folder_tree.dart';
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

  /// The route of a folder: `/home/folder/:folderId`.
  static const folderRouteName = "folder";
  static const folderIdParam = "folderId";

  /// Defaults to the signed-in user's [FirestoreService]; tests pass a fake.
  final FirestoreService? firebaseManager;

  /// The open folder: its subfolders and the notes directly in it. Null for
  /// the top level, which shows the top-level folders and every note.
  final String? folderId;

  /// Opens a folder (null: the top level). Defaults to the folder route;
  /// tests without a router pass their own.
  final ValueChanged<String?>? onOpenFolder;

  const NotesPage({
    super.key,
    this.firebaseManager,
    this.folderId,
    this.onOpenFolder,
  });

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

  String? get _folderId => widget.folderId;

  /// The folders as last emitted, for the back button and the app bar.
  FolderTree _tree = FolderTree(const []);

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

  void _openFolder(String? id) {
    if (widget.onOpenFolder != null) return widget.onOpenFolder!(id);
    final router = GoRouter.of(context);
    if (id == null) {
      router.goNamed(NotesPage.routeName);
    } else {
      router.goNamed(NotesPage.folderRouteName,
          pathParameters: {NotesPage.folderIdParam: id});
    }
  }

  /// Back leaves a folder for its parent, whatever led to it.
  void _openParent() =>
      _openFolder(_folderId == null || !_tree.contains(_folderId)
          ? null
          : _tree.parentOf(_folderId!));

  @override
  void dispose() {
    _animCtrl.dispose();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // While searching, back clears the search instead of leaving the app;
    // in a folder, it goes up one level.
    return PopScope(
      canPop: _query.isEmpty && _folderId == null,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_query.isNotEmpty) {
          _clearSearch();
        } else {
          _openParent();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          // The app name sits at the start, as in other note apps.
          centerTitle: false,
          leading: _folderId == null
              ? AppIcon(
                  AppIcons.home,
                  color: AppColors.of(context).text,
                )
              : IconButton(
                  key: const Key('folder_back'),
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  icon: const AppIcon(AppIcons.back),
                  onPressed: _openParent,
                ),
          title: Text(
            _folderId == null ? 'KNOTE' : (_tree[_folderId]?.name ?? ''),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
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
            final tree = FolderTree(snapshot.data ?? const <NoteFolder>[]);
            if (snapshot.hasData) {
              final known = _tree.contains(_folderId);
              _tree = tree;
              // The app bar shows the folder's name once it is known.
              if (!known && tree.contains(_folderId)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) setState(() {});
                });
              }
              // The folder was deleted (here or on another device).
              if (_folderId != null && !tree.contains(_folderId)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) _openFolder(null);
                });
              }
            }
            return _buildNoteList(tree);
          },
        ),
      ),
    );
  }

  Widget _buildNoteList(FolderTree tree) {
    return StreamBuilder<List<NoteModel>>(
      stream: _notes,
      builder: (context, snapshot) {
        final l10n = context.l10n;
        final allNotes = snapshot.data;
        final searching = _query.isNotEmpty;

        // A search looks in every note, whatever folder is open.
        final List<NoteModel>? notes = allNotes == null
            ? null
            : searching
                ? searchNotes(allNotes, _query)
                : _folderId == null
                    ? allNotes
                    : allNotes.where((n) => n.folderId == _folderId).toList();

        Widget? message;
        if (snapshot.hasError) {
          message = _Message(icon: AppIcons.warning, text: l10n.notesLoadError);
        } else if (notes == null) {
          message = const CircularProgressMultiBar();
        } else if (notes.isEmpty) {
          message = searching
              ? _Message(icon: AppIcons.search, text: l10n.notesNoMatch(_query))
              : _folderId != null
                  ? _Message(icon: AppIcons.folder, text: l10n.folderEmpty)
                  : _Message(icon: AppIcons.newNote, text: l10n.notesEmpty);
        }

        final noteCounts = <String, int>{};
        for (final note in allNotes ?? const <NoteModel>[]) {
          final id = note.folderId;
          if (id != null) noteCounts[id] = (noteCounts[id] ?? 0) + 1;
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
          final sides =
              EdgeInsets.only(left: padding.left, right: padding.right);
          final now = DateTime.now();
          final count = notes?.length ?? 0;
          var index = 0;
          return CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            slivers: [
              if (!searching) ..._buildFolderSlivers(tree, noteCounts, sides),
              if (message != null)
                SliverFillRemaining(hasScrollBody: false, child: message)
              else ...[
                // One header and grid per month, newest first.
                for (final group in groupNotesByMonth(notes!)) ...[
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                        padding.left + 4, 16, padding.right, 8),
                    sliver: SliverToBoxAdapter(
                      child: Semantics(
                        header: true,
                        child: Text(
                          noteMonthLabel(l10n, group.month, now),
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: sides,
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
            ],
          );
        });
      },
    );
  }

  /// The breadcrumb (in a folder) and the grid of the open level's folders,
  /// ending with a tile to create one there.
  List<Widget> _buildFolderSlivers(
    FolderTree tree,
    Map<String, int> noteCounts,
    EdgeInsets sides,
  ) {
    final children = tree.childrenOf(_folderId);
    final canCreate = tree.canCreateIn(_folderId);
    return [
      if (_folderId != null && tree.contains(_folderId))
        SliverPadding(
          padding: sides.copyWith(top: 8),
          sliver: SliverToBoxAdapter(
            child: FolderBreadcrumb(
              path: tree.pathTo(_folderId),
              onOpen: _openFolder,
            ),
          ),
        ),
      if (children.isNotEmpty || canCreate)
        SliverPadding(
          padding: sides.copyWith(top: 8),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: folderTileMaxWidth,
              mainAxisExtent: folderTileHeight,
              mainAxisSpacing: 8.0,
              crossAxisSpacing: 8.0,
            ),
            delegate: SliverChildListDelegate([
              for (final folder in children)
                FolderTile(
                  key: ValueKey('folderTile_${folder.id}'),
                  folder: folder,
                  noteCount: noteCounts[folder.id] ?? 0,
                  onOpen: () => _openFolder(folder.id),
                  onMenu: () => showFolderMenu(
                    context,
                    service: _firebaseManager,
                    folder: folder,
                    tree: tree,
                  ),
                ),
              if (canCreate)
                NewFolderTile(
                  key: const Key('notes_newFolder'),
                  onCreate: () => createFolder(context, _firebaseManager,
                      parentId: _folderId),
                ),
            ]),
          ),
        ),
    ];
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
