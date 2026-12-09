# Eclipse with Jade features

A build of the [Eclipse](https://eclipse.menu) mod menu for Geometry Dash with features from the Jade Lite menu added, plus a few extras and fixes.

- **Game:** Geometry Dash 2.2091
- **Loader:** Geode 6.1.0
- **Platform:** Windows

## Installing

1. Open the [Releases](../../releases/latest) page and download `eclipse.eclipse-menu.geode` from the latest release. (The `.sha256` file next to it is its checksum, if you want to check the download.)
2. Put it in your Geode mods folder, replacing any other Eclipse `.geode` that's already there. To find the folder, open Geode in game, then the settings button, then **Open Mods Folder**.
3. Restart Geometry Dash.
4. Optional, only for recording video (**Auto WebM Clip**, the **Internal Recorder**): also download `eclipse.ffmpeg-api.geode` from the same release and put it next to Eclipse. It's the FFmpeg API mod built for Geode 6 by this repository (the official one is still for Geode 5). Auto Update doesn't update it.

Everything is in the Eclipse menu (default key: `Tab`).

### Updating

Turn on **Global › Auto Update** (it's on by default). Each time you start the game, it checks this repository's releases for a newer build and installs it. Restart the game to start using it. You can also check right away with the **Check for Updates** button.

A download is only installed if its SHA-256 checksum matches the one published with the release.

> Builds older than the first one with Auto Update (build-16) have to be updated by hand once. See [CHANGELOG.md](CHANGELOG.md) for what changed in each build.

> This build uses the same mod ID as the official Eclipse (`eclipse.eclipse-menu`). If Geode offers to update Eclipse from the Geode index, saying yes replaces this build with the official one.

## What's added

Most of Jade Lite's features already existed in Eclipse. The ones below are new in this build.

### Level
- **Shadow Mode:** every block and spike is a solid black silhouette on a plain background. Blocks and spikes the level fades or hides are still shown if you can touch them; decoration and anything without a hitbox is hidden. Options: background color, Hide Decorations, Black Icon.
- **Custom StartPos:** place a StartPos anywhere in any level (with a button or keybind). It works with the StartPos Switcher, Start From % and respawning, and is saved per level. **Export** / **Import** a level's StartPos to share a practice setup.
- **Attempt Replays:** records every normal-mode attempt as movement data (position and speed every physics tick, plus your clicks) instead of video, and plays it back in-game on the exact same path. **Auto Delete** keeps only attempts that reached a percentage you choose (default 50%) and the best few per level (default 10). **Race Ghost** shows an icon following your best attempt (or one you pin, like a friend's), also while you watch another attempt, so you can compare them. Replays can be exported and imported. **Auto WebM Clip:** when an attempt ends (death or completion) at or above a percentage you set, the game replays it while recording a WebM video (no sound) sized to fit a limit (default 25 MB, Discord's free limit), then copies the file so you can paste it into Discord. Two modes: **Replay** re-plays the attempt afterwards while recording (best quality, you wait while it records, faster than real time; Esc cancels), **Live** records every attempt while you play so the clip is ready the moment the attempt ends. Needs `eclipse.ffmpeg-api.geode` (see Installing).
- **Death Heatmap:** remembers where you die in each level and colors the progress bar (and optionally the level) by how often.
- **No Camera Effects:** ignores zoom, offset, static and rotate camera triggers.
- **Start From %:** starts the level from the nearest StartPos at or before a percentage.
- **Disable Start Positions:** ignores all StartPos objects.
- **Section Loop**
- **Auto Checkpoints**
- **Auto Deafen** (Windows): presses your Discord deafen hotkey at a percentage you set for each level (0% = off, the default), and again when the attempt ends. It never triggers when you play from a StartPos.
- **End Screen Info:** shows noclip deaths, noclip accuracy, the percentage you started from, and the completing attempt's jumps and time on the end screen. The lines fit above the coins and the completion message.
- **Hide Completion Text**
- **Visuals:** Jump Markers, Attempt Ghosts, Gravity Arrow, Coin Tracers.
- **No effects:** No Shake, No Pulse, No Orb Rings.
- **Hide options:** Hide Ground, Hide Middle Ground, Hide Background, Hide Attempts, Hide New Best, Hide Endscreen, Hide Progress Bar, Hide Pause Button, Hide Practice Buttons.

### Player
- **Kill Player** and **Flip Gravity** (buttons and keybinds)
- **Noclip At %**
- **Freeze Player**, **No Spikes**, **Everything Hurts**, **No Rotation**
- **Noclip Tracker:** marks every spot where noclip saved you, with how many times.
- **Step Back:** in practice mode with Frame Stepper on, go back one frame at a time (default key: B).
- **Input:** Mirror Inputs, Swap Player Input, Inverse Input, Extra Clicks
- **Sounds:** Click Sounds, Custom Death Sound

### Global
- **Auto Update** from this repository's releases
- **Ignore ESC:** Escape does nothing while you're playing a level.
- **Custom Background:** an image or animated GIF behind every menu.
- **Window** (Windows): Free Window Resize, Unfocused FPS, Thread Priority
- **Timing:** Lock Delta, Lag Spike Guard, Low FPS Pause
- **Performance:** Potato Mode, Particle Rate
- **Save Backups**

### Labels
- **Input Display**
- **New presets:** Jumps, Deaths, Level Name, Session Time, Frame Time, Splits
- **Splits:** best time and best percentage for each section of the level, saved per level.

### Creator
- **Zoom Bypass**
- **Editor Auto Backup**
- **Playtest Without StartPos**

### Bot
- **Continue Recording:** plays the loaded macro up to a frame, then records from there.

### Shortcuts
- **Screenshot**, **Restart Game**, **Open Resources Folder**

A few features are marked as cheats (for example Lock Delta and Lag Spike Guard), the same way Eclipse marks its own.

## How this repository works

This repository doesn't contain a copy of Eclipse. It contains:

- `ECLIPSE_COMMIT`: the Eclipse commit the patches are made for.
- `patches/`: the changes, one patch per feature (`0002-Global-Auto-Update-...patch` and so on), applied in order. `0001` adds what the others share; the last one is the Jade Lite parity table.
- `scripts/`: helpers for working on the patches (below).
- `.github/workflows/build.yml`: the GitHub Actions build.

On every push, GitHub Actions:
1. downloads Eclipse and checks out `ECLIPSE_COMMIT` (it stops with an error if that commit is missing);
2. applies every patch in `patches/` in order (it stops at the first one that doesn't apply);
3. builds the mod for Windows with [build-geode-mod](https://github.com/geode-sdk/build-geode-mod), pinned to a fixed commit, CLI and bindings version.

When a build on `main` succeeds, it publishes a release named `build-<number>` with the `.geode` and its `.sha256` checksum attached. Builds on other branches only upload an artifact.

### Building it yourself

```bash
scripts/setup.sh            # clones Eclipse into ./eclipse and applies the patches as commits
```

Then build `eclipse/` like any Geode mod (see the [Geode docs](https://docs.geode-sdk.org)). A build you make yourself has no build number, so Auto Update never replaces it.

### Changing it

`scripts/setup.sh` gives you a branch `jade` with one commit per patch.

- **Fix or extend a feature:** edit, then `git commit --fixup=<that feature's commit>` and `git rebase -i --autosquash <ECLIPSE_COMMIT>`.
- **New feature:** add it as a new commit (its English strings go in an `i18n::BuiltinStrings` table in its own file).
- Then run `scripts/export.sh`: it rewrites `patches/` from the commits and checks that they apply to a clean checkout. Commit the `patches/` changes and push.

`scripts/export-strings.py eclipse` prints every new string as JSON, for adding them to the Eclipse translations repository.

### Moving to a newer Eclipse

```bash
cd eclipse
git fetch origin
git rebase --onto <new commit> <old ECLIPSE_COMMIT> jade   # fix conflicts one feature at a time
```

Then put the new commit in `ECLIPSE_COMMIT` and run `scripts/export.sh`. Most patches only add new files, so conflicts are limited to the few that change Eclipse's own files (Noclip, StartPos Switcher, Labels presets, Replay Bot, translations).

## Credits and license

- Eclipse is made by the Eclipse team: https://git.eclipse.menu/EclipseMenu/EclipseMenu
- The feature list is based on the Jade Lite menu.

Eclipse is licensed under the Eclipse Public License 2.0, and so are the changes in these patches.