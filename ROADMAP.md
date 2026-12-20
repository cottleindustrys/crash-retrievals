# Roadmap

Order follows the directive, adjusted by the audit: stability fixes (navigation, streaming, regression test) come first because every later milestone depends on a reliable test loop.

| Milestone | Goal | Key tasks | Depends on |
|---|---|---|---|
| M1 Audit and stabilise | Known state, docs, regression test, P1 bugs fixed | CR-001..005, CR-010 | none |
| M2 Character quality | Accurate M1, finished arms, textured soldiers, real civilians | CR-006..009 | M1 regression test |
| M3 Environment quality | Leaf litter, vehicles, crash site, acorn read, dusk tuning | CR-011..013 | M1 |
| M4 Immersion | Helicopter opening polish, radio chatter, footsteps, NPC reactions, menu (CAMPAIGN, SETTINGS) | CR-014 + new | M2, M3 |
| M5 Gameplay | Command wheel, evidence inventory and integrity, witness interviews, intelligence exposure, persistence | new | M1 |
| M6 Polish | Full mission QA, performance on low-end, multiplayer, transitions | CR-016 + new | all |

## Departments
- Creative Director: authenticity, research log, mission design, quality gate.
- Environment Art: terrain, foliage, vehicles, crash site.
- Character and Animation: player, viewmodel arms, NPCs, animations.
- Weapons and Equipment: M1 Garand, flashlight, camera, radio, recovery gear.
- Gameplay Programming: mission state, NPC AI, deployment, evidence.
- UI/UX: menu, briefing, HUD, after-action file.
- Audio: ambience, radio, helicopter, footsteps.
- QA and Performance: regression script, bugs, performance budget.

## Known limits
- Roblox cannot match current AAA rendering. Target: the best Roblox can do with PBR SurfaceAppearance, Future lighting, atmosphere, and good animation.
- Generated meshes and avatars depend on Roblox's processing (see BUG-002).
- Lighting.Technology cannot be set by script: set Future by hand in Studio.
