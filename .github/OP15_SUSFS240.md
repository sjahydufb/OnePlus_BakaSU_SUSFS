# OP15 SUSFS 2.4.0 integration

This branch upgrades the OP15 build from SUSFS 2.3.0 to the upstream
Android 16 / 6.12 source pinned below. The original working branch remains
`op15-ksu888a-susfs-nodroid-web`.

| Component | Source revision |
| --- | --- |
| KernelSU, official tiann repository | `747fc27a73651f152578496f953ee0efb6787919` |
| SUSFS, `gki-android16-6.12`, version 2.4.0 | `b98fcee22aca27bf4ca44f6bffd0008f7bcbfa6a` |
| OP15 common kernel, version 6.12.58 | `4f5102fdbc811bcc0fd952daaa584db66d40c725` |
| Matching OP15 modules and device tree | `4c03af1d6d462b9573a7a9f85b983c6bae49497a` |
| WildKernels kernel patches | `7960104be8495dcd0a06a0a6c05cddfebc922827` |

SUSFS 2.4 uses the upstream SELinux integration. The old KSU888a-specific
PR3938 source assertions are replaced with checksums of all 31 files
produced by applying the existing 6.12 include-path compatibility step and
the official SUSFS patch to the pinned KernelSU. Both preflight and the
kernel build run the same compatibility script before patching.
This is a source integrity check, not a runtime Duck Detector result.

The OP15 configuration keeps `susfs: true`, `ds: false`, `lxc_ds: false`.
SUSFS source archives and their integration patches are checked against
the committed SHA-256 manifest before patching.

Pushing this branch or manually running **OP15 SUSFS 2.4.0 validation**
runs the source preflight, compiles the OP15 kernel with O2 and a clean
build, and uploads its AnyKernel3 artifact. It does not create a release
or flash a device.

Local validation applied the actual workflow SUSFS step to both pinned
sources, including the existing OnePlus smaps-rollup adaptation, with
no remaining patch rejects. Post-integration checksums passed for all
31 KernelSU files. A full kernel compilation and on-device boot, root,
Wi-Fi, touch, camera, and detector behavior require separate validation.

This candidate targets the published OP15 6.12.58 sources. Device firmware
and kernel information must be compared before choosing a package to flash;
the previous successfully built package used 6.12.23.
