# Eclipse with Jade features

A build of the [Eclipse](https://eclipse.menu) mod menu for Geometry Dash with features from the Jade Lite menu added, plus a few extras and fixes.

- **Game:** Geometry Dash 2.2091
- **Loader:** Geode 6.1.0
- **Platform:** Windows

## Installing

1. Open the [Releases](../../releases/latest) page and download `eclipse.eclipse-menu.geode` from the latest release.
2. Put it in your Geode mods folder, replacing any other Eclipse `.geode` that's already there. To find the folder, open Geode in game, then the settings button, then **Open Mods Folder**.
3. Restart Geometry Dash.

Everything is in the Eclipse menu (default key: `Tab`).

### Updating

Turn on **Global › Auto Update** (it's on by default). Each time you start the game, it checks this repository's releases for a newer build and installs it. Restart the game to start using it. You can also check right away with the **Check for Updates** button.

> Auto Update only works while this repository is public. Builds older than the first one with Auto Update (build-16) have to be updated by hand once.

> This build uses the same mod ID as the official Eclipse (`eclipse.eclipse-menu`). If Geode offers to update Eclipse from the Geode index, saying yes replaces this build with the official one.

## What's added

Most of Jade Lite's features already existed in Eclipse. The ones below are new in this build.

### Level
- **Shadow Mode:** every block and spike is a solid black silhouette on a plain background. Blocks and spikes the level fades or hides are still shown if you can touch them; decoration and anything without a hitbox is hidden. Options: background color, Hide Decorations, Black Icon.
- **Custom StartPos:** place a StartPos anywhere in any level (with a button or keybind). It works with the StartPos Switcher, Start From % and respawning, and is saved per level.
- **Attempt Replays:** records every normal-mode attempt as movement data (position and speed every physics tick, plus your clicks) instead of video, and plays it back in-game on the exact same path. **Auto Delete** keeps only attempts that reached a percentage you choose (default 50%) and the best few per level (default 10).
- **Start From %:** starts the level from the nearest StartPos at or before a percentage.
- **Disable Start Positions:** ignores all StartPos objects.
- **Section Loop**
- **Auto Checkpoints**
- **Auto Deafen** (Windows): presses your Discord deafen hotkey at a percentage you set for each level (0% = off, the default), and again when the attempt ends. It never triggers when you play from a StartPos.
- **End Screen Info:** shows noclip deaths, noclip accuracy and the percentage you started from on the end screen. The lines fit above the coins and the completion message.
- **Hide Completion Text**
- **Visuals:** Jump Markers, Attempt Ghosts, Gravity Arrow, Coin Tracers.
- **No effects:** No Shake, No Pulse, No Orb Rings.
- **Hide options:** Hide Ground, Hide Middle Ground, Hide Background, Hide Attempts, Hide New Best, Hide Endscreen, Hide Progress Bar, Hide Pause Button, Hide Practice Buttons.

### Player
- **Kill Player** and **Flip Gravity** (buttons and keybinds)
- **Noclip At %**
- **Freeze Player**, **No Spikes**, **Everything Hurts**, **No Rotation**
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
- **New presets:** Jumps, Deaths, Level Name, Session Time, Frame Time

### Creator
- **Zoom Bypass**
- **Editor Auto Backup**

### Shortcuts
- **Screenshot**, **Restart Game**, **Open Resources Folder**

A few features are marked as cheats (for example Lock Delta and Lag Spike Guard), the same way Eclipse marks its own.

## How this repository works

This repository doesn't contain a copy of Eclipse. It contains:

- `eclipse-jade.patch`: every change, as one patch on top of Eclipse commit `439315c7c5`.
- `.github/workflows/build.yml`: the GitHub Actions build.

On every push, GitHub Actions:
1. downloads Eclipse;
2. applies the patch;
3. builds the mod for Windows with [build-geode-mod](https://github.com/geode-sdk/build-geode-mod).

When a build on `main` succeeds, it publishes a release named `build-<number>` with the `.geode` attached. Builds on other branches only upload an artifact.

### Building it yourself

```bash
git clone https://git.eclipse.menu/EclipseMenu/EclipseMenu.git eclipse
cd eclipse
git checkout 439315c7c5
git apply --whitespace=nowarn ../eclipse-jade.patch
```

Then build it like any Geode mod (see the [Geode docs](https://docs.geode-sdk.org)). A build you make yourself has no build number, so Auto Update never replaces it.

### Changing it

1. Make your changes in the patched Eclipse tree and commit them.
2. Regenerate the patch with `git format-patch -1 --stdout > eclipse-jade.patch`.
3. Push.

## Credits and license

- Eclipse is made by the Eclipse team: https://git.eclipse.menu/EclipseMenu/EclipseMenu
- The feature list is based on the Jade Lite menu.

Eclipse is licensed under the Eclipse Public License 2.0, and so are the changes in this patch.