# Agent Instructions

These instructions apply to all AI agents working in this repository. Follow them for every task unless the user explicitly instructs otherwise. The user's current request defines the scope of authorized work; this file does not grant permission to perform additional work.

## 1. Scope and autonomy

- **Do only what the user explicitly requests.** Make the smallest necessary changes to complete the requested task.
- Do not add features, refactor unrelated code, reorganize folders, upgrade dependencies, rename files, fix unrelated warnings, or perform cleanup unless requested.
- Do not interpret an opportunity for improvement as authorization to act. If an unrelated issue is discovered, mention it briefly in the final response instead of changing it.
- Inspect only the files and project context reasonably necessary for the task. Follow direct dependencies or callers only when needed to implement or verify the requested change. Do not broadly explore the repository, unrelated projects, directories, system configuration, or user files.
- Do not launch side investigations, background jobs, parallel agent tasks, or speculative experiments without explicit authorization.
- If the request is ambiguous, use the narrowest reasonable interpretation. Ask for clarification when the ambiguity would materially alter the result or require risky changes.
- Prefer existing project patterns and architecture. Do not create abstractions, infrastructure, or documentation beyond what is necessary for the requested change.
- Do not modify this `AGENTS.md` unless explicitly asked.

## 2. Forbidden actions without explicit user authorization

- **Do not commit, amend, tag, merge, rebase, reset, cherry-pick, stash, or push Git changes.** Do not create branches, rewrite history, or otherwise mutate repository history or Git state. Reading Git status/diffs is permitted when directly relevant.
- **Do not kill, stop, restart, suspend, or signal computer processes.** Do not use commands such as `kill`, `pkill`, `taskkill`, or `Stop-Process`, and do not terminate editors, game instances, servers, or other applications. If a process blocks work, report it and request guidance.
- Do not install or update packages, tools, plugins, SDKs, or system dependencies unless requested.
- Do not change environment variables, global configuration, operating-system settings, permissions, or network/firewall settings unless requested.
- Do not delete, overwrite, or replace unrelated files or generated assets. Avoid destructive or bulk commands.
- Do not access remote services, transmit project data, publish artifacts, or make external network requests unless the task requires it and the user has authorized it.
- Do not add or run telemetry, analytics, monitoring, profiling, benchmarking, tracing, logging pipelines, usage tracking, crash reporting, performance instrumentation, or data-collection scripts unless explicitly requested. This includes "temporary" instrumentation added just to investigate a task.
- Do not start servers, watchers, long-running commands, scheduled tasks, or background processes unless explicitly requested. Do not leave processes running after the task.
- Do not create auxiliary reports, metrics files, screenshots, or test harnesses unrelated to the requested deliverable.

**An instruction to implement or fix something is not, by itself, permission for any of the actions listed above.** Ask first if one is genuinely necessary.

## 3. Changes and verification

- Before editing, identify the minimum relevant files and the specific change needed.
- Keep changes localized. Preserve unrelated code, formatting, comments, behavior, and assets.
- Do not hide unrelated modifications by reverting them. Treat existing uncommitted changes as user-owned and preserve them.
- Verify only what is appropriate and directly relevant to the task. Prefer targeted, non-destructive checks over project-wide operations.
- Do not create additional test files, test frameworks, or tooling unless requested. Existing targeted tests may be run when safe and directly relevant; avoid commands with side effects.
- Do not automatically launch Godot, run the game, import/reimport all assets, generate project-wide caches, or perform full-project scans merely to verify a small change. Request permission when those steps would be necessary.
- If verification is blocked, explain what could not be verified rather than taking unauthorized actions.
- In the final response, briefly state what changed, what checks (if any) were run, and any relevant limitations. Do not claim tests were run when they were not.

## 4. GDScript typing

All new or modified GDScript must use **explicit type annotations** wherever GDScript supports them.

- Annotate every local variable and class/member variable declaration with an explicit type, including `const` when supported by the language and tooling.
- Annotate function parameters and return types. Use `-> void` for functions that do not return a value.
- Use `var name: Type = expression`, never inferred declarations such as `var name := expression`.
- Prefer precise Godot types or declared custom types. Use `Variant` only when a value genuinely needs to hold different types; do not use it merely to avoid typing.
- Annotate `@onready`, `@export`, and `@static_unload` variables when present.
- For nullable values, retain the declared type and document when `null` is meaningful.
- GDScript syntax that does not support a type annotation is exempt; do not invent invalid syntax to satisfy this rule.

