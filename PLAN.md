# dodgearena gameplay plan

Top-down 2D arena survival in Godot 4.7.2 + GDScript. Work is one commit per
feature on its own branch; no merge to `main` unless the user explicitly says
"merge". **Tests are written first** for important features (scoring,
difficulty), then the implementations that make them pass. Scripts stay
<= 120 lines.

- `[x]` = implemented
- `[ ]` = planned

## 0. Setup (done)
- [x] Install Godot 4.7.2 (`~/bin/godot`, on PATH via `.bashrc`)
- [x] `git init`, Godot `.gitignore`, initial commit on `main`

## 1. Project docs (done)
- [x] README, AGENTS, CONSTRAINTS, CONTRIBUTING, PLAN, CHANGELOG, LICENSE (MIT)

## 2. Project scaffold (done)
- [x] `project.godot`: window size, main scene, input map
      (`move_up`/`move_down`/`move_left`/`move_right`)
- [x] Folder layout `scenes/`, `scripts/`, `tests/`, `assets/`
- [x] `constants.gd`: arena size, player speed, lives, coin value

## 3. Player (done)
- [x] `player.tscn` (`CharacterBody2D` + `CollisionShape2D` + placeholder)
- [x] `player.gd`: WASD/arrow movement via `_physics_process` + `move_and_slide`
- [x] Face movement direction; stay inside the arena walls

## 4. World (done)
- [x] `arena.tscn`: background, four `StaticBody2D` walls, `Camera2D`
- [x] Main scene wiring arena + player + HUD

## 5. Enemies (done)
- [x] `tests/test_difficulty.gd`: spawn interval + speed ramp formulas (GUT)
- [x] `difficulty.gd` (pure `RefCounted`): interval/speed from score, clamped
- [x] `enemy.tscn` (`CharacterBody2D`): spawns at a random edge, homes on player
- [x] `spawner` node: `Timer` driven by `difficulty.gd`, more enemies over time
- [x] Player hit: lose a life, brief invulnerability blink

## 6. Coins, score & HUD (done)
- [x] `tests/test_scoring.gd`: coin value, hit deduction, score clamp (GUT)
- [x] `scoring.gd` (pure `RefCounted`): score/lives state + signals
- [x] `coin.tscn` (`Area2D`): spawns around the arena, despawns on timeout
- [x] `hud.tscn` (`CanvasLayer`): score + lives labels fed by signals

## 7. Game over / restart (done)
- [x] Game over screen with final score; pauses the run
- [x] `R` restarts: score/lives reset, enemies and coins cleared, player respawns
- [x] Best score persisted to a file (GUT-tested `HighScore`)

## 8. Polish (done)
- [x] Camera shake on player hits
- [x] Particle bursts on hits and coin pickups
- [x] Best score shown on the game over screen
- [x] Title screen
- [ ] README screenshots (deferred)

## 9. Export
- [x] Export presets + packaged Linux build
- [x] Push `main` to `github.com/Je0Dev/dodgearena` (only on user say-so)