import 'package:flutter/material.dart';

import 'package:knote/data/services/firestore_service.dart';
import 'package:knote/domain/models/folder.dart';
import 'package:knote/domain/models/folder_tree.dart';
import 'package:knote/ui/core/localization/l10n.dart';
import 'package:knote/ui/core/themes/app_colors.dart';
import 'package:knote/ui/core/widgets/app_icons.dart';
import 'package:knote/ui/core/widgets/undo_snack_bar.dart';
import 'package:knote/utils/save_in_background.dart';

/// Height of a folder tile in the grid above the notes.
const folderTileHeight = 88.0;

/// Widest a folder tile gets before another column is added.
const folderTileMaxWidth = 180.0;

/// A folder in the grid above the notes: its icon, how many notes it holds
/// directly, and its name. A tap opens it; a long press (or a right click)
/// opens its menu.
class FolderTile extends StatelessWidget {
  const FolderTile({
    super.key,
    required this.folder,
    required this.noteCount,
    required this.onOpen,
    required this.onMenu,
  });

  final NoteFolder folder;
  final int noteCount;
  final VoidCallback onOpen;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        onLongPress: onMenu,
        onSecondaryTap: onMenu,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppIcon(AppIcons.folder, size: 22, color: colors.accent),
                  const Spacer(),
                  Text(
                    '$noteCount',
                    style: TextStyle(
                        color: colors.text.withValues(alpha: 0.6),
                        fontSize: 13),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                folder.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The tile that creates a folder where the grid is.
class NewFolderTile extends StatelessWidget {
  const NewFolderTile({super.key, required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: Colors.transparent,
      child: InkWell(
        onTap: onCreate,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIcon(AppIcons.folderPlus, size: 22, color: colors.accent),
              const Spacer(),
              Text(
                context.l10n.folderNew,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: colors.text.withValues(alpha: 0.8)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Where the open folder sits: all notes › its parents › the folder. Every
/// part but the last opens that level.
class FolderBreadcrumb extends StatelessWidget {
  const FolderBreadcrumb({
    super.key,
    required this.path,
    required this.onOpen,
  });

  /// From the top level down to the open folder.
  final List<NoteFolder> path;

  /// Opens a folder, or all notes for null.
  final ValueChanged<String?> onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final chevron = AppIcon(AppIcons.chevronRight,
        size: 16, color: colors.text.withValues(alpha: 0.5));
    return Card(
      margin: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          key: const Key('folderBreadcrumb'),
          scrollDirection: Axis.horizontal,
          // The open folder, at the end, stays in view.
          reverse: true,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          // At least as wide as the card, so a short path starts at the left
          // instead of following `reverse` to the right.
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth - 8),
            child: _row(chevron),
          ),
        ),
      ),
    );
  }

  Widget _row(Widget chevron) => Builder(
        builder: (context) => Row(
          children: [
            IconButton(
              tooltip: context.l10n.foldersAllNotes,
              icon: const AppIcon(AppIcons.home, size: 20),
              onPressed: () => onOpen(null),
            ),
            for (final (index, folder) in path.indexed) ...[
              chevron,
              if (index < path.length - 1)
                TextButton(
                  key: ValueKey('breadcrumb_${folder.id}'),
                  onPressed: () => onOpen(folder.id),
                  child: Text(folder.name),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    folder.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
            ],
          ],
        ),
      );
}

/// Asks for a folder name; null when cancelled. [initial] is the current
/// name when renaming.
Future<String?> showFolderNameDialog(BuildContext context, {String? initial}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _FolderNameDialog(initial: initial),
  );
}

class _FolderNameDialog extends StatefulWidget {
  const _FolderNameDialog({this.initial});

  final String? initial;

  @override
  State<_FolderNameDialog> createState() => _FolderNameDialogState();
}

class _FolderNameDialogState extends State<_FolderNameDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  String get _name => _controller.text.trim();

  void _submit() {
    if (_name.isNotEmpty) Navigator.of(context).pop(_name);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.initial == null ? l10n.folderNew : l10n.folderRename),
      content: TextField(
        key: const Key('folderName_textField'),
        controller: _controller,
        autofocus: true,
        maxLength: NoteFolder.maxNameLength,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(hintText: l10n.folderNameHint),
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('folderName_save'),
          onPressed: _name.isEmpty ? null : _submit,
          child: Text(widget.initial == null ? l10n.folderCreate : l10n.save),
        ),
      ],
    );
  }
}

