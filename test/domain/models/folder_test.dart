import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:knote/domain/models/folder.dart';

void main() {
  group('NoteFolder', () {
    test('asMap and fromMap round-trip', () {
      final created = DateTime(2026, 11, 25);
      final folder = NoteFolder(
          id: 'f1', name: 'Work', parentId: 'f0', creationTime: created);

      expect(NoteFolder.fromMap(folder.asMap()), folder);
    });

    test('a folder without parent_id is at the top level', () {
      expect(NoteFolder.fromMap({'id': 'f1', 'name': 'Work'}).parentId, isNull);
      expect(
          NoteFolder.fromMap({'id': 'f1', 'name': 'W', 'parent_id': 4})
              .parentId,
          isNull);
      expect(
          NoteFolder.fromMap({'id': 'f1', 'name': 'W', 'parent_id': ''})
              .parentId,
          isNull);
    });

    test('movedTo and copyWith keep the other fields', () {
      const folder = NoteFolder(id: 'f1', name: 'Work', parentId: 'p');

      expect(folder.movedTo(null).parentId, isNull);
      expect(folder.movedTo(null).name, 'Work');
      expect(folder.copyWith(name: 'Job').parentId, 'p');
    });

    test('reads a Firestore timestamp', () {
      final created = DateTime(2026, 11, 25);
      final folder = NoteFolder.fromMap({
        'id': 'f1',
        'name': 'Work',
        'creation_time': Timestamp.fromDate(created),
      });

      expect(folder.creationTime, created);
    });

    test('is defensive about malformed documents', () {
      final folder =
          NoteFolder.fromMap({'id': 3, 'name': null, 'creation_time': 'x'});

      expect(folder.id, '');
      expect(folder.name, '');
      expect(folder.creationTime, isNull);
    });
  });
}
