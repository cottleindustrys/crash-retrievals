# Changelog

## 2026-12-20 (session: rifle, place v16)
- New generated wooden service rifle replaces the AK-looking placeholder in `Props.Rifle`, `StarterPack.M1 Rifle.Handle` and the menu crate. Old mesh parked in `ServerStorage.Rifle_AKPlaceholder`. (CR-006, BUG-004)
- RifleViewmodel: ADS moved to (0, -0.5, -2.85); left hand forePoint (0, -0.08, -L*0.24), roll 90. (CR-007)
- MainMenuClient: also closes if the character already exists when it starts listening (BUG-008 follow-up).
- Tests: hip and ADS screenshots; regression run to Stage=Done with 2 MPs grounded and armed; Output clean.

## 2026-12-20 (session: stabilise, place v14)
- MissionServer: `groundOnly()` disables Climbing/Jumping/FallingDown/Ragdoll on NPCs and MPs; Troops collision group no longer collides with itself; MPs finish with a direct MoveTo onto the post. (CR-002, BUG-001)
- Streaming: Acorn, Lowboy, Farmhouse, M35 trucks and MainMenuSet set to ModelStreamingMode.Persistent. (CR-003, BUG-003)
- MainMenuClient: closes on first CharacterAdded (BUG-008); footer now reads "Based on the 1965 Kecksburg incident. Units, orders and documents are fictional." (CR-010)
- Tests: 3 MP details (lane, trees, behind tape) all at post, ground level for 45 s; full mission regression to Done with clean Output; menu screenshot; remote-only deploy closes menu.

## 2026-12-20 (session: audit)
- Audit of place version 9. No game changes yet. Created the studio documents on branch `roblox`.
- Test: full mission driven through `ServerStorage.MissionDebug` (stakes, MP detail, skip clock, NPC choices, acorn stages) to the after-action file. Found BUG-001 and BUG-003; logged BUG-002 and BUG-004 to BUG-007.

## 2026-12-20 (earlier sessions, reconstructed from the thread history)
- Characters: `StarterPlayer.StarterCharacter` = generated "Blue Beret" soldier; `Props.BlueBeret`, `Props.ArmyMP`, `Props.GloveHand`. `makeTrooper` uses the generated MP model with default R15 walk/idle animations. Viewmodel uses the generated gloved fist. Mission safety-net clock now counts from the first character spawn. Saved v8 and v9.
- Main menu (separate thread): `ReplicatedFirst.MainMenuClient`, `ServerScriptService.MainMenuServer`, `Workspace.MainMenuSet`, `ReplicatedStorage.MainMenu.Deploy`; `CharacterAutoLoads = false`.
- First-person rifle viewmodel (`RifleViewmodel`): arms, sway, bob, breathing, ADS, sprint, jab. Sunset lighting and sky.
- Field kit: M1 Rifle (warn off), Cordon Tape, Field Radio (MP detail). Huey insertion with typed NRO brief.
- Realism pass: terrain, 514 tree meshes, generated acorn hull, 3 M35 trucks, wind / hum / crackle audio.
- First playable loop: firemen, reporter, Blue Book, documentation, lowboy, cover story, debrief.
