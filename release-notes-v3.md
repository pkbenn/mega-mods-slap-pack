# Mega Mods Slap Pack v3

There are two sets of instructions below: **server owner** (only the person running the server) and **players** (everyone).

---

## SERVER OWNER: update the server

**Download:** `FIX-SERVER-MODS.bat` and `Mega-Mods-Slap-Pack-server-files.zip`.
Do NOT copy a player's mods folder or the player zip onto the server. It has client-only mods (like Sodium) that crash a server.

1. **Stop the server.** Make a copy of the whole server folder as a backup.
2. Put `FIX-SERVER-MODS.bat` in the server folder (the folder that has `mods` in it) and **double-click it.**
   It moves client-only mods, old versions of our mods and duplicate library jars into a new folder called `mods-removed`. Nothing is deleted.
3. **Right-click `Mega-Mods-Slap-Pack-server-files.zip`, choose Extract All, and extract it into the server folder.** Say **Replace** to everything.
   If your world folder is not named `world`, move the 3 files from `world\serverconfig\` into your world folder's `serverconfig\`.
4. **Start the server with Java 21** (not Java 25).
5. In the server console, type once: `gamerule mobExplosionDropDecay false`

Safe on the existing world. Every player must update too, or they can't join.

**If it still crashes:** open `logs\latest.log` in the server folder and send the last 30 lines. If the log says a mod is missing, move that jar from `mods-removed` back into `mods`.

---

## PLAYERS: install or update

**Download:** `Mega-Mods-Slap-Pack.zip` and `options.txt` (under **Assets** at the bottom of this page).

1. Open the CurseForge app. Click **Create Custom Profile**, then **Import**, and pick `Mega-Mods-Slap-Pack.zip`. Do NOT unzip it.
   *Updating from v1/v2?* Import it the same way as a new profile. Your old profile can be deleted afterwards.
2. In the profile's settings, give Minecraft at least 10 GB of RAM.
3. **Fix the controls** (CurseForge resets the keybinds, which breaks sprint and makes keys clash):
   1. Make sure Minecraft is closed.
   2. In CurseForge, right-click the profile and click **Open Folder**.
   3. Drag `options.txt` into that folder. Click **Replace** when asked.
4. Launch and join the server.

Sprint is Left Ctrl. Bending is on the side mouse buttons. JJK keys are unchanged.
If the controls reset again, Minecraft was open when you copied the file. Close it and do step 3 again.

---

## What's new in v3
- **Middle Management 0.9.3:** ornithopter patrols removed (they caused lag; old ones delete themselves), rush jobs (+50% pay if on time), new memos must be read before taking new tasks, the keycard has its own Curios slot and stays on death, your vehicle goes back into your inventory when you step off, Lost Interns point to the nearest branch.
- **JJK:** curses leave company guards and villagers alone (and guards leave curses alone). Ten Shadows: a destroyed shikigami can be tamed again after 30 minutes (Divine Dogs just come back). The HUD is bigger (size 1.0).
- **Deaths:** dying in the Unpaid Overtime, a JJK domain, a Reality Marble or a Compact Machine happens back where you went in, so your grave is reachable. Falling into the void kills you at your last solid ground. Kept items no longer vanish when that happens.
- **New mod: Decorations Plus** (balanced build, `decorationsplus-1.0.0-balanced.jar`). If a server or player has a plain `decorationsplus` jar without `-balanced`, it must be deleted (the server .bat does this).
- **Quest book:** two Middle Management chapters (a guide, and Achievements with rewards).
- **Raids:** JJK techniques can't break SecurityCraft blocks. FTB Ultimine can't vein-mine SecurityCraft or company alloy blocks, glass and doors.
- **HBM:** meteors about once an hour near a player (was every 15 min), showers last 5 min; asbestos off; rain no longer blows up water-reactive items; nukes can't break blocks within 64 of spawn.
- **Graves:** death backups kept 24 hours (ops: `/epitaphs recover`). SecurityCraft camera chunk-loading capped at 64.
- Fixed: the old pack added a second copy of 5 library mods (BlockUI, Domum Ornamentum, GeckoLib, Structurize, Rhino). Removed.

## Files on this release
| File | Who needs it |
|---|---|
| `Mega-Mods-Slap-Pack.zip` | Players: the whole pack, import into CurseForge |
| `options.txt` | Players: the keybind fix |
| `Mega-Mods-Slap-Pack-server-files.zip` | Server owner |
| `FIX-SERVER-MODS.bat` | Server owner |
| `middlemanagement-0.9.3.jar`, `config-server-core-1.0.0.jar`, `decorationsplus-1.0.0-balanced.jar` | Already inside both zips; here on their own just in case |
| `wiki.zip` | Anyone: unzip and open `index.html` for the player guide and the Middle Management wiki |
