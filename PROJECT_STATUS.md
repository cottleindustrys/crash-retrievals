# Project status

Last update: 2026-12-20, place version 14. Audit was on version 9, Edit + full Play test driven through the Studio debug hook).
Current phase: **Milestone 1, Audit and stabilise.**

## Verified working (tested 2026-12-20)
| System | Evidence |
|---|---|
| Loading screen and main menu (TOP SECRET boot text, hangar set, idle soldier, DEPLOY / FIELD MANUAL / CASE FILE) | Screenshots in play; DEPLOY loads the character |
| Helicopter insertion and typed NRO tasking order | Seen in play after DEPLOY |
| 15-minute mission clock, starts after the cold open | `ClockRunning=true`, `TimeLeft` counts down |
| Exposure meters (public, press, agencies, foreign) on HUD | Values changed during test |
| Civilian waves: firemen, radio reporter, Blue Book team | Spawned at t+120 s and t+320 s |
| Dialogue choices for reporter and Blue Book | `reporter_steered`, `bluebook_misdirected` flags set |
| Cordon tape (stakes + tape + invisible blocking wall) | 2 stakes produced a tape line, `taped` flag |
| MP detail via field radio | 2 MPs spawn, with animated walk/idle |
| Documentation (photo), lowboy call, rigging, lift, convoy leaves | Stages Undocumented > Documented > WaitingTruck > ReadyToRig > Lifting > Leaving > Done |
| After-action file with result grade, cover story, notes, Liechtenstein invoice | Screenshot at end of test |
| First-person rifle viewmodel (sway, bob, breathing, ADS, sprint, warning jab) | Tested earlier today |
| Sunset to dusk lighting (ClockTime 17.6 to 18.1) | Visual check |

## Exists but below the quality bar
- **Player and MP models**: generated, well sculpted, but their colour textures never finished processing on Roblox (15 of 15 maps fail to load), so they are hand-tinted flat colours and the head has no visible beret or face detail.
- **Firemen, reporter, Blue Book airmen**: default blocky Roblox R15 figures.
- **Rifle**: placeholder mesh that reads as an AK-47, not an M1 Garand. Used in viewmodel, MP hands, and the menu crate.
- **First-person arms**: generated gloved fists plus cylinder sleeves; left hand sits low on the sling, not the handguard.
- **Trucks**: M35s in camouflage (should be 1965 olive drab). **Lowboy**: built from basic parts.
- **Ground**: tinted terrain without leaf litter. **Acorn**: reads as an orange blob at distance at dusk.

## Fixed this session
- MPs climbing trees and each other into the sky (BUG-001), acorn missing under streaming (BUG-003), menu footer wording (BUG-005), menu staying on screen (BUG-008).

## Next
CR-006 accurate M1 Garand, then CR-007 left hand, CR-008 soldier textures, CR-005 regression script, CR-004 script mirror.

## Not built yet
Mission selection / campaign, settings menu, evidence inventory, witness interviews, evidence integrity meter, persistence, command wheel, multiplayer test, performance pass, scripts mirrored to git.
