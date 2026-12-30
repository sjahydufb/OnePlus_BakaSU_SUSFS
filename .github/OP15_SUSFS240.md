# OP15 6.12.23 with SUSFS 2.4.0

The phone runs kernel 6.12.23. The 6.12.58 candidate from run
52731092481 compiled successfully but bootlooped on this phone; the user
restored stock boot. Do not use that 6.12.58 artifact for this repair.

This branch restores the actual 6.12.23 platform source, not just the
kernel release string. The original working branch remains
`op15-ksu888a-susfs-nodroid-web` (successful run 41080581588).
Its artifact contains 6.12.23, official KernelSU 32708 and SUSFS 2.3.0.

| Component | Pinned revision |
| --- | --- |
| OP15 common kernel, actual Makefile version 6.12.23 | `d9053b907db4bb5da938e9cf947d0ae32302ceaf` |
| Historical OP15 modules and device tree | `5ab2a689ff87d7d28c511f1762cf41c1b90d965a` |
| WildKernels kernel patches | `c78291aeb0dca025f21e6b197e0aa4fde42e065d` |
| Baseband-guard | `028ff7fd509e2104596da7cc1ef8e6ce2a0c9082` |
| Official KernelSU, version 32787 | `747fc27a73651f152578496f953ee0efb6787919` |
| SUSFS, Android 16 / 6.12, version 2.4.0 | `b98fcee22aca27bf4ca44f6bffd0008f7bcbfa6a` |

The four historical source revisions are recovered from each upstream
branch's latest commit before the old successful run started on
2026-10-30. The old build used moving refs, so this is a reconstruction
from upstream history, not a claim that its logs recorded these hashes.
The toolchain remains the old pinned clang r547379 and Rust 1.82.0.

The pipeline checks the two platform source pins before starting the
build, then requires the downloaded Makefile to report Android 16 and
6.12.23 before patching. It preserves `susfs: true`, `ds: false`, and
`lxc_ds: false`. The 31-file KernelSU integration checksum includes the
same shared 6.12 include-path compatibility step in preflight and build.

Pushes to `op15-susfs240-6.12.23-fix` run a clean O2 build. The workflow
uploads an AnyKernel3 artifact without creating a release or flashing a
phone. A successful build is not an on-device boot test. The exact
bootloop cause still needs the phone's panic/boot log; matching the base
addresses the confirmed version mismatch only.
