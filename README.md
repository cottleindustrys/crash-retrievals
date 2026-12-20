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

## What's playable now
1. Search parties of volunteer firemen arrive at 0:20, 2:00 and 4:20. Each second they can see the craft raises **public** Exposure. Look at one and press **E** to order him out.
2. The radio reporter arrives at 1:15 and raises **press** Exposure. Talk to him (**E**) and choose: steer him to the meteor story, take his film, or let him stay.
3. Press **E** on the acorn to photograph it, then **E** again to radio for the lowboy and pick the cover story.
4. The after-action file scores the night: CLEAN, NOISY or BURNED.

## Tests
Run headless from the project folder:
```
godot --headless -s res://tests/smoke_test.gd
godot --headless -s res://tests/cordon_test.gd
godot --headless -s res://tests/loop_test.gd
```
