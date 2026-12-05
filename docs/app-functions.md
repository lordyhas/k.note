# Assistant actions (AppFunctions and App Intents)

KNOTE offers two actions to the assistants of the system, so a user can say
"add a task to KNOTE" without opening the app:

| Action | Parameters | Result |
| --- | --- | --- |
| `createNote` | `title`, `text` (plain text; at least one of them) | the note's id and title |
| `addTask` | `title`, `dueDate` (optional) | the task's id, title and due date |

The note goes to the top level (no folder) with the default color; the task
has no reminder, no repeat and no steps. The user must be signed in to KNOTE
with a verified email, as `firestore.rules` requires; otherwise the action
fails with a message saying so.

Both platforms write to Firestore with the native Firebase SDK, which shares
the session and the offline cache of the Flutter app. The documents must stay
the same as what `NoteModel.asMap` and `CheckList.asMap` write, and what
`noteKeys()` and `taskKeys()` accept in `firestore.rules`: when one of them
changes, update `KnoteStore.kt` and `KnoteStore.swift` too. A write waits up
to 5 seconds for the server, so a rejected write is reported; offline, it
counts as done after that and syncs later, as in the app.

## Android: AppFunctions

Android 16 (API 36) and later, with `androidx.appfunctions` 1.0.0. On older
versions the service is not registered and nothing changes.

- `android/app/src/main/kotlin/com/kdynamic/k_note/appfunctions/KnoteAppFunctions.kt`:
  the functions, on an abstract `AppFunctionService` annotated with
  `@AppFunctionServiceEntryPoint`. The KDoc is the description the assistant
  reads (`isDescribedByKDoc = true`).
- `KnoteStore.kt`: the Firestore writes.
- KSP generates `KnoteAppFunctionService` and `knote_app_function_service.xml`;
  the service and `res/xml/app_metadata.xml` (instructions for the
  assistant) are declared in `AndroidManifest.xml`.
- Callers need `EXECUTE_APP_FUNCTIONS`, granted to system assistants such as
  Gemini, not to ordinary apps.

To try it on an Android 16 device or emulator, after signing in to the app:

```sh
adb shell cmd app_function list-app-functions --package com.kdynamic.k_note
adb shell "cmd app_function execute-app-function --package com.kdynamic.k_note \
  --function 'com.kdynamic.k_note.appfunctions.KnoteAppFunctions#addTask' \
  --parameters '{\"title\": \"Buy milk\", \"dueDate\": \"2026-12-24\"}'"
```

## iOS: App Intents

Status: **written, not built or tested yet**. The iOS app is not configured
(`firebase_options.dart` has no iOS options, there is no
`GoogleService-Info.plist`), so this code is a starting point.

- `ios/Runner/AppIntents/KnoteIntents.swift`: `CreateNoteIntent`,
  `AddTaskIntent` and `KnoteShortcuts` (Siri phrases, Shortcuts, Spotlight).
  iOS 16 and later; the app's deployment target stays 15.0.
- `ios/Runner/AppIntents/KnoteStore.swift`: the Firestore writes. It calls
  `FirebaseApp.configure()` if the Flutter engine has not done it yet, which
  needs `GoogleService-Info.plist` in `Runner`.
- Both files are in the Runner target (`project.pbxproj`).

To finish the iOS side:

1. Add the iOS app to the `k8note` Firebase project and run
   `flutterfire configure` (adds the iOS options and `GoogleService-Info.plist`).
2. Build in Xcode. The app uses Swift Package Manager: if `import FirebaseAuth`
   or `import FirebaseFirestore` is not found, add the `firebase-ios-sdk`
   package to the Runner target (products FirebaseAuth and FirebaseFirestore,
   the version used by the FlutterFire plugins).
3. Check that `FirebaseApp.configure()` from an intent and
   `Firebase.initializeApp` in Dart work together (an intent run before and
   after opening the app).
4. Run the intents from the Shortcuts app, then by voice.
5. Translate the titles and phrases (an `AppShortcuts.xcstrings` catalog for
   French) and, for Apple Intelligence, see whether the intents can adopt an
   app schema.
