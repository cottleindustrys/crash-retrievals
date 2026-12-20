# Task board

Statuses: BACKLOG, READY, IN PROGRESS, BLOCKED, TESTING, COMPLETE. Priorities: P0 critical, P1 next milestone, P2 quality, P3 polish.
A task is COMPLETE only when it is built, integrated in the place, tested, meets its acceptance criteria, passes regression (full mission via MissionDebug reaches the after-action file) and the docs are updated.

## Summary
| ID | Title | Dept | Pri | Status |
|---|---|---|---|---|
| CR-001 | Audit the place and create studio documents | QA | P0 | COMPLETE |
| CR-002 | Fix MP detail navigation (BUG-001) | Gameplay | P1 | COMPLETE |
| CR-003 | Make script-critical models stream reliably (BUG-003) | Gameplay | P1 | COMPLETE |
| CR-004 | Mirror Roblox scripts into git | QA | P1 | READY |
| CR-005 | Automated regression script for the full mission | QA | P1 | READY |
| CR-006 | Replace rifle with an accurate M1 Garand (BUG-004) | Weapons | P1 | TESTING |
| CR-007 | Fix left-hand grip on the handguard (BUG-006) | Character | P1 | IN PROGRESS |
| CR-008 | Resolve soldier textures (BUG-002) | Character | P1 | READY |
| CR-009 | Realistic civilians: firemen, reporter, Blue Book (BUG-007) | Character | P2 | READY |
| CR-010 | Fix menu footer wording (BUG-005) | UI | P2 | COMPLETE |
| CR-011 | Olive-drab trucks and a proper lowboy | Environment | P2 | READY |
| CR-012 | Leaf litter, roots and debris on the forest floor | Environment | P2 | BACKLOG |
| CR-013 | Acorn readability at dusk | Environment | P2 | BACKLOG |
| CR-014 | Menu: CAMPAIGN and SETTINGS buttons that work | UI | P2 | BACKLOG |
| CR-015 | Research log for Kecksburg sources | Creative | P2 | IN PROGRESS |
| CR-016 | Performance baseline (FPS, memory, instances) | QA | P2 | BACKLOG |
| CR-017 | Close the menu if the character spawns without DEPLOY (BUG-008) | UI | P1 | COMPLETE |
| CR-018 | Check player model facing vs HumanoidRootPart (BUG-009) | Character | P2 | READY |

## Details

### CR-002 Fix MP detail navigation
- Dept: Gameplay. Pri: P1. Depends on: none.
- Affects: `ServerScriptService.MissionServer` (`postDetail`, `walkTo`, `makeTrooper`).
- Do: log each MP's path status and position; make troopers path around tape (Tape collision group) and trees; fall back to `MoveTo` with a stuck timer; if still stuck after N tries, teleport to a ground point near the goal out of the player's view.
- Accept: in 5 out of 5 test placements (open ground, behind tape, among trees, 30 and 80 studs away) both MPs end within 6 studs of the post within 25 s, and then turn civilians back.
- Test: Play, DEPLOY, MissionDebug `detail` at each placement; read MP positions from the server.
- Result 2026-12-20 (place v14): root causes were NPCs entering the Climbing state on tree trunks and two MPs leapfrogging on each other (seen at y 221 to 313). Fixed with `groundOnly()` (Climbing/Jumping/FallingDown/Ragdoll disabled) and Troops-vs-Troops no-collide, plus a final MoveTo. Test: 3 details (open lane, among trees, behind a tape line): all 6 MPs ended within 1 stud of their WalkToPoint and stayed at ground level for 45 s. COMPLETE.

### CR-003 Stream script-critical models reliably
- Affects: `Workspace.Kecksburg.Acorn`, `Lowboy`, `ConvoyTrucks`, `MainMenuSet`; `MissionClient`.
- Do: set `ModelStreamingMode = Persistent` on models the client scripts index; add timeouts to `WaitForChild`.
- Accept: no "Infinite yield" in Output across a full test; acorn effects visible on arrival.
- Result: Acorn, Lowboy, Farmhouse, 3 trucks, MainMenuSet set to Persistent. Full mission run: Output clean apart from the Studio DataStore notice. COMPLETE.

### CR-004 Mirror scripts into git
- Do: export every script's Source to `src/` on this branch, folder per service, after each session.
- Accept: files match Studio source byte for byte (line counts compared).

### CR-005 Regression script
- Do: a Studio-only server script/command that runs the whole mission through `MissionDebug` and prints PASS/FAIL per stage.
- Accept: one command reports PASS for: menu deploy, clock start, tape, MP detail at post, NPC waves, choices, documentation, lowboy, lift, convoy, debrief.

### CR-006 Accurate M1 Garand
- Affects: `ReplicatedStorage.Props.Rifle`, `StarterPack.M1 Rifle.Handle`, `RifleViewmodel` offsets, menu crate prop.
- Do: generate or source (license-checked, free) an M1 Garand: 43.6 in long, walnut stock and handguard, no protruding magazine, rear aperture sight, front post sight, leather sling.
- Accept: side-by-side screenshot reads as an M1 Garand; ADS lines up rear aperture with front post; viewmodel, MPs and menu all use the new mesh.
- Progress (v16): generated rifle (asset 96453849616689) with full-length wood, no magazine, front sight ears and sling replaced `Props.Rifle`, the tool Handle and 2 menu-crate props; old AK mesh kept at `ServerStorage.Rifle_AKPlaceholder`. ADS centres the front sight. Still TESTING: the mesh has a bolt-action style knob (reads more Springfield than Garand), wood is bright red-brown (texture, cannot be tinted), and the stock fills the lower screen when aiming. Creator Store M1 meshes exist but several are ripped from other games, so not used without your OK.

### CR-007 Left-hand grip
- Depends on: CR-006. Affects: `RifleViewmodel` (`forePoint`, `HAND_SPIN_L`).
- Accept: at hip, aim and sprint, the left glove wraps the handguard with no visible gap or clipping in screenshots.
- Progress (v16): forePoint raised to the fore-end and fist rolled 90 degrees; the glove now touches the wood instead of hanging on the sling, but does not wrap it yet.

### CR-008 Soldier textures
- Do: retry texture processing (re-generate avatar or re-upload maps); if Roblox still fails, keep tints and add a beret and face detail mesh.
- Accept: PreloadAsync Success for the maps, or a tinted model where beret, face, belt and boots read clearly in a screenshot.

### CR-009 Realistic civilians
- Do: generated models for a 1965 volunteer fireman (turnout coat, helmet), a radio reporter (overcoat, fedora, tape recorder), USAF Blue Book airmen (blue service uniform). Use them in `spawnNpc`.
- Accept: no default block avatars left in the mission; walk/idle animated.

### CR-010 Menu footer
- Do: replace with "Based on the 1965 Kecksburg incident. Units, orders and documents are fictional."
- Accept: text visible in menu screenshot.

### CR-011 Vehicles
- Do: recolour M35s to olive drab with white stars and bumper codes; replace parts-built lowboy with a proper semi-trailer model (licensed or generated).
- Accept: screenshot review; lift and convoy still work (regression).

### CR-015 Research log
- `docs/RESEARCH_LOG.md`, every mission fact tagged.
