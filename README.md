# TORQUE G04 / KYV46 device tree (initial, not flashable)

This is a source scaffold for a future LineageOS bring-up, not a built ROM.
Place under `device/kyocera/KYV46` in a suitable checkout. No stock images,
device keys, IDs or proprietary binaries are included.

## Verified from the local, SHA-256-checked partition backup

- Stock product `KYV46_jp_kdi`, device `KYV46`, KYOCERA, platform `sdm660`.
- Stock Android 10 (SDK 29), shipping API 28, A/B, system-as-root and Treble.
- Stock ABI list: arm64-v8a, armeabi-v7a, armeabi. Architecture variants above
  are baseline compiler selections, not copied stock compiler tuning.
- Both stock boot images use boot header v1 and a 4096-byte page. Slot A
  reported kernel address 0x8000, ramdisk 0x01000000 and tags 0x100.
- Both vendor manifests are device FCM level 3 and declare stock audio,
  camera, radio, graphics, health, USB, boot control and Keymaster HALs.
- A/B boot, dtbo and vbmeta hashes differ. Treat the slots as separate stock
  sets. Do not copy the reported userdata fstab policy into a new ROM blindly.
- The DTBO header was readable; overlay compatibility was not established.

## Before a ROM build or on-device test

1. Identify the matching stock kernel source/defconfig and the slot-specific
   DTB and DTBO pairing. Do not invent an Android 17 kernel configuration.
2. Cross-check partition geometry, AVB descriptors and supported recovery
   offline against a consistent stock slot. This tree makes no AVB changes.
3. Build a curated vendor extraction list from stock and check its ABI,
   dependencies, VINTF compatibility, init and SELinux. Keep unit-specific
   partitions out of the device tree and any distribution.
4. Wire up the common/vendor trees, validate a real product configuration
   and build first. No matching LineageOS build or boot has been verified.

