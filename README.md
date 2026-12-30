# Commandos: Beyond the Call of Duty on PS5

A PS5 homebrew port of Pyro Studios' Commandos: Beyond the Call of Duty (1999, the stand-alone expansion), built from your own GOG copy on
top of [Norther85's static recompilation](https://github.com/Norther85/Commandos-Ammo-Pack-recompilation-win11-mac)
and sp00nz's [pcrecomp](https://github.com/sp00nznet/pcrecomp). The game's x86 program is translated to C on your
computer and compiled for the console.

Behind Enemy Lines is a separate project: [Commandos-PS5](https://github.com/tibelchior/Commandos-PS5).

**No game files or recompiled game code are in this repository.**

## Status

Title `PPSA94101`. Runs on a console: missions, speech, the 1280x720 picture and mission passwords work. It has not
been played from start to finish. Network play is not offered.

## You need

- A PS5 able to run homebrew from `/data/homebrew`.
- The GOG installer of the game (its language is the game's). The port is made for its `coman_mp.exe` with SHA-256
  starting `513df4d9`.
- To build: macOS or Linux with Docker, `git`, `python3`, `curl`, `rsync` and `innoextract`, and about 20 GB free.

## Build

    ./build.sh toolchain   # once, 1-2 hours: PS5 SDK, RADV and signing tool, in a Docker volume
    GOG_DIR=/path/to/installer ./build.sh lift
    ./build.sh title
    ./build.sh package

Copy `dist/PPSA94101` to `/data/homebrew/PPSA94101`. The title keeps its log in `data/commandos.log`, with its saves and
settings. The toolchain volume is the same as Commandos-PS5's: built once, it serves both.

## Controls

| Pad | Game |
| --- | --- |
| Left stick | Move the pointer |
| Right stick | Scroll the map |
| Cross / Circle | Left / right click |
| Circle held + left stick | Draw a box to select several commandos |
| Triangle | Stand up / crawl |
| Square | Next thing in the knapsack (weapons, tools) |
| L2 / R2 | Previous / next commando, round and round |
| D-pad up / down / right | Hand (H) / knife (X) / pistol (Q) |
| D-pad left | His speciality: rifle, uniform, harpoon, decoy, bomb ... or first aid |
| L1 held | Ctrl (fire from a vehicle) |
| R1 held | Shift (see an enemy's view) |
| L3 / R3 | Zoom in / out |
| Options | Menu (Esc) |
| Touchpad click | Picture settings (F10) |
| L1 + Options / L1 + touchpad | Quick save / quick load |
| L1 + R2 | Game speed: 20 (the game's own), 25 or 30 frames a second |
| L1 + D-pad left / right | Help (F1) / knapsack side (Tab) |
| L3 + R3 | Performance panel |

Clicking the name of a saved game or of a player, or the mission password box, with Cross opens an on-screen keyboard: Cross types, Square
deletes, Triangle is a space, L1 changes case, R1 or Options is OK, Circle cancels.

### USB keyboard and mouse

Not yet tried with this game. They work as on a PC; create `data/no-kbm` to turn them off.

The letters below are Behind Enemy Lines'. This game differs for some items (its pistol is Q).

| Mouse / keyboard | Game |
| --- | --- |
| Left click | Select, move, use; double click to run |
| Right click | Put away the current item or action |
| Right button held and dragged | Draw a box to select several commandos |
| 1 ... 7 | Select a commando |
| C / S | Lie down / stand up |
| H / X / G | Hand / knife / pistol |
| R / M / E / B / A | Sniper rifle / machine gun / grenade / place bomb / detonate it |
| Q / I | Set down decoy / switch it on and off |
| J / T / D | Trap or harpoon / launch dinghy / diving gear or distract |
| K / L | First aid / lethal injection |
| U / F / W | Uniform / shovel / pliers |
| Ctrl + click | Fire from a vehicle |
| Shift + click | See an enemy's view |
| Alt + click | Camera follows the target |
| + / - / * (keypad) | Zoom in / out / normal |
| Tab | Knapsack on the left or right |
| F1 / P / Esc | Help / pause / menu |
| F2 ... F7 | Screen modes |
| Ctrl + S / Ctrl + L | Quick save / quick load |
| Ctrl + B | Mission briefing |
| F10 | Picture settings |

Names of saved games and players are typed directly.

## Mission passwords

A password also records the player. The ones published online are for the second name in the player list, so
create a player of your own before you enter one.

## What is here

| Path | Is |
| --- | --- |
| `build.sh`, `tools/`, `docker/` | The build: unpack, recompile, cross-compile, package |
| `ps5/glue/` | Console code: display, sound, pad, keyboard, guest memory |
| `ps5/glue/ps5_game.c` | What the pad reads from the game and asks of it (addresses of the game's program) |
| `tools/game.sh` | The game: title ID, program, archive |
| `ps5/shim/` | A small SDL_ttf stand-in on stb_truetype |
| `patches/commandos-ps5.patch` | Changes to the recompilation project's runtime, applied to the pinned commit |

See [LICENSING.md](LICENSING.md) and [NOTICE.md](NOTICE.md).
