package studio.morrow.workspace;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.StatFs;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Separate, resumable Qwen 3.5 9B package manager.
 *
 * This class is intentionally separate from the existing QwenFiles manager:
 * it never reuses or overwrites the Qwen 3.5 4B filenames.
 *
 * Integration still requires MainActivity.Bridge methods and a QwenEngine
 * profile that starts the existing native llama.cpp server with these paths.
 */
public final class Qwen9BFiles {
    private static final String MODEL_URL =
        "https://huggingface.co/jc-builds/Qwen3.5-9B-VLM-Q4_K_M-GGUF/resolve/main/Qwen3.5-9B-Q4_K_M.gguf";
    private static final String VISION_URL =
        "https://huggingface.co/jc-builds/Qwen3.5-9B-VLM-Q4_K_M-GGUF/resolve/main/mmproj-F16.gguf";
    private static final String MODEL_SHA256 =
        "03b74727a860a56338e042c4420bb3f04b2fec5734175f4cb9fa853daf52b7e8";
    private static final String VISION_SHA256 =
        "f70dc3509053962b0d0d3ee8a7eacebf5d60aa560cad78254ae8698516ae029f";

    private static final long MIN_FREE_BYTES = 8_000_000_000L;
    private static final int BUFFER_SIZE = 1024 * 1024;

    public interface Listener {
        void onState(String state);
    }

    private static final class Artifact {
        final String url, name, sha256;
        Artifact(String url, String name, String sha256) {
            this.url = url; this.name = name; this.sha256 = sha256;
        }
    }

    private static final Artifact[] ARTIFACTS = {
        new Artifact(MODEL_URL, "qwen35-9b-q4km.gguf", MODEL_SHA256),
        new Artifact(VISION_URL, "qwen35-9b-mmproj-f16.gguf", VISION_SHA256)
    };

    private final Context context;
    private final File directory;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private final AtomicBoolean cancelled = new AtomicBoolean(false);
    private volatile boolean running = false;
    private volatile Boolean installedCache = null;
    private volatile String state = "not-installed";
    private Listener listener;

    public Qwen9BFiles(Context context) {
        this.context = context.getApplicationContext();
        directory = new File(this.context.getFilesDir(), "morrow-qwen-9b");
    }

    public synchronized String status() {
        if (running) return state;
        if (isInstalled()) return "ready";
        if (hasPartial()) return state.startsWith("error:") ? state : "paused";
        return state;
    }

    public synchronized void start(Listener callback) {
        if (running) return;
        if (isInstalled()) { publish("ready"); return; }
        String incompatibility = unsupported();
        if (!incompatibility.isEmpty()) {
            publish("unsupported:" + incompatibility);
            return;
        }
        listener = callback;
        cancelled.set(false);
        running = true;
        worker.execute(() -> {
            try {
                if (!directory.exists() && !directory.mkdirs())
                    throw new IllegalStateException("Could not create the private model folder.");
                long free = new StatFs(directory.getAbsolutePath()).getAvailableBytes();
                if (free < MIN_FREE_BYTES)
                    throw new IllegalStateException("Free at least 8 GB of storage before downloading Qwen 3.5 9B.");
                for (Artifact artifact : ARTIFACTS) {
                    checkCancelled();
                    File target = new File(directory, artifact.name);
                    if (isValid(target, artifact.sha256)) continue;
                    File partial = new File(directory, artifact.name + ".part");
                    download(artifact, partial);
                    publish("verifying:" + artifact.name);
                    if (!isValid(partial, artifact.sha256)) {
                        // A corrupt partial cannot safely be resumed.
                        // Delete it so a future retry starts cleanly.
                        //noinspection ResultOfMethodCallIgnored
                        partial.delete();
                        throw new IllegalStateException("Integrity check failed for " + artifact.name + ". Please retry.");
                    }
                    if (target.exists() && !target.delete())
                        throw new IllegalStateException("Could not replace the old " + artifact.name + ".");
                    if (!partial.renameTo(target))
                        throw new IllegalStateException("Could not finalize " + artifact.name + ".");
                }
                markVerified();
                publish("ready");
            } catch (InterruptedException e) {
                publish("paused");
            } catch (Exception e) {
                publish("error:" + (e.getMessage() == null ? "Download failed." : e.getMessage()));
            } finally {
                synchronized (Qwen9BFiles.this) { running = false; }
            }
        });
    }

    public synchronized void cancel() {
        cancelled.set(true);
    }

    public synchronized void delete() {
        if (running) return;
        deleteTree(directory);
        installedCache = false;
        state = "not-installed";
        publish(state);
    }

    public File modelFile() { return new File(directory, ARTIFACTS[0].name); }
    public File visionFile() { return new File(directory, ARTIFACTS[1].name); }

    // Method names intentionally match the existing QwenEngine smali contract.
    public File model() { return modelFile(); }
    public File vision() { return visionFile(); }

    // Native engine preflight contract, kept separate from the 4B profile.
    public boolean ready() { return isInstalled(); }

