---
updated: 2026-05-23T18:26:23-04:00
---
# tasks.json.md

```json
{
	"version": "2.0.0",
	"tasks": [
		{
			"type": "shell",
			"label": "bun-watch",
			"command": "bun run compile",
			"group": {
				"kind": "build",
				"isDefault": true
			}
		}
	]
}
```

## Details
- This JSON file is a tasks.json file. It is the missing piece of glue that automates your execution pipeline. It defines a system task named
`bun-watch`, which your `launch.json` file actively calls right before spinning up your test environment.
Here is exactly how this task completes your development workflow for your extension:
------------------------------
## ⚙️ Anatomy of the Automation Task

- `"type": "shell"`: Instructs VS Code to open a fresh terminal shell instance (like bash, zsh, or PowerShell depending on your OS) to run the
task. This ensures your computer has native access to globally or locally installed CLI tools.
- `"label": "bun-watch"`: The unique name given to this specific automation task. This string must match the `"preLaunchTask": "bun-watch"`
statement you configured inside your launch.json file.
-* `"command": "bun run compile"`: The actual line of text typed and executed inside the shell. It looks inside your `package.json` file and runs
your custom `"compile"` command, which triggers your lightning-fast bun build.js file compilation step.

------------------------------
## 🏗️ Global Editor Integration
```json
"group": {
    "kind": "build",
    "isDefault": true
}
```
This block upgrades the task to a core feature of the VS Code workspace layout:

- `"kind": "build"`: Registers this task into the editor's dedicated `"Build Task"` system catalog.
- `"isDefault": true`: Sets this as your main workspace build command. You can press the universal keyboard shortcut `Ctrl+Shift+B`
(Windows/Linux) or `Cmd+Shift+B` (Mac) at any point while writing code to manually compile your code via Bun without starting up a debugging window.

------------------------------
## 🔄 The Completed Workflow Chain
Now that all of your configuration files (`tsconfig.json`, `package.json`, `build.js`, `launch.json`, and `tasks.json`) are wired together,
your daily testing loop looks like this:

   1. You open your project and press `F5`.
   2. `launch.json` pauses and tells the editor: "Wait, I have a preLaunchTask called `bun-watch`."
   3. `tasks.json` spins up a shell terminal and executes `bun run compile`.
   4. build.js runs instantly, pulling down your `./src/_extension.ts` code and writing it out to `./dist/extension.cjs`.
   5. The task finishes, `launch.json` unpauses, and opens your specialized **Extension Development Host** test sandbox containing your test-fixture markdown files.
