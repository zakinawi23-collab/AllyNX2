# ROG Ally tuning notes

Target device: ASUS ROG Ally Z1 Extreme (16 GB shared system memory, AMD RDNA 3 iGPU, Windows 11).

These are conservative starting points, not guaranteed best settings for every game. Switch 2 emulation is experimental and performance is game- and build-dependent.

## First launch

1. Keep Windows, Armoury Crate SE, and the AMD graphics driver up to date.
2. Run the emulator once, then open **Help → Apply Recommended Settings** if that option is present in this Lichii build. This applies the emulator maintainers' current recommended settings; use **Help → Restore My Previous Settings** to undo them.
3. Use the Vulkan renderer when it is available and stable for the game.
4. Leave asynchronous shader compilation at its default unless a game-specific compatibility note says otherwise. Recent Lichii nx2 builds enable bounded asynchronous shaders by default to reduce shader-related freezes.
5. Test each game at its default handheld resolution/settings before changing several options at once.

## Recommended baseline for first tests

- Start at 1280×720 internal resolution; try 1600×900 only after the game holds its target frame rate.
- Use Vulkan if the game renders correctly on the current AMD driver.
- Start with a 30 FPS cap for demanding titles. Try 60 FPS only when the game can sustain it.
- Leave frame generation off for the first benchmark so we measure real emulator performance. Test it later only if the game and build support it cleanly.
- Keep the emulator's pipeline/shader cache. Recent Windows AMD builds include a pipeline-binary cache intended to make later launches much faster; the first launch after a build update can still rebuild shaders and stutter.
- Test while plugged in first with Armoury Crate's normal performance profile, then compare battery mode separately. Keep vents clear and watch temperatures.

The optional PGO build uses an upstream profile trained on Ocarina of Time. It may help some workloads, but it is not trained on every Switch 2 game and is not automatically faster than the standard build. Compare both artifacts using the same scene and settings.

## If performance is unstable

Change one item at a time and retest the same scene:

- Try a 30 FPS cap for games that cannot hold their target frame rate.
- Reduce the emulator's internal resolution before lowering Windows display resolution.
- Keep shader/pipeline caches between sessions; the first run can stutter while shaders are compiled.
- Close browser tabs, launchers, and other memory-heavy apps before starting a game.
- If the emulator crashes, shows corrupted graphics, or repeatedly loses the Vulkan device, restore recommended settings and record the game title, emulator build, driver version, and the scene where it failed.

## Memory and expectations

The ROG Ally Z1 Extreme has 16 GB of shared system memory. Do not force large guest-memory or VRAM allocation values based on guides for devices with more RAM. Leave memory allocation at the emulator's default/recommended value unless a game-specific instruction for this exact build says otherwise.

No universal FPS target is promised. A title that runs smoothly on a desktop GPU may still stutter or fail on the Ally. We need real tests on the device before describing any game as playable.

## Test report checklist

For each game, record:

- Game title and update version (do not upload game files)
- Ally operating mode and power source (battery/AC)
- Emulator build and graphics driver version
- Resolution, frame cap, average FPS and worst stutter
- Whether the game boots, reaches gameplay, saves, and resumes
- Crash or graphics symptoms

Use only game data and system files you are legally entitled to use. This project does not distribute games, keys, or firmware.
