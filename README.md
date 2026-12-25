# Morrow Studio

Morrow Studio is an Android-first AI workspace with cloud chat, image generation/editing, and on-device inference.

## Offline models

- **Qwen 3.5 4B** — existing model in the supplied v1.5 APK. Its current downloader and native bridge remain unchanged in that APK.
- **Qwen 3.5 9B** — additional Q4_K_M multimodal model package prepared on the `work/qwen-3.5-9b` branch. It has a separate model manifest, a resumable Android downloader source file, and a guarded web-bridge adapter.

## Important build status

The supplied v1.5 ZIP includes the compiled APK and web/gateway assets, but not the Android Gradle project or Java/Kotlin source. The APK currently exposes only the 4B native bridge methods. The 9B downloader and adapter in this branch are **not yet wired into a rebuilt APK**, so the current installed v1.5 app does not gain 9B support from these source files alone.

See [Qwen 3.5 9B integration notes](docs/QWEN35-9B-INTEGRATION.md) for the recovered APK details, pinned model artifacts and remaining native integration steps. Do not replace the existing 4B files with the 9B files.
