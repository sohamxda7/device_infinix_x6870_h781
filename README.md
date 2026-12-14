# OrangeFox device tree for the Infinix Note 50s 5G+ (X6870)

Unofficial OrangeFox `fox_14.1` recovery for the **Infinix Note 50s 5G+ (X6870)**, codename `x6870_h781`. Use at your own risk.

| | |
|---|---|
| Device | Infinix Note 50s 5G+ (X6870), `ro.product.device` = `Infinix-X6870` |
| SoC | MediaTek MT6878 |
| Firmware | X6870-16.3.0.160SP03 (Android 16) |
| Display | 1080x2436 |
| Recovery | `vendor_boot` (header v4), Virtual A/B, one image for both slots |
| Common tree | [device_infinix_mt6878_common](https://github.com/sohamxda7/device_infinix_mt6878_common), commit pinned in `device.conf` |

## Layout

```
device/infinix/mt6878-common/      common tree (platform, patches, tools)
device/infinix/x6870_h781/         this tree
├── BoardConfig.mk                 device config (screen, super size)
├── twrp_x6870_h781.mk, AndroidProducts.mk, vendorsetup.sh
├── device.conf                    firmware, touch modules, stock base sha, common commit pin
├── MANIFEST                       exact ramdisk file list (build gate)
├── ATTESTATION                    phone-test record
├── prebuilt/vendor_boot-160SP03.img   stock vendor_boot (X6870-16.3.0.160SP03), the repack base and rollback image
└── recovery/root/                 touch modules + modules.dep, Trustonic (decryption)
```

## Build

See the [common tree](https://github.com/sohamxda7/device_infinix_mt6878_common#build) with `CODENAME=x6870_h781`:

```bash
bash device/infinix/mt6878-common/tools/build.sh x6870_h781
```

Flash to the active slot only, on firmware X6870-16.3.0.160SP03:

```bash
fastboot getvar current-slot        # a or b
fastboot flash vendor_boot_<slot> vendor_boot_ofox_x6870_h781_160SP03.img
```

Rollback: flash `prebuilt/vendor_boot-160SP03.img` the same way.

## Working

- Boot, touch, display, vibration
- Data decryption (FBE, Trustonic)
- MTP, adb
- Backup / Restore (Data, Boot, Init Boot, Vendor Boot, Super) with digest check; restore Super only on the same firmware
- Wipe, Install Image (active slot)
- File manager, Terminal, nano, App Manager
- Reboot to System / Recovery / Bootloader, Power + Volume Up entry

## WIP

- Format Data (refused safely; use factory reset in Android)
- Zip install (untested), ADB sideload
- "Install Recovery Ramdisk" is refused (the button is still shown)
- Other-slot writes (slot switch, flash to both slots, OTA/payload zips) are disabled by design; for a GSI use DSU or the stock recovery's fastbootd
- USB-OTG storage (tested on the Note 50x; pick `usb_otg 1`)

## Credits

[OrangeFox](https://gitlab.com/OrangeFox), [TWRP](https://github.com/TeamWin), [hiddenruins/infinix-x6870-recovery](https://github.com/hiddenruins/infinix-x6870-recovery), AOSP.
License: GPL-3.0-or-later (`LICENSE`). Stock firmware files belong to their owners.
