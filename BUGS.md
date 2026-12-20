# Bugs

Severity: S1 blocks play, S2 breaks a feature, S3 visual or minor.

| ID | Sev | Title | Status |
|---|---|---|---|
| BUG-001 | S2 | MPs climb trees and each other into the sky | FIXED v14 |
| BUG-002 | S3 | Generated soldier textures fail to load | OPEN (workaround: tint) |
| BUG-003 | S2 | Client waits forever on Acorn.Dome under streaming | FIXED v14 |
| BUG-004 | S3 | Rifle placeholder looks like an AK-47 | FIXED v16 (refinement in CR-006) |
| BUG-005 | S3 | Menu footer overstates the history | FIXED v14 |
| BUG-006 | S3 | Left glove sits on the sling, not the handguard | IMPROVED v16 |
| BUG-007 | S3 | Civilian NPCs are default blocky avatars | OPEN |
| BUG-008 | S2 | Menu stays on screen if the character spawns without the DEPLOY button | FIXED v14 |
| BUG-009 | S3 | Character model pivot may face opposite its HumanoidRootPart | OPEN (unconfirmed) |

### BUG-001 MP detail never reaches its post
- Repro: DEPLOY, wait for the cold open, press 3 (Field Radio) and click about 30 studs from the trucks.
- Expected: two MPs walk from the trucks (z = -150) to the clicked spot and guard it.
- Actual (2026-12-20 test): both MPs stay at about (6, 3, -150) and (9, 3, -147), about 20 to 50 studs from the goal.
- Root cause (found on retest): MPs entered the Climbing state on tree trunks and stood on each other, rising to y 221 to 313. Fixed in v14, see CR-002.

### BUG-002 Generated soldier textures fail to load
- `ContentProvider:PreloadAsync` returns Failure for all 15 SurfaceAppearance colour maps on `Props.BlueBeret` and `Props.ArmyMP` and the StarterCharacter. Output shows "No asset content representation found".
- Workaround in place: `SurfaceAppearance.Color` tints per body part. The head has no visible beret or face colour.

### BUG-003 Client waits forever on Acorn.Dome
- Output: `Infinite yield possible on 'Workspace.Kecksburg.Acorn:WaitForChild("Dome")'` from MissionClient line 163.
- Cause: `Workspace.StreamingEnabled = true` with the Acorn model on Default streaming mode, so the client may not have it yet.
- Fix direction: set Acorn (and other script-referenced models) to `ModelStreamingMode.Persistent`, or add timeouts.

### BUG-004 Rifle placeholder looks like an AK-47
- `Props.Rifle` mesh has a curved magazine silhouette. M1 Garand has no protruding magazine, a full-length walnut stock and handguard.

### BUG-005 Menu footer overstates the history
- Footer: "ALL EVENTS DEPICTED ARE BASED ON WITNESS ACCOUNTS". The unit, NRO tasking and invoice are fiction. Should separate fact, claim and fiction.

### BUG-006 Left glove placement
- In first person the left fist hangs below the rifle on the sling.

### BUG-007 Civilian NPCs are default blocky avatars
- Firemen, reporter and Blue Book airmen use `CreateHumanoidModelFromDescription` colour blocks. Directive: no default avatars as final assets.

### BUG-008 Menu stays on screen without DEPLOY
- Repro: fire `MainMenu.Deploy` from anywhere but the button (or any server-side spawn). The menu stayed drawn over the mission and the cover-story card.
- Fix: MainMenuClient closes itself on the first CharacterAdded, or at once if the character already exists when the menu script reaches that point. Verified twice (deploy fired at 9 s and at 0 s).

### BUG-009 Model pivot vs HumanoidRootPart facing (unconfirmed)
- In a test, pivoting the character to face +Z placed the MP post 4 studs behind it (LookVector of HRP pointed -Z). Check that the generated model's visible front matches the HRP front in normal play.
