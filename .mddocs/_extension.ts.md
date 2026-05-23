# _extension.ts.md
```js
// #region _imports
import * as sourceMapSupport from 'source-map-support';
sourceMapSupport.install();
import * as vscode from 'vscode';
// #endregion _imports

// #region _log
let LogChannel: vscode.OutputChannel | undefined;
// Persistent running log line counter
let logSequenceCounter = 0;

/**
* Inspects objects to serialize completely or truncate safely based on length.
 */
function formatObjectParam(obj: object): string {
    try {
        const rawJson = JSON.stringify(obj);
        if (rawJson.length <= 120) {
            return rawJson;
        }
        return rawJson.substring(0, 120) + '... (truncated)';
    } catch (err) {
        return `[Object: ${obj.constructor?.name || 'Unknown'}]`;
    }
}

/**
* Internal helper to format arguments and write directly to the channel.
 */
function writeToChannel(emojiLabel: string, args: any[]): void {
    if (!wtdLogChannel) return;

    // 1. Generate the standard 24-hour timestamp (HH:MM:SS)
    const now = new Date();
    const hours = String(now.getHours()).padStart(2, '0');
    const minutes = String(now.getMinutes()).padStart(2, '0');
    const seconds = String(now.getSeconds()).padStart(2, '0');
    const baseTime = `${hours}:${minutes}:${seconds}`;

    // 2. Generate and pad the sequence counter to 4 digits (e.g., 0001, 0042)
    logSequenceCounter++;
    const paddedCounter = String(logSequenceCounter).padStart(4, '0');

    // 3. Serialize arguments
    const serializedArgs = args.map(arg => {
        if (typeof arg === 'object' && arg !== null) {
            return formatObjectParam(arg);
        }
        return String(arg);
    });

    // 4. Construct layout line: Bracketed timestamp, then loose emoji space separator
    const fullMessage = `[${baseTime}.${paddedCounter}] ${emojiLabel} ${serializedArgs.join(' ')}`;
    LogChannel.appendLine(fullMessage);
}


/**
* Forces the Output panel tab drawer open.
 */
export function showLogChannel(): void {
    if (LogChannel) {
        LogChannel.show(true);
    }
}


/**
* Logs informational messages.
 */
export function info(...args: any[]): void {
    writeToChannel('ℹ️', args);
}

/**
* Logs warning level messages.
 */
export function warn(...args: any[]): void {
    writeToChannel('⚠️', args);
}

/**
* Logs error level messages.
 */
export function error(...args: any[]): void {
    writeToChannel('❌', args);
}

/**
* Logs debug telemetry accompanied by a clean file runtime stack trace.
 */
export function debug(message: string, ...args: any[]): void {
    const err = new Error();
    let stackTrace = 'No stack trace available';

    if (err.stack) {
        const lines = err.stack.split('\n');
        stackTrace = lines.slice(2).join('\n');
    }

    writeToChannel('🔍', [message, ...args, `\n--- Stack Trace ---\n${stackTrace}\n-------------------`]);
}
// #endregion _log


// #region _main_entrypoint
export function activate(context: vscode.ExtensionContext) {
    LogChannel = vscode.window.createOutputChannel("Write That Down! Logs");

    const manifest = context.extension.packageJSON;
    const name = manifest.displayName || manifest.name;
    const version = manifest.version;

    info(`Initializing ${name} (v${version})...`);
    info('Extension activated successfully.');

    showLogChannel();

    vscode.window.showInformationMessage(`${name} v${version} is now active.`);
}
export function deactivate() {
    warn('Extension is deactivating...');
    if (LogChannel) {
        LogChannel.dispose();
    }
}
// #endregion _main_entrypoint
```
