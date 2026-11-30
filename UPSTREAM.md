# Upstream notes

- Upstream project: https://github.com/zortos293/Lichii
- Upstream branch monitored: `nx2`
- Pinned build baseline: `92445479e4cf95512079f85259e244facb0b1b84` (reviewed 30 Nov 2026)
- Upstream build guide: https://github.com/zortos293/Lichii/blob/nx2/docs/Build.md
- Upstream root license: GNU GPL version 3 (see `LICENSE.txt`).

## Important status

This repository is currently a build harness, not a source-code fork yet. The GitHub Actions workflow checks out the upstream source at build time and compiles it. No upstream source files have been copied into this repository or modified by AllyNX2 yet.

Before publishing a modified binary or distributing a source snapshot, preserve all upstream copyright notices, source-file SPDX headers, third-party license texts and corresponding-source obligations. Lichii inherits code from Eglantine, Eden, yuzu and Sudachi; the root GPL text alone is not a substitute for the upstream `LICENSES/` directory and per-file notices.

Do not bundle game dumps, encryption keys, firmware or proprietary system files.