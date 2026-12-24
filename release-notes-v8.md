# Mega Mods Slap Pack v8

This is v7 plus **EMC Schematicannon**, the server owner's own mod, and his dry-ships script. Without it you get "channel emccannon:action missing" when joining the server.

**Back up the world and test on a copy first.** Nobody has played these versions in a real game yet. The first start may freeze for a few seconds.

## Mods folder: what changed since v5 (if you already did v7, only the EMC Schematicannon lines below are new)
If you update a mods folder by hand (the server, or a player not re-importing the zip):

**Delete:**
- `middlemanagement-0.9.5.jar` (or any older `middlemanagement-*.jar`)
- `jjk-additions-0.60.0.jar` (or `jjk-sorcery-*.jar`). Two JJK jars together won't start.

**Add:**
- `emc-schematicannon-1.1.0.jar` (attached below). Needed on the server and every player.
- `middlemanagement-0.10.1.jar` (attached below)
- `jjk-additions-0.61.0.jar` (attached below)
- `slap-kiloton-escalation-1.0.0.jar` (attached below, our nuke faction add-on)
- Kiloton: Escalation 1.3.0 from CurseForge: https://www.curseforge.com/projects/1836085 (file 10527786). Exactly this version.

Kiloton 1.12.1, Blast Valve 12 1.3.2 and SaturnX Core 2.1.1 came in v5 and stay.

