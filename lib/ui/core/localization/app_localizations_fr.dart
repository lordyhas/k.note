// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get undo => 'Annuler';

  @override
  String get retry => 'Réessayer';

  @override
  String get remove => 'Retirer';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get untitled => 'Sans titre';

  @override
  String get titleHint => 'Titre';

  @override
  String get navNotes => 'Notes';

  @override
  String get navTasks => 'Tâches';

  @override
  String get navYou => 'Moi';

  @override
  String get navProfile => 'Profil et paramètres';

  @override
  String get notesGridView => 'Affichage en grille';

  @override
  String get notesListView => 'Affichage en liste';

  @override
  String get notesSearch => 'Rechercher';

  @override
  String get notesSearchHint => 'Rechercher dans les notes';

  @override
  String get notesClearSearch => 'Effacer la recherche';

  @override
  String get notesNew => 'Nouvelle note';

  @override
  String get notesLoadError => 'Impossible de charger vos notes';

  @override
  String get notesEmpty =>
      'Aucune note pour l\'instant. Touchez + pour en écrire une.';

  @override
  String get notesThisMonth => 'Ce mois-ci';

  @override
  String get notesUndated => 'Sans date';

  @override
  String notesNoMatch(String query) {
    return 'Aucune note ne correspond à « $query »';
  }

  @override
  String get noteArchive => 'Archiver';

  @override
  String get noteMoveToBin => 'Mettre à la corbeille';

  @override
  String noteArchived(String title) {
    return '« $title » archivée';
  }

  @override
  String noteMovedToBin(String title) {
    return '« $title » mise à la corbeille';
  }

  @override
  String get noteArchiveFailed => 'Impossible d\'archiver la note';

  @override
  String get noteUnarchiveFailed => 'Impossible de désarchiver la note';

  @override
  String get noteMoveToBinFailed =>
      'Impossible de mettre la note à la corbeille';

  @override
  String get noteRestoreFailed => 'Impossible de restaurer la note';

  @override
  String get noteSaveFailed => 'Impossible d\'enregistrer la note';

  @override
  String get noteColorSaveFailed =>
      'Impossible d\'enregistrer la couleur de la note';

  @override
  String get noteDeleteFailed => 'Impossible de supprimer la note';

  @override
  String get editorDone => 'Terminé';

  @override
  String get editorColor => 'Couleur de la note';

  @override
  String get editorColorTitle => 'Changer la couleur de la note';

  @override
  String get editorReadMode => 'Mode lecture';

  @override
  String get editorEditMode => 'Modifier';

  @override
  String get editorInsert => 'Insérer';

  @override
  String get editorChecklist => 'Liste de cases à cocher';

  @override
  String get editorTextStyle => 'Style du texte';

  @override
  String get editorBold => 'Gras';

  @override
  String get editorItalic => 'Italique';

  @override
  String get editorUnderline => 'Souligné';

  @override
  String get editorStrikethrough => 'Barré';

  @override
  String get editorParagraph => 'Listes et citation';

  @override
  String get editorBulletedList => 'Liste à puces';

  @override
  String get editorNumberedList => 'Liste numérotée';

  @override
  String get editorQuote => 'Citation';

  @override
  String get editorParagraphStyle => 'Style de paragraphe';

  @override
  String get editorStyleBody => 'Texte';

  @override
  String get editorStyleTitle => 'Titre';

  @override
  String get editorStyleSubtitle => 'Sous-titre';

  @override
  String get editorStyleHeading => 'En-tête';

  @override
  String get editorFontSize => 'Taille du texte';

  @override
  String get editorRedo => 'Rétablir';

  @override
  String get editorDateTime => 'Date et heure';

  @override
  String get editorPlaceholder => 'Commencez à écrire';

  @override
  String get binTitle => 'Corbeille';

  @override
  String get binLoadError => 'Impossible de charger la corbeille';

  @override
  String get binEmpty => 'La corbeille est vide';

  @override
  String get binDialogContent =>
      'Restaurer cette note ou la supprimer définitivement ? La suppression définitive est irréversible.';

  @override
  String get binDeleteForever => 'Supprimer définitivement';

  @override
  String get binRestore => 'Restaurer';

  @override
  String get archiveTitle => 'Notes archivées';

  @override
  String get archiveLoadError => 'Impossible de charger les notes archivées';

  @override
  String get archiveEmpty => 'Aucune note archivée';

  @override
  String get tasksTitle => 'Tâches';

  @override
  String get tasksLoadError => 'Impossible de charger vos tâches';

  @override
  String get tasksEmpty =>
      'Aucune tâche pour l\'instant. Touchez + pour en ajouter une.';

  @override
  String get tasksActive => 'En cours';

  @override
  String tasksCompleted(int count) {
    return 'Terminées $count';
  }

  @override
  String get tasksNew => 'Nouvelle tâche';

  @override
  String taskDeleted(String title) {
    return '« $title » supprimée';
  }

  @override
  String get taskDeleteFailed => 'Impossible de supprimer la tâche';

  @override
  String get taskRestoreFailed => 'Impossible de restaurer la tâche';

  @override
  String get taskUpdateFailed => 'Impossible de mettre à jour la tâche';

  @override
  String get taskSaveFailed => 'Impossible d\'enregistrer la tâche';

  @override
  String taskSaveFailedNamed(String title) {
    return 'Impossible d\'enregistrer la tâche « $title »';
  }

  @override
  String get taskQuickAddFailed =>
      'Impossible d\'enregistrer cette tâche. Touchez ↑ pour réessayer.';

  @override
  String get taskMarkCompleted => 'Marquer comme terminée';

  @override
  String get taskMarkNotCompleted => 'Marquer comme non terminée';

  @override
  String get taskMarkImportant => 'Marquer comme importante';

  @override
  String get taskRemoveImportance => 'Retirer l\'importance';

  @override
  String get dateToday => 'Aujourd\'hui';

  @override
  String get dateTomorrow => 'Demain';

  @override
  String get dateYesterday => 'Hier';

  @override
  String get dueToday => 'Échéance aujourd\'hui';

  @override
  String get dueTomorrow => 'Échéance demain';

  @override
  String dueOn(String date) {
    return 'Échéance le $date';
  }

  @override
  String get quickAddHint => 'Ajouter une tâche';

  @override
  String get quickAddSubmit => 'Ajouter';

  @override
  String get setDueDate => 'Ajouter une échéance';

  @override
  String menuToday(String weekday) {
    return 'Aujourd\'hui ($weekday)';
  }

  @override
  String menuTomorrow(String weekday) {
    return 'Demain ($weekday)';
  }

  @override
  String menuNextWeek(String weekday) {
    return 'La semaine prochaine ($weekday)';
  }

  @override
  String get pickDate => 'Choisir une date';

  @override
  String get removeDueDate => 'Supprimer l\'échéance';

  @override
  String get remindMe => 'Me le rappeler';

  @override
  String remindMeAt(String time) {
    return 'Me le rappeler à $time';
  }

  @override
  String reminderTomorrowAt(String time) {
    return 'Demain, $time';
  }

  @override
  String reminderOn(String date, String time) {
    return '$date, $time';
  }

  @override
  String menuLaterToday(String time) {
    return 'Plus tard dans la journée ($time)';
  }

  @override
  String get pickDateAndTime => 'Choisir une date et une heure';

  @override
  String get removeReminder => 'Supprimer le rappel';

  @override
  String get repeat => 'Répéter';

  @override
  String get repeatCustom => 'Personnaliser';

  @override
  String get repeatNever => 'Ne jamais répéter';

  @override
  String get repeatDaily => 'Tous les jours';

  @override
  String get repeatWeekdays => 'Jours de semaine';

  @override
  String get repeatWeekly => 'Toutes les semaines';

  @override
  String get repeatMonthly => 'Tous les mois';

  @override
  String get repeatYearly => 'Tous les ans';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
      one: 'Tous les jours',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les $count semaines',
      one: 'Toutes les semaines',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
      one: 'Tous les mois',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count ans',
      one: 'Tous les ans',
    );
    return '$_temp0';
  }

  @override
  String repeatOnDays(String rule, String days) {
    return '$rule, le $days';
  }

  @override
  String get repeatEveryTitle => 'Répéter tous les';

  @override
  String unitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String unitWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'semaines',
      one: 'semaine',
    );
    return '$_temp0';
  }

  @override
  String unitMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mois',
      one: 'mois',
    );
    return '$_temp0';
  }

  @override
  String unitYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ans',
      one: 'an',
    );
    return '$_temp0';
  }

  @override
  String get fewer => 'Moins';

  @override
  String get more => 'Plus';

  @override
  String get untitledTask => 'Tâche sans titre';

  @override
  String get taskStepHint => 'Étape';

  @override
  String get taskAddStep => 'Ajouter une étape';

  @override
  String get taskRemoveStep => 'Supprimer l\'étape';

  @override
  String get taskAddedToMyDay => 'Ajoutée à Ma journée';

  @override
  String get taskAddToMyDay => 'Ajouter à Ma journée';

  @override
  String get taskAddDueDate => 'Ajouter une échéance';

  @override
  String get taskAddFile => 'Ajouter un fichier';

  @override
  String get taskFilesUnavailable =>
      'Les pièces jointes ne sont pas encore disponibles';

  @override
  String get taskNoteHint => 'Ajouter une note';

  @override
  String taskCreatedOn(String date) {
    return 'Créée le $date';
  }

  @override
  String get taskColor => 'Couleur de la tâche';

  @override
  String get taskDelete => 'Supprimer la tâche';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get changePassword => 'Modifier le mot de passe';

  @override
  String get calendar => 'Calendrier';

  @override
  String get unknownName => 'Nom inconnu';

  @override
  String get aboutApp => 'À propos de l\'application';

  @override
  String get lastUpdate => 'Dernière mise à jour';

  @override
  String get version => 'Version';

  @override
  String versionUnstable(String version) {
    return '$version (instable)';
  }

  @override
  String get checkingForUpdates => 'Recherche de mises à jour';

  @override
  String get licenses => 'Licences';

  @override
  String get author => 'Auteur';

  @override
  String get ourTeam => 'Notre équipe';

  @override
  String get company => 'Entreprise';

  @override
  String get companyTagline => 'Développeurs d\'applications mobiles';

  @override
  String get address => 'Adresse';

  @override
  String get none => 'Aucune';

  @override
  String get feedbackTitle => 'Votre avis';

  @override
  String get feedbackBody => 'Dites-nous ce que vous pensez de KNOTE.';

  @override
  String get feedbackHint => 'Écrivez votre avis…';

  @override
  String get send => 'Envoyer';

  @override
  String get pageNotFound => 'Désolé, cette page est introuvable !';

  @override
  String get welcome => 'Bienvenue sur KNOTE';

  @override
  String get signInToContinue => 'Connectez-vous pour continuer';

  @override
  String get createAccountToContinue => 'Créez un compte pour continuer';

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get invalidEmail => 'Saisissez une adresse e-mail valide';

  @override
  String get invalidPassword =>
      'Au moins 8 caractères, dont une lettre et un chiffre';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get logIn => 'Se connecter';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get or => 'OU';

  @override
  String get signInWithGoogle => 'Se connecter avec Google';

  @override
  String get signedIn => 'Connexion réussie';

  @override
  String alreadySignedIn(String email) {
    return 'Vous êtes déjà connecté avec\n$email';
  }

  @override
  String get goToHome => 'Aller à l\'accueil';

  @override
  String get verifyEmailTitle => 'Vérifiez votre adresse e-mail';

  @override
  String verifyEmailBody(String email) {
    return 'Nous avons envoyé un lien à $email. Ouvrez-le pour confirmer que cette adresse est la vôtre, puis revenez ici.';
  }

  @override
  String get verifyEmailSpamHint =>
      'Vous ne le trouvez pas ? Regardez dans vos spams.';

  @override
  String get verifyEmailCheck => 'J\'ai vérifié mon adresse';

  @override
  String get verifyEmailResend => 'Renvoyer l\'e-mail';

  @override
  String get verifyEmailSent => 'E-mail de vérification envoyé.';

  @override
  String get verifyEmailNotVerified =>
      'Votre adresse n\'est pas encore vérifiée. Ouvrez le lien envoyé, puis réessayez.';

  @override
  String get authErrorInvalidEmail => 'Cette adresse e-mail n\'est pas valide.';

  @override
  String get authErrorUserDisabled =>
      'Ce compte a été désactivé. Veuillez contacter l\'assistance.';

  @override
  String get authErrorEmailInUse =>
      'Un compte existe déjà pour cette adresse e-mail.';

  @override
  String get authErrorNotAllowed =>
      'Cette méthode de connexion n\'est pas autorisée. Veuillez contacter l\'assistance.';

  @override
  String get authErrorWeakPassword =>
      'Veuillez choisir un mot de passe plus robuste.';

  @override
  String get authErrorUserNotFound =>
      'Aucun compte n\'existe pour cette adresse e-mail. Veuillez en créer un.';

  @override
  String get authErrorWrongPassword =>
      'Mot de passe incorrect, veuillez réessayer.';

  @override
  String get authErrorInvalidCredential =>
      'E-mail ou mot de passe incorrect, veuillez réessayer.';

  @override
  String get authErrorExpiredCredential =>
      'Votre connexion a expiré. Veuillez réessayer.';

  @override
  String get authErrorTooManyRequests =>
      'Trop de tentatives. Patientez un instant puis réessayez.';

  @override
  String get authErrorNetwork =>
      'Pas de connexion internet. Vérifiez votre réseau et réessayez.';

  @override
  String get authErrorGoogleNotConfigured =>
      'La connexion Google n\'est pas configurée pour cette version de l\'application.';

  @override
  String get authErrorDifferentCredential =>
      'Un compte existe déjà avec une autre méthode de connexion.';

  @override
  String get authErrorInvalidVerification =>
      'Le code de vérification n\'est pas valide.';

  @override
  String get authErrorSignIn => 'La connexion a échoué. Veuillez réessayer.';

  @override
  String get authErrorSignUp => 'L\'inscription a échoué. Veuillez réessayer.';

  @override
  String get authErrorUserMismatch =>
      'Choisissez le compte avec lequel vous êtes connecté.';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get resetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordBody =>
      'Saisissez l\'adresse e-mail de votre compte. Nous vous enverrons un lien pour choisir un nouveau mot de passe.';

  @override
  String get resetPasswordSend => 'Envoyer le lien';

  @override
  String resetPasswordSent(String email) {
    return 'Si un compte utilise $email, un lien pour réinitialiser son mot de passe est en route. Pensez à vérifier les spams.';
  }

  @override
  String get resetPasswordFailed =>
      'L\'e-mail n\'a pas pu être envoyé. Veuillez réessayer.';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountTitle => 'Supprimer votre compte ?';

  @override
  String get deleteAccountBody =>
      'Vos notes, vos tâches et votre compte seront définitivement supprimés. Cette action est irréversible.';

  @override
  String get deleteAccountPasswordHint =>
      'Saisissez votre mot de passe pour confirmer.';

  @override
  String get deleteAccountGoogleHint =>
      'Pour confirmer, vous devrez choisir votre compte Google.';

  @override
  String get deleteAccountConfirm => 'Supprimer définitivement';

  @override
  String get deleteAccountDone => 'Votre compte a été supprimé.';

  @override
  String get deleteAccountFailed =>
      'Votre compte n\'a pas pu être supprimé. Vérifiez votre connexion et réessayez.';

  @override
  String get sendFeedback => 'Envoyer un avis';

  @override
  String get feedbackSent => 'Merci ! Votre avis a été envoyé.';

  @override
  String get feedbackFailed =>
      'Votre avis n\'a pas pu être envoyé. Veuillez réessayer.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get reminderChannelName => 'Rappels des tâches';

  @override
  String get reminderChannelDescription =>
      'Notifications à l\'heure du rappel choisie pour vos tâches';

  @override
  String get calendarToday => 'Aujourd\'hui';

  @override
  String get calendarPreviousMonth => 'Mois précédent';

  @override
  String get calendarNextMonth => 'Mois suivant';

  @override
  String get calendarNoTasks => 'Rien de prévu ce jour-là.';

  @override
  String get calendarLoadError => 'Vos tâches n\'ont pas pu être chargées';

  @override
  String calendarDayTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '1 tâche',
      zero: 'aucune tâche',
    );
    return '$_temp0';
  }

  @override
  String get logOutTitle => 'Se déconnecter ?';

  @override
  String get logOutBody =>
      'Vos notes et vos tâches restent enregistrées dans votre compte. Reconnectez-vous pour les retrouver.';

  @override
  String get loggedOut => 'Vous êtes déconnecté.';

  @override
  String get passwordRequired => 'Saisissez votre mot de passe';

  @override
  String get profileTitle => 'Mon profil';

  @override
  String get profileAddName => 'Ajouter votre nom';

  @override
  String get profileName => 'Nom';

  @override
  String get profileNameHint => 'Comment doit-on vous appeler ?';

  @override
  String get profileNameInvalid => 'Saisissez un nom de 100 caractères maximum';

  @override
  String get profileSaved => 'Profil enregistré';

  @override
  String get profileSaveFailed =>
      'Votre profil n\'a pas pu être enregistré. Veuillez réessayer.';

  @override
  String get profileSignInMethod => 'Méthode de connexion';

  @override
  String get profileEmailPassword => 'E-mail et mot de passe';

  @override
  String get profileMemberSince => 'Membre depuis';

  @override
  String get preferencesTitle => 'Préférences';

  @override
  String get preferencesGeneral => 'Général';

  @override
  String get preferencesLanguage => 'Langue';

  @override
  String get preferencesLanguageSystem => 'Langue de l\'appareil';

  @override
  String get preferencesNotesLayout => 'Affichage des notes';

  @override
  String get preferencesLayoutList => 'Liste';

  @override
  String get preferencesLayoutGrid => 'Grille';

  @override
  String get preferencesReminders => 'Rappels des tâches';

  @override
  String get preferencesRemindersSubtitle =>
      'Afficher une notification à l\'heure du rappel';

  @override
  String get preferencesRemindersWeb =>
      'Les notifications sont affichées par l\'application mobile';

  @override
  String get preferencesReminderHour => 'Heure de rappel par défaut';

  @override
  String get preferencesReminderHourSubtitle =>
      'pour « Demain » et « La semaine prochaine »';

  @override
  String get preferencesFirstDay => 'Premier jour de la semaine';

  @override
  String preferencesFirstDaySystem(String day) {
    return 'Selon la langue ($day)';
  }

  @override
  String get preferencesSynced =>
      'Vos préférences sont enregistrées dans votre compte et s\'appliquent sur tous vos appareils.';

  @override
  String get preferencesSaveFailed =>
      'Vos préférences n\'ont pas pu être enregistrées.';

  @override
  String get whatsNewTitle => 'Quoi de neuf';

  @override
  String whatsNewVersion(String version) {
    return 'Version $version';
  }

  @override
  String get whatsNewContinue => 'Continuer';

  @override
  String get whatsNewEditorTitle => 'Un nouvel éditeur de notes';

  @override
  String get whatsNewEditorBody =>
      'Mettez vos notes en forme depuis la barre au-dessus du clavier : cases à cocher, gras et autres styles, listes, titres et taille du texte, avec annuler et rétablir. Le bouton livre passe en mode lecture.';

  @override
  String get whatsNewIconsTitle => 'De nouvelles icônes';

  @override
  String get whatsNewIconsBody =>
      'Toute l\'application utilise un nouveau jeu d\'icônes, plus léger.';

  @override
  String get whatsNewSettingsTitle => 'Des réglages plus clairs';

  @override
  String get whatsNewSettingsBody =>
      'Supprimer le compte se trouve maintenant dans Mon profil, et Préférences en bas de la liste.';

  @override
  String get folderNew => 'Nouveau dossier';

  @override
  String get folderNameHint => 'Nom du dossier';

  @override
  String get folderCreate => 'Créer';

  @override
  String get folderRename => 'Renommer le dossier';

  @override
  String get folderDelete => 'Supprimer le dossier';

  @override
  String folderDeleteBody(String name) {
    return 'Supprimer le dossier « $name » ? Ses notes et ses dossiers remontent d\'un niveau.';
  }

  @override
  String folderDeleted(String name) {
    return 'Dossier « $name » supprimé';
  }

  @override
  String get folderEmpty => 'Aucune note dans ce dossier pour l\'instant.';

  @override
  String get folderSaveFailed => 'Impossible d\'enregistrer le dossier';

  @override
  String get folderDeleteFailed => 'Impossible de supprimer le dossier';

  @override
  String get noteMoveToFolder => 'Déplacer vers un dossier';

  @override
  String get noteNoFolder => 'Aucun dossier';

  @override
  String noteMovedToFolder(String title, String folder) {
    return '« $title » déplacée dans $folder';
  }

  @override
  String noteRemovedFromFolder(String title) {
    return '« $title » retirée de son dossier';
  }

  @override
  String get noteMoveFailed => 'Impossible de déplacer la note';

  @override
  String get whatsNewFoldersTitle => 'Dossiers';

  @override
  String get whatsNewFoldersBody =>
      'Rangez vos notes dans des dossiers : créez-en un au-dessus de vos notes, puis utilisez Déplacer vers un dossier sur une note.';

  @override
  String get foldersAllNotes => 'Toutes les notes';

  @override
  String get folderMove => 'Déplacer le dossier';

  @override
  String folderMoveTitle(String name) {
    return 'Déplacer « $name » vers';
  }

  @override
  String get folderTopLevel => 'Premier niveau';

  @override
  String folderMovedTo(String name, String folder) {
    return '« $name » déplacé dans $folder';
  }

  @override
  String folderMovedToTop(String name) {
    return '« $name » déplacé au premier niveau';
  }

  @override
  String get folderMoveFailed => 'Impossible de déplacer le dossier';

  @override
  String get whatsNewSubfoldersTitle => 'Dossiers dans les dossiers';

  @override
  String get whatsNewSubfoldersBody =>
      'Les dossiers s\'affichent au-dessus de vos notes et peuvent contenir d\'autres dossiers, jusqu\'à 5 niveaux. Ouvrez-en un pour voir ses notes, et utilisez le chemin en haut pour remonter. Déplacer et Supprimer le dossier sont dans son menu (appui long).';

  @override
  String get whatsNewAssistantTitle => 'Notes et tâches depuis votre assistant';

  @override
  String get whatsNewAssistantBody =>
      'Sur Android 16 et plus, l\'assistant de votre téléphone (comme Gemini) peut créer une note ou ajouter une tâche, avec une échéance, sans ouvrir KNOTE. Vous devez être connecté.';
}
