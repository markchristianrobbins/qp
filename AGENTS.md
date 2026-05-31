---
updated: 2026-05-23T13:00:21-04:00
---
# AGENTS

## File Restrictions
- Do NOT alter `unzip-latest.js`, `tsconfig.json`, `build.js`, or `.gitignore`.
- **package.json**: Only modify `activationEvents` and `contributes` fields. Do NOT change scripts, dependencies, or other fields unless explicitly requested.
- Do not create new files, only work on the uploaded files.

### Inline Tasks
- comments in the form of //! {instructions} found in ts code are AI Tasks

## Project Context
- **Test Fixtures**: The `test-fixture` directory is not part of the application code; it is used exclusively for testing purposes and AI interaction.

## Implementation Guidelines
- **Encoding Safety**: Preserve UTF-8 encoding and avoid bulk read/write rewrites of `extension.js` (or other icon-heavy files) that can corrupt
emoji/icon literals (mojibake). Prefer small targeted patches, and after icon-related edits run lint and quickly verify shared icon constants
still render correctly.
- **Emoji Management**: Never use literal emoji in any `*.js` or `*.js`.
- **Linter & Build**: Always run `lint_applet` after edits and `compile_applet` before finishing your turn.

## Coding Style
- **Indentation**: Use tabs for indentation.
- **Braces**: Always use braces for control structures (if, for, while, etc.).

### Typescript Code Style
- use <https://google.github.io/styleguide/tsguide.html#container-classes>
  - except Container Classes - which we want

### Container Classes
```js
class TheContainer {
	static const val = 1;
	static fn() {}
}
```
- but no globals
```js
const val = TheContainer.val;
const fn = TheContainer.fn;
```
- use like this
```js
function x() {
	const Tc_ = TheContainer;
	Tc_.fn();
}
```
- not like this
```js
function x() {
	TheContainer.fn();
}
```

## Static methods
- Use static methods
```js
class StaticMethods() {
	static method() {}
}
```
- not
```js
StaticMethods.method = function () {}
```

### Avoid static this references
- this is fine, allowed

## JsDocs

### Use when possible
- @exports
- @imports

- @param
- @returns
- @callback
- @throws

- @enum
- @type
- @typedef

- @global
- @class
- @extends
- @static
- @private
- @protected
- @public
- @override
- @readonly
- @satisfiees
- @template

- @constructor
- @var
- @member
- @memberof
- @property

- @see
- @todo
- @example

### Types of class members
- use @var for members that are values
- use @member for members that are functions
- use @property for members that are get/set


### Type Expressions
- always use type expressions in jsdocs
  - @member {readonly ActionsTargetTypes} allowedTargetTypes

### JsDoc Layout
```js
/** {brief title}
 * {long description}
 * {more}
 * {@example}
 * {@see}
 */
```

## Global Function Ordering
- if in a region, order by dependency within the region, meaning a function is listed after the ones it is dependent on
- not in a region, order by dependency
- if no dependencies, order alphabetically

## Regions
- classes are to be kept in a region named _classes
- classes are to be wrapped in a region named _class_{classname}

### Regions inside classes
- _class_{classname}_types
- _class_{classname}_vars
- _class_{classname}_properties
- _class_{classname}_members
- _class_{classname}_ctor
- _class_{classname}_functions
