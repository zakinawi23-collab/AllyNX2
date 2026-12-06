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

## Ocarina of Time (Switch 2) on the ROG Ally Z1 Extreme

The pinned nx2 source includes Ocarina-specific support. These are the conservative settings to use for the first device test; they do not guarantee a particular FPS:

- Use Vulkan on the Ally's AMD RDNA 3 iGPU.
- Keep the bundled Switch 2 defaults: GPU split (`EDEN_NX2_SPLIT=2`) and GPU fence batching (`EDEN_NX2_FENCE_BATCH=1`). Do not force buffer downloads or disable reactive handling as generic tweaks.
- Leave `EDEN_NX2_FRAMES_AHEAD` unset. The emulator selects the Ocarina-specific previous-frame fence policy automatically; forcing this globally can hurt other titles.
- Keep the built-in **Dynamic FPS by Dark** Ocarina add-on enabled at its default. Keep CPU clock at Normal while evaluating it; CPU Boost/Overclock changes the guest counter timing. Its correct game speed still needs live validation.
- Keep the frame limit at 60 FPS for the first test. The upstream Ocarina notes document audio/gameplay timing bugs with higher limits; do not enable FPS Unlock as a first-step performance tweak.
- Start at 1280×720. Do not enable extra resolution scaling until the game is stable.
- Keep the Windows page file enabled on the SSD and allow it to grow. Ocarina's tensor-core shader workloads can require several gigabytes during compilation, while the game commits a large guest-memory range. On a 16 GB shared-memory Ally, a small or disabled page file can cause Vulkan out-of-host-memory failures.
- Expect the first launch to compile shaders. Keep the pipeline cache; later launches should reuse it.

The PGO artifact is built with the upstream Ocarina-trained profile. It is the first build to test, but its advantage over standard must still be measured on the Ally. The upstream AMD notes and Ocarina Dynamic FPS notes are in `core/lichii/docs/nx2/amd.md` and `core/lichii/docs/nx2/ocarina-dynamic-fps.md`.

## Ocarina shader warm-up (recommended)

The imported nx2 source already includes **Precompile All Shaders** as a per-game action for Vulkan. For Ocarina of Time, use it after the game has created its own shader/pipeline cache:

1. Launch Ocarina once and let it reach gameplay, then close it normally so its title cache can be saved.
2. In the game list, open Ocarina's context menu and choose **Precompile All Shaders**.
3. Start the game and let the loading-screen warm-up finish. Do not interrupt the first full pass unless necessary.
4. Keep the shader and Vulkan pipeline cache folders between launches. Rebuilding or deleting them throws away the benefit.

This warm-up uses only the user's own game files and local cache. It can reduce shader-compilation stalls, but it cannot prebuild every possible graphics state or remove unrelated CPU/GPU bottlenecks. The upstream notes report about 5 seconds for Ocarina's extraction stage on one test setup; actual pipeline warm-up time depends on the Ally, driver and cache contents. This feature is already in the imported source; no speculative shader code change is needed.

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


## Ocarina conservative memory test launcher

The package also includes `ROG-ALLY-OOT-SAFE.bat`. Use it only for an A/B stability test of Ocarina on the ROG Ally. It sets the existing texture-cache controls to 2304 MiB expected and 3072 MiB critical for that emulator process, so cache collection begins earlier than the current observed thresholds. This is a diagnostic mitigation, not a confirmed fix: it may increase texture reloads and reduce performance. Compare the same save/scene with the normal `lichii.exe` launcher. Do not delete shader caches or save data for this test. Keep the Windows page file enabled and system-managed (or otherwise large enough for the workload).
