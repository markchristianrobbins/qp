# Build

## Go to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- 🔸[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)

---

## 🛠️ Build and Packaging Pipeline

The `qp` (QuickPick) extension is configured as a Bun-powered TypeScript package that transpiles source elements (`src/_extension.ts`) into a CommonJS bundle (`dist/extension.cjs`). 

### 📦 Key Components
- **Primary Runtime Module**: `src/_extension.ts` – Holds high-precision logger routines, output channel controllers, object serializations, and standard VS Code activation event binders.
- **Transpiled Bundler Target**: `dist/extension.cjs` – The production module target loaded when the extension initializes, bundled via the custom script runner.
- **Manifest Configuration**: `package.json` – Outlines activation constraints, devDependencies (TypeScript, VS Code, and Bun engines), repository pointers, and workspace compile triggers.

---

## 🚀 Compilation & Packaging Commands

The extension manifest defines scripts to transpile, test, check, and bundle the workspace assets:

- **Local Development Compiler**:
  ```bash
  npm run compile
  ```
  Runs `bun build.js` to compile the TypeScript code inside standard input directory files and emit `dist/extension.cjs`.

- **Continuous Compiler Watcher**:
  ```bash
  npm run watch
  ```
  Commands Bun to continuously monitor the files tree for changes and automatically rebuild.

- **Production Target Compiler (Pre-Publish)**:
  ```bash
  npm run vscode:prepublish
  ```
  Triggers a production-optimized minimization build `bun build.js --production`.

- **Syntax & Bundler Verification**:
  ```bash
  npm run lint
  ```
  Performs workspace bundling checking first, and executes syntax diagnostics via Node: `node --check dist/extension.cjs`.

- **Installable Package Assembly**:
  ```bash
  npm run package
  ```
  Invokes `vsce package` to bundle runtime files, README, and configuration boundaries into an executable file, `qp-0.0.1.vsix`.

- **Local Extension Installation**:
  ```bash
  npm run install-vsix
  ```
  Installs the locally built extension directly into the active Visual Studio Code catalog via a PowerShell utility query.

---
## Go back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- 🔸[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)
