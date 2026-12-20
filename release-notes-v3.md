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
- `middlemanagement-0.9.3.jar` and `config-server-core-1.0.0.jar`: the same jars that are inside the zip, here on their own for a server that just needs them swapped into `mods/`.
- `wiki.zip`: the wikis.

**Wikis:** `wiki.zip` holds the player guide and the full Middle Management wiki with pictures. Unzip it and open `index.html`.

**Server owners: updating an existing server**
Stop the server and back up the world folder first. Everything below happens in the server folder.

1. **Delete from `mods/`** whichever of these are there. Two copies of the same mod, old and new, will crash the server.
   - any `middlemanagement-*.jar` (0.9.0, 0.9.1, 0.9.2...)
   - `jacobserverinfosource-1.0.0.jar` (renamed, now `config-server-core-1.0.0.jar`)
   - `config-server-core-1.0.0.jar` (the old copy, it gets replaced)
   - `liamfixes-1.0.0.jar`
   - the unbalanced originals: `atla-neoforge-1.21.1-3.0.0.jar`, `furnitureplus-1.0.0.jar`, `grand-casino-neoforge-1.21.1-1.0.0.jar`, `pirate-legends-neoforge-1.21.1-2.0.0.jar`, `grandtides-0.1.jar` (any of these WITHOUT `-balanced` in the name)
   - any `sclaynes_world` jar
   - any `jjk-sorcery` jar older than 0.59.0
   - `atla-neoforge-1.21.1-3.0.0 (1).jar` (a duplicate download)
   - the library jars `domum-ornamentum-*`, `geckolib-neoforge-*`, `structurize-*` and `blockui-*`: step 2 puts back the exact versions the pack uses, and two versions of one library crash the server
   - Keep `voxy-0.2.16-beta+1.21.11.jar`. It looks out of place but the pack needs it.
2. **Add to `mods/`:** open the pack zip, go to `overrides/mods/`, copy every jar in it into the server's `mods/`, replace when asked. (Or use the separate `middlemanagement-0.9.3.jar` and `config-server-core-1.0.0.jar` from this release if step 1 already cleaned everything else.)
3. **Configs:** copy the zip's `overrides/config/` over the server's `config/` (replace when asked), and `overrides/kubejs/server_scripts/slap_pack_tweaks.js` into `kubejs/server_scripts/`. If the world has a `world/serverconfig/` folder, also copy `hbmsntm-server.toml`, `securitycraft-server.toml` and `epitaphs/epitaphs-server.toml` from `overrides/defaultconfigs/` into it (that folder wins over `config/`).
4. Start the server and run `gamerule mobExplosionDropDecay false` once in the console so creeper blasts drop every block they break.

Safe on the existing world. Every player must update to this zip too: the add-on runs on both sides, and a mismatch stops them joining.
