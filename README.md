# AllyNX2

**AllyNX2** is a Windows-first development workspace for an experimental Nintendo Switch / Switch 2 emulator, aimed at testing on the ASUS ROG Ally Z1 Extreme.

## Project status

This repository currently contains the project setup and an online Windows build workflow. The pinned Lichii source snapshot has now been imported into `core/lichii` (6,675 tree entries, including the root CMake and license files). The Windows workflow has been switched to build from this in-repository source tree. The first build from the imported tree is running; until it passes, there is no verified AllyNX2 binary. The imported code is still the upstream Lichii baseline, not yet an independently rewritten CPU/GPU core.

## Import the source into AllyNX2

The source-import workflow has completed successfully. Its run is available [here](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/46453513409).

1. Open [GitHub Actions](https://github.com/zakinawi23-collab/AllyNX2/actions).
2. Select **Import Lichii source into AllyNX2**.
3. Choose **Run workflow**.
4. Enter exactly `IMPORT` in the confirmation field and run it.
5. If the size and license-file checks pass, the workflow commits the pinned source snapshot under `core/lichii`.

This is a source snapshot, not a history-preserving Git fork. The Windows build workflow now points at `core/lichii`; its first build is in progress [here](https://github.com/zakinawi23-collab/AllyNX2/actions/runs/46453793052). If it fails, inspect the job logs and fix the build before publishing any binary.

## Build the current upstream baseline on GitHub

1. Open **Actions**.
2. Select **AllyNX2 Windows build**.
3. Choose **Run workflow** and confirm.
4. When it finishes, open the workflow run and download either `AllyNX2-windows-x86_64` or `AllyNX2-windows-x86_64-pgo`.

The first build may take a while because CMake downloads and builds dependencies. The workflow is manual so it does not consume runner time on every README edit.

## Target device

Initial target: ASUS ROG Ally Z1 Extreme (Windows 11, AMD Ryzen Z1 Extreme / RDNA 3).

No compatibility or frame-rate guarantee is made. Switch 2 emulation remains experimental and depends on the game, emulator revision, graphics driver and settings. Test with legally obtained game data and system files only. This repository does not provide games, keys, firmware or instructions to obtain them.

## Core development

See [CORE-ROADMAP.md](CORE-ROADMAP.md) for the plan to turn this build harness into an independently maintained source fork. The source now lives in this repository and the Windows build targets it. No AllyNX2-specific CPU or GPU core modifications have been implemented yet.

## ROG Ally setup and testing

See [ROG-ALLY-SETUP.md](ROG-ALLY-SETUP.md) for conservative performance tuning, memory cautions, and a repeatable game test checklist.

## Upstream and licensing

The initial build source is [zortos293/Lichii](https://github.com/zortos293/Lichii), branch `nx2`. Lichii's root license is GNU GPL v3; inherited source files and dependencies retain their own copyright and license notices. See [UPSTREAM.md](UPSTREAM.md), [LICENSE.txt](LICENSE.txt), and the upstream [LICENSES directory](https://github.com/zortos293/Lichii/tree/nx2/LICENSES).

AllyNX2 is an independent community project and is not affiliated with or endorsed by Nintendo or the Lichii developers.
