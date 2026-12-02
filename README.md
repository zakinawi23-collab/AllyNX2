# AllyNX2

**AllyNX2** is a Windows-first development workspace for an experimental Nintendo Switch / Switch 2 emulator, with the ASUS ROG Ally Z1 Extreme as the primary test device.

## Project status

The pinned Lichii `nx2` source snapshot is imported under `core/lichii` (6,675 tree entries). The Windows build workflow compiles this in-repository snapshot. This is an imported upstream baseline, not yet an independently rewritten CPU/GPU core.

Latest imported-source build (1 Dec 2026):
- **PGO build:** completed successfully, including compile, package and artifact upload.
- **Standard build:** stopped before CMake configuration because the ccache release download returned a transient expired GitHub asset redirect (HTTP 618 / jwt:expired). This was an infrastructure download failure, not a compiler error.
- A workflow fix now cache-busts and retries the verified ccache download, and pushes to either workflow file trigger a fresh build.

See the [latest build run](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/46565363074) and the [GitHub Actions page](https://github.com/zakinawi23-collab/AllyNX2/actions).

## Build on GitHub

1. Open **Actions**.
2. Select **AllyNX2 Windows build**.
3. Choose **Run workflow**.
4. Download `AllyNX2-windows-x86_64` or `AllyNX2-windows-x86_64-pgo` from a successful run.

Artifacts are temporary test packages, not a signed public release. The workflow currently retains them for seven days.

## Primary test device

ASUS ROG Ally (2023), Ryzen Z1 Extreme:
- CPU: 8-core / 16-thread AMD Zen 4.
- GPU: integrated AMD Radeon RDNA 3, 12 compute units, up to 2.7 GHz.
- Memory: 16 GB LPDDR5-6400 shared system memory.
- Graphics API target: Vulkan.

Start with the conservative profile in [ROG-ALLY-SETUP.md](ROG-ALLY-SETUP.md). Measure frame pacing, 1% lows, shader stutter, crashes, temperatures and power mode separately; do not promise universal compatibility or a fixed FPS.

## Core development

See [CORE-ROADMAP.md](CORE-ROADMAP.md). The next engineering stages are reproducible baseline testing on the actual Ally, then targeted CPU/GPU/memory optimization backed by profiling and correctness tests. No AllyNX2-specific CPU/GPU core rewrite is currently claimed.

## Import and upstream

The source-import workflow and pinned upstream details are documented in [UPSTREAM.md](UPSTREAM.md). The import is a source snapshot, not a history-preserving Git fork; preserving upstream history remains a separate task.

Lichii is licensed under GNU GPL v3. Preserve all inherited copyright notices, SPDX headers, third-party licenses and corresponding-source obligations. See [LICENSE.txt](core/lichii/LICENSE.txt) and the upstream [LICENSES directory](https://github.com/zortos293/Lichii/tree/nx2/LICENSES).

AllyNX2 is an independent community project and is not affiliated with or endorsed by Nintendo or the Lichii developers. Do not distribute commercial games, encryption keys, firmware or proprietary system files.
