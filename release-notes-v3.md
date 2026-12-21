**Mega Mods Slap Pack v3.** Same pack as v2 plus the server-update fixes from 2026-12-20.

**Install:** import `Mega-Mods-Slap-Pack.zip` into CurseForge (Create Custom Profile, Import). Don't unzip it.

**Fix your controls (do this once after installing)**
CurseForge ignores the keybinds that ship inside the pack, so they reset to the defaults and clash (sprint stops working, bending keys collide).
1. Close Minecraft completely.
2. In CurseForge, right-click the profile, then **Open Folder**.
3. Download `options.txt` from this release and drop it into that folder. Replace the old one when asked.
4. Launch. Sprint is Left Ctrl, bending is on the side mouse buttons, JJK keys are untouched.

If Minecraft was open when you copied it, it saves over the file on exit: close the game and copy it again.

**New since v2**
- Middle Management 0.9.3: ornithopter patrols removed (they lagged towers; old ones delete themselves), rush jobs (+50% pay if on time), unread memos must be read before taking new tasks, the keycard gets its own Curios slot and stays on death, your vehicle goes back into your inventory when you step off, Lost Interns point to the nearest branch.
- JJK curses leave company guards and villagers alone, and guards leave curses alone.
- Ten Shadows: a destroyed shikigami can be tamed again after 30 minutes (Divine Dogs just come back).
- From Middle Management 0.9.2: dying in the Unpaid Overtime drops you back where you went in, so your grave is reachable. Kept items no longer vanish when that happens.
- Same for JJK domains, Mahou Tsukai Reality Marbles and Compact Machines. Falling into the void kills you at your last solid ground instead.
- The add-on jar is now called `config-server-core-1.0.0.jar` (it replaces `jacobserverinfosource-1.0.0.jar`).
- JJK HUD is bigger: size 1.0 (was 0.6, cards 0.8).
- Quest book: two Middle Management chapters, a guide and Achievements with rewards.
- Hollow Purple and other JJK techniques can't break SecurityCraft blocks. FTB Ultimine can't vein-mine SecurityCraft or company alloy blocks, glass and doors.
- HBM: meteors about once an hour near a player (was every 15 min), showers last 5 min; asbestos off; rain no longer blows up water-reactive items; nukes can't break blocks within 64 of spawn.
- Graves: death backups kept 24 hours (op: `/epitaphs recover`).
- SecurityCraft camera chunk-loading capped at 64.

**Files on this release**
- `Mega-Mods-Slap-Pack.zip`: the whole pack. This is the only file most people need.
- `options.txt`: the keybinds (see "Fix your controls").
- `middlemanagement-0.9.3.jar` and `config-server-core-1.0.0.jar`: the same jars that are inside the zip, here on their own too.
- `Mega-Mods-Slap-Pack-server-files.zip` and `FIX-SERVER-MODS.bat`: for the server (see below).
- `wiki.zip`: the wikis.

**Wikis:** `wiki.zip` holds the player guide and the full Middle Management wiki with pictures. Unzip it and open `index.html`.

**Server owners: updating an existing server**
Use `Mega-Mods-Slap-Pack-server-files.zip` and `FIX-SERVER-MODS.bat` from this release, not the player zip. Copying a player's mods folder onto a server crashes it (Sodium and other client-only mods), and the old pack zips added a second copy of some library jars.
1. Stop the server and back up the server folder.
2. Put `FIX-SERVER-MODS.bat` in the server folder next to `mods\` and double-click it. It moves client-only mods, old versions of our jars and duplicate libraries into `mods-removed\`. Nothing is deleted.
3. Unzip the server files zip into the server folder, replace everything. If your world folder isn't called `world`, move the files from `world\serverconfig\` into your world's `serverconfig\`.
4. Start the server with Java 21, then run `gamerule mobExplosionDropDecay false` once in the console.

Safe on the existing world. Every player must update to the player zip too: the add-on runs on both sides, and a mismatch stops them joining.
