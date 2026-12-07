import AppIntents
import Foundation

// The actions KNOTE offers to Siri, Shortcuts, Spotlight and Apple
// Intelligence, the iOS counterpart of the Android AppFunctions
// (android/app/.../appfunctions/KnoteAppFunctions.kt): keep them in step.
// Not built or tested yet: iOS is not configured (see docs/app-functions.md).

@available(iOS 16.0, *)
struct CreateNoteIntent: AppIntent {
  static var title: LocalizedStringResource = "Create a note"
  static var description = IntentDescription("Creates a note in KNOTE, with a title, a text, or both.")

  @Parameter(title: "Title")
  var noteTitle: String?

  @Parameter(title: "Text")
  var text: String?

  static var parameterSummary: some ParameterSummary {
    Summary("Create a note \(\.$noteTitle)") {
      \.$text
    }
  }

  func perform() async throws -> some IntentResult & ReturnsValue<String> & ProvidesDialog {
    let title = noteTitle?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    let body = text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    guard !title.isEmpty || !body.isEmpty else { throw KnoteIntentError.emptyNote }
    let id = try await KnoteStore.createNote(title: title, text: body)
    return .result(value: id, dialog: "Note saved in KNOTE.")
  }
}

@available(iOS 16.0, *)
struct AddTaskIntent: AppIntent {
  static var title: LocalizedStringResource = "Add a task"
  static var description = IntentDescription("Adds a task to the KNOTE task list, optionally with a due date.")

  @Parameter(title: "Title")
  var taskTitle: String

  @Parameter(title: "Due date")
  var dueDate: Date?

  static var parameterSummary: some ParameterSummary {
    Summary("Add \(\.$taskTitle) to KNOTE") {
      \.$dueDate
    }
  }

  func perform() async throws -> some IntentResult & ReturnsValue<String> & ProvidesDialog {
    let title = taskTitle.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !title.isEmpty else { throw KnoteIntentError.emptyTask }
    let id = try await KnoteStore.createTask(title: title, dueDate: dueDate)
    return .result(value: id, dialog: "Task added to KNOTE.")
  }
}

/// Makes the intents available to Siri and Spotlight without setup. Every
/// phrase must contain the app name.
@available(iOS 16.0, *)
struct KnoteShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: CreateNoteIntent(),
      phrases: [
        "Create a note in \(.applicationName)",
        "New \(.applicationName) note",
      ],
      shortTitle: "New note",
      systemImageName: "note.text"
    )
    AppShortcut(
      intent: AddTaskIntent(),
      phrases: [
        "Add a task in \(.applicationName)",
        "New \(.applicationName) task",
      ],
      shortTitle: "New task",
      systemImageName: "checklist"
    )
  }
}
