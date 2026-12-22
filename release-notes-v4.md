# Mega Mods Slap Pack v4

There are two sets of instructions below: **server owner** (only the person running the server) and **players** (everyone).

---

## SERVER OWNER: update the server

**Download:** `FIX-SERVER-MODS.bat` and `Mega-Mods-Slap-Pack-server-files.zip`.
Do NOT copy a player's mods folder or the player zip onto the server. It has client-only mods (like Sodium) that crash a server.

1. **Stop the server.** Make a copy of the whole server folder as a backup.
2. Put `FIX-SERVER-MODS.bat` in the server folder (the folder that has `mods` in it) and **double-click it.**
   It moves client-only mods, old versions of our mods and duplicate library jars into a new folder called `mods-removed`. That includes the old `jjk-sorcery` jar, old Middle Management jars, `liamfixes` and `jacobserverinfosource`. Nothing is deleted.
3. **Right-click `Mega-Mods-Slap-Pack-server-files.zip`, choose Extract All, and extract it into the server folder.** Say **Replace** to everything.
   If your world folder is not named `world`, move the 3 files from `world\serverconfig\` into your world folder's `serverconfig\`.
4. **Start the server with Java 21** (not Java 25).
5. In the server console, type once: `gamerule mobExplosionDropDecay false`

Every player must update too, or they can't join. **Back up the world before starting the new version.** It is meant to work on the existing world, but JJK Additions has only passed automated checks on a fresh world; nobody has played it in a real game yet.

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

## What's new in v4
- **JJK is now JJK Additions 0.60.0** (`jjk-additions-0.60.0.jar`, replaces `jjk-sorcery-0.59.0.jar`; the two can't be installed together).
  - **Everyone's JJK grade will drop:** each grade now costs 3 times the XP. Your XP total stays the same.
  - 19 new curses, including four roaming Special Grade bosses (Nether and End, and they can visit Grade 1+ players), Kenjaku with his own arena, rideable curses for Cursed Spirit Manipulation, boss talismans to refight bosses.
  - Curses have double health and damage. A wild curse can't take more than 60% of your max health in one second, and every grab can be escaped.
  - Sukuna's Fingers are far rarer but give double. Domains last 5 seconds longer and the sure-hit starts after 5 seconds.
- **Middle Management 0.9.4:** promotions take one more task each, jobs get bigger as you level up, late rush jobs still pay (no early bonus any more), shop prices follow the pack's ProjectE, the shop quantity box is fixed, guards walk short rounds, ships fly over hills.
- Still in from v3: Decorations Plus (balanced), the curse truce for guards and villagers, Ten Shadows re-taming after 30 minutes, graves where you went in, the Middle Management quest chapters, the bigger JJK HUD.

## Files on this release
| File | Who needs it |
|---|---|
| `Mega-Mods-Slap-Pack.zip` | Players: the whole pack, import into CurseForge |
| `options.txt` | Players: the keybind fix |
| `Mega-Mods-Slap-Pack-server-files.zip` | Server owner |
| `FIX-SERVER-MODS.bat` | Server owner |
| `jjk-additions-0.60.0.jar`, `middlemanagement-0.9.4.jar`, `config-server-core-1.0.0.jar`, `decorationsplus-1.0.0-balanced.jar` | Already inside both zips; here on their own just in case |
| `wiki.zip` | Anyone: unzip and open `index.html` for the player guide and the Middle Management wiki |
