# Technical architecture

Audited 2026-12-20, place version 9. Workspace.StreamingEnabled = true. Players.CharacterAutoLoads = false.

## Hierarchy
```
ReplicatedFirst
  MainMenuClient (LocalScript, 291 lines)   loading screen, menu, DEPLOY, Field Manual, Case File
ReplicatedStorage
  Mission (Folder; attributes Stage, TimeLeft, ClockRunning, Public, Press, Agencies, Foreign)
    ChoiceRequest, ChoiceResponse, Debrief, ColdOpenDone, Notice (RemoteEvents)
  MainMenu.Deploy (RemoteEvent, created by MainMenuServer at runtime)
  MissionInput (InputContext): Flashlight F/ButtonY, SkipIntro Space/ButtonA, Aim MouseRight/L2, Sprint LeftShift/L3
  Props: Huey, Rifle (MeshPart), GloveHand, BlueBeret, ArmyMP
ServerScriptService
  MissionServer (Script, ~710 lines)   all mission authority
  MainMenuServer (Script, 94 lines)    deploy, respawn, hangar soldier
ServerStorage
  MissionDebug (BindableFunction, Studio only, created at runtime)
StarterPack: M1 Rifle (Tool + Handle), Cordon Tape, Field Radio (no handles)
StarterPlayer
  StarterCharacter (generated R15 with AnimationConstraints and Bones)
  StarterPlayerScripts: MissionClient (421 lines), RifleViewmodel (218 lines)
Workspace
  Kecksburg: Trees (514), Ridges, Acorn (Hull mesh + legacy Body/Dome parts used by scripts), Lowboy, ConvoyTrucks (3 M35), Farmhouse, legacy hidden Ground/Lane/Trench parts
  MainMenuSet (hangar, near 0,60,-3200), LaneSpawn, NightWind (Sound)
Lighting: SunsetSky, Atmosphere, ColorCorrection, Bloom, DepthOfField, SunRays
MaterialService: KecksburgMud override for Mud
```

## Responsibilities
| Script | Side | Owns |
|---|---|---|
| MissionServer | Server | Clock, stages, NPC spawning and AI (`spawnNpc`, `walkTo`), choices (`applyChoice`), Exposure (`addExposure`), tools (`warnOff`, `placeStake`, `postDetail`, `makeTrooper`), acorn and lowboy sequence, debrief payload, debug hook |
| MainMenuServer | Server | Character loading on DEPLOY and respawn |
| MainMenuClient | Client | Loading and menu presentation, fires Deploy |
| MissionClient | Client | Cold open fireball, heli intro and brief, HUD, choice and debrief UI, flashlight, acorn FX, notices; fires ColdOpenDone |
| RifleViewmodel | Client | First-person arms and rifle, ADS, sprint speed, sway |

## Remotes and trust
- Client to server: `ColdOpenDone` (starts clock, harmless if spoofed: clock also starts by safety net), `ChoiceResponse` (server checks the pending choice id), `MainMenu.Deploy` (once per player). Tool use goes through server-side `Tool.Activated`.
- Server to client: `ChoiceRequest`, `Debrief`, `Notice`.
- Mission outcome and Exposure are computed only on the server.

## Collision groups
- `Tape` vs `Troops`: no collision, so the player and MPs can cross tape; civilians cannot.

## Debug / test hook (Studio only)
`ServerStorage.MissionDebug:Invoke(cmd, arg)`: `acorn`, `npc <kind>`, `choose <n>`, `warn`, `stake`, `detail`, `skip <seconds>`, `state`.
From the client, `ReplicatedStorage.MainMenu.Deploy:FireServer()` skips the menu.

## Debt
- MissionServer is one large script. Split into modules (Clock, Exposure, Npc, FieldKit, Recovery, Debrief) under `ServerScriptService.Mission` when M5 starts.
- Scripts live only in Studio; mirror to git (CR-004).
