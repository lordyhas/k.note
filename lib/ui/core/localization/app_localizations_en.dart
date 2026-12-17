// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get undo => 'Undo';

  @override
  String get retry => 'Retry';

  @override
  String get remove => 'Remove';

  @override
  String get moreOptions => 'More options';

  @override
  String get untitled => 'Untitled';

  @override
  String get titleHint => 'Title';

  @override
  String get navNotes => 'Notes';

  @override
  String get navTasks => 'Tasks';

  @override
  String get navYou => 'You';

  @override
  String get navProfile => 'Profile & settings';

  @override
  String get notesGridView => 'Grid view';

  @override
  String get notesListView => 'List view';

  @override
  String get notesSearch => 'Search';

  @override
  String get notesSearchHint => 'Search notes';

  @override
  String get notesClearSearch => 'Clear search';

  @override
  String get notesNew => 'New note';

  @override
  String get notesLoadError => 'Your notes couldn\'t be loaded';

  @override
  String get notesEmpty => 'No notes yet. Tap + to write one.';

  @override
  String get notesThisMonth => 'This month';

  @override
  String get notesUndated => 'No date';

  @override
  String notesNoMatch(String query) {
    return 'No notes match \"$query\"';
  }

  @override
  String get noteArchive => 'Archive';

  @override
  String get noteMoveToBin => 'Move to bin';

  @override
  String noteArchived(String title) {
    return '\"$title\" archived';
  }

  @override
  String noteMovedToBin(String title) {
    return '\"$title\" moved to the bin';
  }

  @override
  String get noteArchiveFailed => 'The note couldn\'t be archived';

  @override
  String get noteUnarchiveFailed => 'The note couldn\'t be unarchived';

  @override
  String get noteMoveToBinFailed => 'The note couldn\'t be moved to the bin';

  @override
  String get noteRestoreFailed => 'The note couldn\'t be restored';

  @override
  String get noteSaveFailed => 'The note couldn\'t be saved';

  @override
  String get noteColorSaveFailed => 'The note color couldn\'t be saved';

  @override
  String get noteDeleteFailed => 'The note couldn\'t be deleted';

  @override
  String get editorDone => 'Done';

  @override
  String get editorColor => 'Note color';

  @override
  String get editorColorTitle => 'Change the note color';

  @override
  String get editorReadMode => 'Reading mode';

  @override
  String get editorEditMode => 'Edit';

  @override
  String get editorInsert => 'Insert';

  @override
  String get editorChecklist => 'Checklist';

  @override
  String get editorTextStyle => 'Text style';

  @override
  String get editorBold => 'Bold';

  @override
  String get editorItalic => 'Italic';

  @override
  String get editorUnderline => 'Underline';

  @override
  String get editorStrikethrough => 'Strikethrough';

  @override
  String get editorParagraph => 'Lists and quote';

  @override
  String get editorBulletedList => 'Bulleted list';

  @override
  String get editorNumberedList => 'Numbered list';

  @override
  String get editorQuote => 'Quote';

  @override
  String get editorParagraphStyle => 'Paragraph style';

  @override
  String get editorStyleBody => 'Body text';

  @override
  String get editorStyleTitle => 'Title';

  @override
  String get editorStyleSubtitle => 'Subtitle';

  @override
  String get editorStyleHeading => 'Heading';

  @override
  String get editorFontSize => 'Font size';

  @override
  String get editorRedo => 'Redo';

  @override
  String get editorDateTime => 'Date and time';

  @override
  String get editorPlaceholder => 'Start writing';

  @override
  String get binTitle => 'Bin';

  @override
  String get binLoadError => 'The bin couldn\'t be loaded';

  @override
  String get binEmpty => 'The bin is empty';

  @override
  String get binDialogContent =>
      'Restore this note, or delete it forever? Deleting it forever can\'t be undone.';

  @override
  String get binDeleteForever => 'Delete forever';

  @override
  String get binRestore => 'Restore';

  @override
  String get archiveTitle => 'Archived notes';

  @override
  String get archiveLoadError => 'Archived notes couldn\'t be loaded';

  @override
  String get archiveEmpty => 'No archived notes';

  @override
  String get tasksTitle => 'Tasks';

  @override
  String get tasksLoadError => 'Your tasks couldn\'t be loaded';

  @override
  String get tasksEmpty => 'No tasks yet. Tap + to add one.';

  @override
  String get tasksActive => 'Active';

  @override
  String tasksCompleted(int count) {
    return 'Completed $count';
  }

  @override
  String get tasksNew => 'New task';

  @override
  String taskDeleted(String title) {
    return '\"$title\" deleted';
  }

  @override
  String get taskDeleteFailed => 'The task couldn\'t be deleted';

  @override
  String get taskRestoreFailed => 'The task couldn\'t be restored';

  @override
  String get taskUpdateFailed => 'The task couldn\'t be updated';

  @override
  String get taskSaveFailed => 'The task couldn\'t be saved';

  @override
  String taskSaveFailedNamed(String title) {
    return 'The task \"$title\" couldn\'t be saved';
  }

  @override
  String get taskQuickAddFailed =>
      'Couldn\'t save this task. Tap ↑ to try again.';

  @override
  String get taskMarkCompleted => 'Mark as completed';

  @override
  String get taskMarkNotCompleted => 'Mark as not completed';

  @override
  String get taskMarkImportant => 'Mark as important';

  @override
  String get taskRemoveImportance => 'Remove importance';

  @override
  String get dateToday => 'Today';

  @override
  String get dateTomorrow => 'Tomorrow';

  @override
  String get dateYesterday => 'Yesterday';

  @override
  String get dueToday => 'Due Today';

  @override
  String get dueTomorrow => 'Due Tomorrow';

  @override
  String dueOn(String date) {
    return 'Due $date';
  }

  @override
  String get quickAddHint => 'Add a task';

  @override
  String get quickAddSubmit => 'Add';

  @override
  String get setDueDate => 'Set due date';

  @override
  String menuToday(String weekday) {
    return 'Today ($weekday)';
  }

  @override
  String menuTomorrow(String weekday) {
    return 'Tomorrow ($weekday)';
  }

  @override
  String menuNextWeek(String weekday) {
    return 'Next week ($weekday)';
  }

  @override
  String get pickDate => 'Pick a date';

  @override
  String get removeDueDate => 'Remove due date';

  @override
  String get remindMe => 'Remind me';

  @override
  String remindMeAt(String time) {
    return 'Remind me at $time';
  }

  @override
  String reminderTomorrowAt(String time) {
    return 'Tomorrow, $time';
  }

  @override
  String reminderOn(String date, String time) {
    return '$date, $time';
  }

  @override
  String menuLaterToday(String time) {
    return 'Later today ($time)';
  }

  @override
  String get pickDateAndTime => 'Pick a date & time';

  @override
  String get removeReminder => 'Remove reminder';

  @override
  String get repeat => 'Repeat';

  @override
  String get repeatCustom => 'Custom';

  @override
  String get repeatNever => 'Never repeat';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekdays => 'Weekdays';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String repeatOnDays(String rule, String days) {
    return '$rule on $days';
  }

  @override
  String get repeatEveryTitle => 'Repeat every';

  @override
  String unitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String unitWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'weeks',
      one: 'week',
    );
    return '$_temp0';
  }

  @override
  String unitMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'months',
      one: 'month',
    );
    return '$_temp0';
  }

  @override
  String unitYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'years',
      one: 'year',
    );
    return '$_temp0';
  }

  @override
  String get fewer => 'Fewer';

  @override
  String get more => 'More';

  @override
  String get untitledTask => 'Untitled task';

  @override
  String get taskStepHint => 'Step';

  @override
  String get taskAddStep => 'Add step';

  @override
  String get taskRemoveStep => 'Remove step';

  @override
  String get taskAddedToMyDay => 'Added to My Day';

  @override
  String get taskAddToMyDay => 'Add to My Day';

  @override
  String get taskAddDueDate => 'Add due date';

  @override
  String get taskAddFile => 'Add file';

  @override
  String get taskFilesUnavailable => 'File attachments are not available yet';

  @override
  String get taskNoteHint => 'Add note';

  @override
  String taskCreatedOn(String date) {
    return 'Created on $date';
  }

  @override
  String get taskColor => 'Task color';

  @override
  String get taskDelete => 'Delete task';

  @override
  String get logOut => 'Log out';

  @override
  String get changePassword => 'Change password';

  @override
  String get calendar => 'Calendar';

  @override
  String get unknownName => 'Unknown name';

  @override
  String get aboutApp => 'About this app';

  @override
  String get lastUpdate => 'Last update';

  @override
  String get version => 'Version';

  @override
  String versionUnstable(String version) {
    return '$version (unstable)';
  }

  @override
  String get checkingForUpdates => 'Checking for updates';

  @override
  String get licenses => 'Licenses';

  @override
  String get author => 'Author';

  @override
  String get ourTeam => 'Our team';

  @override
  String get company => 'Company';

  @override
  String get companyTagline => 'Mobile app developers';

  @override
  String get address => 'Address';

  @override
  String get none => 'None';

  @override
  String get feedbackTitle => 'Your feedback';

  @override
  String get feedbackBody => 'Tell us what you think of KNOTE.';

  @override
  String get feedbackHint => 'Enter your feedback…';

  @override
  String get send => 'Send';

  @override
  String get pageNotFound => 'Sorry, we couldn\'t find this page!';

  @override
  String get welcome => 'Welcome to KNOTE';

  @override
  String get signInToContinue => 'Sign in to continue';

  @override
  String get createAccountToContinue => 'Create an account to continue';

  @override
  String get emailLabel => 'Email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get invalidEmail => 'Enter a valid email address';

  @override
  String get invalidPassword =>
      'At least 8 characters, including a letter and a digit';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get logIn => 'Log in';

  @override
  String get signUp => 'Sign up';

  @override
  String get or => 'OR';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signedIn => 'Signed in';

  @override
  String alreadySignedIn(String email) {
    return 'You\'re already signed in as\n$email';
  }

  @override
  String get goToHome => 'Go to home';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String verifyEmailBody(String email) {
    return 'We sent a link to $email. Open it to confirm this address is yours, then come back here.';
  }

  @override
  String get verifyEmailSpamHint => 'Can\'t find it? Check your spam folder.';

  @override
  String get verifyEmailCheck => 'I\'ve verified my email';

  @override
  String get verifyEmailResend => 'Resend the email';

  @override
  String get verifyEmailSent => 'Verification email sent.';

  @override
  String get verifyEmailNotVerified =>
      'Your email isn\'t verified yet. Open the link we sent, then try again.';

  @override
  String get authErrorInvalidEmail => 'This email address is not valid.';

  @override
  String get authErrorUserDisabled =>
      'This account has been disabled. Please contact support.';

  @override
  String get authErrorEmailInUse => 'An account already exists for this email.';

  @override
  String get authErrorNotAllowed =>
      'This sign-in method is not allowed. Please contact support.';

  @override
  String get authErrorWeakPassword => 'Please choose a stronger password.';

  @override
  String get authErrorUserNotFound =>
      'No account was found for this email. Please create one.';

  @override
  String get authErrorWrongPassword => 'Incorrect password, please try again.';

  @override
  String get authErrorInvalidCredential =>
      'Incorrect email or password, please try again.';

  @override
  String get authErrorExpiredCredential =>
      'Your sign-in has expired. Please try again.';

  @override
  String get authErrorTooManyRequests =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get authErrorNetwork =>
      'No internet connection. Check your network and try again.';

  @override
  String get authErrorGoogleNotConfigured =>
      'Google Sign-In is not configured for this build of the app.';

  @override
  String get authErrorDifferentCredential =>
      'An account already exists with a different sign-in method.';

  @override
  String get authErrorInvalidVerification =>
      'The verification code is not valid.';

  @override
  String get authErrorSignIn => 'Sign-in failed. Please try again.';

  @override
  String get authErrorSignUp => 'Sign-up failed. Please try again.';

  @override
  String get authErrorUserMismatch =>
      'Choose the account you are signed in with.';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetPasswordTitle => 'Reset your password';

  @override
  String get resetPasswordBody =>
      'Enter the email address of your account. We\'ll send you a link to choose a new password.';

  @override
  String get resetPasswordSend => 'Send the link';

  @override
  String resetPasswordSent(String email) {
    return 'If an account uses $email, a link to reset its password is on its way. Check your spam folder too.';
  }

  @override
  String get resetPasswordFailed =>
      'The email couldn\'t be sent. Please try again.';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your notes, tasks and account will be permanently deleted. This can\'t be undone.';

  @override
  String get deleteAccountPasswordHint => 'Enter your password to confirm.';

  @override
  String get deleteAccountGoogleHint =>
      'To confirm, you\'ll be asked to choose your Google account.';

  @override
  String get deleteAccountConfirm => 'Delete permanently';

  @override
  String get deleteAccountDone => 'Your account has been deleted.';

  @override
  String get deleteAccountFailed =>
      'Your account couldn\'t be deleted. Check your connection and try again.';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get feedbackSent => 'Thank you! Your feedback has been sent.';

  @override
  String get feedbackFailed =>
      'Your feedback couldn\'t be sent. Please try again.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get reminderChannelName => 'Task reminders';

  @override
  String get reminderChannelDescription =>
      'Notifications at the reminder time set on your tasks';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarPreviousMonth => 'Previous month';

  @override
  String get calendarNextMonth => 'Next month';

  @override
  String get calendarNoTasks => 'Nothing planned on this day.';

  @override
  String get calendarLoadError => 'Your tasks couldn\'t be loaded';

  @override
  String calendarDayTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '1 task',
      zero: 'no tasks',
    );
    return '$_temp0';
  }

  @override
  String get logOutTitle => 'Log out?';

  @override
  String get logOutBody =>
      'Your notes and tasks stay saved in your account. Sign in again to find them.';

  @override
  String get loggedOut => 'You\'re logged out.';

  @override
  String get passwordRequired => 'Enter your password';

  @override
  String get profileTitle => 'My profile';

  @override
  String get profileAddName => 'Add your name';

  @override
  String get profileName => 'Name';

  @override
  String get profileNameHint => 'How should we call you?';

  @override
  String get profileNameInvalid => 'Enter a name of 100 characters or fewer';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get profileSaveFailed =>
      'Your profile couldn\'t be saved. Please try again.';

  @override
  String get profileSignInMethod => 'Sign-in method';

  @override
  String get profileEmailPassword => 'Email and password';

  @override
  String get profileMemberSince => 'Member since';

  @override
  String get preferencesTitle => 'Preferences';

  @override
  String get preferencesGeneral => 'General';

  @override
  String get preferencesLanguage => 'Language';

  @override
  String get preferencesLanguageSystem => 'Device language';

  @override
  String get preferencesNotesLayout => 'Notes layout';

  @override
  String get preferencesLayoutList => 'List';

  @override
  String get preferencesLayoutGrid => 'Grid';

  @override
  String get preferencesReminders => 'Task reminders';

  @override
  String get preferencesRemindersSubtitle =>
      'Show a notification at the reminder time';

  @override
  String get preferencesRemindersWeb =>
      'Notifications are shown by the mobile app';

  @override
  String get preferencesReminderHour => 'Default reminder time';

  @override
  String get preferencesReminderHourSubtitle =>
      'for \"Tomorrow\" and \"Next week\"';

  @override
  String get preferencesFirstDay => 'First day of the week';

  @override
  String preferencesFirstDaySystem(String day) {
    return 'Language default ($day)';
  }

  @override
  String get preferencesSynced =>
      'Your preferences are saved to your account and apply on all your devices.';

  @override
  String get preferencesSaveFailed => 'Your preferences couldn\'t be saved.';

  @override
  String get whatsNewTitle => 'What\'s new';

  @override
  String whatsNewVersion(String version) {
    return 'Version $version';
  }

  @override
  String get whatsNewContinue => 'Continue';

  @override
  String get whatsNewEditorTitle => 'A new note editor';

  @override
  String get whatsNewEditorBody =>
      'Format your notes from the bar above the keyboard: checklists, bold and other styles, lists, headings and font size, with undo and redo. The book button switches to reading mode.';

  @override
  String get whatsNewIconsTitle => 'New icons';

  @override
  String get whatsNewIconsBody =>
      'The whole app uses a new, lighter set of icons.';

  @override
  String get whatsNewSettingsTitle => 'Tidier settings';

  @override
  String get whatsNewSettingsBody =>
      'Delete account is now in My profile, and Preferences is at the bottom of the list.';

  @override
  String get folderNew => 'New folder';

  @override
  String get folderNameHint => 'Folder name';

  @override
  String get folderCreate => 'Create';

  @override
  String get folderRename => 'Rename folder';

  @override
  String get folderDelete => 'Delete folder';

  @override
  String folderDeleteBody(String name) {
    return 'Delete the folder \"$name\"? Its notes and folders move up one level.';
  }

  @override
  String folderDeleted(String name) {
    return 'Folder \"$name\" deleted';
  }

  @override
  String get folderEmpty => 'No notes in this folder yet.';

  @override
  String get folderSaveFailed => 'The folder couldn\'t be saved';

  @override
  String get folderDeleteFailed => 'The folder couldn\'t be deleted';

  @override
  String get noteMoveToFolder => 'Move to folder';

  @override
  String get noteNoFolder => 'No folder';

  @override
  String noteMovedToFolder(String title, String folder) {
    return '\"$title\" moved to $folder';
  }

  @override
  String noteRemovedFromFolder(String title) {
    return '\"$title\" taken out of its folder';
  }

  @override
  String get noteMoveFailed => 'The note couldn\'t be moved';

  @override
  String get whatsNewFoldersTitle => 'Folders';

  @override
  String get whatsNewFoldersBody =>
      'File your notes in folders: create one above your notes, then use Move to folder on a note.';

  @override
  String get foldersAllNotes => 'All notes';

  @override
  String get folderMove => 'Move folder';

  @override
  String folderMoveTitle(String name) {
    return 'Move \"$name\" to';
  }

  @override
  String get folderTopLevel => 'Top level';

  @override
  String folderMovedTo(String name, String folder) {
    return '\"$name\" moved to $folder';
  }

  @override
  String folderMovedToTop(String name) {
    return '\"$name\" moved to the top level';
  }

  @override
  String get folderMoveFailed => 'The folder couldn\'t be moved';

  @override
  String get whatsNewSubfoldersTitle => 'Folders in folders';

  @override
  String get whatsNewSubfoldersBody =>
      'Folders now sit above your notes and can hold other folders, up to 5 levels. Open one to see its notes, and use the path at the top to go back up. Move folder and Delete folder are in its menu (long press).';

  @override
  String get whatsNewAssistantTitle => 'Notes and tasks from your assistant';

  @override
  String get whatsNewAssistantBody =>
      'On Android 16 and later, your phone\'s assistant (such as Gemini) can create a note or add a task, with a due date, without opening KNOTE. You need to be signed in.';
}
