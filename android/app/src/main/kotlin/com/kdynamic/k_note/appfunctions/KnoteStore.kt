package com.kdynamic.k_note.appfunctions

import androidx.appfunctions.AppFunctionPermissionRequiredException
import com.google.android.gms.tasks.Task
import com.google.firebase.Timestamp
import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.auth.FirebaseUser
import com.google.firebase.firestore.FirebaseFirestore
import java.time.LocalDate
import java.time.ZoneId
import java.util.Date
import java.util.UUID
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withTimeoutOrNull
import org.json.JSONArray
import org.json.JSONObject

/**
 * Writes notes and tasks for the signed-in user, outside the Flutter UI.
 *
 * The documents must match what the Dart models write (`NoteModel.asMap`,
 * `CheckList.asMap` in `lib/domain/models/`) and what `firestore.rules`
 * accepts (`noteKeys()`, `taskKeys()`): change them together. The native
 * Firebase SDK shares the session and the offline cache of the Flutter app.
 */
internal class KnoteStore(
    private val auth: FirebaseAuth = FirebaseAuth.getInstance(),
    private val firestore: FirebaseFirestore = FirebaseFirestore.getInstance(),
) {
    /** The signed-in user the rules accept: verified email, not anonymous. */
    private fun requireUser(): FirebaseUser {
        val user = auth.currentUser
            ?: throw AppFunctionPermissionRequiredException("Sign in to KNOTE first.")
        if (user.isAnonymous || !user.isEmailVerified) {
            throw AppFunctionPermissionRequiredException(
                "Verify the email address of the KNOTE account first."
            )
        }
        return user
    }

    /** Creates a note at the top level (no folder); returns its id. */
    suspend fun createNote(title: String?, text: String?): String {
        val user = requireUser()
        val id = UUID.randomUUID().toString()
        val now = Timestamp.now()
        val note = hashMapOf<String, Any?>(
            "id" to id,
            "title" to (title ?: ""),
            "text" to quillDelta(text ?: ""),
            "creation_time" to now,
            "last_time" to now,
            "is_deleted" to false,
            "permanent_delete_date" to null,
            "color" to NOTE_COLOR,
            "reminder_date" to null,
            "is_archived" to false,
            "email" to user.email,
            "is_locked" to false,
            "saving_mode" to 0L,
            "folder_id" to null,
        )
        write(firestore.collection("users").document(user.uid)
            .collection("notes").document(id).set(note))
        return id
    }

    /** Creates a task, due on [dueDate] (local midnight) if given; returns its id. */
    suspend fun createTask(title: String, dueDate: LocalDate?): String {
        val user = requireUser()
        val id = UUID.randomUUID().toString()
        val now = Timestamp.now()
        val due = dueDate?.let {
            Timestamp(Date.from(it.atStartOfDay(ZoneId.systemDefault()).toInstant()))
        }
        val task = hashMapOf<String, Any?>(
            "id" to id,
            "title" to title,
            "is_all_checked" to false,
            "list" to emptyList<Any>(),
            "color" to TASK_COLOR,
            "creation_time" to now,
            "last_time" to now,
            "is_important" to false,
            "is_my_day" to false,
            "due_date" to due,
            "reminder_time" to null,
            "repeat" to null,
            "note" to null,
        )
        write(firestore.collection("users").document(user.uid)
            .collection("tasks").document(id).set(task))
        return id
    }

    /**
     * Waits for the server to accept the write, so a rules rejection is
     * reported. Offline, Firestore only completes it once back online: the
     * write is already in the local cache and will sync, so after a while
     * it counts as done (as `saveInBackground` does in the app).
     */
    private suspend fun write(task: Task<Void>) {
        withTimeoutOrNull(WRITE_TIMEOUT_MS) { task.await() }
    }

    companion object {
        /** `Colors.cyan`, the default of `NoteModel`. */
        private const val NOTE_COLOR = 0xFF00BCD4L

        /** `Colors.white`, the default of `CheckList`. */
        private const val TASK_COLOR = 0xFFFFFFFFL

        private const val WRITE_TIMEOUT_MS = 5_000L

        /** The body of a note: a Quill delta, as the note editor saves it. */
        fun quillDelta(text: String): String {
            val body = if (text.endsWith("\n")) text else "$text\n"
            return JSONArray().put(JSONObject().put("insert", body)).toString()
        }
    }
}

private suspend fun <T> Task<T>.await(): T = suspendCancellableCoroutine { cont ->
    addOnCompleteListener { task ->
        val error = task.exception
        if (error != null) cont.resumeWithException(error) else cont.resume(task.result)
    }
}
