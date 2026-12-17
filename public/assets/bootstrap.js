import "./navigation.js";

// Browser loader for the GHC WASM reactor.
try {
  const { WASI, OpenFile, File, ConsoleStdout } = await import("./wasi/index.js");
  const { default: ghcWasmJsffi } = await import("./ghc_wasm_jsffi.js");
  const wasi = new WASI([], ["GHCRTS=-H32m"], [
    new OpenFile(new File([])),
    ConsoleStdout.lineBuffered((line) => console.log(line)),
    ConsoleStdout.lineBuffered((line) => console.warn(line)),
  ]);
  const exports = {};
  const response = await fetch(new URL("./client.wasm", import.meta.url));
  if (!response.ok) throw new Error(`WASM: HTTP ${response.status}`);
  const { instance } = await WebAssembly.instantiate(await response.arrayBuffer(), {
    wasi_snapshot_preview1: wasi.wasiImport,
    ghc_wasm_jsffi: ghcWasmJsffi(exports),
  });
  Object.assign(exports, instance.exports);
  wasi.initialize(instance);
  await instance.exports.__ghc_wasm_jsffi_init?.();
  document.getElementById("boot-status")?.remove();
  await instance.exports.hs_start();
} catch (error) {
  console.error("Circuitory startup failed", error);
  document.getElementById("boot-status")?.remove();
  const message = document.createElement("p");
  message.className = "boot-status";
  message.setAttribute("role", "alert");
  message.textContent = "Не удалось загрузить Circuitory. Обновите страницу.";
  document.body.append(message);
}
