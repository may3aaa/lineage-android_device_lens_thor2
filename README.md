# Android device tree for ALT AT-M140 (thor2)


#### Table of Contents
- [Information](#info)
- [Features](#features)
- [Device Specifications](#specs)
- [How to Flash](#flash)
- [Copyright](#Copyright)

This repository contains an unofficial device tree for Lineage OS 21 for the ALT MIVE Style Folder 2 (AT-M140; codenamed _"thor2"_). 

<h2 id="info">Information</h2>
This is an unofficial device tree for building Lineage OS 21 (Android 14) for the AT-M140. Unfortunately since the source code for the kernel is not publicly available, this build works with a precompiled kernel.

<h2 id="features">Status Table</h2>

| Aspect            | Working?         |  Notes                                                     |
| :---------------- | :--------:       | :--------------------------------------------------------  |
| Recovery          | ✓ Yes            | Lineage Recovery is bootable and functions as normal       |
| Bootable          | ✓ Yes            | Boots into Lineage OS. Basically nothing works though.     |
| WiFi              | ✗ No             |     |
| Bluetooth         | ✗ No             |     |
| Cellular          | ✗ No             |     |
| GPS               | ✗ No             |     |
| Camera            | ✗ No             |   |
| Seconary Display  | ✗ No             |     |

<h2 id="specs">Device Specifications</h2>

| Component                        | Specification                                           |
| ----------------------------: | :---------------------------------------------------------- |
| SoC                           | MediaTek Helio G36 (MT6765)                                 |
| CPU                           | Octa-core (4 x 2.2 GHz Cortex-A53 & 4 x 1.8 GHz Cortex-A53) |
| Memory                        | 3 GB                                                        |
| Storage                       | 32 GB                                                       |
| Expandable Storage            | Dedicated microSD slot (up to 1 TB)                         |
| Shipped Android Version       | Android 14 Go Edition                                       |
| Battery                       | Non-removable Li-ion 2100 mAh                               |
| Dimensions                    | 65.3 x 127.8 x 16.2 mm                                      |
| Weight                        | 195 g                                                       |
| Display (primary)             | 4.3" (10.92 cm) IPS TFT WVGA, 800 x 480 pixels              |
| Display (external)            | 1.83" (4.65 cm) IPS TFT WVGA                                |
| Rear Camera                   | 8 MP                                                        |
| Front Camera                  | 5 MP, f/2.4                                                      |
| Sensors                       | Accelerometer, ambient light, pedometer, proximity          |
| Ports                         | USB Type-C, 3.5 mm headphone jack                           |
| Protection                    | IP54 dust/splash resistant                                  |
| WiFi                          | 802.11 a/b/g/n/ac (2.4 GHz / 5 GHz)                         |
| LTE Bands                     | 1 (2.1 GHz) / 3 (1.8 GHz) / 5 (850 MHz) / 7 (2.6 GHz) / 8 (900 MHz) |
| WCDMA Bands                   | 1 (2.1 GHz)                                                 |
| Bluetooth                     | 5.4                                                         |
| SIM slot                      | Nano SIM (4FF)                                              |
| Input                         | Touchscreen (primary display only), T9 keyboard             |

<h2 id="flash">How to Flash</h2>

1. Switch the phone off
2. Enter recovery by holding the following four buttons at once: <i>volume up</i> 
    ( 
        <svg xmlns="http://www.w3.org/2000/svg" height="20px" viewBox="0 0 24 24" width="20px" fill="#e3e3e3" style="vertical-align: -0.4em"><path d="M0 0h24v24H0V0z" fill="none"/><path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z"/></svg> 
    ), 
    <i>volume down</i> 
    ( 
        <svg xmlns="http://www.w3.org/2000/svg" height="20px" viewBox="0 0 24 24" width="20px" fill="#e3e3e3" style="vertical-align: -0.4em"><path d="M0 0h24v24H0V0z" fill="none" /><path d="M19 13H5v-2h14v2z"/></svg> 
    ), 
    <i>home</i> 
    (
        <svg xmlns="http://www.w3.org/2000/svg" height="20px" viewBox="0 0 24 24" width="24px" fill="#e3e3e3" style="vertical-align: -0.4em"><path d="M0 0h24v24H0V0z" fill="none"/><path d="M12 5.69l5 4.5V18h-2v-6H9v6H7v-7.81l5-4.5M12 3L2 12h3v8h6v-6h2v6h6v-8h3L12 3z"/></svg> 
    ), 
    and <i>power/hang up</i> 
    ( 
        <svg xmlns="http://www.w3.org/2000/svg" height="20px" viewBox="0 0 24 24" width="20px" fill="#e3e3e3" style="vertical-align: -0.4em"><path d="M0 0h24v24H0V0z" fill="none"/><path d="M18.59 10.52c1.05.51 2.04 1.15 2.96 1.91l-1.07 1.07c-.58-.47-1.21-.89-1.88-1.27v-1.71m-13.2 0v1.7c-.65.37-1.28.79-1.87 1.27l-1.07-1.07c.91-.75 1.9-1.38 2.94-1.9M12 7C7.46 7 3.34 8.78.29 11.67c-.18.18-.29.43-.29.71s.11.53.29.7l2.48 2.48c.18.18.43.29.71.29.27 0 .52-.1.7-.28.79-.73 1.68-1.36 2.66-1.85.33-.16.56-.51.56-.9v-3.1C8.85 9.25 10.4 9 12 9s3.15.25 4.59.73v3.1c0 .4.23.74.56.9.98.49 1.88 1.11 2.67 1.85.18.17.43.28.7.28.28 0 .53-.11.71-.29l2.48-2.48c.18-.18.29-.43.29-.71s-.11-.53-.29-.71C20.66 8.78 16.54 7 12 7z"/></svg> 
    )
3. Enter fastboot
4. Disable **vbmeta** by running:
```
fastboot flash --disable-verity --disable verification --slot all vbmeta vbmeta.img
fastboot flash --disable-verity --disable verification --slot all vbmeta_system vbmeta_system.img
fastboot flash --disable-verity --disable verification --slot all vbmeta_vendor vbmeta_vendor.img
```
5. Flash **boot.img** and **vendor_boot.img** (which contains recovery):
```
fastboot flash boot boot.img
fastboot flash vendor_boot vendor_boot.img
```
6. Reboot into recovery by running:
```
fastboot reboot recovery
```
7. In recovery, format the `/data` partition via navigating to `Factory reset` and then pressing `Format data/factory reset`
8. Then navgiate to `Apply update` and press `Apply from ADB`
9. In your terminal, flash the zip via `adb -d sideload /path/to/zip`
10. Reboot the device

<h2 id="Copyright">Copyright</h2>

```
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
```
