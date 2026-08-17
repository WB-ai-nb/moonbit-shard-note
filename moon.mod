// Learn more about moon.mod configuration:
// https://docs.moonbitlang.com/en/latest/toolchain/moon/module.html
//
// To add a dependency, run this command in your terminal:
//   moon add moonbitlang/x
//
// Or manually declare it in `import`, for example:
// import {
//   "moonbitlang/x@0.4.6",
// }

name = "JJ-ai-nb/moonbit-shard-note"

version = "0.1.0"

readme = "README.md"

repository = "https://github.com/JJ-ai-nb/moonbit-shard-note.git"

license = "Apache-2.0"

keywords = [
  "moonbit",
  "offline",
  "recovery",
  "parity",
  "checksum",
  "paper-backup",
]

preferred_target = "wasm"

description = "Printable short-message shard cards with checksum validation and one-card parity recovery."
