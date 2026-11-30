import 'dart:convert';

import 'package:flutter_quill/flutter_quill.dart';
import 'package:intl/intl.dart';

import 'package:knote/domain/models/note.dart';
import 'package:knote/ui/core/localization/l10n.dart';

/// The plain text of a note body, which is stored as a Quill delta in JSON.
/// Notes written before the rich text editor hold plain text, returned as is.
String notePlainText(String? content) {
  if (content == null || content.isEmpty) return '';
  try {
    // Quill ends every document with a newline.
    return Document.fromJson(jsonDecode(content) as List).toPlainText().trim();
  } catch (_) {
    return content;
  }
}

/// The [notes] whose title or text contain every word of [query], ignoring
/// case and accents ("ete" finds "Été"). An empty query keeps every note.
List<NoteModel> searchNotes(List<NoteModel> notes, String query) {
  final words = _fold(query).split(RegExp(r'\s+'))
    ..removeWhere((w) => w.isEmpty);
  if (words.isEmpty) return notes;
  return notes.where((note) {
    final haystack = _fold('${note.title ?? ''}\n${notePlainText(note.text)}');
    return words.every(haystack.contains);
  }).toList();
}

/// The notes of one month, under a header in the notes list.
class NoteMonthGroup {
  const NoteMonthGroup(this.month, this.notes);

  /// The first day of the month, or null for notes without a date.
  final DateTime? month;
  final List<NoteModel> notes;
}

/// The date a note is listed by: its last change, else its creation.
DateTime? noteListDate(NoteModel note) =>
    note.modificationTime ?? note.creationTime;

/// [notes] split by the month of [noteListDate], in their order (newest
/// first, as the list is sorted). Notes without a date come last.
List<NoteMonthGroup> groupNotesByMonth(List<NoteModel> notes) {
  final groups = <NoteMonthGroup>[];
  final undated = <NoteModel>[];
  for (final note in notes) {
    final date = noteListDate(note);
    if (date == null) {
      undated.add(note);
      continue;
    }
    final month = DateTime(date.year, date.month);
    if (groups.isNotEmpty && groups.last.month == month) {
      groups.last.notes.add(note);
    } else {
      groups.add(NoteMonthGroup(month, [note]));
    }
  }
  if (undated.isNotEmpty) groups.add(NoteMonthGroup(null, undated));
  return groups;
}

/// The header of a month in the notes list: "This month", the short month
/// name in the current year ("Sep"), with the year before ("Sep 2025").
String noteMonthLabel(AppLocalizations l10n, DateTime? month, DateTime now) {
  if (month == null) return l10n.notesUndated;
  if (month.year == now.year && month.month == now.month) {
    return l10n.notesThisMonth;
  }
  final format = month.year == now.year
      ? DateFormat.MMM(l10n.localeName)
      : DateFormat.yMMM(l10n.localeName);
  final label = format.format(month);
  // French months are lowercase ("sept."); a header starts with a capital.
  return label[0].toUpperCase() + label.substring(1);
}

const _accents = {
  'à': 'a',
  'â': 'a',
  'ä': 'a',
  'á': 'a',
  'ã': 'a',
  'å': 'a',
  'ç': 'c',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'î': 'i',
  'ï': 'i',
  'í': 'i',
  'ì': 'i',
  'ñ': 'n',
  'ô': 'o',
  'ö': 'o',
  'ó': 'o',
  'ò': 'o',
  'õ': 'o',
  'ù': 'u',
  'û': 'u',
  'ü': 'u',
  'ú': 'u',
  'ÿ': 'y',
  'ý': 'y',
  'œ': 'oe',
  'æ': 'ae',
};

String _fold(String text) {
  final lower = text.toLowerCase();
  final buffer = StringBuffer();
  for (final char in lower.split('')) {
    buffer.write(_accents[char] ?? char);
  }
  return buffer.toString();
}
