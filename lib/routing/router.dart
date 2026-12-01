import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:knote/domain/models/note.dart';
import 'package:knote/domain/models/task.dart';
import 'package:knote/ui/auth/bloc/authentication_bloc.dart';
import 'package:knote/ui/auth/widgets/login_page.dart';
import 'package:knote/ui/auth/widgets/verify_email_page.dart';
import 'package:knote/ui/calendar/widgets/calendar_page.dart';
import 'package:knote/ui/core/widgets/error_page.dart';
import 'package:knote/ui/notes/widgets/archived_notes_page.dart';
import 'package:knote/ui/notes/widgets/note_editor_page.dart';
import 'package:knote/ui/notes/widgets/notes_page.dart';
import 'package:knote/ui/notes/widgets/trash_page.dart';
import 'package:knote/ui/settings/widgets/about_page.dart';
import 'package:knote/ui/settings/widgets/feedback_page.dart';
import 'package:knote/ui/settings/widgets/preferences_page.dart';
import 'package:knote/ui/settings/widgets/profile_page.dart';
import 'package:knote/ui/settings/widgets/settings_page.dart';
import 'package:knote/ui/shell/app_shell.dart';
import 'package:knote/ui/tasks/widgets/task_editor_page.dart';
import 'package:knote/ui/tasks/widgets/tasks_page.dart';

class AppRouter {
  //const AppRouter._();

  /// Builds the root [GoRouter] tree and wires route refresh to authentication
  /// state changes.
  ///
  /// The `/` route redirects authenticated users to the main shell and
  /// unauthenticated users to the login page. Users who must verify their
  /// email are kept on [VerifyEmailPage] (see [redirectForEmailVerification]).
  static GoRouter routes({
    required GlobalKey<NavigatorState> key,
    required AuthenticationBloc authBloc,
  }) =>
      GoRouter(
        navigatorKey: key,
        refreshListenable: GoRouterRefreshStream(authBloc.stream),
        errorBuilder: (context, state) => ErrorPage(error: state.error),
        redirectLimit: 1,
        redirect: (ctx, state) =>
            redirectForAuth(authBloc.state, state.uri.path),
        //initialLocation: NotesPage.routeName,
        //initialLocation: "/${SettingsPage.routeName}",
        routes: <RouteBase>[
          GoRoute(
            /// [Redirect to home screen or login page]
            name: "/",
            path: "/",
            redirect: (ctx, state) {
              if (authBloc.state.status == AuthenticationStatus.authenticated) {
                return "/${NotesPage.routeName}";
              } else {
                return "/${LoginPage.routeName}";
              }
            },
          ),

          ShellRoute(
            navigatorKey:
                GlobalKey<NavigatorState>(debugLabel: "__ShellRoute__"),
            builder: (context, state, screen) =>
                AppShell(location: state.uri.path, child: screen),
            routes: <RouteBase>[
              GoRoute(
                /// [NotesPage]
                name: NotesPage.routeName,
                path: "/${NotesPage.routeName}",
                builder: (context, state) => const NotesPage(),
                routes: <RouteBase>[
                  GoRoute(
                    /// A folder: [NotesPage] with its subfolders and notes.
                    name: NotesPage.folderRouteName,
                    path:
                        '${NotesPage.folderRouteName}/:${NotesPage.folderIdParam}',
                    builder: (context, state) {
                      final id = state.pathParameters[NotesPage.folderIdParam]!;
                      return NotesPage(key: ValueKey(id), folderId: id);
                    },
                  ),
                  GoRoute(
                    parentNavigatorKey: key,
                    name: NoteEditorPage.routeName,
                    path: NoteEditorPage.routeName,
                    builder: (context, state) => NoteEditorPage(
                      note: state.extra as NoteModel?,
                      folderId:
                          state.uri.queryParameters[NoteEditorPage.folderParam],
                    ),
                  ),
                  GoRoute(
                    name: TasksPage.routeName,
                    path: TasksPage.routeName,
                    builder: (context, state) => const TasksPage(),
                  ),
                  GoRoute(
                    parentNavigatorKey: key,
                    name: TaskEditorPage.routeName,
                    path: TaskEditorPage.routeName,
                    builder: (context, state) {
                      final task = state.extra as CheckList?;
                      return TaskEditorPage(task: task);
                    },
                  ),
                ],
              ),
              GoRoute(

                  /// [SettingsPage]
                  name: SettingsPage.routeName,
                  path: "/${SettingsPage.routeName}",
                  builder: (context, state) => const SettingsPage(),
                  routes: [
                    GoRoute(
                      //parentNavigatorKey: parentKey,
                      name: TrashPage.routeName,
                      path: TrashPage.routeName,
                      builder: (context, state) => const TrashPage(),
                    ),
                    GoRoute(
                      //parentNavigatorKey: parentKey,
                      name: AboutPage.settingsRouteName,
                      path: AboutPage.routeName,
                      builder: (context, state) => const AboutPage(),
                    ),
                    GoRoute(
                      name: ProfilePage.routeName,
                      path: ProfilePage.routeName,
                      builder: (context, state) => const ProfilePage(),
                    ),
                    GoRoute(
                      name: PreferencesPage.routeName,
                      path: PreferencesPage.routeName,
                      builder: (context, state) => const PreferencesPage(),
                    ),
                    GoRoute(
                      name: FeedbackPage.routeName,
                      path: FeedbackPage.routeName,
                      builder: (context, state) => const FeedbackPage(),
                    ),
                    GoRoute(
                      name: ArchivedNotesPage.routeName,
                      path: ArchivedNotesPage.routeName,
                      builder: (context, state) => const ArchivedNotesPage(),
                    ),
                    GoRoute(
                      name: CalendarPage.routeName,
                      path: CalendarPage.routeName,
                      builder: (context, state) => const CalendarPage(),
                    ),
                  ]),
            ],
          ),

          //_homeGoRoute(parentKey: key),

          GoRoute(
            parentNavigatorKey: key,
            name: VerifyEmailPage.routeName,
            path: "/${VerifyEmailPage.routeName}",
            builder: (context, state) => const VerifyEmailPage(),
          ),

          GoRoute(
            /// Login router
            parentNavigatorKey: key,
            name: LoginPage.routeName,
            path: "/${LoginPage.routeName}",
            redirect: (ctx, state) {
              if (authBloc.state.status == AuthenticationStatus.authenticated) {
                return "/${NotesPage.routeName}";
              }
              return null;
            },
            builder: (context, state) => const LoginPage(),
          ),
        ],
      );
}

