@echo off
rem Mega-Mods-Slap-Pack v4: moves client-only, outdated and duplicate jars out of mods\ into mods-removed\.
rem Nothing is deleted. If the server later says a mod is missing, move that one jar back.
cd /d "%~dp0"
if not exist "mods\" (
  echo Put this file in the server folder, next to the mods folder, then run it again.
  pause
  exit /b
)
if not exist "mods-removed\" mkdir "mods-removed"

rem Client-only mods (graphics, menus, sounds, keybinds, HUD). These crash or do nothing on a server.
for %%p in (sodium* iris* reeses* immediatelyfast* borderless* crash_assistant* crashassistant* fancymenu* drippy* melody* konkrete* justzoom* just_zoom* just-zoom* controlling* mousetweaks* mouse-tweaks* soundphysics* sound-physics* extremesoundmuffler* extreme-sound-muffler* toastcontrol* toast-control* betteradvancedtooltips* better-advanced-tooltips* smoothfont* smooth-font* keybindspurger* keybindbundles* keybind-bundles* keybind_bundles* studious* voxy* entityculling* entity-culling* zume* colorfulhearts* colorful-hearts* overloadedarmorbar* overloaded-armor-bar* darkmodeeverywhere* dark-mode-everywhere* betteradvancements* better-advancements* rebindnarrator* rebind-narrator* notenoughanimations* not-enough-animations* memorysettings* memory-settings* modelgapfix* model-gap-fix* flickerfix* townTalk* towntalk* heyberryshutup* hey-berry*) do (
  for %%f in ("mods\%%p.jar") do move /y "%%f" "mods-removed\" >nul
)

rem Old versions of our jars and the unfixed originals they replace.
for %%f in ("mods\decorationsplus-*.jar") do if /i not "%%~nxf"=="decorationsplus-1.0.0-balanced.jar" move /y "%%f" "mods-removed\" >nul
for %%f in ("mods\middlemanagement-*.jar") do if /i not "%%~nxf"=="middlemanagement-0.9.4.jar" move /y "%%f" "mods-removed\" >nul
for %%p in (jacobserverinfosource* liamfixes* sclaynes* jjk-sorcery-* jjk-additions-0.5*) do (
  for %%f in ("mods\%%p.jar") do move /y "%%f" "mods-removed\" >nul
)
for %%n in ("grandtides-0.1.jar" "atla-neoforge-1.21.1-3.0.0.jar" "atla-neoforge-1.21.1-3.0.0 (1).jar" "furnitureplus-1.0.0.jar" "grand-casino-neoforge-1.21.1-1.0.0.jar" "pirate-legends-neoforge-1.21.1-2.0.0.jar") do (
  if exist "mods\%%~n" move /y "mods\%%~n" "mods-removed\" >nul
)

rem Library jars the old pack zips added on top of CurseForge's copy. Only moved when a second version is present.
call :dedupe blockui- blockui-1.0.209-1.21.1.jar
call :dedupe domum-ornamentum- domum-ornamentum-1.0.231-main.jar
call :dedupe domum-ornamentum- domum-ornamentum-1.0.236-snapshot-main.jar
call :dedupe geckolib-neoforge- geckolib-neoforge-1.21.1-4.9.4.jar
call :dedupe geckolib-neoforge- geckolib-neoforge-1.21.1-4.9.6.jar
call :dedupe structurize- structurize-1.0.832-1.21.1.jar
call :dedupe structurize- structurize-1.0.840-1.21.1.jar
call :dedupe rhino- rhino-2101.2.7-build.85.jar

echo.
echo Moved into mods-removed:
dir /b "mods-removed"
echo.
echo Now unzip Mega-Mods-Slap-Pack-server-files.zip into this folder (replace everything), then start the server.
pause
exit /b

:dedupe
set n=0
for %%f in ("mods\%~1*.jar") do set /a n+=1
if %n% GTR 1 if exist "mods\%~2" move /y "mods\%~2" "mods-removed\" >nul
exit /b
