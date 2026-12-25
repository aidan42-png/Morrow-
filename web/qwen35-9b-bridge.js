/**
 * Small web-side adapter for the separately installed Qwen 3.5 9B profile.
 *
 * The v1.5 APK currently exposes only the 4B bridge methods. This adapter
 * intentionally refuses to alias 9B calls to the 4B methods: doing so would
 * load the wrong weights and could overwrite the 4B installation.
 */
export const QWEN35_9B = Object.freeze({
  id: "qwen9b",
  label: "Qwen 3.5 9B · On-device",
  modelFile: "qwen35-9b-q4km.gguf",
  visionFile: "qwen35-9b-mmproj-f16.gguf",
  minimumFreeBytes: 8_000_000_000,
  contextTokens: 4096
});

export function supportsQwen9B(bridge) {
  return Boolean(
    bridge &&
    typeof bridge.qwen9BStatus === "function" &&
    typeof bridge.downloadQwen9B === "function" &&
    typeof bridge.deleteQwen9B === "function" &&
    typeof bridge.askQwen9B === "function" &&
    typeof bridge.qwen9BResult === "function"
  );
}

export function qwen9BStatus(bridge) {
  if (!supportsQwen9B(bridge)) return "unsupported:Update Morrow to a build with the Qwen 3.5 9B native runtime.";
  try {
    return String(bridge.qwen9BStatus());
  } catch (error) {
    return "error:" + (error?.message || "Could not read Qwen 3.5 9B status.");
  }
}

export function downloadQwen9B(bridge) {
  if (!supportsQwen9B(bridge)) throw new Error(qwen9BStatus(bridge).slice(11));
  if (!bridge.downloadQwen9B()) throw new Error("Qwen 3.5 9B download is already running or unavailable.");
}

export function deleteQwen9B(bridge) {
  if (!supportsQwen9B(bridge)) throw new Error(qwen9BStatus(bridge).slice(11));
  if (!bridge.deleteQwen9B()) throw new Error("Could not remove the Qwen 3.5 9B model files.");
}

export function askQwen9B(bridge, payload) {
  if (!supportsQwen9B(bridge)) throw new Error(qwen9BStatus(bridge).slice(11));
  if (qwen9BStatus(bridge) !== "ready") throw new Error("Download Qwen 3.5 9B in Settings first.");
  if (!bridge.askQwen9B(JSON.stringify(payload))) throw new Error("Qwen 3.5 9B could not start. Check available memory and try again.");
}

export function qwen9BResult(bridge) {
  if (!supportsQwen9B(bridge)) throw new Error(qwen9BStatus(bridge).slice(11));
  const raw = bridge.qwen9BResult();
  if (!raw) throw new Error("Qwen 3.5 9B returned an empty status.");
  return JSON.parse(raw);
}
