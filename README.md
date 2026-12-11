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
2. Enter recovery by holding the following four buttons at once: <i>volume up</i> ( + ), <i>volume down</i> ( - ), <i>home</i> (<svg width="30" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="vertical-align: -0.3em"><path d="M2 11L12 3l10 8h-3v9H5v-9H2z"/></svg>), and <i>power/hang up</i> (<svg width="30" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="vertical-align: -0.3em"><path d="M3 10c3.5-3 14.5-3 18 0l-1.5 2.5-3.5-1V10c-2.5-.5-5.5-.5-8 0v1.5l-3.5 1L3 10z"/><circle cx="12" cy="17.5" r="3.5"/><line x1="12" y1="15.5" x2="12" y2="19.5" /></svg>)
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
