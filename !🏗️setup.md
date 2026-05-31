---
updated: 2026-05-23T18:26:23-04:00
---
# !🏗️setup
_initialize the project_
Author: Mark Christion Robbins
Email: <mark.robbins@mrobbinsassoc.com>

## Steps
### Dev
1. [X] Create project directory `qp`
1. [X] Open directory in `cursor` or `code`
1. [X] Create .mddocs Dir
1. [X] Create .vsix Dir
1. [X] Ensure [Required Toolset](#required-toolset)
1. [X] Create [Required Config Files](#required-config-files)
1. [X] Create [Required Root Standard Files](#required-root-standard-files)
1. [X] Create [Root Helper Files](#root-helper-files)
1. [X] Create [Directories](#directories)
1. [X] Do [Bun Install](#bun-install)
1. [X] Create [Entry Point](#entry-point)
1. [X] Create [Repo](#repo)
2. [x] Publish to [Github](#github) ✅ 2026-05-23

### User
1. Read [Conventions](#conventions)
1. Ensure [Required Extensions](#required-extensions) are installed

## Conventions
- user should read [[.mddocs/conventions.md]]

## Required Extensions
- Zdotter [[.mddocs/zdotter.vsix.md]]

## Required Config Files
- .eslintrc.json [[.mddocs/.eslintrc.json.md]]
- .gitignore [[.mddocs/.gitignore.md]]
- .markdownlint.jsonc [[.mddocs/.markdownlint.jsonc.md]]
- tsconfig.json [[.mddocs/tsconfig.json.md]]
- package.json [[.mddocs/package.json.md]]
- build.js [[.mddocs/build.js.md]]
- .vscode/launch.json [[.mddocs/build.js.md]]
- .vscode/tasks.json [[.mddocs/build.js.md]]

## Required Root Standard Files
- AGENTS.md [[AGENTS.md]]
- LICENSE [[LICENSE]]
- README.md [[README.md]]

## Root Helper Files
- !🌐index.md [[!🌐index]]

## Directories
- run `./.scripts/dirs.bat`

## Bun Install
= run `bun install`

## Entry Point
- create `./src/_extension.ts` [[./.mddocs/_extension.ts.md]]

## Repo
- run `git init`
- add run `git add .`
- commit first - run `git commit -m "first"`
- status - run `git status`
- ammend - run `git commit -a`

## Github
- go to Github and make empty repo
- edit `.scripts/attach-github-repo.bat` optional
  - run `.scripts/attach-github-repo.bat` optional
- edit package.json
  - homepage
  - bugs
  - repository
- commit amend ctrl+= shift+insert
- git pull ctrl+= down
- git push ctrl+= up

## Install Dependencies
- run `bun install`

## Required Toolset
- Bun [[.mddocs/bun.md]]
