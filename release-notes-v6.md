# Mega Mods Slap Pack v6

This is v5 plus **Kiloton: Escalation**, a nuke faction, with our fairness add-on: it only goes after players who test or launch nukes.

**Test this on a copy of your world first.** The first start may freeze for a few seconds.

There are two sets of instructions below: **server owner** (only the person running the server) and **players** (everyone).

---

## SERVER OWNER: update the server

**Download:** `Mega-Mods-Slap-Pack-server-files.zip`.
Do NOT copy a player's mods folder or the player zip onto the server. It has client-only mods (like Sodium) that crash a server.

1. **Stop the server.** Make a copy of the whole server folder as a backup.
2. Open the zip, drag `FIX-SERVER-MODS.bat` out of it into the server folder (the folder that has `mods` in it) and **double-click it.**
   It moves client-only mods, old versions of our mods and duplicate library jars into a new folder called `mods-removed`. That includes the old `jjk-sorcery` jar, old Middle Management jars, Furniture Plus, `liamfixes` and `jacobserverinfosource`. Nothing is deleted.
3. **Right-click `Mega-Mods-Slap-Pack-server-files.zip`, choose Extract All, and extract it into the server folder.** Say **Replace** to everything.
   If your world folder is not named `world`, move the 4 files from `world\serverconfig\` into your world folder's `serverconfig\`.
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

## What's new in v6
- **Kiloton: Escalation 1.3.0** plus our add-on `slap-kiloton-escalation-1.0.0.jar`, which makes the faction fair:
  - It only targets players who test or launch nukes (Kiloton or HBM). Everyone else is left alone, and neighbours are kept out of the blast.
  - Before an attack, faction scouts visit your base. Kill them before they get home and nothing happens.
  - If they report back, a strike comes at a random time within the next 7 real days, unless you nuke one of their bases first.
  - Every faction base has a named commander. Kill the commander and the nuke is called off.
  - When scouts find you, you get an on-screen warning and a countdown bar. Type `/hunted` to check whether you're being hunted.
  - Base chests hold loot that fits each base.
  - At most 4 nukes go off at the same time, Kiloton's and HBM's counted together. The rest wait their turn. Ops can change it with `/gamerule maxNukesAtOnce`.
  - A Faction Compass points to their nearest base. Bases only appear in Overworld land nobody has explored yet.
  - The faction's bombs are small (0.03 to 0.1 kilotons) instead of the default 100. That is set in `kiloton_escalation-server.toml`, which this release puts in `world\serverconfig\`. Don't delete it.

## What's new in v4.4
- **Kiloton 1.12.1:** buildable nuclear bombs, missiles and aircraft bombs. With its default settings a thermonuclear bomb can reach about 15,000 kilotons, which breaks windows about 57 km away. Server owners can cap this in `world/serverconfig/kiloton-server.toml` (section `blast`: `maxYieldKt`, `maxThermonuclearYieldKt`, `maxRadius`, `maxThermonuclearRadius`).
- **Blast Valve 12 1.3.2:** blast doors and valves that close when a Kiloton bomb goes off. They react to placed bombs; missile warheads and aircraft bombs may not trigger them.
- **SaturnX Core 2.1.1:** library Kiloton needs.

## What's new in v4.3
- **New installs work again.** The pack now downloads Structurize 1.0.840, which MineColonies needs.
- **Middle Management 0.9.5: steadier pay and a new company store.** [Full notes](https://github.com/pkbenn/middle-management/releases/tag/v0.9.5)
  - Assignments pay 75% of what they did, with no bonus for extra ones in a day.
  - Your level decides what the store sells: basics at 3, diamonds at 6, gold and netherite at 7, End items at 8, ultra-rares at 9 to 12. Prices drop as you rise.
  - Items from other mods need one scan each. **Everyone's old scans are cleared once.** Levels and credits stay.
  - Mob drops pay goop instead of credits. From Level 7 the Synthesizer turns goop into anything you've unlocked, and it stores as much goop as you like.
  - Partner villages only pay while you're online.
- **Furniture Plus is removed.** Decorations Plus stays.
- The Middle Management quest chapter matches the new store.

## Files on this release
| File | Who needs it |
|---|---|
| `Mega-Mods-Slap-Pack.zip` | Players: the whole pack, import into CurseForge |
| `options.txt` | Players: the keybind fix |
| `Mega-Mods-Slap-Pack-server-files.zip` | Server owner (`FIX-SERVER-MODS.bat` is inside) |
| `middlemanagement-0.9.5.jar` | Already inside both zips; here on its own just in case |
| `wiki.zip` | Anyone: unzip and open `index.html` for the player guide and the Middle Management wiki |
