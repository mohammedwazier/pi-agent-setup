---
name: bun-over-npm
description: Always use `bun` instead of `npm` for package management. Replace any `npm` command with the equivalent `bun` command.
license: MIT
---

# Use Bun instead of NPM

This system uses **bun** (v1.3.14) as the primary package manager. Never use `npm` for package management.

## Rules

1. **Install packages**: Always run `bun install <package>` instead of `npm install <package>`.
2. **Add packages**: Use `bun add <package>` instead of `npm install <package>` or `npm i <package>`.
3. **Remove packages**: Use `bun remove <package>` instead of `npm uninstall <package>`.
4. **Update packages**: Use `bun update <package>` instead of `npm update <package>`.
5. **List packages**: Use `bun pm ls` instead of `npm list`.
6. **Run scripts**: Use `bun run <script>` instead of `npm run <script>`.
7. **Global installs**: Use `bun install -g <package>` instead of `npm install -g <package>`.

## Rationale

Bun is significantly faster than npm for package installations and is already installed on this system. Pi's `npmCommand` setting is configured to `["bun"]` so pi's internal package management (`pi install`, `pi remove`, etc.) also uses bun.
