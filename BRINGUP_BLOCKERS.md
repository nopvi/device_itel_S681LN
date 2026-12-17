# S681LN bring-up audit

## Scope and evidence

The local workspace had no `AGENTS.md`, `CLAUDE.md`, firmware images, device logs, or
pstore/ramoops captures. The audit is therefore limited to the checked-in device and
vendor trees. No device build or boot test was possible because this workspace does not
contain an Android platform checkout.

## Fixed in this branch

- Aligned the vendor Android makefile gate and Soong namespace with the product ID and
  repository path `S681LN` / `vendor/itel/S681LN`.
- Replaced the nonexistent recovery fstab path with the checked-in S681LN vendor fstab,
  and copy it to vendor and vendor-ramdisk first-stage locations.
- Corrected the boot-header variable to `BOARD_BOOT_HEADER_VERSION`, set VNDK to the
  vendor snapshot's API level (33), and removed the explicit `--flags 3` AVB override.
- Removed the explicit permissive SELinux kernel command-line override. No temporary
  permissive, early-adbd, or other security-reducing debug setting is enabled.

## Build and boot blockers

1. **Most vendor payload is not integrated into the product.** The vendor repository has
   5,785 tracked files, but its `S681LN-vendor.mk` only adds a Soong namespace. The device
   tree now copies the fstab only; there are no vendor payload `PRODUCT_COPY_FILES` or
   `PRODUCT_PACKAGES` entries, no `proprietary-files.txt`, and no usable extraction
   script. The contents include many platform/device variants, so
   blindly copying the entire snapshot would risk installing unrelated files. A
   provenance-backed S681LN extraction list is required.
2. **Kernel and module payloads are absent.** Neither repository contains a kernel image,
   DTB/DTBO, `.ko` files, module dependency/load lists, or `init.insmod.cfg`. The S681LN
   init scripts reference `akm4377.ko` and `/vendor/lib/modules/init.insmod.cfg`; those
   artifacts cannot be validated or replaced with placeholders. The shared `init.ram.rc`
   also imports a missing `init.zramwb.rc`; its stock contents are needed before deciding
   whether to restore or remove that import.
3. **Boot/AVB partition facts are unverified.** The vendor properties and fstab indicate
   dynamic partitions and virtual A/B, but no stock `boot`, `vendor_boot`, `vbmeta*`,
   partition table, or bootloader metadata is available to verify image header details,
   sizes, AVB chains/keys, and the fstab `vbmeta_*` references. A locked-device boot
   also requires the appropriate signing configuration.
4. **Runtime policy and service validation is incomplete.** Vendor prebuilt VINTF, init,
   and SELinux files are present in the snapshot, but the vendor build makefiles do not
   install them. There is no source sepolicy tree or device log to establish whether
   enforcing policy, HAL startup, modem services, or first-stage mounts succeed at
   runtime.
5. **No stock-device validation evidence.** A stock firmware dump plus bootloader
   partition metadata, and first-boot `logcat`, `dmesg`, and pstore/ramoops output are
   needed before making further fstab, AVB, init-service, or HAL changes.

## Static observations

- `etc/fstab.S681LN` uses logical, first-stage, slot-selected mounts; vendor build
  properties report API 33 and virtual A/B. The exact AVB chain and partition names still
  need confirmation against the stock device.
- The device and vendor `etc/vintf/manifest.xml` files are byte-identical; only one copy
  should be installed to avoid duplicate HAL declarations. The vendor snapshot contains
  matching service binaries, Mali libraries, and compiled policy artifacts, but file
  presence alone does not mean they are installed in the target images.
- Debug policy: leave SELinux enforcing by default. If bring-up stalls, collect logs via
  an unlocked development build/bootloader-supported pstore path rather than committing
  permissive SELinux or always-on ADB changes.
