# Changelog

All notable changes to this project are documented in this file.
Format follows [Keep a Changelog](https://keepachangelog.com/) and this
project adheres to [Semantic Versioning](https://semver.org/).

## Unreleased

### Added

- Project scaffold: Godot 4.7 `.gitignore` and initial commit.
- Project documentation: README, AGENTS, CONSTRAINTS, CONTRIBUTING, PLAN,
  this changelog, and the MIT license.
- Godot project scaffold: `project.godot` (1280x720, GL Compatibility, input
  map for WASD/arrows), placeholder icon, main scene, folder layout, and
  `constants.gd` as the single home for tuning numbers.
- Player: a `CharacterBody2D` with WASD/arrow movement, wall collision ready,
  and a diamond body that rotates to face the movement direction.
- World: a fixed 1280x720 arena with four `StaticBody2D` walls, a visible
  border, a static `Camera2D`, and a dark background clear color.
- Difficulty: a pure, GUT-tested `Difficulty` ramp that turns survival time
  into enemy spawn cadence, enemy speed, and the max concurrent enemies.
- Enemies: homing triangles spawned at the arena edges by a `Spawner`, with a
  GUT test suite for the difficulty ramp.
- Player damage: a `HurtBox` `Area2D` detects enemies and gives the player a
  short invulnerability window with a blink effect.
- Scoring: a pure, GUT-tested `Scoring` module (score/lives/game-over state)
  that emits signals; coins (`Area2D`) scatter around the arena and add score.
- HUD: a `CanvasLayer` with score and lives labels driven by the Scoring
  signals, wired together by the arena script.
- Game over & restart: a full-screen overlay reports the final score and
  pauses the run; `R` resets score/lives, clears enemies and coins, and
  respawns the player for a fresh run.
- Polish: best-score persistence (`HighScore`, GUT-tested), a decaying camera
  shake on player hits, and particle bursts on hits and coin pickups.
- Title screen: shows the game name, controls hint, and best score; Enter
  switches to the arena scene.

### Changed

- Coin collection now defers its `monitoring` toggle so it no longer conflicts
  with the `body_entered` physics callback (`set_deferred`).

### Added

- Linux x86_64 export preset and a `run.sh` launcher for quick starts.
- A `screenshot.gd` SceneTree helper for regenerating README images.