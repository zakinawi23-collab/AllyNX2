# AllyNX2 core development roadmap

## Goal

Turn AllyNX2 from a build harness into a maintained emulator fork with its own source tree, product identity, reproducible builds, and measured performance work for the ASUS ROG Ally Z1 Extreme.

This is an incremental engineering plan, not a claim that a new emulator core already exists. The current executable is still built from upstream Lichii source.

## Engineering rule

Do not replace proven CPU, GPU, memory, or kernel components wholesale just to make the code look different. Preserve working implementations first, create an independently maintained fork, then replace or optimize individual subsystems only when profiling, compatibility tests, and correctness tests justify the change.

## Current baseline

- Upstream: [zortos293/Lichii](https://github.com/zortos293/Lichii), branch `nx2`.
- Pinned baseline: `92445479e4cf95512079f85259e244facb0b1b84`.
- CPU translation includes Dynarmic JIT integration.
- Graphics includes a Vulkan renderer, rasterizer, pipeline and shader caches.
- Memory handling is implemented in the existing core.
- The AllyNX2 repository is not yet a source-code fork. The Windows workflow currently checks out and builds the pinned upstream source.
- A manual **Import Lichii source into AllyNX2** workflow has been added. It has not been run yet. It will copy a checked-out source snapshot into `core/lichii`, retain upstream license files, and stop if the snapshot exceeds safety limits.
- The import workflow creates a source snapshot, not a history-preserving Git fork. A true fork relationship or full upstream history still needs a separate GitHub-side operation.

## Phases

### 1. Establish a real source fork

- Import the complete upstream source and dependency metadata into AllyNX2 without losing license notices.
- Preserve GPL and all inherited third-party notices and corresponding source.
- Build from the AllyNX2 repository itself; stop checking out upstream source during every build.
- Keep a documented upstream sync process and review every imported change.
- Preserve upstream attribution. The first import workflow is a source snapshot; history preservation remains a follow-up task.

### 2. Make the AllyNX2 application identity real

- Rename application metadata, executable branding, icons, settings paths, update channel and package names.
- Keep compatibility with existing user data where practical; never silently overwrite saves or configuration.
- Keep upstream attribution and license information visible.

### 3. Measure the ROG Ally baseline

- Add repeatable CPU, GPU, shader-compilation, memory, frame-time and battery/thermal test procedures.
- Record game version, emulator commit, graphics driver, power profile, resolution and settings.
- Compare standard and PGO builds using the same scenes and settings.
- Treat average FPS, 1% lows, stutter, crashes and correctness as separate measurements.

### 4. Optimize the graphics path

- Profile Vulkan submission, pipeline creation, descriptor/buffer management, shader translation and cache I/O.
- Reduce avoidable pipeline compilation and shader-cache misses.
- Review asynchronous GPU work and synchronization only with correctness tests.
- Keep a safe fallback for driver-specific problems on AMD RDNA 3.

### 5. Optimize CPU and memory paths

- Profile Dynarmic JIT block generation, dispatch overhead, guest-thread scheduling and synchronization.
- Profile guest memory mapping, page tracking and CPU/GPU memory transfers.
- Make targeted changes behind tests; do not trade emulation correctness for a misleading FPS gain.

### 6. Compatibility and release gates

- Run unit/regression tests and validate boot, gameplay, rendering, audio, save/load and suspend/resume.
- Test multiple legally dumped titles and versions; do not claim universal compatibility.
- Publish standard builds first; publish experimental optimizations separately until validated.
- Keep crash diagnostics opt-in and warn users before sharing logs or dumps that may contain game data.

## Performance target

The target is stable frame pacing and the best practical performance the Z1 Extreme can deliver per game, within its thermal and shared-memory limits. There is no honest single FPS target for all Switch 2 titles. Every optimization must be backed by repeatable measurements and a correctness check.

## Legal and licensing boundaries

AllyNX2 will not distribute commercial games, encryption keys, console firmware, or proprietary system files. Users must supply files they are legally entitled to use. Preserve the upstream GPL obligations and all third-party licenses.
