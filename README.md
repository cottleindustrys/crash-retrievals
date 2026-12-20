# Crash Retrievals

A grounded first-person game about a black-budget unit that recovers crashed craft. Every mission is based on a real event. The free demo is the Kecksburg, Pennsylvania crash of 9 December 1965.

Built with **Godot 4.8** (standard build, GDScript). Plan: see the project's "Crash Retrievals: story context and demo plan" doc.

## Run it
1. Install Godot 4.8 (standard, not .NET) from godotengine.org.
2. Open Godot, choose **Import**, and pick this folder's `project.godot`.
3. Press **F5** to play.

## Controls
| Key | Action |
| --- | --- |
| W A S D | Move |
| Shift | Sprint |
| Mouse | Look |
| F | Flashlight |
| E | Interact (photograph the object) |
| Esc | Free the mouse |

## Layout
- `scenes/main.tscn` – Kecksburg greybox: woods, trench, the acorn, night fog
- `scenes/player.tscn` – first-person player with flashlight
- `scripts/game_state.gd` – autoload: input actions, mission clock, Exposure meters
- `scripts/acorn.gd` – the object: blue arcs, flashlight interference, documenting
- `scripts/kecksburg.gd` – scatters placeholder trees (fixed seed)
- `ui/` – HUD (prompt and clock)