/// Where to send the user for [location] because of their session, or null
/// to let the routes decide.
///
/// The router runs it again whenever [AuthenticationBloc] emits, so signing
/// in or out moves the user by itself: pages never navigate after an auth
/// call, which would race the (asynchronous) sign-out. Signed-out users can
/// only see [LoginPage]; signed-in users never see it.
@visibleForTesting
String? redirectForAuth(AuthState auth, String location) {
  const loginPath = "/${LoginPage.routeName}";
  if (!auth.isAuthenticated) {
    return location == loginPath ? null : loginPath;
  }
  if (location == loginPath && !auth.user.needsEmailVerification) {
    return "/${NotesPage.routeName}";
  }
  return redirectForEmailVerification(auth, location);
}

/// Where to send the user for [location] because of email verification, or
/// null to let the routes decide.
///
/// A user with an unverified email address can only see [VerifyEmailPage],
/// which also lets them log out; the page is useless to everyone else.
/// Firestore denies their requests anyway, this only avoids showing empty
/// pages.
@visibleForTesting
String? redirectForEmailVerification(AuthState auth, String location) {
  const verifyPath = "/${VerifyEmailPage.routeName}";
  if (auth.isAuthenticated && auth.user.needsEmailVerification) {
    return location == verifyPath ? null : verifyPath;
  }
  if (location == verifyPath) {
    return auth.isAuthenticated
        ? "/${NotesPage.routeName}"
        : "/${LoginPage.routeName}";
  }
  return null;
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
