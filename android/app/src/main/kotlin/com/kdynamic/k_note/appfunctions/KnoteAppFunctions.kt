package com.kdynamic.k_note.appfunctions

import androidx.annotation.RequiresApi
import androidx.appfunctions.AppFunctionDeclaration
import androidx.appfunctions.AppFunctionInvalidArgumentException
import androidx.appfunctions.AppFunctionSerializable
import androidx.appfunctions.AppFunctionService
import androidx.appfunctions.AppFunctionServiceEntryPoint
import java.time.LocalDate
import java.time.format.DateTimeParseException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * The actions KNOTE offers to assistants (Gemini and other system agents)
 * through Android AppFunctions, on Android 16 and later. The compiler
 * generates the service declared in the manifest, `KnoteAppFunctionService`.
 * The same actions exist on iOS as App Intents (`ios/Runner/AppIntents/`).
 */
@RequiresApi(36)
@AppFunctionServiceEntryPoint(
    serviceName = "KnoteAppFunctionService",
    appFunctionXmlFileName = "knote_app_function_service",
)
abstract class KnoteAppFunctions : AppFunctionService() {
    private val store by lazy { KnoteStore() }

    /**
     * Creates a note in KNOTE, with a title, a text, or both.
     *
     * @param title The title of the note.
     * @param text The body of the note, as plain text.
     * @return The created note.
     */
    @AppFunctionDeclaration(isDescribedByKDoc = true)
    suspend fun createNote(title: String?, text: String?): CreatedNote =
        withContext(Dispatchers.IO) {
            val cleanTitle = title?.trim().orEmpty()
            val cleanText = text?.trim().orEmpty()
            if (cleanTitle.isEmpty() && cleanText.isEmpty()) {
                throw AppFunctionInvalidArgumentException("A note needs a title, a text, or both.")
            }
            val id = store.createNote(cleanTitle, cleanText)
            CreatedNote(id = id, title = cleanTitle)
        }

    /**
     * Adds a task to the KNOTE task list.
     *
     * @param title What there is to do.
     * @param dueDate The day the task is due, as an ISO 8601 date (YYYY-MM-DD),
     *   or null for no due date.
     * @return The created task.
     */
    @AppFunctionDeclaration(isDescribedByKDoc = true)
    suspend fun addTask(title: String, dueDate: String?): CreatedTask =
        withContext(Dispatchers.IO) {
            val cleanTitle = title.trim()
            if (cleanTitle.isEmpty()) {
                throw AppFunctionInvalidArgumentException("A task needs a title.")
            }
            val due = dueDate?.takeIf { it.isNotBlank() }?.let {
                try {
                    LocalDate.parse(it.trim())
                } catch (e: DateTimeParseException) {
                    throw AppFunctionInvalidArgumentException("dueDate must be YYYY-MM-DD, not '$it'.")
                }
            }
            val id = store.createTask(cleanTitle, due)
            CreatedTask(id = id, title = cleanTitle, dueDate = due?.toString())
        }
}

/** A note created in KNOTE. */
@AppFunctionSerializable(isDescribedByKDoc = true)
data class CreatedNote(
    /** The id of the note. */
    val id: String,
    /** The title of the note, empty if it has none. */
    val title: String,
)

/** A task created in KNOTE. */
@AppFunctionSerializable(isDescribedByKDoc = true)
data class CreatedTask(
    /** The id of the task. */
    val id: String,
    /** What there is to do. */
    val title: String,
    /** The day the task is due (YYYY-MM-DD), or null. */
    val dueDate: String?,
)
