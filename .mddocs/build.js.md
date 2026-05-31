---
updated: 2026-05-23T18:26:23-04:00
---
# build.js.md

```js
import path from "path";
import { build } from "bun";

const isProd = process.argv.includes("--production");

const config = {
  entrypoints: ["./src/_extension.ts"],
  outdir: "./dist",
  naming: "extension.cjs",
  target: "node",
  format: "cjs",
  minify: isProd,
  // FIX: Force Bun to embed the sourcemaps directly inside the bundle text
  sourcemap: isProd ? "none" : "inline",
  external: ["vscode"],
  root: path.resolve(".")
};

const result = await build({
  entrypoints: ["./src/_extension.ts"], // Adjust if your source path is different
  outdir: "./dist",
  naming: "extension.cjs", // Matches your package.json "main"

  // CRITICAL SETTINGS FOR VS CODE EXTENSIONS:
  target: "node",          // Compiles code safely for VS Code's Node.js runtime
  format: "cjs",           // Compiles to CommonJS format
  external: ["vscode"],   // Tells Bun NEVER to try to bundle the 'vscode' API module

  minify: isProd,
  sourcemap: isProd ? "none" : "inline",
});
if (!result.success) {
  console.error("Build failed:", result.logs);
  process.exit(1);
}
console.log("Bun compiling output generated successfully inside /dist!");

```

## Details
- This script is your `build.js` pipeline. It configures Bun's native bundler to compile your TypeScript source code into the production-ready executable
package required by your "Write That Down!" extension.
Here is exactly what this script does to build your extension, and why these choices are vital for a VS Code environment:
------------------------------
## 🎛️ Production vs. Development Flagging
```js
const isProd = process.argv.includes("--production");
```
- This line sniffs your CLI flags. When your `package.json` executes `bun build.js --production` during the vscode:prepublish lifecycle hook,
this flag switches to true. It automates your environment optimization: turning on minification for public releases while keeping source maps
active for your local testing loop.
------------------------------
## 🛑 The Critical Core Node Engine Switches

```js
target: "node",
format: "cjs",
```

- `target: "node"`: VS Code extensions do not run in a browser; they execute inside an isolated, background Node.js process managed by the editor.
This setting alerts Bun to keep Node-specific references (like path or fs) un-touched instead of replacing them with browser polyfills.
- `format: "cjs"`: This forces Bun to bundle everything using traditional CommonJS syntax (`module.exports`). Even though your source code writes
clean modern import statements, VS Code's background loader cannot ingest raw ES Modules as entry points yet.
This converts your files to match your `package.json`'s target entry point (`./dist/_extension.cjs`).

------------------------------
## 🚫 The Ultimate Extension Safeguard
```js
external: ["vscode"],
```
- This is the most critical line in the script. The vscode module is an internal, virtual API injected dynamically at runtime by the VS Code
 application itself. It does not exist on disk inside your `node_modules` folder. If you omit this line, Bun will crash during compilation,
  complaining that it cannot find the package `"vscode"`. This setting commands Bun: "Skip this module entirely; it will be available when the
 extension wakes up."
------------------------------
## 🔍 Debugging & Performance Tuning

```js
minify: isProd,
sourcemap: isProd ? "none" : "inline",
```


- `minify: isProd`: When building for production, Bun aggressively rewires and squashes variable names and whitespace. This results in a smaller,
 optimized file package that downloads and initializes noticeably faster for your end-users.
- `sourcemap: "inline"`: For your regular `watch` or `compile` debug passes, this injects your source code maps directly inside the final text
file. If your extension throws an error while you are testing it in your development window, your debug panel can parse through the compiled
file and pinpoint the exact line number in your original `./src/_extension.ts` file.

------------------------------
## ⚠️ A Small Code Fix Note
Your script defines an object named config at the top, but then completely duplicates those properties directly inside the await build({...})
function block below it. To keep your script dry and clean, you can refactor it to feed your config object straight into Bun's engine like this:
```js
import path from "path";import { build } from "bun";
const isProd = process.argv.includes("--production");
const config = {
  entrypoints: ["./src/_extension.ts"],
  outdir: "./dist",
  naming: "extension.cjs", // To perfectly match your package.json, make sure this file extension matches!
  target: "node",
  format: "cjs",
  minify: isProd,
  sourcemap: isProd ? "none" : "inline",
  external: ["vscode"],
  root: path.resolve(".")
};
// Pass the clean config dictionary directlyconst result = await build(config);
if (!result.success) {
  console.error("Build failed:", result.logs);
  process.exit(1);
}
console.log("Bun compiling output generated successfully inside /dist!");
```
