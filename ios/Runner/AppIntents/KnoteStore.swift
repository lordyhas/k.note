import FirebaseAuth
import FirebaseCore
import FirebaseFirestore
import Foundation

/// Writes notes and tasks for the signed-in user, outside the Flutter UI.
///
/// The documents must match what the Dart models write (`NoteModel.asMap`,
/// `CheckList.asMap` in `lib/domain/models/`) and what `firestore.rules`
/// accepts (`noteKeys()`, `taskKeys()`): change them together, and the
/// Android version (`android/app/.../appfunctions/KnoteStore.kt`) too. The
/// native Firebase SDK shares the session and the offline cache of the app.
///
/// Not built or tested yet: iOS is not configured (see docs/app-functions.md).
enum KnoteStore {
  /// `Colors.cyan`, the default of `NoteModel`.
  private static let noteColor: Int64 = 0xFF00_BCD4
  /// `Colors.white`, the default of `CheckList`.
  private static let taskColor: Int64 = 0xFFFF_FFFF
  private static let writeTimeout: TimeInterval = 5

  /// Creates a note at the top level (no folder); returns its id.
  static func createNote(title: String, text: String) async throws -> String {
    let user = try requireUser()
    let id = UUID().uuidString.lowercased()
    let now = Timestamp(date: Date())
    let note: [String: Any] = [
      "id": id,
      "title": title,
      "text": try quillDelta(text),
      "creation_time": now,
      "last_time": now,
      "is_deleted": false,
      "permanent_delete_date": NSNull(),
      "color": noteColor,
      "reminder_date": NSNull(),
      "is_archived": false,
      "email": user.email ?? NSNull(),
      "is_locked": false,
      "saving_mode": 0,
      "folder_id": NSNull(),
    ]
    try await write(userDocument(user).collection("notes").document(id), note)
    return id
  }

  /// Creates a task, due on the day of `dueDate` (local midnight) if given;
  /// returns its id.
  static func createTask(title: String, dueDate: Date?) async throws -> String {
    let user = try requireUser()
    let id = UUID().uuidString.lowercased()
    let now = Timestamp(date: Date())
    let due: Any = dueDate.map {
      Timestamp(date: Calendar.current.startOfDay(for: $0))
    } ?? NSNull()
    let task: [String: Any] = [
      "id": id,
      "title": title,
      "is_all_checked": false,
      "list": [Any](),
      "color": taskColor,
      "creation_time": now,
      "last_time": now,
      "is_important": false,
      "is_my_day": false,
      "due_date": due,
      "reminder_time": NSNull(),
      "repeat": NSNull(),
      "note": NSNull(),
    ]
    try await write(userDocument(user).collection("tasks").document(id), task)
    return id
  }

  /// The body of a note: a Quill delta, as the note editor saves it.
  static func quillDelta(_ text: String) throws -> String {
    let body = text.hasSuffix("\n") ? text : text + "\n"
    let data = try JSONSerialization.data(withJSONObject: [["insert": body]])
    return String(decoding: data, as: UTF8.self)
  }

  /// The signed-in user the rules accept: verified email, not anonymous.
  private static func requireUser() throws -> FirebaseAuth.User {
    // The intent may run before the Flutter engine has initialized Firebase.
    if FirebaseApp.app() == nil { FirebaseApp.configure() }
    guard let user = Auth.auth().currentUser else { throw KnoteIntentError.signedOut }
    guard !user.isAnonymous, user.isEmailVerified else { throw KnoteIntentError.emailNotVerified }
    return user
  }

  private static func userDocument(_ user: FirebaseAuth.User) -> DocumentReference {
    Firestore.firestore().collection("users").document(user.uid)
  }

  /// Waits for the server to accept the write, so a rules rejection is
  /// reported. Offline, Firestore only completes it once back online: the
  /// write is already in the local cache and will sync, so after a while it
  /// counts as done (as `saveInBackground` does in the app).
  private static func write(_ ref: DocumentReference, _ data: [String: Any]) async throws {
    try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
      let once = ResumeOnce(continuation)
      ref.setData(data) { error in once.resume(error) }
      DispatchQueue.global().asyncAfter(deadline: .now() + writeTimeout) { once.resume(nil) }
    }
  }
}

/// Resumes a continuation once: with the write's result or at the timeout.
private final class ResumeOnce: @unchecked Sendable {
  private let lock = NSLock()
  private var continuation: CheckedContinuation<Void, Error>?

  init(_ continuation: CheckedContinuation<Void, Error>) { self.continuation = continuation }

  func resume(_ error: Error?) {
    lock.lock()
    let pending = continuation
    continuation = nil
    lock.unlock()
    if let error { pending?.resume(throwing: error) } else { pending?.resume() }
  }
}

@available(iOS 16.0, *)
enum KnoteIntentError: Error, CustomLocalizedStringResourceConvertible {
  case signedOut
  case emailNotVerified
  case emptyNote
  case emptyTask

  var localizedStringResource: LocalizedStringResource {
    switch self {
    case .signedOut: return "Sign in to KNOTE first."
    case .emailNotVerified: return "Verify the email address of your KNOTE account first."
    case .emptyNote: return "A note needs a title, a text, or both."
    case .emptyTask: return "A task needs a title."
    }
  }
}
