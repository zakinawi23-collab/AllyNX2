# AllyNX2 core development roadmap

## Goal

Turn AllyNX2 from an imported emulator baseline into a maintained, independently developed fork with reproducible builds, a clear product identity and measured performance work for the ASUS ROG Ally Z1 Extreme.

This is incremental engineering, not a claim that a new emulator core already exists. The current executable is still built from imported upstream Lichii source.

## Engineering rule

Do not replace proven CPU, GPU, memory or kernel components wholesale just to make the code look different. Preserve working implementations first; optimize or replace individual subsystems only when profiling, compatibility tests and correctness tests justify the change.

## Current baseline and verified evidence

- Upstream: [zortos293/Lichii](https://github.com/zortos293/Lichii), branch `nx2`.
- Exact imported source revision: `497d6c13c86fa63ee5e47443bc31b3518c893d9e`.
- CPU translation includes Dynarmic JIT integration.
- Graphics includes a Vulkan renderer, rasterizer, pipeline and shader caches.
- Memory handling is implemented in the imported core.
- Source snapshot is present under `core/lichii` (6,675 tree entries).
- The import workflow completed successfully.
- Windows build run #16 (2 Dec 2026) completed both matrix jobs successfully:
  - Standard Windows x64: configure, compile, package and artifact upload passed.
  - PGO Windows x64: PGO profile check, configure, compile, package and artifact upload passed.
  - The ccache cache-busting download, SHA-256 check and extraction passed in both jobs.
- Run #16 artifacts are temporary GitHub Actions artifacts with seven-day retention, not permanent signed releases.
- Linux build/test workflow added on 3 Dec 2026. First run #1 is in progress; no Linux test pass is claimed until CTest and all NX2 regression steps complete.
- The import is a source snapshot, not a history-preserving Git fork. Full upstream history remains a follow-up.
- No physical ROG Ally test has yet been performed. Windows CI proves the build on GitHub's runner, not compatibility or performance on the handheld.

Evidence:
- [Windows build #16](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/46870633067)
- [Linux test run #1](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/47101621420)

## Phases

### 1. Stabilize the build and preserve provenance

- Keep builds compiling from the in-repository source snapshot.
- Make dependency downloads retryable and verify every downloaded archive with a pinned SHA-256.
- Keep standard and PGO artifacts separate and compare them on identical test scenes.
- Add and maintain automated unit and regression tests on Linux and Windows where supported.
- Preserve GPL and all inherited third-party notices and corresponding source.
- Document and review each upstream sync.

### 2. Establish the ROG Ally baseline

Primary device: ASUS ROG Ally (2023), Ryzen Z1 Extreme, integrated AMD Radeon RDNA 3 (12 CUs), 16 GB shared LPDDR5 memory, Windows 11.

- Record BIOS, Windows build, AMD driver, Armoury Crate power profile and AC/battery state.
- Capture resolution, frame cap, average FPS, 1% lows, frame-time spikes, temperature, power draw and crashes.
- Run the same repeatable scene on Standard and PGO builds.
- Keep shader/pipeline caches between runs and separate first-run shader compilation from steady-state performance.
- Validate boot, gameplay, rendering, audio, save/load and suspend/resume with legally obtained game data.
- Do not report Ally performance until a physical device run produces logs and measurements.

### 3. Make the AllyNX2 application identity real

- Rename application metadata, executable branding, icons, settings paths, update channel and package names.
- Keep compatibility with existing user data where practical; never silently overwrite saves or configuration.
- Keep upstream attribution and license information visible.

### 4. Optimize the graphics path

- Profile Vulkan submission, pipeline creation, descriptor/buffer management, shader translation and cache I/O.
- Reduce avoidable pipeline compilation and shader-cache misses.
- Review asynchronous GPU work and synchronization only with correctness tests.
- Keep a safe fallback for driver-specific problems on AMD RDNA 3.

### 5. Optimize CPU and memory paths

- Profile Dynarmic JIT block generation, dispatch overhead, guest-thread scheduling and synchronization.
- Profile guest memory mapping, page tracking and CPU/GPU memory transfers.
- Make targeted changes behind tests; do not trade emulation correctness for a misleading FPS gain.

### 6. Release gates

- Run unit/regression tests and validate boot, gameplay, rendering, audio, save/load and suspend/resume.
- Test multiple legally dumped titles and versions; do not claim universal compatibility.
- Publish standard builds first; publish experimental optimizations separately until validated.
- Keep crash diagnostics opt-in and warn users before sharing logs or dumps that may contain game data.

## Performance target

The target is stable frame pacing and the best practical performance the Z1 Extreme can deliver per game, within its thermal and shared-memory limits. There is no honest single FPS target for all Switch 2 titles. Every optimization must be backed by repeatable measurements and a correctness check.

## Legal and licensing boundaries

AllyNX2 will not distribute commercial games, encryption keys, console firmware or proprietary system files. Users must supply files they are legally entitled to use. Preserve upstream GPL obligations and all third-party licenses.
