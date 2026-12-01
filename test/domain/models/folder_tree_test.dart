import 'package:flutter_test/flutter_test.dart';

import 'package:knote/domain/models/folder.dart';
import 'package:knote/domain/models/folder_tree.dart';

NoteFolder _f(String id, [String? parentId, String? name]) =>
    NoteFolder(id: id, name: name ?? id, parentId: parentId);

/// a > b > c > d > e (5 levels), plus x at the top level.
FolderTree _chain() => FolderTree([
      _f('a'),
      _f('b', 'a'),
      _f('c', 'b'),
      _f('d', 'c'),
      _f('e', 'd'),
      _f('x'),
    ]);

void main() {
  group('FolderTree', () {
    test('lists children by name, case-insensitively', () {
      final tree = FolderTree([
        _f('1', null, 'beta'),
        _f('2', null, 'Alpha'),
        _f('3', '2', 'child'),
      ]);

      expect(tree.childrenOf(null).map((f) => f.name), ['Alpha', 'beta']);
      expect(tree.childrenOf('2').single.id, '3');
      expect(tree.childrenOf('3'), isEmpty);
    });

    test('gives the path, depth and descendants of a folder', () {
      final tree = _chain();

      expect(tree.pathTo('c').map((f) => f.id), ['a', 'b', 'c']);
      expect(tree.depthOf('e'), 5);
      expect(tree.depthOf(null), 0);
      expect(tree.descendantsOf('b'), {'c', 'd', 'e'});
      expect(tree.heightOf('c'), 3);
      expect(tree.heightOf('x'), 1);
    });

    test('shows a folder whose parent is missing at the top level', () {
      final tree = FolderTree([_f('a', 'gone')]);

      expect(tree.parentOf('a'), isNull);
      expect(tree.childrenOf(null).single.id, 'a');
    });

    test('breaks a loop instead of hiding its folders', () {
      final tree = FolderTree([_f('a', 'b'), _f('b', 'a'), _f('c', 'a')]);

      // Every folder is reachable from the top level.
      expect(tree.flatten().map((e) => e.folder.id).toSet(), {'a', 'b', 'c'});
      expect(tree.pathTo('c').length, lessThanOrEqualTo(3));
    });

    test('a folder cannot be created past the fifth level', () {
      final tree = _chain();

      expect(tree.canCreateIn(null), isTrue);
      expect(tree.canCreateIn('d'), isTrue);
      expect(tree.canCreateIn('e'), isFalse);
    });

    test('a folder cannot move into itself or one of its subfolders', () {
      final tree = _chain();

      expect(tree.canMove('b', 'b'), isFalse);
      expect(tree.canMove('b', 'd'), isFalse);
      expect(tree.canMove('c', 'a'), isTrue);
      expect(tree.canMove('c', null), isTrue);
      expect(tree.canMove('c', 'unknown'), isFalse);
    });

    test('a folder cannot move where its subfolders would pass 5 levels', () {
      final tree = _chain();

      // c spans 3 levels (c, d, e): under x it would reach level 4.
      expect(tree.canMove('c', 'x'), isTrue);
      // b spans 4 levels: under x it would reach level 5.
      expect(tree.canMove('b', 'x'), isTrue);
      // a spans 5 levels: under x it would reach level 6.
      expect(tree.canMove('a', 'x'), isFalse);
      expect(tree.canMove('x', 'e'), isFalse);
      expect(tree.canMove('x', 'd'), isTrue);
    });

    test('flattens the tree in display order with each level', () {
      final tree = FolderTree([_f('a'), _f('b', 'a'), _f('c')]);

      expect(
        tree.flatten().map((e) => '${e.folder.id}${e.depth}'),
        ['a1', 'b2', 'c1'],
      );
    });
  });
}
