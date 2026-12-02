# Upstream notes

- Upstream project: https://github.com/zortos293/Lichii
- Upstream branch monitored: `nx2`
- Exact imported revision recorded by the source-import workflow: `497d6c13c86fa63ee5e47443bc31b3518c893d9e`
- Imported revision: `497d6c13c86fa63ee5e47443bc31b3518c893d9e` (reviewed 30 Nov 2026)
- Upstream build guide: https://github.com/zortos293/Lichii/blob/nx2/docs/Build.md
- Upstream root license: GNU GPL version 3 (see `core/lichii/LICENSE.txt`).

## Current repository status

The pinned Lichii source snapshot has been copied into this repository under `core/lichii/` and the Windows workflow now builds from that local tree. This is a source snapshot, not a history-preserving Git fork. The repository does not yet contain an independent CPU/GPU core rewrite.

The imported-source build on 1 Dec 2026 produced a successful PGO Windows artifact. The standard matrix leg stopped at the ccache download because GitHub's release asset redirect returned HTTP 618 `jwt:expired`; it did not reach CMake or compilation. A cache-busting retry fix has been committed to the build workflow.

## Licensing and redistribution

Before publishing a modified binary or distributing source, preserve all upstream copyright notices, source-file SPDX headers, third-party license texts and corresponding-source obligations. Lichii inherits code from Eglantine, Eden, yuzu and Sudachi; the root GPL text alone is not a substitute for the upstream `LICENSES/` directory and per-file notices.

Do not bundle game dumps, encryption keys, firmware or proprietary system files. Users must supply data and system files they are legally entitled to use.
