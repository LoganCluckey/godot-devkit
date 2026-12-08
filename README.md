# godot-devkit

A collection of reusable tools for establishing consistent and maintainable Godot development workflows.

This repository is a Windows-oriented starter kit for GDScript formatting, linting, and shared editor defaults. It installs [Scoop](https://scoop.sh) if needed, keeps [gdscript-formatter](https://www.gdquest.com/library/gdscript_formatter) current, and checks staged `.gd` files before they are committed.

## What's included

| Path | Purpose |
| --- | --- |
| `install_scoop.bat` | Installs Scoop for the current user, or updates it when it is already present. |
| `format_gdscript.bat` | Installs or updates `gdscript-formatter`, then formats and lints the Godot project. |
| `.githooks/pre-commit` | Blocks a commit when staged GDScript is unformatted or fails lint. |
| `.editorconfig` | Shared editor defaults: UTF-8, LF line endings, and 4-space indentation. |
| `.gitattributes` | Normalizes text files to LF in the repository. |
| `.gitignore` | Ignores Godot import caches, export credentials, Mono output, and local planning files. |
| `AGENTS.md` | Instructions for AI agents working in this repository. |

## Requirements

- Windows
- [Git for Windows](https://git-scm.com/download/win) (the pre-commit hook is a bash script)
- A normal, non-administrator terminal for the Scoop installer

`format_gdscript.bat` installs `gdscript-formatter` from Scoop's `extras` bucket when it is missing.

## Setup

1. Run `install_scoop.bat` from a normal (non-administrator) prompt. Scoop's installer refuses to run as administrator. If Scoop is already installed, the script updates it instead.
2. Open a new terminal so `scoop` is on `PATH`.
3. Point Git at the hooks in this repository:

```bat
git config core.hooksPath .githooks
```

That setting is local to this clone. It is not committed.

## Formatting

Run `format_gdscript.bat` by double-clicking it or from a terminal. The script:

1. Confirms Scoop is available.
2. Updates Scoop, then installs or updates `gdscript-formatter`.
3. Formats GDScript with `gdscript-formatter --reorder-code --use-spaces`.
4. Lints with `gdscript-formatter lint --disable unused-argument --pretty`.

The script formats the folder it lives in. `PROJECT_DIR` near the top of `format_gdscript.bat` controls that path. Review the result with `git diff` before staging.

## Pre-commit checks

Once `core.hooksPath` points at `.githooks`, each commit checks staged `.gd` files only. Unstaged files are left alone, and commits with no GDScript changes pass through.

For each staged script the hook runs:

- `gdscript-formatter --check --reorder-code --use-spaces`
- `gdscript-formatter lint --disable unused-argument --pretty`

If `gdscript-formatter` is missing, the commit stops. When Scoop is on `PATH`, the hook updates Scoop and `gdscript-formatter` first, and continues with the installed version if an update fails.

A format failure does not rewrite files. Run `format_gdscript.bat` (or the equivalent `gdscript-formatter` command), review the diff, stage the formatted files, and commit again. Lint failures have to be fixed in the scripts themselves.

## License

[MIT](LICENSE)
