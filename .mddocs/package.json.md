---
updated: 2026-05-23T18:26:23-04:00
---
# package.json.md

```json
{
	"name": "wtd",
	"version": "0.0.56",
	"type": "module",
	"displayName": "Write That Down!",
	"description": "Features, Specs, Docs and Tasks for Markdown",
	"author": "markrobbins",
	"publisher": "markrobbins",
	"engines": {
		"vscode": "^1.85.0"
	},
	"categories": [
		"Other"
	],
	"main": "./dist/extension.cjs",
	"icon": "icon.jpg",
	"files": [
		"./dist/extension.cjs",
		"icon.jpg",
		"emoji.jsonc",
		"types.jsonc",
		"templates.jsonc",
		"tags"
	],
	"dependencies": {
		"source-map-support": "^0.5.21"
	},
	"devDependencies": {
		"@types/adm-zip": "^0.5.8",
		"@types/bun": "^1.3.14",
		"@types/node": "^20.0.0",
		"@types/source-map-support": "^0.5.10",
		"@types/vscode": "^1.85.0",
		"@vscode/vsce": "^3.6.2",
		"adm-zip": "^0.5.17",
		"typescript": "^5.0.0"
	},
	"scripts": {
		"compile": "bun build.js",
		"watch": "bun build.js --watch",
		"vscode:prepublish": "bun build.js --production",
		"package": "vsce package",
		"install-vsix": "powershell -Command \"Get-Item *.vsix | Select-Object -First 1 | Foreach-Object { code --install-extension $_.FullName }\"",
		"lint": "bun build.js && node --check dist/_extension.cjs",
		"unzip:latest": "bun unzip-latest.js new-project-sandbox"
	},
	"keywords": [
		"markdown",
		"specs",
		"tasks",
		"features",
		"wikilink",
		"docs"
	],
	"license": "MIT",
	"repository": {
		"type": "git",
		"url": "git+https://github.com/markchristianrobbins/wtdd.git"
	},
	"bugs": {
		"url": "https://github.com/markchristianrobbins/wtdd/issues"
	},
	"homepage": "https://github.com/markchristianrobbins/wtdd#readme",
	"activationEvents": [
		"onStartupFinished"
	]
}

```


- This package.json acts as the manifest, blueprint, and lifecycle control center for your VS Code extension
named "Write That Down!" (wtd). It is custom-built to leverage Bun as the build engine.
Here is exactly how this manifest shapes your extension, divided into logical architectural sections:
------------------------------
## 🆔 Identity & Extension Marketplace Metadata

- "name": "wtd" / "publisher": "markrobbins": Your unique identifier combination in the VS Code Marketplace. Users and
the API address your extension internally via the string markrobbins.wtd.
- "version": "0.0.56": Tracks your release cycle. Incremented sequentially every time you publish an update.
- "engines": { "vscode": "^1.85.0" }: Sets the minimum required version of VS Code. Your extension will only run
on VS Code version 1.85.0 or newer.
- "icon": "icon.jpg": Specifies the visual thumbnail shown on your extension's marketplace listing page and inside
the extensions sidebar panel.

------------------------------
## 📦 Shipped Assets & Module Strategy
- "type": "module": Tells Node/Bun that your base source repository writes code natively using modern JavaScript ES Modules (import/export).
- "main": "./dist/_extension.cjs": Crucial VS Code limitation workaround.
Even though you are authoring your codebase using ES Modules, VS Code's background extension host process requires the execution entry point
to use old-school CommonJS format (.cjs).
Your bundler (bun build.js) is translating your modern source code into this single compiled production file.
- "files": [...]: A whitelist of exactly what gets zipped up and sent to the Marketplace.
It optimization-drops your massive local src and node_modules folders, packaging only your bundled code (./dist/_extension.cjs),
documentation aids (templates.jsonc, types.jsonc), your visual assets, and your tags folder.

------------------------------
## ⚡ Lifecycles & Contribution Hooks (contributes)
This block registers your extension's visual entry points and functionality inside VS Code without executing any JavaScript code upfront:

- "activationEvents": ["onStartupFinished"]: Dictates when your extension's code officially turns on. Instead of waking up immediately and
slowing down VS Code's baseline loading performance, it waits gracefully until the core application is completely running.
- "contributes.configuration": Extends VS Code's core user settings pane. This injects your two custom customizable parameters
(wtd.noteFolder and wtd.zdotdir) right into the editor settings UI so users can tweak where your markdown tool scans notes.
- "contributes.commands": Registers a user action command in the Command Palette (Ctrl+Shift+P / Cmd+Shift+P).
Typing "WTD" will display List: 📑 Types, which fires the internal command hook wtd.types.
- "contributes.keybindings": Binds a fast macro shortcut to that command. Pressing Alt+F10 twice sequentially activates your types list command instantly.

------------------------------
## 🛠️ Execution Scripts & Bun Compilation Pipeline

- "compile" / "watch": Passes execution to your local script bun build.js. It runs lightning-fast compilation passes using Bun's native bundler.
- "vscode:prepublish": A specialized hook recognized natively by VS Code tooling. When you go to package or publish,
VS Code triggers bun build.js --production automatically to guarantee your code is compressed and optimized for live clients.
- "package": "vsce package": Runs the official VS Code Extension packaging engine (@vscode/vsce) to compile your workspace assets into a standalone
.vsix installer archive.
- "install-vsix": A custom Windows-centric helper command. It looks up your newly generated local .vsix bundle in the directory and forces VS Code
 (code --install-extension) to hot-load it locally so you can test it live in your local editor instantly.
- "unzip:latest": Likely runs an custom workflow script (unzip-latest.js) utilizing the declared adm-zip dependency to unpack a testing sandbox
environment or test archive files.

------------------------------
## ⛓️ Dependencies

- "source-map-support": Loaded as a core operational runtime package. Because you are compiling and minifying your complex workspace source into a
single file (_extension.cjs), any runtime crash errors would output broken stack trace numbers. This module dynamically un-minifies errors so you
see accurate errors referencing your original .ts source files inside your developer console.

Would you like to write the build.js script file next so Bun can accurately parse this setup and export your target _extension.cjs file?
