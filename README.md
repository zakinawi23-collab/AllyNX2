# AllyNX2

**AllyNX2** is a Windows-first development workspace for an experimental Nintendo Switch / Switch 2 emulator, aimed at testing on the ASUS ROG Ally Z1 Extreme.

## Project status

This repository currently contains the project setup and an online Windows build workflow. The emulation core has **not** yet been copied or modified here. The workflow builds two Windows variants from the upstream [Lichii](https://github.com/zortos293/Lichii) `nx2` branch: a standard clang-cl + ThinLTO build and an experimental PGO + ThinLTO build using the upstream Windows profile. Both artifacts remain upstream Lichii builds, not yet a distinct AllyNX2 emulator release. PGO is a comparison build, not a guaranteed speed-up for every title.

## Build on GitHub

1. Open **Actions**.
2. Select **AllyNX2 Windows build**.
3. Choose **Run workflow** and confirm.
4. When it finishes, open the workflow run and download either `AllyNX2-windows-x86_64` or `AllyNX2-windows-x86_64-pgo`.

The first build may take a while because CMake downloads and builds dependencies. The workflow is manual so it does not consume runner time on every README edit.

## Target device

Initial target: ASUS ROG Ally Z1 Extreme (Windows 11, AMD Ryzen Z1 Extreme / RDNA 3).

No compatibility or frame-rate guarantee is made. Switch 2 emulation remains experimental and depends on the game, emulator revision, graphics driver and settings. Test with legally obtained game data and system files only. This repository does not provide games, keys, firmware or instructions to obtain them.

## Core development

See [CORE-ROADMAP.md](CORE-ROADMAP.md) for the plan to turn this build harness into an independently maintained source fork. The current binaries are still built from the pinned upstream Lichii source; no AllyNX2-specific CPU or GPU core has been implemented yet.

## ROG Ally setup and testing

See [ROG-ALLY-SETUP.md](ROG-ALLY-SETUP.md) for conservative performance tuning, memory cautions, and a repeatable game test checklist.

## Upstream and licensing

The initial build source is [zortos293/Lichii](https://github.com/zortos293/Lichii), branch `nx2`. Lichii's root license is GNU GPL v3; inherited source files and dependencies retain their own copyright and license notices. See [UPSTREAM.md](UPSTREAM.md), [LICENSE.txt](LICENSE.txt), and the upstream [LICENSES directory](https://github.com/zortos293/Lichii/tree/nx2/LICENSES).

AllyNX2 is an independent community project and is not affiliated with or endorsed by Nintendo or the Lichii developers.