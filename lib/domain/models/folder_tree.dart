import 'package:knote/domain/models/folder.dart';

/// The user's folders as a tree, read from their `parentId`.
///
/// The rules cannot check the hierarchy (that would take a read per
/// ancestor), so the tree is defensive: a folder whose parent is missing
/// (deleted on another device) or that is part of a loop is shown at the top
/// level. Nothing here writes; the UI uses it to show folders and to refuse
/// moves that would loop or nest deeper than [maxDepth].
class FolderTree {
  FolderTree(Iterable<NoteFolder> folders)
      : _byId = {
          for (final folder in folders)
            if (folder.id.isNotEmpty) folder.id: folder,
        } {
    for (final folder in _byId.values) {
      _parents[folder.id] = _resolveParent(folder);
    }
    for (final folder in _byId.values) {
      (_children[_parents[folder.id]] ??= []).add(folder);
    }
    for (final list in _children.values) {
      list.sort(_byName);
    }
  }

  /// Most levels of folders: a folder at the top level is at depth 1.
  static const maxDepth = 5;

  final Map<String, NoteFolder> _byId;

  /// Each folder's parent as shown: null for the top level.
  final Map<String, String?> _parents = {};
  final Map<String?, List<NoteFolder>> _children = {};

  static int _byName(NoteFolder a, NoteFolder b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());

  /// [folder]'s parent, or null when it is missing or the chain of parents
  /// loops back.
  String? _resolveParent(NoteFolder folder) {
    final parent = folder.parentId;
    if (parent == null || !_byId.containsKey(parent)) return null;
    final seen = {folder.id};
    String? current = parent;
    while (current != null) {
      if (!seen.add(current)) return null; // A loop.
      final next = _byId[current]?.parentId;
      current = next != null && _byId.containsKey(next) ? next : null;
    }
    return parent;
  }

  bool get isEmpty => _byId.isEmpty;

  bool contains(String? id) => id != null && _byId.containsKey(id);

  NoteFolder? operator [](String? id) => id == null ? null : _byId[id];

  /// The parent of the folder [id] as shown, null at the top level.
  String? parentOf(String id) => _parents[id];

  /// The folders directly in [parentId] (null: the top level), by name.
  List<NoteFolder> childrenOf(String? parentId) =>
      List.unmodifiable(_children[parentId] ?? const <NoteFolder>[]);

  /// The folders from the top level down to [id], [id] included; empty for
  /// an unknown id.
  List<NoteFolder> pathTo(String? id) {
    final path = <NoteFolder>[];
    var current = this[id];
    while (current != null) {
      path.insert(0, current);
      current = this[_parents[current.id]];
    }
    return path;
  }

  /// The level of [id]: 1 at the top level, 0 for none (the top level
  /// itself).
  int depthOf(String? id) => pathTo(id).length;

  /// The ids of the folders inside [id], at any level.
  Set<String> descendantsOf(String id) {
    final result = <String>{};
    final pending = [id];
    while (pending.isNotEmpty) {
      for (final child in childrenOf(pending.removeLast())) {
        if (result.add(child.id)) pending.add(child.id);
      }
    }
    return result;
  }

  /// The levels [id] spans with its subfolders: 1 for a folder without any.
  int heightOf(String id) {
    final children = childrenOf(id);
    if (children.isEmpty) return 1;
    return 1 +
        children.map((child) => heightOf(child.id)).reduce(
              (a, b) => a > b ? a : b,
            );
  }

  /// Whether a new folder can be created in [parentId] (null: the top
  /// level) without going past [maxDepth].
  bool canCreateIn(String? parentId) => depthOf(parentId) < maxDepth;

  /// Whether the folder [id] can move into [parentId] (null: the top level):
  /// not into itself or one of its subfolders, and not deeper than
  /// [maxDepth] with its subfolders.
  bool canMove(String id, String? parentId) {
    if (parentId != null) {
      if (parentId == id || descendantsOf(id).contains(parentId)) return false;
      if (!contains(parentId)) return false;
    }
    return depthOf(parentId) + heightOf(id) <= maxDepth;
  }

  /// Every folder, each followed by its subfolders, with its level (1 at the
  /// top level): the order of a "Move to" list.
  List<({NoteFolder folder, int depth})> flatten() {
    final result = <({NoteFolder folder, int depth})>[];
    void visit(String? parentId, int depth) {
      for (final child in childrenOf(parentId)) {
        result.add((folder: child, depth: depth));
        visit(child.id, depth + 1);
      }
    }

    visit(null, 1);
    return result;
  }
}
