import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:knote/domain/models/note.dart';
import 'package:knote/ui/core/localization/l10n.dart';
import 'package:knote/ui/notes/widgets/note_text.dart';

String _delta(String text) => jsonEncode([
      {'insert': '$text\n'}
    ]);

NoteModel _note(String id, {String? title, String? text}) =>
    NoteModel(id: id, title: title, text: text);

void main() {
  group('notePlainText', () {
    test('extracts the text of a Quill delta', () {
      expect(notePlainText(_delta('Hello world')), 'Hello world');
    });

    test('keeps legacy plain text notes as they are', () {
      expect(notePlainText('Just text'), 'Just text');
    });

    test('is empty for a missing body', () {
      expect(notePlainText(null), '');
      expect(notePlainText(''), '');
    });
  });

  group('searchNotes', () {
    final notes = [
      _note('1', title: 'Été à Paris', text: _delta('Visiter le Louvre')),
      _note('2', title: 'Groceries', text: _delta('Milk, eggs, bread')),
      _note('3', title: null, text: 'Legacy note about EGGS'),
    ];

    List<String> ids(String query) =>
        searchNotes(notes, query).map((n) => n.id as String).toList();

    test('keeps every note for an empty query', () {
      expect(ids(''), ['1', '2', '3']);
      expect(ids('   '), ['1', '2', '3']);
    });

    test('matches the title and the text, ignoring case', () {
      expect(ids('groceries'), ['2']);
      expect(ids('eggs'), ['2', '3']);
    });

    test('ignores accents both ways', () {
      expect(ids('ete'), ['1']);
      expect(ids('été'), ['1']);
      expect(ids('LOUVRE'), ['1']);
    });

    test('needs every word, in any order', () {
      expect(ids('bread milk'), ['2']);
      expect(ids('milk paris'), isEmpty);
    });
  });

  group('groupNotesByMonth', () {
    NoteModel dated(String id, DateTime? modified, [DateTime? created]) =>
        NoteModel(id: id, modificationTime: modified, creationTime: created);

    test('splits notes by month, newest first, undated last', () {
      final groups = groupNotesByMonth([
        dated('a', DateTime(2026, 11, 18)),
        dated('b', DateTime(2026, 11, 2)),
        dated('c', null, DateTime(2026, 9, 2)),
        dated('d', null),
        dated('e', DateTime(2025, 8, 30)),
      ]);

      expect(groups.map((g) => g.month), [
        DateTime(2026, 11),
        DateTime(2026, 9),
        DateTime(2025, 8),
        null,
      ]);
      expect(groups.map((g) => g.notes.map((n) => n.id).join()),
          ['ab', 'c', 'e', 'd']);
    });

    test('is empty without notes', () {
      expect(groupNotesByMonth(const []), isEmpty);
    });
  });

  group('noteMonthLabel', () {
    final now = DateTime(2026, 11, 28);

    setUpAll(() => initializeDateFormatting());

    test('names this month, then months, with the year before this one',
        () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      expect(noteMonthLabel(en, DateTime(2026, 11), now), 'This month');
      expect(noteMonthLabel(en, DateTime(2026, 9), now), 'Sep');
      expect(noteMonthLabel(en, DateTime(2025, 8), now), 'Aug 2025');
      expect(noteMonthLabel(en, null, now), 'No date');
    });

    test('starts French months with a capital', () async {
      final fr = await AppLocalizations.delegate.load(const Locale('fr'));
      expect(noteMonthLabel(fr, DateTime(2026, 11), now), 'Ce mois-ci');
      expect(noteMonthLabel(fr, DateTime(2026, 9), now), 'Sept.');
    });
  });
}
