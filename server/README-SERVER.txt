Mega-Mods-Slap-Pack v4 - server files

1. Stop the server. Back up the whole server folder (at least the world folder).
2. Put FIX-SERVER-MODS.bat in the server folder (next to mods\) and double-click it.
   It moves client-only mods (Sodium, Iris, FancyMenu, ...), old versions of our jars and duplicate
   library jars into mods-removed\. Nothing is deleted.
3. Unzip this zip into the server folder and say yes to replacing files.
   It adds our 14 jars to mods\, plus config\, defaultconfigs\, kubejs\ and world\serverconfig\.
   If your world folder is not called "world", move the files from world\serverconfig\ into <your world>\serverconfig\.
4. Start the server with Java 21. Then run once in the console:  gamerule mobExplosionDropDecay false

If it still crashes: the line saying which mod failed is near the bottom of logs\latest.log.
If a mod is "missing", move that jar back from mods-removed\ into mods\.
