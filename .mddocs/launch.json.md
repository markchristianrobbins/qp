# launch.json.md
```json
{
	"version": "0.2.0",
	"configurations": [
		{
			"name": "WTD Extension (Bulletproof)",
			"type": "extensionHost",
			"request": "launch",
			"runtimeExecutable": "${execPath}",
			"args": [
				"${workspaceFolder}/test-fixtures",
				"--extensionDevelopmentPath=${workspaceFolder}"
			],
			"cwd": "${workspaceFolder}",
			"outFiles": [
				"${workspaceFolder}/dist/**/*.cjs"
			],
			"env": {
				"VSCODE_DEBUG_MODE": "true"
			},
			"preLaunchTask": "bun-watch"
		}
	]
}
```
## Detail
- This JSON file is a `launch.json` configuration, which acts as the automated control switch for testing your extension locally.
It tells VS Code exactly how to compile your code, spin up an isolated development window (called the Extension Development Host), and attach a
live debugger directly to your source files.
Here is what every setting does to build a robust, repeatable debugging workflow for your "Write That Down!" (WTD) markdown tool:
------------------------------
## 🎛️ Orchestrating the Debugging Environment

- `"type": "extensionHost"`: This is a specialized, built-in VS Code debugger type. Instead of launching a standard browser or Node process, it
tells the editor to open a completely fresh, sandboxed instance of VS Code that can safely hot-load your unreleased extension.
- `"request": "launch"`: Instructs the debugger to actively start up a new process from scratch, rather than waiting to attach to an already
running program on your computer.
- `"runtimeExecutable": "${execPath}"`: Automatically finds and uses the exact path of the currently running VS Code app binary on your machine
to execute the new test window. This guarantees version consistency.

------------------------------
## 📁 Customizing the Test Sandbox

- `"args": [...]`: These are the command-line flags fed directly into your new sandbox instance:
- `${workspaceFolder}/test-fixtures`: This opens the fresh sandbox window directly inside a dedicated folder named test-fixtures. For a extension
like yours, this is incredibly useful because you can stock this folder with dummy `.md` files containing test headers and wikilinks to test your
code without breaking your real project workspace.
  - `--extensionDevelopmentPath=${workspaceFolder}`: Tells the sandbox exactly where your extension code lives on disk. It loads your local
	folder directly into memory so you can immediately see your features in action.

------------------------------
## 🛠️ Connecting Your Bun Compiler Pipeline

- `"preLaunchTask": "bun-watch"`: This is the glue for your entire build toolchain. Before the editor opens the new sandbox window, it looks into
your project's `.vscode/tasks.json` file, triggers the task named "bun-watch", which in turn executes your `bun build.js --watch script`.
It guarantees you are never running old, stale compiled code.
- `"outFiles": ["${workspaceFolder}/dist/**/*.cjs"]`: Points the VS Code debugger to your compiled distribution assets. Combined with the
"inline" source maps you set up in your `build.js` script, this allows the debugger to cleanly map your raw code runtime crashes directly back to
your readable TypeScript files inside ./src.

------------------------------
## 🌐 Runtime Context Tracking

- `"env": { "VSCODE_DEBUG_MODE": "true" }`: Injects a custom environment flag into your extension process.
In your source code, you can now write blocks like `if (process.env.VSCODE_DEBUG_MODE) { console.log('Verbose logs'); }`.
This allows you to print heavy internal telemetry during testing without spamming real production users who download it from the Marketplace.
