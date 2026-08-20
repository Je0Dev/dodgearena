class_name Constants
extends RefCounted

## Central home for gameplay tuning numbers. Tweak the game here.
## Scene-specific layout (arena size, camera) lives on the scenes themselves.

const PLAYER_SPEED: float = 300.0
const PLAYER_START_LIVES: int = 3
const PLAYER_INVULNERABLE_SECS: float = 1.5

const COIN_VALUE: int = 10
const COIN_SPAWN_SECS: float = 4.0
const COIN_LIFETIME_SECS: float = 10.0
const COIN_BURST_SECS: float = 0.6
const MAX_COINS: int = 3

const ENEMY_SPEED_BASE: float = 120.0
const ENEMY_SPEED_MAX: float = 320.0
const ENEMY_SPAWN_INTERVAL_BASE: float = 2.0
const ENEMY_SPAWN_INTERVAL_MIN: float = 0.5
const ENEMY_MAX_ALIVE: int = 8
const DIFFICULTY_RAMP_SECS: float = 60.0