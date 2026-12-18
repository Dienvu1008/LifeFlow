package app.lifeflow.lifeflow_app

import android.app.Activity
import android.content.Intent
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.Executors

/**
 * S5-3f (ADR-0156): saving a large file (an export's .zip) where the person
 * chooses, as a stream. The file picker plugin's save takes the bytes through
 * the platform channel, so a file of 1 or 2 GB would be held in memory twice
 * and fail; here the system's "save as" gives a place, and the file is copied
 * into it from disk in 1 MB pieces, off the main thread.
 *
 *   app.lifeflow/files  saveFileFrom {path, name, mime} -> true (saved),
 *                       false (cancelled), or an error (nothing kept).
 */
class MainActivity : FlutterActivity() {
    private var pending: MethodChannel.Result? = null
    private var pendingPath: String? = null
    private val io = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method != "saveFileFrom") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val path = call.argument<String>("path")
            val name = call.argument<String>("name")
            val mime = call.argument<String>("mime") ?: "application/octet-stream"
            if (path == null || name == null || !File(path).isFile) {
                result.error("bad_args", "A file to save and its name are needed", null)
                return@setMethodCallHandler
            }
            if (pending != null) {
                result.error("busy", "A save is already open", null)
                return@setMethodCallHandler
            }
            val intent = Intent(Intent.ACTION_CREATE_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType(mime)
                .putExtra(Intent.EXTRA_TITLE, name)
            pending = result
            pendingPath = path
            try {
                @Suppress("DEPRECATION")
                startActivityForResult(intent, SAVE_REQUEST)
            } catch (e: Exception) {
                pending = null
                pendingPath = null
                result.error("no_picker", e.message, null)
            }
        }
    }

    @Deprecated("Kept for the file save above; the plugins still use it")
    @Suppress("DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode != SAVE_REQUEST) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val result = pending ?: return
        val path = pendingPath
        pending = null
        pendingPath = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null || path == null) {
            result.success(false)
            return
        }
        io.execute {
            try {
                val out = contentResolver.openOutputStream(uri, "wt") ?: throw IllegalStateException("The place chosen cannot be written")
                out.use { sink -> File(path).inputStream().use { it.copyTo(sink, 1 shl 20) } }
                main.post { result.success(true) }
            } catch (e: Exception) {
                // A part of the file is not left where the person looks for it.
                try {
                    DocumentsContract.deleteDocument(contentResolver, uri)
                } catch (_: Exception) {
                }
                main.post { result.error("write_failed", e.message, null) }
            }
        }
    }

    companion object {
        private const val CHANNEL = "app.lifeflow/files"

        /** "LF": away from the plugins' own request codes. */
        private const val SAVE_REQUEST = 0x4C46
    }
}