/// Creates a folder in [parentId] (null: the top level) from a name the
/// user types; returns it, or null when cancelled. The write completes in
/// the background.
Future<NoteFolder?> createFolder(
  BuildContext context,
  FirestoreService service, {
  String? parentId,
}) async {
  final l10n = context.l10n;
  final name = await showFolderNameDialog(context);
  if (name == null) return null;
  final folder = service.newFolder(name, parentId: parentId);
  saveInBackground(() => service.saveFolder(folder),
      failureMessage: l10n.folderSaveFailed);
  return folder;
}

/// The rename, move and delete menu of [folder], in [tree]. Calls
/// [onDeleted] once the user confirmed the deletion.
Future<void> showFolderMenu(
  BuildContext context, {
  required FirestoreService service,
  required NoteFolder folder,
  required FolderTree tree,
  VoidCallback? onDeleted,
}) {
  final l10n = context.l10n;
  return showModalBottomSheet<void>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const AppIcon(AppIcons.folder),
              title: Text(folder.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const Divider(),
            ListTile(
              key: const Key('folderMenu_rename'),
              leading: const AppIcon(AppIcons.edit),
              title: Text(l10n.folderRename),
              onTap: () async {
                Navigator.of(sheetContext).pop();
                final name =
                    await showFolderNameDialog(context, initial: folder.name);
                if (name == null || name == folder.name) return;
                saveInBackground(
                    () => service.renameFolder(folderId: folder.id, name: name),
                    failureMessage: l10n.folderSaveFailed);
              },
            ),
            ListTile(
              key: const Key('folderMenu_move'),
              leading: const AppIcon(AppIcons.arrowRightCircle),
              title: Text(l10n.folderMove),
              onTap: () {
                Navigator.of(sheetContext).pop();
                moveFolderToPickedParent(context,
                    service: service, folder: folder, tree: tree);
              },
            ),
            ListTile(
              key: const Key('folderMenu_delete'),
              leading: const AppIcon(AppIcons.trash),
              title: Text(l10n.folderDelete),
              onTap: () async {
                Navigator.of(sheetContext).pop();
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(l10n.folderDelete),
                    content: Text(l10n.folderDeleteBody(folder.name)),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(l10n.cancel),
                      ),
                      FilledButton(
                        key: const Key('folderDelete_confirm'),
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text(l10n.folderDelete),
                      ),
                    ],
                  ),
                );
                if (confirmed != true) return;
                onDeleted?.call();
                final parentId = tree.parentOf(folder.id);
                saveInBackground(
                    () => service.deleteFolder(
                        folderId: folder.id, parentId: parentId),
                    failureMessage: l10n.folderDeleteFailed);
                appMessengerKey.currentState
                  ?..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(
                    behavior: SnackBarBehavior.floating,
                    content: Text(l10n.folderDeleted(folder.name)),
                  ));
              },
            ),
          ],
        ),
      ),
    ),
  );
}

/// What the user picked in a folder list: a folder id (null for none or
/// the top level) and its name.
typedef FolderChoice = ({String? folderId, String? name});

/// Lets the user pick the folder of a note in [currentFolderId]: one of
/// theirs, "No folder" or a new folder at the top level. Null when
/// dismissed.
Future<FolderChoice?> pickFolder(
  BuildContext context, {
  required FirestoreService service,
  required String? currentFolderId,
}) async {
  final picked = await showModalBottomSheet<Object>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _FolderPicker(
      folders: service.watchFolders(),
      title: context.l10n.noteMoveToFolder,
      noneLabel: context.l10n.noteNoFolder,
      currentId: currentFolderId,
      canCreate: true,
    ),
  );
  if (picked == null || !context.mounted) return null;
  if (picked == _FolderPicker.newFolder) {
    final folder = await createFolder(context, service);
    return folder == null ? null : (folderId: folder.id, name: folder.name);
  }
  if (picked == _FolderPicker.none) return (folderId: null, name: null);
  final folder = picked as NoteFolder;
  return (folderId: folder.id, name: folder.name);
}