    public String unsupported() {
        if (android.os.Build.VERSION.SDK_INT < 28 || !android.os.Process.is64Bit())
            return "Qwen 3.5 9B needs 64-bit Android 9 or later.";
        android.app.ActivityManager manager =
            (android.app.ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
        if (manager == null) return "Could not check device memory for Qwen 3.5 9B.";
        android.app.ActivityManager.MemoryInfo info = new android.app.ActivityManager.MemoryInfo();
        manager.getMemoryInfo(info);
        // Android may exclude firmware-reserved memory on some 12 GB-class phones.
        if (info.totalMem < 10_000_000_000L)
            return "Qwen 3.5 9B requires a phone in the 12 GB RAM class. Android reports less than 10 GB on this device. Use Cloud AI or Qwen 4B.";
        return "";
    }

    /** Prevent a 9B inference launch when Android reports critically low free RAM. */
    public String runtimeMemoryWarning() {
        android.app.ActivityManager manager =
            (android.app.ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
        if (manager == null) return "Could not check available memory before starting Qwen 9B.";
        android.app.ActivityManager.MemoryInfo info = new android.app.ActivityManager.MemoryInfo();
        manager.getMemoryInfo(info);
        if (info.lowMemory) {
            return "Qwen 9B was stopped before startup because Android reports less than 5 GB of available RAM. Close other apps and try again.";
        }
        return "";
    }

    /** Returns the tail of the native server log for an actionable inference error. */
    public String nativeDiagnostics() {
        File log = new File(context.getCacheDir(), "qwen9b-native.log");
        if (!log.isFile()) return "";
        try (RandomAccessFile input = new RandomAccessFile(log, "r")) {
            long length = input.length();
            long start = Math.max(0L, length - 6000L);
            input.seek(start);
            byte[] bytes = new byte[(int) (length - start)];
            input.readFully(bytes);
            return new String(bytes, java.nio.charset.StandardCharsets.UTF_8).trim();
        } catch (Exception e) {
            return "Could not read native log: " + e.getMessage();
        }
    }

    private boolean isInstalled() {
        File model = modelFile();
        File vision = visionFile();
        if (Boolean.TRUE.equals(installedCache))
            return model.isFile() && model.length() > 0 && vision.isFile() && vision.length() > 0;
        File marker = new File(directory, ".qwen9b-verified");
        if (marker.isFile() && model.isFile() && model.length() > 0
                && vision.isFile() && vision.length() > 0) {
            installedCache = true;
            return true;
        }
        for (Artifact a : ARTIFACTS) {
            if (!isValid(new File(directory, a.name), a.sha256)) {
                installedCache = false;
                return false;
            }
        }
        markVerified();
        return true;
    }

    private void markVerified() {
        try {
            if (!directory.exists()) directory.mkdirs();
            new File(directory, ".qwen9b-verified").createNewFile();
            installedCache = true;
        } catch (Exception ignored) {
            installedCache = null;
        }
    }

    private boolean hasPartial() {
        for (Artifact a : ARTIFACTS)
            if (new File(directory, a.name + ".part").exists()) return true;
        return false;
    }

    private void download(Artifact artifact, File partial) throws Exception {
        long offset = partial.exists() ? partial.length() : 0L;
        HttpURLConnection connection = (HttpURLConnection) new URL(artifact.url).openConnection();
        connection.setInstanceFollowRedirects(true);
        connection.setConnectTimeout(30_000);
        connection.setReadTimeout(60_000);
        connection.setRequestProperty("Accept-Encoding", "identity");
        if (offset > 0) connection.setRequestProperty("Range", "bytes=" + offset + "-");
        try {
            int code = connection.getResponseCode();
            boolean append = offset > 0 && code == HttpURLConnection.HTTP_PARTIAL;
            if (offset > 0 && code == HttpURLConnection.HTTP_OK) {
                // Server ignored Range; restart rather than append duplicate bytes.
                offset = 0;
            } else if (code != HttpURLConnection.HTTP_OK && code != HttpURLConnection.HTTP_PARTIAL) {
                throw new IllegalStateException("Model host returned HTTP " + code + ".");
            }
            String range = connection.getHeaderField("Content-Range");
            if (append && (range == null || !range.startsWith("bytes " + offset + "-")))
                throw new IllegalStateException("The model host returned an invalid resume range.");
            long total = connection.getContentLengthLong();
            if (append && total > 0) total += offset;
            final long totalBytes = total;
            try (InputStream in = connection.getInputStream();
                 FileOutputStream out = new FileOutputStream(partial, append)) {
                byte[] buffer = new byte[BUFFER_SIZE];
                long received = offset;
                int count;
                while ((count = in.read(buffer)) != -1) {
                    checkCancelled();
                    out.write(buffer, 0, count);
                    received += count;
                    int percent = totalBytes > 0
                        ? (int) Math.min(99, (received * 100L) / totalBytes) : -1;
                    publish("downloading:" + artifact.name + ":" + percent);
                }
                out.getFD().sync();
            }
        } finally {
            connection.disconnect();
        }
    }

    private static boolean isValid(File file, String expected) {
        if (!file.isFile() || file.length() == 0) return false;
        try (InputStream in = new FileInputStream(file)) {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] buffer = new byte[BUFFER_SIZE];
            int count;
            while ((count = in.read(buffer)) != -1) digest.update(buffer, 0, count);
            StringBuilder hex = new StringBuilder();
            for (byte b : digest.digest()) hex.append(String.format(Locale.US, "%02x", b & 0xff));
            return expected.equals(hex.toString());
        } catch (Exception ignored) { return false; }
    }

    private void checkCancelled() throws InterruptedException {
        if (cancelled.get() || Thread.currentThread().isInterrupted())
            throw new InterruptedException("Download paused.");
    }

    private void publish(String next) {
        state = next;
        Listener target = listener;
        if (target != null) main.post(() -> target.onState(next));
    }

    private static void deleteTree(File file) {
        if (file == null || !file.exists()) return;
        if (file.isDirectory()) {
            File[] children = file.listFiles();
            if (children != null) for (File child : children) deleteTree(child);
        }
        //noinspection ResultOfMethodCallIgnored
        file.delete();
    }
}
