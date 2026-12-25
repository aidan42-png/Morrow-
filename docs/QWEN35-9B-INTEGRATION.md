# Qwen 3.5 9B integration notes

This branch starts the 9B model integration without changing the existing 4B model.

## Model package

- GGUF source: [vultr/Qwen3.5-9B-GGUF](https://huggingface.co/vultr/Qwen3.5-9B-GGUF)
- Language model: `Qwen3.5-9B-Q4_K_M.gguf` (published size approximately 6.1 GB)
- Vision projector: `Qwen3.5-9B-mmproj-f16.gguf` (published size approximately 918 MB)
- License: Apache-2.0, inherited from Qwen/Qwen3.5-9B.
- Manifest: [`models/qwen35-9b.json`](../models/qwen35-9b.json)

The model and vision projector must both be downloaded, resumed independently, verified, and kept separate from the existing 4B files. Never replace or delete `qwen35-4b.gguf` or the 4B vision file when switching models.

## Runtime requirements

The APK's existing native bridge starts llama.cpp's server through `libmorrow-qwen.so`. The 9B model uses the same `qwen35` GGUF architecture and the same server interface, but must be launched with its own model and projector paths. Keep the 4B server settings unchanged. For the 9B profile, start conservatively with a 4,096-token context and quantized KV cache where supported; allow the runtime to report memory failures rather than claiming every device can run it.

The 9B model is not compatible with the browser's bundled Wllama path simply by changing a file picker limit. The Android native llama.cpp bridge is the appropriate inference path for the large GGUF and image projector.

## Android work still required

The supplied `Morrow-v1.5.zip` contains the compiled APK, web assets, native shared libraries, and gateway source, but does not contain the Android Studio/Gradle project or Java/Kotlin source. The APK's compiled DEX confirms that the current implementation has one fixed `QwenFiles` downloader and one `QwenEngine` profile; the bridge exposes only `askQwen`, `downloadQwen`, `deleteQwen`, `qwenStatus`, and `qwenResult`.

To finish the feature cleanly, restore the Android project and add a separate 9B model profile (or refactor the existing model manager into a parameterized manager), then expose 9B-specific bridge methods to the web UI. Add a Settings card with independent download/resume/delete/status controls and a Chat picker option. Test fresh download, interrupted/resumed download, integrity verification, text inference, image inference, switching back to 4B, and low-memory failure handling.

## Release safeguards

- Do not commit multi-gigabyte model weights or the 106 MB APK to the source repository.
- Do not ship a rebuilt APK until the native project can be rebuilt and the package is tested on an Android device.
- The original APK signing key is not included in the ZIP. A rebuild signed with a new key will not install as an in-place update over the existing signed app; preserve/export user data and clearly communicate the signing change before release.
