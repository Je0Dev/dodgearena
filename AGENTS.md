# AGENTS.md

Top-down 2D arena survival game in Godot 4.7.2 + GDScript. Dev machine is
Fedora with the official Godot binary at `~/bin/godot` (already on PATH via
`.bashrc`). The game runs here via `godot --path .`. `gh` is authenticated to
`Je0Dev/dodgearena`.

## Commands

- Run the game: `godot --path .`
- Smoke test (imports resources + boots headless): `godot --headless --path . --quit`
- Unit tests (GUT): `godot --headless -s addons/gut/gut_cmdln.gd -gdir=res://tests -gexit`
- `.godot/` is gitignored; Godot regenerates it on first open/run

## Must-follow rules (full text: CONSTRAINTS.md, CONTRIBUTING.md)

- Never commit to `main`. Every change goes on its own branch (`feat/`,
  `test/`, `fix/`, `docs/`, `chore/`), merged with `--no-ff`.
- **Do not merge to or push `main` unless the user explicitly says "merge".**
  Otherwise push the branch and leave it for the user to approve.
- **One feature at a time**: test first (write test, see it fail, implement
  until green), then verify headless + GUT, then commit and move on.
- Conventional Commits; update `CHANGELOG.md` (Unreleased) with each push.
- Scripts <= 100-120 lines; no monolithic `_process`/`_physics_process`
  functions doing everything; no `TODO`; comment *why*; tests green before merge.
- Tests are for **really important features** (scoring, difficulty), not for
  everything implemented. Small glue helpers need no tests.

## Architecture

- `scenes/` - `.tscn` scenes (arena, player, enemy, coin, hud).
- `scripts/` - GDScript, one script per scene root; pure logic in plain
  `RefCounted` classes (e.g. `difficulty.gd`, `scoring.gd`) separated from
  node/UI code so GUT can test them without a scene.
- `tests/` - GUT unit tests for the pure logic modules.
- `assets/` - art and sound (self-drawn or CC0 packs only).
- `constants.gd` - single home for tuning numbers (arena size, speed, lives).

## Gotchas

- Scenes are text (`.tscn`) - review them like code.
- Node references: `@onready` for scene-tree nodes, `@export` for editable
  values; use signals (not polling) to decouple entities from HUD/game state.
- `_physics_process(delta)` runs on the physics tick, and `move_and_slide()`
  must be called from it, not from `_process`.
- Physics roles: `CharacterBody2D` for moving bodies, `Area2D` for triggers
  (coins/hurt zones), `StaticBody2D` for walls; use collision layers/masks.
- GDScript style: `snake_case` variables/functions, `PascalCase` for
  `class_name`/scene roots, `UPPER_SNAKE` constants, typed hints everywhere.
- Keep tuning numbers in one place (`constants.gd` or `@export`s), not
  scattered across scripts.

## Repo state

- Fresh project; nothing pushed yet. Remote target:
  `github.com/Je0Dev/dodgearena`.