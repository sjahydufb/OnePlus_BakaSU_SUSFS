# OP15 6.12.23 — BakaSU 35354 + SUSFS 2.4.0

This branch builds the user's requested BakaSU kernel. The previous
6.12.23 artifact from run 52740318244 used official tiann/KernelSU;
it boots and is detected by the official KernelSU app, but it is the
wrong root implementation for this request. It is preserved separately.
The old working BakaSU branch is `op15-bakasu-susfs-3938-nodroid`.

| Component | Pinned source |
| --- | --- |
| BakaSU 35354, matching the user's 177b014 Manager APK | `177b01445693d697d8d0bfb03b9a07debbdd9053` |
| SUSFS 2.4.0 for Android 16 / 6.12 | `b98fcee22aca27bf4ca44f6bffd0008f7bcbfa6a` |
| OnePlus common source, actual Makefile version 6.12.23 | `d9053b907db4bb5da938e9cf947d0ae32302ceaf` |
| Historical OnePlus modules and device tree | `5ab2a689ff87d7d28c511f1762cf41c1b90d965a` |
| WildKernels patches | `c78291aeb0dca025f21e6b197e0aa4fde42e065d` |
| Baseband-guard | `028ff7fd509e2104596da7cc1ef8e6ce2a0c9082` |

BakaSU already contains native SUSFS integration. Do not apply the
upstream tiann/KernelSU integration patch to its kernel directory.
All 175 tracked BakaSU kernel files are checked before its own build-time
compatibility/code generation; original Manager verification is retained.
The SUSFS 2.4 post-exec hook is retained and checked against BakaSU's
native post-exec handler. Its compatibility logic installs the session
file descriptor through this handler for this SUSFS revision.

The historical platform, modules, patches and BBG revisions were recovered
from upstream history before the October successful builds. The old
workflow used moving refs, so this is reconstructed provenance. The
published 6.12.58 candidate bootlooped on the user's 6.12.23 phone and is
not used as this branch's platform source. The old pinned clang r547379
and Rust 1.82.0 are retained.

The wrapper, reusable workflow defaults, and OP15 input guard all require
BakaSU 35354. Preflight checks the 6.12.23 source pins, native SUSFS inputs,
and NoDroid config. Production checks the downloaded Makefile, exact
BakaSU source/version and compiled Image before creating the artifact.
The ZIP includes its build manifest and source revisions.

The OP15 config keeps `susfs: true`, `ds: false`, `lxc_ds: false`.
No runtime detector outcome or on-device boot result is claimed by these
source checks. Successful compilation still needs on-device testing.

Push `op15-bakasu35354-susfs240-6.12.23` to run preflight and a clean O2
build. No release is created, and no phone is flashed by the workflow.
