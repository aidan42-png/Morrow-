# Qwen 3.5 9B integration

This branch reconstructs the parts of the feature that can be prepared from the supplied APK and web assets. It keeps the existing Qwen 3.5 4B profile separate.

## Model package

The selected package is [jc-builds/Qwen3.5-9B-VLM-Q4_K_M-GGUF](https://huggingface.co/jc-builds/Qwen3.5-9B-VLM-Q4_K_M-GGUF), a Q4_K_M GGUF model with a matching F16 vision projector. Both files are required for image understanding.

| File | Download size | SHA-256 |
|---|---:|---|
| `Qwen3.5-9B-Q4_K_M.gguf` | 5.68 GB | `03b74727a860a56338e042c4420bb3f04b2fec5734175f4cb9fa853daf52b7e8` |
| `mmproj-F16.gguf` | 918 MB | `f70dc3509053962b0d0d3ee8a7eacebf5d60aa560cad78254ae8698516ae029f` |

- Model: [direct download](https://huggingface.co/jc-builds/Qwen3.5-9B-VLM-Q4_K_M-GGUF/resolve/main/Qwen3.5-9B-Q4_K_M.gguf)
- Vision projector: [direct download](https://huggingface.co/jc-builds/Qwen3.5-9B-VLM-Q4_K_M-GGUF/resolve/main/mmproj-F16.gguf)
- License: Apache-2.0, as stated on the model repository.
- Machine-readable metadata: [`models/qwen35-9b.json`](../models/qwen35-9b.json)

The downloader source in [`android/reconstructed/Qwen9BFiles.java`](../android/reconstructed/Qwen9BFiles.java) downloads the two artifacts independently, resumes partial HTTP range downloads, checks SHA-256, stores them in a separate private directory, and refuses to overwrite the 4B files. It asks for at least 8 GB of free storage before starting.

## What was recovered from Morrow v1.5

The provided ZIP contains the production APK, web workspace source, Android WebView bridge scripts, a Python gateway, and native llama.cpp shared libraries. It does not contain a Gradle/Android Studio project.

The APK's DEX contains the compiled classes `MainActivity`, `QwenFiles`, and `QwenEngine`. Its JavaScript bridge currently exposes only these Qwen methods: `askQwen`, `downloadQwen`, `deleteQwen`, `qwenStatus`, and `qwenResult`. The current Qwen downloader uses one fixed 4B model profile and filenames. The APK's bundled native launcher is a llama.cpp server binary and includes a `--mmproj` option, so the native runtime is the right place to run the 9B multimodal model.

The browser's bundled Wllama/WASM path is not a safe substitute for this model: it is a single-thread path with a 1 GB custom-upload limit in the current UI and does not provide the native multimodal server path used by the APK.

## Integration source added in this branch

- `models/qwen35-9b.json`: pinned model URLs, file names, quantization and SHA-256 digests.
- `android/reconstructed/Qwen9BFiles.java`: standalone Android downloader with resume and integrity verification. It now exposes the `model()`, `vision()`, `ready()`, and `unsupported()` method contract expected by the native engine.
- `recovered/smali/decoded/apk/smali/studio/morrow/workspace/Qwen9BEngine.smali`: isolated clone of the existing native engine profile, redirected to `Qwen9BFiles` and a distinct `morrow-qwen-9b` server alias. It uses a reduced 2048-token context, 128 batch, 64 micro-batch, and 256 image-token limit as a conservative initial profile.
- `recovered/smali/decoded/apk/smali/studio/morrow/workspace/MainActivity.smali` and `MainActivity$Bridge.smali`: separate 9B engine lifecycle and JavaScript bridge methods are now staged.
- `recovered/web/decoded/apk/assets/web/app.js` and `index.html`: a distinct 9B model picker entry, chat route, and Settings download/status/delete card are staged.
- `.github/workflows/build-morrow-qwen9b.yml`: rebuilds the original APK, compiles the Java model manager into `classes2.dex`, assembles the smali integration, signs the APK, and packages the output. It also runs `node --check` on the web app.
- `web/qwen35-9b-bridge.js`: guarded adapter for a future native bridge. It requires distinct `qwen9BStatus`, `downloadQwen9B`, `deleteQwen9B`, `askQwen9B`, and `qwen9BResult` methods. It deliberately does not alias 9B requests to the existing 4B methods.

## Remaining native integration

The Java downloader and web adapter are source components, not yet wired into the compiled APK. The following native changes are still required before 9B can run in Morrow:

1. Complete the build workflow and verify that the rebuilt APK assembles, signs, and contains both DEX files.
2. Test actual model downloads, Qwen 9B startup, text generation, and image understanding on a physical device. Structural build success does not prove device runtime compatibility or performance.
3. Add a 9B Settings card and Chat picker option in the actual web app source, and route prompts and images to the matching native engine.
4. Validate model download, pause/resume, SHA-256 verification, text generation, photo analysis, model switching, low-storage handling, and low-memory handling on a real ARM64 Android device.

The original Java source and Gradle project cannot be restored from this ZIP alone. A compiled APK does not contain the complete source project, and the Android signing key is not included. A rebuilt APK signed with a new key cannot update the existing installation in place; users would need a clean install unless the original signing key is recovered.

## Release safeguards

- Do not commit the multi-gigabyte model files or the 100+ MB APK to GitHub.
- Do not present the current v1.5 APK as having 9B support: it does not expose the required native bridge methods.
- Do not replace or delete the existing 4B files when adding the 9B profile.
- Do not publish a rebuilt APK until the native bridge is integrated and the app passes device tests.
