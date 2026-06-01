---
updated: 2026-05-23T18:26:23-04:00
---
# tsconfig.json.md

```json
{
	"compilerOptions": {
		"forceConsistentCasingInFileNames": true,
		"module": "ESNext",
		"target": "ESNext",
		"moduleResolution": "Bundler",
		"lib": [
			"ESNext"
		],
		"types": [
			"vscode",
			"node",
			"bun"
		],
		"strict": false,
		"allowJs": true,
		"noEmit": true,
		"esModuleInterop": true,
		"skipLibCheck": true,
		"baseUrl": ".",
		"paths": {
			"*": [
				"./src/*"
			]
		}
	},
	"include": [
		"src/**/*"
	]
}
```

## Notes
- [ts] Option 'baseUrl' is deprecated and will stop functioning in TypeScript 7.0. Specify compilerOption '"ignoreDeprecations": "6.0"' to silence this error.
  Visit <https://aka.ms/ts6> for migration information.

## Details
- This configuration file is a tsconfig.json designed for building a VS Code extension using a modern JavaScript/TypeScript bundler—specifically
Bun or Esbuild—rather than the traditional, slower internal TypeScript compiler (tsc).
Here is exactly what every single setting means and does in the context of developing, compiling, and testing a VS Code extension:
------------------------------
## 🚀 Target & Module Runtime (The Execution Environment)

- "target": "ESNext": Instructs TypeScript to compile your code into the latest, most modern JavaScript syntax. This is perfect for VS Code
extensions because the modern versions of VS Code run on highly up-to-date instances of Node.js and V8, meaning you don't need to bloat your
output with legacy JavaScript polyfills.
- "module": "ESNext": Generates your output code using modern ECMAScript Module (import/export) syntax.
- "moduleResolution": "Bundler": Tells TypeScript that you are using an external asset processor (like Bun, Esbuild, or Webpack) to stitch your
files together. It relaxes old Node.js resolution constraints so you can import packages cleanly without appending file extensions.

------------------------------
## 📦 Global Type Environments

- "lib": ["ESNext"]: Loads modern JavaScript globals into your editor's autocomplete dictionary (like standard arrays, promises, and objects).
It consciously omits "DOM", which is correct because VS Code extensions run in a background Node.js process with no direct access to a browser
window or document body.
- "types": ["vscode", "node", "bun"]: This injects type definitions for three distinct runtime spaces:
- vscode: Essential. It enables autocomplete for your primary API (vscode.window.showInformationMessage, commands, events, etc.).
	- node: Gives you types for standard server-side APIs (like the file system fs, child processes, and paths).
	- bun: Indicates your development, building, or test-running environment uses the Bun runtime tools.

------------------------------
## 🛡️ Safety & Compatibility Rules

- "forceConsistentCasingInFileNames": true: Prevents cross-platform breakages. If a developer builds your extension on a Mac or Windows machine
(case-insensitive) and imports ./Src/Extension.ts, this setting forces a compilation error so the build won't crash when deployed to a Linux machine (case-sensitive).
- "strict": false: Turns off strict type checks. This makes it easier to write rapid code without getting blocked by type complaints.
Note: If you plan on publishing to the Marketplace, setting this to true later is highly recommended to catch bugs early.
- "esModuleInterop": true: Fixes structural mismatches between older Node.js packages (CommonJS module.exports) and newer ES Modules (import).
It lets you import old libraries smoothly using syntax like import fs from 'fs'.
- "skipLibCheck": true: Accelerates your build times significantly. It tells TypeScript to trust that the code inside your node_modules folders
is already accurate and prevents third-party type errors from halting your build.

------------------------------
## 🏗️ Compilation & Architecture Layout

- "allowJs": true: Allows you to mix raw .js files alongside your .ts extension files. This is useful if you are porting an older extension over
or using raw JavaScript helper scripts.
- "noEmit": true: Crucial for bundler environments. It commands TypeScript to use its engine exclusively for type checking and linting, rather
than spitting out raw files. Your bundler (like bun build) handles the actual file creation.
- "baseUrl": "." & "paths": {"\*": ["./src/*"]}: Sets up clean code paths. Instead of writing messy relative directories in your code like import
{ utils } from "../../../helpers/utils", you can cleanly import from anywhere using import { utils } from "helpers/utils".
- "include": ["src/**/*"]: Confirms that your entire extension codebase—the activation entry point, webview HTML providers, commands, and
tests—lives inside the local folder named src.

------------------------------
Would you like help setting up the Bun build script (bun build) or the package.json launch commands that will tie into this specific configuration?
