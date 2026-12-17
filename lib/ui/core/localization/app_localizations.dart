import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitled;

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleHint;

  /// No description provided for @navNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get navNotes;

  /// No description provided for @navTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get navTasks;

  /// No description provided for @navYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get navYou;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile & settings'**
  String get navProfile;

  /// No description provided for @notesGridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get notesGridView;

  /// No description provided for @notesListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get notesListView;

  /// No description provided for @notesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get notesSearch;

  /// No description provided for @notesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get notesSearchHint;

  /// No description provided for @notesClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get notesClearSearch;

  /// No description provided for @notesNew.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get notesNew;

  /// No description provided for @notesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your notes couldn\'t be loaded'**
  String get notesLoadError;

  /// No description provided for @notesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notes yet. Tap + to write one.'**
  String get notesEmpty;

  /// No description provided for @notesThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get notesThisMonth;

  /// No description provided for @notesUndated.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get notesUndated;

  /// No description provided for @notesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No notes match \"{query}\"'**
  String notesNoMatch(String query);

  /// No description provided for @noteArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get noteArchive;

  /// No description provided for @noteMoveToBin.
  ///
  /// In en, this message translates to:
  /// **'Move to bin'**
  String get noteMoveToBin;

  /// No description provided for @noteArchived.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" archived'**
  String noteArchived(String title);

  /// No description provided for @noteMovedToBin.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" moved to the bin'**
  String noteMovedToBin(String title);

  /// No description provided for @noteArchiveFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be archived'**
  String get noteArchiveFailed;

  /// No description provided for @noteUnarchiveFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be unarchived'**
  String get noteUnarchiveFailed;

  /// No description provided for @noteMoveToBinFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be moved to the bin'**
  String get noteMoveToBinFailed;

  /// No description provided for @noteRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be restored'**
  String get noteRestoreFailed;

  /// No description provided for @noteSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be saved'**
  String get noteSaveFailed;

  /// No description provided for @noteColorSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The note color couldn\'t be saved'**
  String get noteColorSaveFailed;

  /// No description provided for @noteDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be deleted'**
  String get noteDeleteFailed;

  /// No description provided for @editorDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get editorDone;

  /// No description provided for @editorColor.
  ///
  /// In en, this message translates to:
  /// **'Note color'**
  String get editorColor;

  /// No description provided for @editorColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Change the note color'**
  String get editorColorTitle;

  /// No description provided for @editorReadMode.
  ///
  /// In en, this message translates to:
  /// **'Reading mode'**
  String get editorReadMode;

  /// No description provided for @editorEditMode.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editorEditMode;

  /// No description provided for @editorInsert.
  ///
  /// In en, this message translates to:
  /// **'Insert'**
  String get editorInsert;

  /// No description provided for @editorChecklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get editorChecklist;

  /// No description provided for @editorTextStyle.
  ///
  /// In en, this message translates to:
  /// **'Text style'**
  String get editorTextStyle;

  /// No description provided for @editorBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get editorBold;

  /// No description provided for @editorItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get editorItalic;

  /// No description provided for @editorUnderline.
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get editorUnderline;

  /// No description provided for @editorStrikethrough.
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get editorStrikethrough;

  /// No description provided for @editorParagraph.
  ///
  /// In en, this message translates to:
  /// **'Lists and quote'**
  String get editorParagraph;

  /// No description provided for @editorBulletedList.
  ///
  /// In en, this message translates to:
  /// **'Bulleted list'**
  String get editorBulletedList;

  /// No description provided for @editorNumberedList.
  ///
  /// In en, this message translates to:
  /// **'Numbered list'**
  String get editorNumberedList;

  /// No description provided for @editorQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get editorQuote;

  /// No description provided for @editorParagraphStyle.
  ///
  /// In en, this message translates to:
  /// **'Paragraph style'**
  String get editorParagraphStyle;

  /// No description provided for @editorStyleBody.
  ///
  /// In en, this message translates to:
  /// **'Body text'**
  String get editorStyleBody;

  /// No description provided for @editorStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get editorStyleTitle;

  /// No description provided for @editorStyleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get editorStyleSubtitle;

  /// No description provided for @editorStyleHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get editorStyleHeading;

  /// No description provided for @editorFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get editorFontSize;

  /// No description provided for @editorRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get editorRedo;

  /// No description provided for @editorDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get editorDateTime;

  /// No description provided for @editorPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Start writing'**
  String get editorPlaceholder;

  /// No description provided for @binTitle.
  ///
  /// In en, this message translates to:
  /// **'Bin'**
  String get binTitle;

  /// No description provided for @binLoadError.
  ///
  /// In en, this message translates to:
  /// **'The bin couldn\'t be loaded'**
  String get binLoadError;

  /// No description provided for @binEmpty.
  ///
  /// In en, this message translates to:
  /// **'The bin is empty'**
  String get binEmpty;

  /// No description provided for @binDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Restore this note, or delete it forever? Deleting it forever can\'t be undone.'**
  String get binDialogContent;

  /// No description provided for @binDeleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get binDeleteForever;

  /// No description provided for @binRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get binRestore;

  /// No description provided for @archiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archived notes'**
  String get archiveTitle;

  /// No description provided for @archiveLoadError.
  ///
  /// In en, this message translates to:
  /// **'Archived notes couldn\'t be loaded'**
  String get archiveLoadError;

  /// No description provided for @archiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'No archived notes'**
  String get archiveEmpty;

  /// No description provided for @tasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasksTitle;

  /// No description provided for @tasksLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your tasks couldn\'t be loaded'**
  String get tasksLoadError;

  /// No description provided for @tasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Tap + to add one.'**
  String get tasksEmpty;

  /// No description provided for @tasksActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tasksActive;

  /// No description provided for @tasksCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed {count}'**
  String tasksCompleted(int count);

  /// No description provided for @tasksNew.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get tasksNew;

  /// No description provided for @taskDeleted.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" deleted'**
  String taskDeleted(String title);

  /// No description provided for @taskDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'The task couldn\'t be deleted'**
  String get taskDeleteFailed;

  /// No description provided for @taskRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'The task couldn\'t be restored'**
  String get taskRestoreFailed;

  /// No description provided for @taskUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'The task couldn\'t be updated'**
  String get taskUpdateFailed;

  /// No description provided for @taskSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The task couldn\'t be saved'**
  String get taskSaveFailed;

  /// No description provided for @taskSaveFailedNamed.
  ///
  /// In en, this message translates to:
  /// **'The task \"{title}\" couldn\'t be saved'**
  String taskSaveFailedNamed(String title);

  /// No description provided for @taskQuickAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save this task. Tap ↑ to try again.'**
  String get taskQuickAddFailed;

  /// No description provided for @taskMarkCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get taskMarkCompleted;

  /// No description provided for @taskMarkNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as not completed'**
  String get taskMarkNotCompleted;

  /// No description provided for @taskMarkImportant.
  ///
  /// In en, this message translates to:
  /// **'Mark as important'**
  String get taskMarkImportant;

  /// No description provided for @taskRemoveImportance.
  ///
  /// In en, this message translates to:
  /// **'Remove importance'**
  String get taskRemoveImportance;

  /// No description provided for @dateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dateToday;

  /// No description provided for @dateTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get dateTomorrow;

  /// No description provided for @dateYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dateYesterday;

  /// No description provided for @dueToday.
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get dueToday;

  /// No description provided for @dueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Due Tomorrow'**
  String get dueTomorrow;

  /// No description provided for @dueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String dueOn(String date);

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add a task'**
  String get quickAddHint;

  /// No description provided for @quickAddSubmit.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get quickAddSubmit;

  /// No description provided for @setDueDate.
  ///
  /// In en, this message translates to:
  /// **'Set due date'**
  String get setDueDate;

  /// No description provided for @menuToday.
  ///
  /// In en, this message translates to:
  /// **'Today ({weekday})'**
  String menuToday(String weekday);

  /// No description provided for @menuTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow ({weekday})'**
  String menuTomorrow(String weekday);

  /// No description provided for @menuNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week ({weekday})'**
  String menuNextWeek(String weekday);

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @removeDueDate.
  ///
  /// In en, this message translates to:
  /// **'Remove due date'**
  String get removeDueDate;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// No description provided for @remindMeAt.
  ///
  /// In en, this message translates to:
  /// **'Remind me at {time}'**
  String remindMeAt(String time);

  /// No description provided for @reminderTomorrowAt.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow, {time}'**
  String reminderTomorrowAt(String time);

  /// No description provided for @reminderOn.
  ///
  /// In en, this message translates to:
  /// **'{date}, {time}'**
  String reminderOn(String date, String time);

  /// No description provided for @menuLaterToday.
  ///
  /// In en, this message translates to:
  /// **'Later today ({time})'**
  String menuLaterToday(String time);

  /// No description provided for @pickDateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Pick a date & time'**
  String get pickDateAndTime;

  /// No description provided for @removeReminder.
  ///
  /// In en, this message translates to:
  /// **'Remove reminder'**
  String get removeReminder;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @repeatCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get repeatCustom;

  /// No description provided for @repeatNever.
  ///
  /// In en, this message translates to:
  /// **'Never repeat'**
  String get repeatNever;

  /// No description provided for @repeatDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get repeatDaily;

  /// No description provided for @repeatWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get repeatWeekdays;

  /// No description provided for @repeatWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get repeatWeekly;

  /// No description provided for @repeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get repeatMonthly;

  /// No description provided for @repeatYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get repeatYearly;

  /// No description provided for @repeatEveryDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every day} other{Every {count} days}}'**
  String repeatEveryDays(int count);

  /// No description provided for @repeatEveryWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every week} other{Every {count} weeks}}'**
  String repeatEveryWeeks(int count);

  /// No description provided for @repeatEveryMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every month} other{Every {count} months}}'**
  String repeatEveryMonths(int count);

  /// No description provided for @repeatEveryYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every year} other{Every {count} years}}'**
  String repeatEveryYears(int count);

  /// No description provided for @repeatOnDays.
  ///
  /// In en, this message translates to:
  /// **'{rule} on {days}'**
  String repeatOnDays(String rule, String days);

  /// No description provided for @repeatEveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeat every'**
  String get repeatEveryTitle;

  /// No description provided for @unitDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String unitDays(int count);

  /// No description provided for @unitWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{week} other{weeks}}'**
  String unitWeeks(int count);

  /// No description provided for @unitMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{month} other{months}}'**
  String unitMonths(int count);

  /// No description provided for @unitYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{year} other{years}}'**
  String unitYears(int count);

  /// No description provided for @fewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer'**
  String get fewer;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @untitledTask.
  ///
  /// In en, this message translates to:
  /// **'Untitled task'**
  String get untitledTask;

  /// No description provided for @taskStepHint.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get taskStepHint;

  /// No description provided for @taskAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get taskAddStep;

  /// No description provided for @taskRemoveStep.
  ///
  /// In en, this message translates to:
  /// **'Remove step'**
  String get taskRemoveStep;

  /// No description provided for @taskAddedToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Added to My Day'**
  String get taskAddedToMyDay;

  /// No description provided for @taskAddToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Add to My Day'**
  String get taskAddToMyDay;

  /// No description provided for @taskAddDueDate.
  ///
  /// In en, this message translates to:
  /// **'Add due date'**
  String get taskAddDueDate;

  /// No description provided for @taskAddFile.
  ///
  /// In en, this message translates to:
  /// **'Add file'**
  String get taskAddFile;

  /// No description provided for @taskFilesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'File attachments are not available yet'**
  String get taskFilesUnavailable;

  /// No description provided for @taskNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get taskNoteHint;

  /// No description provided for @taskCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created on {date}'**
  String taskCreatedOn(String date);

  /// No description provided for @taskColor.
  ///
  /// In en, this message translates to:
  /// **'Task color'**
  String get taskColor;

  /// No description provided for @taskDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get taskDelete;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @unknownName.
  ///
  /// In en, this message translates to:
  /// **'Unknown name'**
  String get unknownName;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About this app'**
  String get aboutApp;

  /// No description provided for @lastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last update'**
  String get lastUpdate;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @versionUnstable.
  ///
  /// In en, this message translates to:
  /// **'{version} (unstable)'**
  String versionUnstable(String version);

  /// No description provided for @checkingForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates'**
  String get checkingForUpdates;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @ourTeam.
  ///
  /// In en, this message translates to:
  /// **'Our team'**
  String get ourTeam;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @companyTagline.
  ///
  /// In en, this message translates to:
  /// **'Mobile app developers'**
  String get companyTagline;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Your feedback'**
  String get feedbackTitle;

  /// No description provided for @feedbackBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us what you think of KNOTE.'**
  String get feedbackBody;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your feedback…'**
  String get feedbackHint;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Sorry, we couldn\'t find this page!'**
  String get pageNotFound;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to KNOTE'**
  String get welcome;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @createAccountToContinue.
  ///
  /// In en, this message translates to:
  /// **'Create an account to continue'**
  String get createAccountToContinue;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get invalidEmail;

  /// No description provided for @invalidPassword.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, including a letter and a digit'**
  String get invalidPassword;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @signedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get signedIn;

  /// No description provided for @alreadySignedIn.
  ///
  /// In en, this message translates to:
  /// **'You\'re already signed in as\n{email}'**
  String alreadySignedIn(String email);

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goToHome;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a link to {email}. Open it to confirm this address is yours, then come back here.'**
  String verifyEmailBody(String email);

  /// No description provided for @verifyEmailSpamHint.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find it? Check your spam folder.'**
  String get verifyEmailSpamHint;

  /// No description provided for @verifyEmailCheck.
  ///
  /// In en, this message translates to:
  /// **'I\'ve verified my email'**
  String get verifyEmailCheck;

  /// No description provided for @verifyEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Resend the email'**
  String get verifyEmailResend;

  /// No description provided for @verifyEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent.'**
  String get verifyEmailSent;

  /// No description provided for @verifyEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Your email isn\'t verified yet. Open the link we sent, then try again.'**
  String get verifyEmailNotVerified;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'This email address is not valid.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled. Please contact support.'**
  String get authErrorUserDisabled;

  /// No description provided for @authErrorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for this email.'**
  String get authErrorEmailInUse;

  /// No description provided for @authErrorNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not allowed. Please contact support.'**
  String get authErrorNotAllowed;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Please choose a stronger password.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account was found for this email. Please create one.'**
  String get authErrorUserNotFound;

  /// No description provided for @authErrorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password, please try again.'**
  String get authErrorWrongPassword;

  /// No description provided for @authErrorInvalidCredential.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password, please try again.'**
  String get authErrorInvalidCredential;

  /// No description provided for @authErrorExpiredCredential.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in has expired. Please try again.'**
  String get authErrorExpiredCredential;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorGoogleNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Google Sign-In is not configured for this build of the app.'**
  String get authErrorGoogleNotConfigured;

  /// No description provided for @authErrorDifferentCredential.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with a different sign-in method.'**
  String get authErrorDifferentCredential;

  /// No description provided for @authErrorInvalidVerification.
  ///
  /// In en, this message translates to:
  /// **'The verification code is not valid.'**
  String get authErrorInvalidVerification;

  /// No description provided for @authErrorSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get authErrorSignIn;

  /// No description provided for @authErrorSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign-up failed. Please try again.'**
  String get authErrorSignUp;

  /// No description provided for @authErrorUserMismatch.
  ///
  /// In en, this message translates to:
  /// **'Choose the account you are signed in with.'**
  String get authErrorUserMismatch;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address of your account. We\'ll send you a link to choose a new password.'**
  String get resetPasswordBody;

  /// No description provided for @resetPasswordSend.
  ///
  /// In en, this message translates to:
  /// **'Send the link'**
  String get resetPasswordSend;

  /// No description provided for @resetPasswordSent.
  ///
  /// In en, this message translates to:
  /// **'If an account uses {email}, a link to reset its password is on its way. Check your spam folder too.'**
  String resetPasswordSent(String email);

  /// No description provided for @resetPasswordFailed.
  ///
  /// In en, this message translates to:
  /// **'The email couldn\'t be sent. Please try again.'**
  String get resetPasswordFailed;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Your notes, tasks and account will be permanently deleted. This can\'t be undone.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to confirm.'**
  String get deleteAccountPasswordHint;

  /// No description provided for @deleteAccountGoogleHint.
  ///
  /// In en, this message translates to:
  /// **'To confirm, you\'ll be asked to choose your Google account.'**
  String get deleteAccountGoogleHint;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get deleteAccountDone;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Your account couldn\'t be deleted. Check your connection and try again.'**
  String get deleteAccountFailed;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get sendFeedback;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your feedback has been sent.'**
  String get feedbackSent;

  /// No description provided for @feedbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Your feedback couldn\'t be sent. Please try again.'**
  String get feedbackFailed;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Task reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Notifications at the reminder time set on your tasks'**
  String get reminderChannelDescription;

  /// No description provided for @calendarToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarToday;

  /// No description provided for @calendarPreviousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get calendarPreviousMonth;

  /// No description provided for @calendarNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get calendarNextMonth;

  /// No description provided for @calendarNoTasks.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned on this day.'**
  String get calendarNoTasks;

  /// No description provided for @calendarLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your tasks couldn\'t be loaded'**
  String get calendarLoadError;

  /// No description provided for @calendarDayTasks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no tasks} =1{1 task} other{{count} tasks}}'**
  String calendarDayTasks(int count);

  /// No description provided for @logOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutTitle;

  /// No description provided for @logOutBody.
  ///
  /// In en, this message translates to:
  /// **'Your notes and tasks stay saved in your account. Sign in again to find them.'**
  String get logOutBody;

  /// No description provided for @loggedOut.
  ///
  /// In en, this message translates to:
  /// **'You\'re logged out.'**
  String get loggedOut;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordRequired;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileTitle;

  /// No description provided for @profileAddName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get profileAddName;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileNameHint.
  ///
  /// In en, this message translates to:
  /// **'How should we call you?'**
  String get profileNameHint;

  /// No description provided for @profileNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a name of 100 characters or fewer'**
  String get profileNameInvalid;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @profileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Your profile couldn\'t be saved. Please try again.'**
  String get profileSaveFailed;

  /// No description provided for @profileSignInMethod.
  ///
  /// In en, this message translates to:
  /// **'Sign-in method'**
  String get profileSignInMethod;

  /// No description provided for @profileEmailPassword.
  ///
  /// In en, this message translates to:
  /// **'Email and password'**
  String get profileEmailPassword;

  /// No description provided for @profileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get profileMemberSince;

  /// No description provided for @preferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesTitle;

  /// No description provided for @preferencesGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get preferencesGeneral;

  /// No description provided for @preferencesLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get preferencesLanguage;

  /// No description provided for @preferencesLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get preferencesLanguageSystem;

  /// No description provided for @preferencesNotesLayout.
  ///
  /// In en, this message translates to:
  /// **'Notes layout'**
  String get preferencesNotesLayout;

  /// No description provided for @preferencesLayoutList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get preferencesLayoutList;

  /// No description provided for @preferencesLayoutGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get preferencesLayoutGrid;

  /// No description provided for @preferencesReminders.
  ///
  /// In en, this message translates to:
  /// **'Task reminders'**
  String get preferencesReminders;

  /// No description provided for @preferencesRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a notification at the reminder time'**
  String get preferencesRemindersSubtitle;

  /// No description provided for @preferencesRemindersWeb.
  ///
  /// In en, this message translates to:
  /// **'Notifications are shown by the mobile app'**
  String get preferencesRemindersWeb;

  /// No description provided for @preferencesReminderHour.
  ///
  /// In en, this message translates to:
  /// **'Default reminder time'**
  String get preferencesReminderHour;

  /// No description provided for @preferencesReminderHourSubtitle.
  ///
  /// In en, this message translates to:
  /// **'for \"Tomorrow\" and \"Next week\"'**
  String get preferencesReminderHourSubtitle;

  /// No description provided for @preferencesFirstDay.
  ///
  /// In en, this message translates to:
  /// **'First day of the week'**
  String get preferencesFirstDay;

  /// No description provided for @preferencesFirstDaySystem.
  ///
  /// In en, this message translates to:
  /// **'Language default ({day})'**
  String preferencesFirstDaySystem(String day);

  /// No description provided for @preferencesSynced.
  ///
  /// In en, this message translates to:
  /// **'Your preferences are saved to your account and apply on all your devices.'**
  String get preferencesSynced;

  /// No description provided for @preferencesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Your preferences couldn\'t be saved.'**
  String get preferencesSaveFailed;

  /// No description provided for @whatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNewTitle;

  /// No description provided for @whatsNewVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String whatsNewVersion(String version);

  /// No description provided for @whatsNewContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get whatsNewContinue;

  /// No description provided for @whatsNewEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'A new note editor'**
  String get whatsNewEditorTitle;

  /// No description provided for @whatsNewEditorBody.
  ///
  /// In en, this message translates to:
  /// **'Format your notes from the bar above the keyboard: checklists, bold and other styles, lists, headings and font size, with undo and redo. The book button switches to reading mode.'**
  String get whatsNewEditorBody;

  /// No description provided for @whatsNewIconsTitle.
  ///
  /// In en, this message translates to:
  /// **'New icons'**
  String get whatsNewIconsTitle;

  /// No description provided for @whatsNewIconsBody.
  ///
  /// In en, this message translates to:
  /// **'The whole app uses a new, lighter set of icons.'**
  String get whatsNewIconsBody;

  /// No description provided for @whatsNewSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tidier settings'**
  String get whatsNewSettingsTitle;

  /// No description provided for @whatsNewSettingsBody.
  ///
  /// In en, this message translates to:
  /// **'Delete account is now in My profile, and Preferences is at the bottom of the list.'**
  String get whatsNewSettingsBody;

  /// No description provided for @folderNew.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get folderNew;

  /// No description provided for @folderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get folderNameHint;

  /// No description provided for @folderCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get folderCreate;

  /// No description provided for @folderRename.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get folderRename;

  /// No description provided for @folderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get folderDelete;

  /// No description provided for @folderDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete the folder \"{name}\"? Its notes and folders move up one level.'**
  String folderDeleteBody(String name);

  /// No description provided for @folderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Folder \"{name}\" deleted'**
  String folderDeleted(String name);

  /// No description provided for @folderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notes in this folder yet.'**
  String get folderEmpty;

  /// No description provided for @folderSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The folder couldn\'t be saved'**
  String get folderSaveFailed;

  /// No description provided for @folderDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'The folder couldn\'t be deleted'**
  String get folderDeleteFailed;

  /// No description provided for @noteMoveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get noteMoveToFolder;

  /// No description provided for @noteNoFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get noteNoFolder;

  /// No description provided for @noteMovedToFolder.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" moved to {folder}'**
  String noteMovedToFolder(String title, String folder);

  /// No description provided for @noteRemovedFromFolder.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" taken out of its folder'**
  String noteRemovedFromFolder(String title);

  /// No description provided for @noteMoveFailed.
  ///
  /// In en, this message translates to:
  /// **'The note couldn\'t be moved'**
  String get noteMoveFailed;

  /// No description provided for @whatsNewFoldersTitle.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get whatsNewFoldersTitle;

  /// No description provided for @whatsNewFoldersBody.
  ///
  /// In en, this message translates to:
  /// **'File your notes in folders: create one above your notes, then use Move to folder on a note.'**
  String get whatsNewFoldersBody;

  /// No description provided for @foldersAllNotes.
  ///
  /// In en, this message translates to:
  /// **'All notes'**
  String get foldersAllNotes;

  /// No description provided for @folderMove.
  ///
  /// In en, this message translates to:
  /// **'Move folder'**
  String get folderMove;

  /// No description provided for @folderMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move \"{name}\" to'**
  String folderMoveTitle(String name);

  /// No description provided for @folderTopLevel.
  ///
  /// In en, this message translates to:
  /// **'Top level'**
  String get folderTopLevel;

  /// No description provided for @folderMovedTo.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" moved to {folder}'**
  String folderMovedTo(String name, String folder);

  /// No description provided for @folderMovedToTop.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" moved to the top level'**
  String folderMovedToTop(String name);

  /// No description provided for @folderMoveFailed.
  ///
  /// In en, this message translates to:
  /// **'The folder couldn\'t be moved'**
  String get folderMoveFailed;

  /// No description provided for @whatsNewSubfoldersTitle.
  ///
  /// In en, this message translates to:
  /// **'Folders in folders'**
  String get whatsNewSubfoldersTitle;

  /// No description provided for @whatsNewSubfoldersBody.
  ///
  /// In en, this message translates to:
  /// **'Folders now sit above your notes and can hold other folders, up to 5 levels. Open one to see its notes, and use the path at the top to go back up. Move folder and Delete folder are in its menu (long press).'**
  String get whatsNewSubfoldersBody;

  /// No description provided for @whatsNewAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes and tasks from your assistant'**
  String get whatsNewAssistantTitle;

  /// No description provided for @whatsNewAssistantBody.
  ///
  /// In en, this message translates to:
  /// **'On Android 16 and later, your phone\'s assistant (such as Gemini) can create a note or add a task, with a due date, without opening KNOTE. You need to be signed in.'**
  String get whatsNewAssistantBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
