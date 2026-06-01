# Features

---
## Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- 🔸[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)

Welcome to **QuickPick**!
This guide details the diagnostics and telemetry capabilities offered by the extension to optimize your development logging and application status visibility.

## Feature Groups

### 📝 1. High-Precision Audited Logging
<a id="z1" name="z.1"></a>
Provides chronological auditing and contextual logging levels to ensure complete system observability.
- **[Agnostic Log Level Categorization](#agnostic-log-level-categorization)** - Segregates logs of info, warn, error, and debug telemetry levels.
- **[Auditable Sequence Logging](#auditable-sequence-logging)** - Automates precise sequencing with standard 24-hour timestamping.

### 📐 2. Visual Pane and Object Managers
<a id="z2" name="z.2"></a>
Coordinates serializations and automatic focus behaviors to keep diagnostic messages accessible.
- **[Automatic Log Drawer Reveal](#automatic-log-drawer-reveal)** - Triggers focus on the output panels drawer upon extension initialization.
- **[Secure Parameter Sanitization](#secure-parameter-sanitization)** - Serializes arbitrary object structures safely or truncates them based on string length.

### 🔍 3. Advanced Trace Diagnostics
<a id="z3" name="z.3"></a>
Accelerates application error debugging by capturing active traceback contexts.
- **[Automated Stack Trace Auditing](#automated-stack-trace-auditing)** - Captures stack files trace records automatically on debug command triggers.


## All Features

### Agnostic Log Level Categorization
- Group: [High-Precision Audited Logging](#z1)
Splits program telemetry into explicit visual lanes inside the "Write That Down! Logs" output channel, marking each line with appropriate emoji metadata tokens.

### Auditable Sequence Logging
- Group: [High-Precision Audited Logging](#z1)
Instruments every logged statement with standard chronological timestamps of format `[HH:MM:SS]` paired with a unique incrementing 4-digit line sequence suffix, supporting easy debugging.

### Automatic Log Drawer Reveal
- Group: [Visual Pane and Object Managers](#z2)
Ensures real-time visibility for runtime statuses by forcing the host output channel tab panel directly on activation.

### Secure Parameter Sanitization
- Group: [Visual Pane and Object Managers](#z2)
Inspects logging values. Safely stringifies JSON structure parameters up to 120 characters, truncating longer representations with `... (truncated)` to prevent log lines bloat, or falls back gracefully to type strings on failure.

### Automated Stack Trace Auditing
- Group: [Advanced Trace Diagnostics](#z3)
On executing `.debug()` logs, compiles a full JavaScript execution stack trace frame to track down the correct file, method, and line offsets and output them clearly.

---
## Go Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- 🔸[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- ▪️[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)
