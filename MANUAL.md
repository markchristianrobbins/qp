# Manual

<!-- template
This guide describes the structural architecture, module layout, internal algorithms, optimization behaviors, and technical specifications of the {app name} codebase.
-->
---
## Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- 🔸[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)


# Manual

This guide describes the structural architecture, module layout, internal algorithms, optimization behaviors, and technical specifications of the **QuickPick** codebase.

---
## Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- 🔸[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)


## 🏗️ 1. Architecture Overview

`QuickPick` acts as an active diagnostics logging director for Visual Studio Code, deploying a sequenced telemetry auditing engine. It intercepts runtime events, processes input logs, matches and stringifies complex reference arguments safely, and outputs them to a customized host Output Channel Panel.

The organizational flow can be mapped as:
- **Activation Lifecycle Hook**: On launching, the host platform triggers `activate()`, which initiates the global log output drawer and displays confirmation prompts.
- **Output Channel Director**: Binds an active single output stream named `Write That Down! Logs` and immediately reveals this drawer in the editor context window.
- **Chronological Sequence Auditor**: Processes telemetry dispatches, mapping appropriate semantic markers, timestamps, and line numbers.
- **Runtime Stack Extraction**: On executing debug telemetry, injects a call traceback capture to track down execution locations in source code.

```
                  [Runtime Program Event]
                             │
            ┌────────────────┼────────────────┐
            ▼                ▼                ▼
       [log.info()]     [log.warn()]     [log.error()]     [log.debug()]
            │                │                │                │
            └────────────────┼────────────────┘           [Error Stack]
                             │                                 ▼
                     [writeToChannel]                     [Slice offset]
                             │                                 │
                 [Serializing JSON/ObjParams] ◄───────────────┘
                             │
                    [Increment sequence]
                             │
                             ▼
              [Write: [HH:MM:SS.Seq] emoji msg]
```


## 🧠 2. Core Modules & Systems

### A. Telemetry Output Channel Manager (`LogChannel` Lifecycle)
- Instantiated on startup via `vscode.window.createOutputChannel("Write That Down! Logs")`.
- Persists as a module-scoped singleton variable in the Node execution stack.
- Cleans and disposes of active stream structures on application deactivations via `LogChannel.dispose()`.

### B. Object Parameter Sanitizer & Serializer (`formatObjectParam`)
- Handles incoming complex variables to prevent crashing log statements.
- Invokes a standard `JSON.stringify(obj)` serializer stream.
- Implements length checking: if the resulting string is under 120 characters, it preserves it intact; if longer, it splits the payload, suffixing it with `... (truncated)`.
- Implements a safety catch-block interface: upon circular reference errors or serializing parsing failures, returns the object constructor tag (e.g. `[Object: BaseClassName]`).

### C. Sequenced Output Writer (`writeToChannel`)
- Intercepts raw logging variables.
- Translates local system clocks into standard 24-hour clock strings (`HH:MM:SS`).
- Handles sequence tracking via a persistent integer sequence counter.
- Compiles the final diagnostic block line with padded sequence tags (e.g., `[14:22:05.0042]`).


## 🔎 3. Core Algorithm

### Chronological Line Audit Sequencing
1. **Clock Grab**: Acquires current date information via `new Date()`. Isolates hours, minutes, and seconds segments, and pads each to a 2-decimal length with `padStart(2, '0')`.
2. **Atomic Increment**: Increments the running `logSequenceCounter` variable and formats its value to a padded 4-character width.
3. **Array Mapping**: Maps the arguments list, calling down to `formatObjectParam(item)` on detected object values, and casting primitive variables directly.
4. **Compile Line**: Joins structural tokens to emit a standardized line string representation: `[HH:MM:SS.Sequence] emoji messageText [payloadString]`.

### Source-Level Traceback Capture
1. **Instantiation**: On calling `debug(message)`, the processor instantiates a native JavaScript `Error` object.
2. **Access Stack**: Grabs the `error.stack` string containing raw frames indexing directories, module paths, and offset bounds.
3. **Skip Frame Offsets**: Splits the stack string on newline boundaries; slices out the initial trace indices describing the runtime `debug` helper method bounds.
4. **Compile Backtrace**: Re-joins the refined caller frames with delimiter strings and appends it directly to the diagnostic output payload.


## 🛰️ 4. Commands, Keybindings & Context Flags

- **Activation Context**: Lazy-activates on system boot via the global startup listener `"onStartupFinished"` to start diagnostics monitoring before user operations.
- **Commands Palette Controls**: Exposes no manual trigger handlers inside the contributes manifest blocks, running purely as a background context diagnostics helper.


## 🔧 5. Workspace Build & Configuration

The build stack consists of:
- **Transpilation**: Employs Bun bundler system commands defined inside `build.js` to compile input ES modules (`src/_extension.ts`) into a standard CommonJS production package output (`dist/extension.cjs`).
- **Dev-Dependency Verification**: Uses typescript (`tsc`) type configurations and standard Node module checker flags (`node --check`) to verify syntax consistency during compiler runs.

---
## Go Back to...
- [AGENTS.md](AGENTS.md)
- [AILOG.md](AILOG.md)
- [AITASKS.md](AITASKS.md)
- [BUILD.md](BUILD.md)
- [CODE.md](CODE.md)
- [FEATURES.md](FEATURES.md)
- [MANUAL.md](MANUAL.md)
- [README.md](README.md)
- [SPEC.md](SPEC.md)
- [TESTING.md](TESTING.md)

---
## Go back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- 🔸[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)
