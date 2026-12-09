# Changelog

Every successful build of `main` is published as a release named `build-<number>`. The release notes list the commits since the previous release; this file explains the bigger changes.

## Unreleased

### New
- **Auto WebM Clip › Clip Mode: Live:** every normal attempt is recorded while you play (the screen is scaled and read back on the GPU without waiting, and encoded on a low-priority background thread); attempts that don't reach Clip From are thrown away, and a clip is copied the moment its attempt ends. The bitrate assumes the attempt reaches 100% (from the level's length), so any attempt fits the size limit.
- **Attempt Replays › Auto WebM Clip:** attempts that end at or above a percentage (default 50%) are replayed and recorded as a silent VP8 WebM sized for a limit (default 25 MB), then the file is copied to the clipboard. Also **Make Clip of Selected** and **Open Clips Folder** (newest 20 clips kept). Settings: Clip From, Max Clip Size, Clip Height (720), Clip FPS (60).
- **FFmpeg API for Geode 6:** CI builds the FFmpeg API mod (needed for any video recording) from a pinned commit with a Geode 6.1 port (`ffmpeg-api/patches`) and publishes `eclipse.ffmpeg-api.geode` in every release. This also makes Eclipse's Internal Recorder available.
- **Level › No Camera Effects:** ignores zoom, offset, static and rotate camera triggers (each can be turned off).
- **Creator › Playtest Without StartPos:** editor playtests always start from the beginning of the level.
- **Labels › Splits:** splits the level into equal sections and keeps your best time and best percentage for each, saved per level. Shown with the new "Splits" label preset (`splitsText`, `splitCurrent`, `splitTime`, `splitBest`, `splitDelta`, `splitDeltaText`).
- **Player › Noclip Tracker:** marks every spot where noclip saved you, with a counter (`noclipSpots`, `noclipHits`, `noclipWorst`).
- **Level › Death Heatmap:** counts deaths per 0.5% of each level and colors the progress bar (optionally the level too).
- **Bot › Continue Recording:** in Record mode, plays the loaded macro up to a frame and then records from there.
- **Player › Step Back:** in practice mode with Frame Stepper on, go back one frame at a time.
- **Attempt Replays:** Race Ghost (follows your best attempt, or one you pin, also while you watch another attempt), and Export / Import of replay files.
- **Custom StartPos:** Export / Import a level's StartPos to share a practice setup.
- **End Screen Info:** the completing attempt's jumps and time.

### Changed
- **Auto WebM Clip (Replay mode) is about 4-6x faster:** FFmpeg API encodes VP8/VP9 in libvpx's real-time mode on up to 4 threads (was the slow "good" mode on one thread: 32 fps -> 196 fps at 720p in a benchmark), and up to 16 clip frames are recorded per drawn frame, so the FPS cap / vsync no longer limits it.
- **Auto Update** installs the release asset named after this mod (`eclipse.eclipse-menu.geode`), now that releases hold two mods. Releases upload Eclipse's file first so older builds (which take the first `.geode`) still update correctly.
- The Internal Recorder can record without sound and report when the file is finished (used by Auto WebM Clip).
- **Low FPS Pause** doesn't pause while a clip is being recorded.
- **Attempt Replays:** the Replays list now shows every replay (replays recorded since the game started were missing from the ImGui menu) under a short name like `Bloodbath  67.42%  Dec 7, 16:26`, with the open level's replays first, best first. Typing in the list filters it (by level, percentage or date) and Enter picks the first match. Also applies to the Bot's replay list: it refreshes when opened, focuses the search box and supports Enter.
- **Auto Update** only installs a download if its SHA-256 matches the checksum published with the release (`<file>.geode.sha256`, plus GitHub's own asset digest when there is one).
- The single `eclipse-jade.patch` is now a series of patches in `patches/`, one per feature. See "How this repository works" in the README.
- Each feature now registers its own English strings, so `translations-en_US-additions.json` is gone; `scripts/export-strings.py` makes it when needed.
- CI stops with an error if the pinned Eclipse commit is missing or a patch doesn't apply, instead of building on Eclipse's latest code.
- CI pins `build-geode-mod` to a commit, and the Geode CLI and bindings to fixed versions.
- Releases also include `eclipse.eclipse-menu.geode.sha256`.
- Patch author is now `itamarno1`.

### Removed
- `eclipse-jade (1).patch`, an outdated copy of the patch.

## build-19 (2026-12-06)
- **Level › Attempt Replays:** records every normal-mode attempt as movement data and plays it back in-game, with Auto Delete.

## build-16 (2026-12-06)
- **Global › Auto Update** from this repository's releases.

## build-15 (2026-12-06)
- Shadow Mode no longer shows objects that have no hitbox.

## build-14 (2026-12-05)
- Custom StartPos markers are hidden by default.

## build-13 (2026-12-05)
First published release.
- **Level › Custom StartPos:** place your own StartPos in any level.
- Shadow Mode shows blocks and spikes the level hides if you can touch them; the end screen info fits above the coins; Auto Deafen's percentage is saved per level.
- Every successful `main` build is published as a release.

## Before build-13 (2026-12-04 to 2026-12-05)
- The first Jade Lite features on top of Eclipse (see `JADE-LITE-PARITY.md` in the patched tree).