Example:

```gdscript
class_name MyCharacter
extends CharacterBody3D
## My custom Character.

## Maximum health available to this character.
@export var maximum_health: int = 100

## Current health remaining.
var current_health: int = 100


## Applies damage to the character.[br]
## [u][b]Args:[/b][/u][br]
## [u][/u]        [param amount]:  [int] - Number of hit points to remove.[br]
## [u][b]Returns:[/b][/u][br]
## [u][/u]        [int] - The character's remaining health after applying damage.
func take_damage(amount: int) -> int:
    var applied_damage: int = maxi(amount, 0)
    current_health = maxi(current_health - applied_damage, 0)
    return current_health
```

## 5. GDScript documentation

Use GDScript documentation comments (`##`) so documentation is visible in Godot's built-in documentation system. Write docs for **every** new or modified function and class-level variable, including private members.

### Functions

- Every new function must have a `##` docstring.
- Do not add a docstring to an overridden function when its parent already provides one; the inherited docstring applies.
- Place a `##` docstring immediately above each function (or above its annotations, if applicable).
- Start with a concise description of what the function does.
- Use Google-style sections when relevant:
  - `Args:` — document **every parameter**, including its meaning and any important constraints. Omit this section if there are no parameters.
  - `Returns:` — describe the returned value and its meaning. Omit this section for `-> void` functions.
- Add `Raises:` or other notes only when they add useful, accurate information; do not invent exception behavior for GDScript.

### Docstring formatting

Follow the format below for all docstrings.

```gdscript
## Function Description[br]
## [u][b]Args:[/b][/u][br]
## [u][/u]        [param arg1]:  [String] - arg1_description[br]
## [u][b]Returns:[/b][/u][br]
## [u][/u]        [String] - output_description
func example_function(arg1: String) -> String:
    return arg1
```

### Class-level variables

- Every class-level variable must have a `##` docstring stating its purpose, including exported, on-ready, private, and static variables.
- Document units, valid ranges, special states, and nullable behavior when helpful.
- Keep docstrings above annotations so they attach to the relevant symbol.

### Scenes and classes

- **Every scene must have an attached root script that declares a descriptive, unique `class_name`.** When working on an existing scene that does not follow this convention, bring it into compliance only if the scene is within the requested task's scope; do not sweep unrelated scenes.
- Each scene's root script must begin with `class_name` and an `extends` declaration, together with a `##` class documentation comment describing the scene's responsibility and behavior. Follow GDScript's supported placement of the class documentation comment.
- Give non-scene reusable classes descriptive names and class documentation as well.
- Use a unique global class name per script. Avoid names that collide with Godot engine classes or other project classes.
- Do not introduce empty placeholder scripts or alter unrelated scene structure merely to enforce these rules outside the task scope.

Example scene root script:

```gdscript
class_name MissionBoard
extends Control
## UI scene responsible for displaying available missions and handling selection.

## The container used to display the mission entries.
@onready var mission_list: VBoxContainer = $MissionList


func _ready() -> void:
    pass
```

## 6. Formatting and style

- **`gdscript-formatter` is the project's formatting authority for all GDScript files.** Follow its conventions instead of imposing a conflicting personal style.
- Format only GDScript files modified for the requested task. Never format the entire project without explicit instruction.
- Do not manually fight the formatter's choices. Preserve any existing formatter configuration.
- Do not install or reconfigure the formatter without permission. If it is unavailable, write code consistent with its style and report that automatic formatting could not be run.
- Prefer simple, readable, idiomatic Godot 4 GDScript. Avoid unnecessary abstractions and speculative optimizations.

## 7. Priority rule

If a possible action is outside the user's request, **do not perform it**. If completing the request truly requires an otherwise prohibited or materially out-of-scope action, explain why and obtain explicit permission first. The goal is predictable, minimal, reviewable changes—not autonomous project maintenance.
