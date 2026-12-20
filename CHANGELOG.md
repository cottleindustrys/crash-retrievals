# Changelog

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
