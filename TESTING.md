# Testing
<!--
You can use this interactive test sheet directly with IDX inside VS Code to verify that all systems are fully functional. Put your cursor on these checkbox lines, and use our Quick Actions to mark them done!
-->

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
- ▪️[SPEC.md](SPEC.md)
- 🔸[TESTING.md](TESTING.md)

---
## 🔵 Setup, Dependency & Build Checks
- [ ] Confirm `package.json` targets `"main": "dist/extension.cjs"` and holds valid activation events.
- [ ] Run `npm install` inside your terminal workspace to update package dependencies.
- [ ] Compile the workspace using `npm run compile` to build the source code to `dist/extension.cjs`.
- [ ] Execute `npm run lint` to verify syntax integrity across compiled output assets.

## 🟢 Initial Activation & Channel Launch Checks
- [ ] Launch the VS Code system environment under Extension Development Host mode.
- [ ] Verify that upon window startup completion, the extension immediately triggers activation.
- [ ] Ensure that a notification toast exhibits saying `QuickPick v0.0.1 is now active.` (or pulling current package configuration parameters).
- [ ] Confirm the Output drawer pops up automatically and reveals the channel selector.
- [ ] Select `"Write That Down! Logs"` in the Output panel category selector dropdown.
- [ ] Check if the following initialization line displays inside the channel stream: `[HH:MM:SS.0001] ℹ️ Initializing QuickPick (v0.0.1)...`.

## ⚡ Multi-Level Telemetry Logging Assertions
- [ ] Call the `info("Event details")` API option inside programmatic runtime hooks.
- [ ] Verify the row captures the system time, sequence ID, and maps the `ℹ️` emoji with message: `[HH:MM:SS.Sequence] ℹ️ Event details`.
- [ ] Dispatches a warning call `warn("Memory usage spike notice")`.
- [ ] Verify output displays correct timing, incremented sequence identifier, and maps the `⚠️` emoji: `[HH:MM:SS.Sequence] ⚠️ Memory usage spike notice`.
- [ ] Call `error("Failed to fetch repository reference data")`.
- [ ] Confirm output logs show the `❌` marker: `[HH:MM:SS.Sequence] ❌ Failed to fetch repository reference data`.

## 🕹️ Serialization & Truncation Boundaries Testing
- [ ] Pass an inline flat configuration directory dictionary to logger: `info("Current setting parameters:", { verbose: true, maxRows: 100 })`.
- [ ] Verify JSON formats properly as raw line text parameters under 120 character bounds: `{"verbose":true,"maxRows":100}`.
- [ ] Pass an extremely large payload object containing nested properties exceeding 120 characters in cumulative lengths.
- [ ] Confirm the logger intercepts long inputs, cutting formatting strings, and suffixing with `... (truncated)`.
- [ ] Pass a circular reference parent-child object structure.
- [ ] Ensure the analyzer catches circular dependencies, fallback-labels the element as `[Object: Object]`, and prints output without crashing the runtime process.

## 🚀 Sliced Call Stack Traceback QA Checklist
- [ ] Execute programmatic test call `debug("Traceback capture diagnostic state mapping")`.
- [ ] Inspect the output channel stream:
  - Inside the logged block, verify that a sub-section labeled `--- Stack Trace ---` displays.
  - Verify that call stacks frame paths map valid extension folders structures (e.g. `at activate (file:///.../_extension.ts)`).
  - Verify that the trace offsets slice out internal debugger offsets, pointing directly to the developer calling line coordinates.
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