## New for the server
- **EMC Schematicannon:** `mods\emc-schematicannon-1.1.0.jar`, `kubejs\server_scripts\dry_ships.js` and `kubejs\client_scripts\dry_ships.js`, plus two starter schematics in `schematics\` (all in the server files zip).
- **`world\serverconfig\kiloton_escalation-server.toml`** (in the server files zip). Keeps the faction's bombs small. Without it the faction fires 100-kiloton bombs.
- **Quest book:** both Middle Management chapters in `config\ftbquests\quests\chapters\` are replaced (in the server files zip).
- Nothing else: no new gamerules or commands are required. Optional: ops can change how many nukes go off at once with `/gamerule maxNukesAtOnce` (default 4).

---

There are two sets of instructions below: **server owner** (only the person running the server) and **players** (everyone).

---

## SERVER OWNER: update the server

**Download:** `Mega-Mods-Slap-Pack-server-files.zip`.
Do NOT copy a player's mods folder or the player zip onto the server. It has client-only mods (like Sodium) that crash a server.

1. **Stop the server.** Make a copy of the whole server folder as a backup.
2. Open the zip, drag `FIX-SERVER-MODS.bat` out of it into the server folder (the folder that has `mods` in it) and **double-click it.**
   It moves client-only mods, old versions of our mods and duplicate library jars into a new folder called `mods-removed`. That includes the old `jjk-sorcery` jar, old Middle Management jars, Furniture Plus, `liamfixes` and `jacobserverinfosource`. Nothing is deleted.
3. **Right-click `Mega-Mods-Slap-Pack-server-files.zip`, choose Extract All, and extract it into the server folder.** Say **Replace** to everything.
   If your world folder is not named `world`, move the files from `world\serverconfig\` into your world folder's `serverconfig\`.
4. **Download these 4 mods and put them in the server's `mods` folder.** On each page click **Download**:
   - Kiloton 1.12.1: https://www.curseforge.com/projects/1780620 (file 10505174)
   - Blast Valve 12 1.3.2: https://www.curseforge.com/projects/1798314 (file 9571169)
   - SaturnX Core 2.1.1: https://www.curseforge.com/projects/1290847 (file 10085181)
   - Kiloton: Escalation 1.3.0: https://www.curseforge.com/projects/1836085 (file 10527786)
   These exact versions only. Other versions stop the server at start-up on purpose.
   Pick the NeoForge 1.21.1 file with that version number.
5. **Start the server with Java 21** (not Java 25).
6. In the server console, type once: `gamerule mobExplosionDropDecay false`

Every player must update too, or they can't join. **Back up the world before starting the new version.** Furniture Plus is no longer in the pack, so any of its blocks and items in the world disappear the first time the server starts.

**If it still crashes:** open `logs\latest.log` in the server folder and send the last 30 lines. If the log says a mod is missing, move that jar from `mods-removed` back into `mods`.

---

## PLAYERS: install or update

**Download:** `Mega-Mods-Slap-Pack.zip` and `options.txt` (under **Assets** at the bottom of this page).

1. Open the CurseForge app. Click **Create Custom Profile**, then **Import**, and pick `Mega-Mods-Slap-Pack.zip`. Do NOT unzip it.
   *Updating from an older version?* Import it the same way as a new profile. Your old profile can be deleted afterwards.
2. In the profile's settings, give Minecraft at least 10 GB of RAM.
3. **Fix the controls** (CurseForge resets the keybinds, which breaks sprint and makes keys clash):
   1. Make sure Minecraft is closed.
   2. In CurseForge, right-click the profile and click **Open Folder**.
   3. Drag `options.txt` into that folder. Click **Replace** when asked.
4. Launch and join the server.

Sprint is Left Ctrl. Bending is on the side mouse buttons. JJK keys are unchanged.
If the controls reset again, Minecraft was open when you copied the file. Close it and do step 3 again.

---

## What's new in v8
- **EMC Schematicannon 1.1.0** (by the server owner): Create's Schematicannon can pay for blocks with EMC.
- **Dry ships:** a Kiloton Air Filter inside a sealed Create Aeronautics ship keeps the water out (up to 6,000 blocks of space).
- Two starter schematics: a submarine and a starter lab.

## What's new in v7
- **Middle Management 0.10.1:**
  - Every desk task is rewritten as fieldwork with its own pay per level and a risk grade. Tasks already accepted keep working.
  - Goop-Forged tools now need a Forging Permit from Dr. Pike as the smithing template (four tests, Levels 5 to 8). Tools you already own are kept.
  - The Synergy armor program restarts once for every player, and Synergy pieces you hadn't earned are taken back at login. Synergy field tests are at Levels 6, 7, 8, 10 and 12, and each piece's test takes the matching Allthemodium armor piece.
  - New quest line in the quest book: the Tooling Program.
- **JJK Additions 0.61.0:**
  - About 1 in 20 ordinary mobs is a curse in hiding (13 kinds). Three new Special Grade bosses, six Nether and End encounter structures, and rare rival sorcerers.
  - New techniques: Auspicious Beasts and Energy Discharge (Granite Blast). Shikigami are stronger and scale with your grade.
  - XP now follows real jujutsu damage, and the ways to earn XP without fighting are closed.
  - Curses and iron golems leave each other alone. Fewer curses spawn, and none in the Deep Dark or mushroom fields.
  - The four Disaster curses are now Jogo, Hanami, Dagon and Mahito.
- **Fair nuke faction (Kiloton: Escalation + our add-on):**
  - It only targets players who test or launch nukes (Kiloton or HBM). Neighbours are kept out of the blast.
  - Scouts visit first: kill them before they get home and nothing happens. You get an on-screen warning and a countdown bar, which pauses while you're offline. `/hunted` tells you if you're being hunted.
  - If they report back, a strike comes within 7 real days unless you nuke one of their bases or kill its named commander first. Commanders get tougher with every nuke you set off.
  - A Faction Compass points to their nearest base. Bases only appear in unexplored Overworld land.
  - At most 4 nukes go off at once (Kiloton and HBM together).
  - Blast Valve 12 doors now close for missiles, plane bombs, the nuke command and HBM nukes.
  - A fortified Middle Management tower and the people in it survive nukes, though radiation still gets in.
- At most one surprise visitor (rival sorcerer, scouts, night visits) per player every 20 minutes, shared across mods.

## Files on this release
| File | Who needs it |
|---|---|
| `Mega-Mods-Slap-Pack.zip` | Players: the whole pack, import into CurseForge |
| `options.txt` | Players: the keybind fix |
| `Mega-Mods-Slap-Pack-server-files.zip` | Server owner |
| `middlemanagement-0.10.1.jar`, `jjk-additions-0.61.0.jar`, `slap-kiloton-escalation-1.0.0.jar` | The mods updated or added today, on their own (also inside both zips) |
| `emc-schematicannon-1.1.0.jar` | The server owner's mod, on its own (also inside both zips) |
| `jjk-additions-0.61.0-source.zip` | Source code of JJK Additions 0.61.0 |
| `wiki.zip` | Anyone: unzip and open `index.html` |
