# AllyNX2

**AllyNX2** is a Windows-first development workspace for an experimental Nintendo Switch / Switch 2 emulator, aimed at testing on the ASUS ROG Ally Z1 Extreme.

## Project status

This repository currently contains the project setup and an online Windows build workflow. The emulation core has **not** yet been copied or modified here. The workflow checks out the upstream [Lichii](https://github.com/zortos293/Lichii) `nx2` branch for a build, so the resulting test artifact is an upstream Lichii build, not yet a distinct AllyNX2 emulator release.

## Build on GitHub

1. Open **Actions**.
2. Select **AllyNX2 Windows build**.
3. Choose **Run workflow** and confirm.
4. When it finishes, open the workflow run and download the `AllyNX2-Windows-test` artifact.

The first build may take a while because CMake downloads and builds dependencies. The workflow is manual so it does not consume runner time on every README edit.

## Target device

Initial target: ASUS ROG Ally Z1 Extreme (Windows 11, AMD Ryzen Z1 Extreme / RDNA 3).

No compatibility or frame-rate guarantee is made. Switch 2 emulation remains experimental and depends on the game, emulator revision, graphics driver and settings. Test with legally obtained game data and system files only. This repository does not provide games, keys, firmware or instructions to obtain them.

## ROG Ally setup and testing

See [ROG-ALLY-SETUP.md](ROG-ALLY-SETUP.md) for conservative performance tuning, memory cautions, and a repeatable game test checklist.

## Upstream and licensing

The initial build source is [zortos293/Lichii](https://github.com/zortos293/Lichii), branch `nx2`. Lichii's root license is GNU GPL v3; inherited source files and dependencies retain their own copyright and license notices. See [UPSTREAM.md](UPSTREAM.md), [LICENSE.txt](LICENSE.txt), and the upstream [LICENSES directory](https://github.com/zortos293/Lichii/tree/nx2/LICENSES).

AllyNX2 is an independent community project and is not affiliated with or endorsed by Nintendo or the Lichii developers.