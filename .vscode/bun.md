---
updated: 2026-05-23T18:26:23-04:00
---
# bun.md

- Bun is an incredibly fast, modern, all-in-one JavaScript and TypeScript toolkit designed as a high-performance drop-in replacement for Node.js. [1, 2]
Instead of using Google's V8 engine like Node.js and Deno, Bun is built from scratch in the low-level language Zig and runs on Apple's
JavaScriptCore engine (the performance-minded engine powering Safari). This design provides roughly 4x faster cold starts and significantly lower
system memory overhead. [2, 3, 4, 5]
------------------------------
## 🧰 The "All-in-One" Architecture
In a traditional Node.js workspace, you must install and stitch together dozens of separate development utilities (npm for dependencies, tsc for
types, esbuild/webpack for bundling, and jest/vitest for tests). Bun bundles all of these essential capabilities natively into a single 40 MB
executable file: [1, 4, 6, 7, 8]

- The Runtime (bun run): Executes your JavaScript and TypeScript files directly. It features built-in hot reloading (bun --hot) so you can update
- your code instantly without resetting running state loops.
- The Package Manager (bun install): Resolves dependencies up to 30x faster than npm. It uses an optimized global hardlinking architecture to
download and configure massive monorepos in a few short seconds.
- The Native Bundler (bun build): A tree-shaking, multi-threaded compiler that replaces Webpack and Rollup. It is exactly what reads your
configuration files to pack source trees into production-ready chunks.
- The Test Runner (bun test): A blazingly fast, concurrent test engine that provides native out-of-the-box compatibility with standard Jest test
matchers (expect, describe, test). [3, 5, 6, 9, 10, 11, 12, 13]

------------------------------
## ⚡ Context: Bun inside your VS Code Extension
- Using Bun alongside your previous tsconfig.json gives you distinct advantages when architecting your editor expansion tools:
## 1. Zero-Config TypeScript & JSX Execution [3, 10]
- Bun reads .ts, .tsx, and JavaScript modules completely natively. You do not need to install complex transpilation middlewares like ts-node
or tsx to run setup files or execute tests locally. [8, 12, 14]
## 2. Hybrid Module Loading (ESM + CommonJS)
- VS Code extensions rely heavily on a mix of modern ECMAScript structures (import) and legacy Node frameworks (CommonJS require). Unlike Node.
js—which crashes if you try to cross-mix these formats without strict .mjs configurations—Bun supports both standard models inside the exact same file. [6, 11]
## 3. Batteries-Included Native APIs
- Beyond standard web globals like fetch, Bun ships with deeply optimized internal APIs. It includes native high-speed bindings for Bun.serve()
(HTTP/3-ready servers), a highly optimized Bun.write() utility for disk interaction, and a lightning-fast built-in SQLite engine. [6, 11, 12, 15, 16]
------------------------------
## 🛠️ Common Daily Commands

| Task [9] | Command | Alternative Node Tool |
| --- | --- | --- |
| Install Dependencies | bun install | npm install / yarn |
| Execute Script | bun run index.ts | node / ts-node |
| Watch/Hot Reload | bun run --hot dev.ts | nodemon |
| Bundle Project | bun build ./src/index.ts --outdir ./dist | esbuild / webpack |
| Run Tests | bun test | jest / vitest |

Would you like to write a package.json file tailored for Bun to handle your extension launching, or would you like to see a bun build compiler script next?

[1] [https://github.com](https://github.com/oven-sh/bun)
[2] [https://marketplace.visualstudio.com](https://marketplace.visualstudio.com/items?itemName=oven.bun-vscode)
[3] [https://tech-insider.org](https://tech-insider.org/bun-vs-nodejs-2026/)
[4] [https://tech-insider.org](https://tech-insider.org/bun-javascript-tutorial-rest-api-2026/)
[5] [https://pyshine.com](https://pyshine.com/Bun-Fast-JavaScript-Runtime-Bundler-Test-Runner/)
[6] [https://tech-insider.org](https://tech-insider.org/bun-vs-node-js-2026/)
[7] [https://www.youtube.com](https://www.youtube.com/watch?v=r6LeyTgPOzQ)
[8] [https://www.youtube.com](https://www.youtube.com/watch?v=rLD4YY-NeyM)
[9] <https://bun.com>
[10] <https://bun.com>
[11] [https://www.youtube.com](https://www.youtube.com/watch?v=U4JVw8K19uY)
[12] [https://tech-insider.org](https://tech-insider.org/bun-vs-node-js-2026/)
[13] [https://bun.com](https://bun.com/docs/bundler)
[14] [https://www.reddit.com](https://www.reddit.com/r/node/comments/1shc66k/bun_vs_nodejs_in_2026_i_benchmarked_both_for_a/)
[15] <https://bun.com>
[16] [https://tech-insider.org](https://tech-insider.org/bun-javascript-tutorial-rest-api-2026/)
