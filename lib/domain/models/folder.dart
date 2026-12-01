import 'package:flutter/foundation.dart';

import 'package:knote/domain/models/document_model.dart';

/// A folder the user files notes in (`users/{uid}/folders/{id}`).
///
/// A note is in one folder at most, through `NoteModel.folderId`. Folders
/// nest through [parentId] (null: at the top level), up to
/// `FolderTree.maxDepth` levels; `FolderTree` reads the hierarchy.
@immutable
class NoteFolder implements DocumentModel {
  const NoteFolder({
    required this.id,
    required this.name,
    this.parentId,
    this.creationTime,
  });

  /// Longest name the rules accept.
  static const maxNameLength = 100;

  final String id;
  final String name;

  /// The folder holding this one, or null at the top level. An id that
  /// matches no folder also means the top level.
  final String? parentId;
  final DateTime? creationTime;

  NoteFolder copyWith({String? name}) => NoteFolder(
        id: id,
        name: name ?? this.name,
        parentId: parentId,
        creationTime: creationTime,
      );

  /// This folder moved into [parentId] (null: the top level).
  NoteFolder movedTo(String? parentId) => NoteFolder(
        id: id,
        name: name,
        parentId: parentId,
        creationTime: creationTime,
      );

  /// Defensive about malformed documents, like the other models.
  static NoteFolder fromMap(Map<String, dynamic> map) {
    final parent = map['parent_id'];
    return NoteFolder(
      id: map['id'] is String ? map['id'] : '',
      name: map['name'] is String ? map['name'] : '',
      parentId: parent is String && parent.isNotEmpty ? parent : null,
      creationTime: _date(map['creation_time']),
    );
  }

  /// A Firestore `Timestamp` (or a `DateTime`, as tests may store), else null.
  static DateTime? _date(Object? value) {
    if (value is DateTime) return value;
    try {
      return (value as dynamic)?.toDate() as DateTime?;
    } on NoSuchMethodError {
      return null;
    }
  }

  @override
  Map<String, dynamic> asMap() => {
        'id': id,
        'name': name,
        'parent_id': parentId,
        'creation_time': creationTime,
      };

  @override
  void toDisplay() => debugPrint('NoteFolder${asMap()}');

  @override
  bool operator ==(Object other) =>
      other is NoteFolder &&
      other.id == id &&
      other.name == name &&
      other.parentId == parentId &&
      other.creationTime == creationTime;

  @override
  int get hashCode => Object.hash(id, name, parentId, creationTime);
}
