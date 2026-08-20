# Constraints

These rules apply to every commit in this repository. Reviews must enforce them.

## Git workflow

- `main` is protected: **never commit directly to it**.
- **Every feature, test, or fix gets its own branch** created from an up-to-date
  `main`, then merged with a merge commit. Example:
  - `feat/<name>` for gameplay features,
  - `test/<name>` for new or updated tests,
  - `fix/<name>`, `docs/<name>`, `chore/<name>` for the rest.
- Commit messages use Conventional Commits (`feat:`, `test:`, `fix:`, `docs:`,
  `chore:`). See [CONTRIBUTING.md](CONTRIBUTING.md) for the full workflow.
- Tests must pass on a branch before it is merged into `main`.

## Merge approval

- **When changes are pushed to GitHub and the user has not explicitly said
  "merge", never merge to `main` automatically.**
- Instead, push the work on its own branch and leave it for the user to review
  and approve the merge on GitHub.
- If the user asks the agent to merge on their behalf, that explicit request
  is approval enough - the agent may then merge and push `main`.

## Code size

- Every GDScript file must stay within **100-120 lines maximum**.
- If a file grows past the limit, split it (e.g. separate the HUD/draw logic,
  or extract pure helpers into their own scripts).
- Keep `.tscn` scenes small; prefer composing smaller scenes.

## Functions

- Keep functions small, focused, and single-purpose. **No monolithic functions**
  (a function must not read input, move, collide, and update the HUD at once).
- Prefer several small helpers over one large function.
- A function that becomes hard to read should be split into named helpers.

## Comments

- Comment *why*, not what - the code should already show what it does.
- Keep comments brief and to the point.
- **No `TODO:` markers or unfinished code may be committed.**

## Simplicity

- Keep things simple and direct. Avoid clever one-liners and unnecessary
  abstraction.
- Prefer plain node composition and signals over over-engineered layers.
- No dead code: remove unused variables, methods, and node references.

## Tests

- Tests are required for **important features**: scoring, difficulty, and
  persistence. Not every function needs a test - small glue helpers and
  trivial node wiring do not.
- Pure logic lives in testable scripts (e.g. `difficulty.gd`, `scoring.gd`)
  that extend `RefCounted`, separate from node/physics code so GUT can run
  them without a scene.
- GUT tests live in `tests/`, runnable via the headless GUT command line.
- All tests must pass before merging.

## Maintainability & scalability

- Code must be maintainable and optimal where it matters:
  - no per-frame allocations or `find_child` calls in `_physics_process`,
  - tuning constants in one home (`constants.gd` or `@export`s),
  - deterministic, side-effect-free helper functions where possible.
- The project must boot headless with no script errors or warnings.

## Style

- GDScript: `snake_case` for variables and functions, `PascalCase` for
  `class_name`s and scene file names, `UPPER_SNAKE` for constants.
- Type hints on every function and variable where practical.
- Prefer `@export` over hardcoded values for per-node tuning; `@onready` for
  scene-tree references.
- Order helpers top-down: private helpers above the public functions that use
  them.