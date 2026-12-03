# AllyNX2

**AllyNX2** is a Windows-first development workspace for an experimental Nintendo Switch / Switch 2 emulator, with the ASUS ROG Ally Z1 Extreme as the primary test device.

## Project status

The pinned Lichii `nx2` source snapshot is imported under `core/lichii` (6,675 tree entries). The Windows build workflow compiles this in-repository snapshot. This is an imported upstream baseline, not yet a history-preserving Git fork or an independently rewritten CPU/GPU core.

Latest Windows build (2 Dec 2026, run #16):
- **Standard Windows x64:** build, package and artifact upload succeeded.
- **PGO Windows x64:** build, package and artifact upload succeeded.
- The ccache download retry and SHA-256 verification step passed in both jobs.
- Temporary artifacts: `AllyNX2-windows-x86_64` and `AllyNX2-windows-x86_64-pgo` (seven-day retention).

See the [successful Windows build run](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/46870633067), the [GitHub Actions page](https://github.com/zakinawi23-collab/AllyNX2/actions), and the [build and test evidence report](BUILD-TEST-REPORT.md).

A separate Linux workflow now builds with unit tests enabled and runs CTest plus NX2-specific checks (GPU trace replay, cache instrumentation, ThreadWorker wake-ups, offline RADV shader checks and Switch discovery). Its first run is in progress: [Linux test run #1](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/47101621420). A passing compile alone is not a passing test suite.

## Switch 2 compatibility status

The imported `nx2` source contains substantial experimental Switch 2 work, but compatibility is still incomplete and game-dependent. The source's current engineering notes report:
- One tested title reaches its title screen, but still has major rendering defects and low frame rates on the recorded test setup.
- Another tested title renders its intro cutscene, but later gameplay/loading remains blocked by unsupported shader operations.
- A second title could not be tested with the available game files because its executable sections failed decompression/checks.
- The notes explicitly list remaining GPU shader, memory, synchronization and six-core scheduling work.

These are upstream developer test notes, not results from an ASUS ROG Ally. We have not physically tested this build on the user's Ally, and do not claim any title is fully playable on that device.

## Build on GitHub

1. Open **Actions**.
2. Select **AllyNX2 Windows build**.
3. Choose **Run workflow**.
4. Download `AllyNX2-windows-x86_64` or `AllyNX2-windows-x86_64-pgo` from a successful run.

Artifacts are temporary test packages, not signed public releases. The workflow currently retains them for seven days.

## Primary test device

ASUS ROG Ally (2023), Ryzen Z1 Extreme:
- CPU: 8-core / 16-thread AMD Zen 4.
- GPU: integrated AMD Radeon RDNA 3, 12 compute units, up to 2.7 GHz.
- Memory: 16 GB LPDDR5-6400 shared system memory.
- Graphics API target: Vulkan.

Start with the conservative profile in [ROG-ALLY-SETUP.md](ROG-ALLY-SETUP.md). Measure frame pacing, 1% lows, shader stutter, crashes, temperatures and power mode separately; do not promise universal compatibility or a fixed FPS.

## Core development

See [CORE-ROADMAP.md](CORE-ROADMAP.md). The next engineering stages are to establish repeatable tests, resolve the remaining Switch 2 shader and GPU-memory blockers, then profile and optimize CPU/GPU/memory paths on the actual Ally. Preserve working upstream components and only change them with correctness tests and measurable evidence.

## Import and upstream

The source-import workflow and pinned upstream details are documented in [UPSTREAM.md](UPSTREAM.md). The import is a source snapshot, not a history-preserving Git fork; preserving upstream history remains a separate task.

Lichii is licensed under GNU GPL v3. Preserve all inherited copyright notices, SPDX headers, third-party licenses and corresponding-source obligations. See [LICENSE.txt](core/lichii/LICENSE.txt) and the upstream [LICENSES directory](https://github.com/zortos293/Lichii/tree/nx2/LICENSES).

AllyNX2 is an independent community project and is not affiliated with or endorsed by Nintendo or the Lichii developers. Do not distribute commercial games, encryption keys, firmware or proprietary system files.
