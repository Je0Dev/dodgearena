# dodgearena

A top-down 2D arena survival game built with [Godot 4](https://godotengine.org/)
and GDScript.

## About the game

You are a lone survivor in a dark arena. Enemies keep pouring in from the
edges and they only get faster. Dodge them, grab the coins scattered around
the floor, and survive as long as you can. Three hits and it is game over.

## Features

- Top-down arena survival with a `CharacterBody2D` player.
- WASD / arrow-key movement.
- Enemies that spawn at random edges and home in on the player.
- Score-based difficulty ramp: enemies spawn faster and move faster over time.
- Coins to collect, score, and a live HUD.
- Game over / restart flow with a persisted best score.
- GUT unit tests for scoring and difficulty.

## Run it

Install Godot 4.7+ (see [AGENTS.md](AGENTS.md)), then:

```bash
godot --path .      # play the game
```

## Run tests

```bash
godot --headless -s addons/gut/gut_cmdln.gd -gdir=res://tests -gexit
```

Unit tests cover the scoring rules and the difficulty ramp.

## Controls

| Action           | Keys                      |
|------------------|---------------------------|
| Move             | WASD / Arrow keys         |
| Start            | Enter (title screen)      |
| Restart          | R (on game-over screen)   |

## Project layout

```
project.godot        project config: window, main scene, input map
scenes/              .tscn scenes (arena, player, enemy, coin, hud)
scripts/             GDScript, one script per scene root
tests/               GUT unit tests for pure logic
assets/              art and sound (self-drawn or CC0 packs)
```

## Docs

- [AGENTS.md](AGENTS.md) - dev environment, commands, architecture, gotchas
- [CONSTRAINTS.md](CONSTRAINTS.md) - coding rules
- [CONTRIBUTING.md](CONTRIBUTING.md) - git workflow
- [PLAN.md](PLAN.md) - roadmap
- [CHANGELOG.md](CHANGELOG.md) - release history

## Resources

- [godotengine.org](https://godotengine.org/) - engine home and docs
- [Godot docs](https://docs.godotengine.org/en/stable/) - manual and reference
- [GUT](https://github.com/bitwes/Gut) - unit test framework
- [Kenney](https://kenney.nl) - CC0 game assets

## License

MIT. See [LICENSE](LICENSE).