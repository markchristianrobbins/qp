# Spec

This document compiles the user requirements and instructions from `AGENTS.md` and provides detailed documentation of how the extension was architected and built.

---
## Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- 🔸[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)

---

# Spec

This document compiles the user requirements and instructions from `AGENTS.md` and provides detailed documentation of how the extension was architected and built.

---
## Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- 🔸[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)

---

## 📋 Originally Requested Specifications

### 1. Application & Identification
- **Identifier**: `qp`
- **Display Name**: `QuickPick`
- **Description**: `QuickPick Test`
- **Activation Events**: Activated automatically on system initialization via `"onStartupFinished"` to start log auditing immediately.

### 2. Format Specification
- **Timestamp format**: 24-hour style format (`HH:MM:SS`) zero-padded.
- **Sequence Indexing format**: Incrementing 4-character width counter (e.g., `0001`, `0015`).
- **Telemetry Line Layout**: `[HH:MM:SS.Sequence] {emoji} {message_content}`.
- **Parameter Length Limits**: Restricts serialized logs representation up to a maximum length threshold of 120, string-splicing long variables with trailing truncation indicators (`... (truncated)`).

### 3. Dynamic UI Logging Indicators
- **Contextual Level Emojis**: Assigns explicit visual markers inside the Output console workspace pane:
  - Info log rows: marked with `ℹ️`
  - Warning log rows: marked with `⚠️`
  - Error log rows: marked with `❌`
  - Debug trace frames: marked with `🔍`

### 4. Custom Command Palette Rules & Contexts
- No manual command integrations are registered, running completely as an automated background diagnostics telemetry manager.

---

## 🛠️ Implementation Details (How We Built It)

### 1. Robust Parameter Sanitizer & Serializer (`formatObjectParam`)
- Leverages synchronous object parsing under a try-catch block to format variables and prevent crashes on circular reference objects.
- Cuts outputs exceeding 120 character bounds to ensure high performance and readable line lengths.

### 2. Diagnostic Traceback Frame Extractor (`debug`)
- Accesses standard `Error().stack` to isolate call locations.
- Performs array slices, cutting out caller frames belonging to the log manager library module so that debugging messages link directly back to the original source code trigger line.

---

## 🎯 Implemented Technical Concerns & Optimization Features

- **Redundant Event Prevention**: Forcing OutputChannel focus once on activation avoids annoying popup flicker loops during ongoing coding sessions.
- **Memory Safety Guardrails**: Hard limits on parameters string length prevent lockups during bulky logs operations.
- **Infinite Loop Protection**: Direct log stream writes avoid invoking event listener hooks which can cause recursive logging loops.

---
## Go Back to...
- ▪️[AGENTS.md](AGENTS.md)
- ▪️[AILOG.md](AILOG.md)
- ▪️[AITASKS.md](AITASKS.md)
- ▪️[BUILD.md](BUILD.md)
- ▪️[CODE.md](CODE.md)
- ▪️[FEATURES.md](FEATURES.md)
- ▪️[MANUAL.md](MANUAL.md)
- ▪️[README.md](README.md)
- 🔸[SPEC.md](SPEC.md)
- ▪️[TESTING.md](TESTING.md)