/// Moves [folder] into the folder the user picks in [tree] (or the top
/// level), with Undo. Places it can't go (itself, its subfolders, too deep)
/// are shown disabled.
Future<void> moveFolderToPickedParent(
  BuildContext context, {
  required FirestoreService service,
  required NoteFolder folder,
  required FolderTree tree,
}) async {
  final l10n = context.l10n;
  final current = tree.parentOf(folder.id);
  final picked = await showModalBottomSheet<Object>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _FolderPicker(
      folders: service.watchFolders(),
      title: l10n.folderMoveTitle(folder.name),
      noneLabel: l10n.folderTopLevel,
      currentId: current,
      isAllowed: (tree, parentId) => tree.canMove(folder.id, parentId),
    ),
  );
  if (picked == null || !context.mounted) return;
  final target = picked == _FolderPicker.none ? null : picked as NoteFolder;
  if (target?.id == current) return;
  saveInBackground(
      () => service.moveFolder(folderId: folder.id, parentId: target?.id),
      failureMessage: l10n.folderMoveFailed);
  showUndoSnackBar(
    target == null
        ? l10n.folderMovedToTop(folder.name)
        : l10n.folderMovedTo(folder.name, target.name),
    onUndo: () => saveInBackground(
        () => service.moveFolder(folderId: folder.id, parentId: current),
        failureMessage: l10n.folderMoveFailed),
  );
}

/// Every folder as a tree (each under its parent, indented), after a first
/// entry for none or the top level. Pops the picked [NoteFolder],
/// [none] or [newFolder].
class _FolderPicker extends StatelessWidget {
  const _FolderPicker({
    required this.folders,
    required this.title,
    required this.noneLabel,
    required this.currentId,
    this.canCreate = false,
    this.isAllowed,
  });

  static const none = 'none';
  static const newFolder = 'newFolder';

  final Stream<List<NoteFolder>> folders;
  final String title;
  final String noneLabel;
  final String? currentId;
  final bool canCreate;

  /// Whether the folder (null: the first entry) can be picked; all can when
  /// null.
  final bool Function(FolderTree tree, String? folderId)? isAllowed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = AppColors.of(context).text;
    Widget? check(bool selected) =>
        selected ? AppIcon(AppIcons.check, color: accent) : null;
    return SafeArea(
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.7),
        child: StreamBuilder<List<NoteFolder>>(
          stream: folders,
          builder: (context, snapshot) {
            final tree = FolderTree(snapshot.data ?? const <NoteFolder>[]);
            final known = tree.contains(currentId);
            bool allowed(String? id) => isAllowed?.call(tree, id) ?? true;
            return ListView(
              shrinkWrap: true,
              children: [
                ListTile(
                  title: Text(title,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                const Divider(),
                ListTile(
                  key: const Key('folderPicker_none'),
                  leading: const AppIcon(AppIcons.notes),
                  title: Text(noneLabel),
                  trailing: check(currentId == null || !known),
                  enabled: allowed(null),
                  onTap: () => Navigator.of(context).pop(none),
                ),
                for (final (:folder, :depth) in tree.flatten())
                  ListTile(
                    key: ValueKey('folderPicker_${folder.id}'),
                    contentPadding: EdgeInsetsDirectional.only(
                        start: 16.0 * depth, end: 16),
                    leading: const AppIcon(AppIcons.folder),
                    title: Text(folder.name,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: check(folder.id == currentId),
                    enabled: allowed(folder.id),
                    onTap: () => Navigator.of(context).pop(folder),
                  ),
                if (canCreate)
                  ListTile(
                    key: const Key('folderPicker_new'),
                    leading: const AppIcon(AppIcons.folderPlus),
                    title: Text(l10n.folderNew),
                    onTap: () => Navigator.of(context).pop(newFolder),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Moves the note [noteId] to the folder the user picks, with Undo.
/// Returns the new folder id (null for none), or [currentFolderId] when the
/// user cancelled or kept the same folder.
Future<String?> moveNoteToPickedFolder(
  BuildContext context, {
  required FirestoreService service,
  required String noteId,
  required String title,
  required String? currentFolderId,
  bool saveNow = true,
}) async {
  final l10n = context.l10n;
  final choice = await pickFolder(context,
      service: service, currentFolderId: currentFolderId);
  if (choice == null || choice.folderId == currentFolderId) {
    return currentFolderId;
  }
  if (saveNow) {
    saveInBackground(
        () =>
            service.moveNoteToFolder(noteId: noteId, folderId: choice.folderId),
        failureMessage: l10n.noteMoveFailed);
    showUndoSnackBar(
      choice.folderId == null
          ? l10n.noteRemovedFromFolder(title)
          : l10n.noteMovedToFolder(title, choice.name!),
      onUndo: () => saveInBackground(
          () => service.moveNoteToFolder(
              noteId: noteId, folderId: currentFolderId),
          failureMessage: l10n.noteMoveFailed),
    );
  }
  return choice.folderId;
}
