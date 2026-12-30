#!/usr/bin/env bash
set -euo pipefail

ksu_build_file="$1/kernel/Kbuild"
test -f "$ksu_build_file"
sed -i 's|ccflags-y += -I$(KSU_KERNEL_DIR) -I$(KSU_KERNEL_DIR)/include|ccflags-y += -I$(KSU_KERNEL_DIR) -I$(KSU_KERNEL_DIR)/include -I$(KSU_KERNEL_DIR)/include/uapi|' "$ksu_build_file"
sed -i 's|$(src)|$(abspath $(src))|' "$ksu_build_file"
sed -i 's|$(srctree)/$(src)|$(abspath $(srctree)/$(src))|' "$ksu_build_file"
