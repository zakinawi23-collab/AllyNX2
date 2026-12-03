# AllyNX2 build and test report

Last updated: 3 December 2026 (UTC)

## Verified results

### Windows x64 build #16

Run: https://github.com/zakinawi23-collab/AllyNX2/actions/runs/46870633067  
Built commit: `b71f9284344556d42a04df3a517bb5073c84e970`  
Overall result: **success**

| Matrix target | Configure | Compile | Package | Artifact upload |
|---|---:|---:|---:|---:|
| Standard Windows x64 | Pass | Pass | Pass | Pass |
| PGO Windows x64 | Pass | Pass | Pass | Pass |

Both jobs also passed the LLVM/MSVC environment setup, Qt installation, ccache download and SHA-256 verification, Vulkan SDK installation and Vulkan tool check. The PGO job passed its profile-file check. No runtime game compatibility test is performed by this workflow.

Artifacts:
- `AllyNX2-windows-x86_64` — 249,918,429 bytes.
- `AllyNX2-windows-x86_64-pgo` — 253,039,769 bytes.
- Both are temporary Actions artifacts, created 2 Dec 2026 and scheduled to expire 9 Dec 2026. They are not signed public releases.

### Linux build and regression workflow

Run: https://github.com/zakinawi23-collab/AllyNX2/actions/runs/47101621420  
Commit: `2d8719a11d05a4cd1f050b7f03f97703626f979e`  
Status at report time: **in progress**.

Completed steps: runner setup, checkout, Linux dependency installation, Qt 6.8.3 installation, cache restore. CMake configuration completed successfully. The Linux emulator and test-target build is in progress. CTest and NX2-specific checks have not yet run, so no Linux test pass is claimed.

Planned checks after configuration:
- Compile the emulator and test targets with CMake/Ninja.
- Run CTest with `--no-tests=error`.
- Test the NX2 debug adapter.
- Replay GPU trace corpus on lavapipe.
- Test cache metrics, benchmark and cache records.
- Test ThreadWorker wake-up behavior.
- Run offline RADV shader checks.
- Test Linux Switch discovery.

## Compatibility evidence and limitations

The imported source's `NX2_NOTES.md` is upstream developer experiment documentation, not AllyNX2 CI evidence and not a test on the target ROG Ally.

The notes describe:
- Switch 2 title 4 reaching and rendering its intro cutscene, but later loading/gameplay still blocked by shader work.
- Switch 1 title 1 reaching its title screen with significant rendering defects and low frame rate on the developer's separate test hardware.
- One title whose supplied ExeFS files fail decompression/hash checks and therefore cannot be tested.
- Remaining correctness work in shader lowering, GPU memory visibility, video/texture paths, synchronization and guest CPU instruction coverage.

These observations must not be represented as verified AllyNX2 game compatibility or ROG Ally performance.

## Target-device validation still required

No physical ASUS ROG Ally Z1 Extreme test has been performed in this workflow. CI runners do not reproduce the handheld's AMD driver, shared-memory pressure, thermals, power profiles or real input/audio devices.

A real-device validation pass must record:
- Exact ROG Ally model, BIOS, Windows build and AMD driver.
- Armoury Crate operating mode, AC/battery state, resolution and frame cap.
- Per-title boot/gameplay result, graphics correctness, audio and input.
- Average FPS, 1% lows, frame-time graph, shader compilation stutter, RAM/VRAM use, CPU/GPU load, temperature and power.
- Save/load and repeated-run stability.
- Game data supplied legally by the tester; no firmware or encryption keys bundled in the package.

## Current engineering blockers

1. Linux CI has not yet completed its first configure/build/test cycle.
2. No real-device ROG Ally validation or performance baseline exists.
3. Switch 2 shader lowering and GPU memory/synchronization work remains incomplete in the imported experimental source.
4. The repository is an imported source snapshot, not yet a history-preserving fork or independently rewritten CPU/GPU core.
5. Standard and PGO packages are CI artifacts with short retention, not signed releases.

## Next actions

1. Complete Linux configure/build/CTest and diagnose any failing step from its logs.
2. Keep Windows x64 Standard and PGO builds green after any source changes.
3. Add or extend tests around any specific bug before changing emulator behavior.
4. Prioritize the current shader and GPU-memory blockers using source-level tests and reproducible traces.
5. Run and record physical ROG Ally tests before claiming handheld stability or performance.
