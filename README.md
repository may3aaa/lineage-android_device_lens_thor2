# Android device tree for ALT AT-M140 (thor2)


#### Table of Contents
- [Information](#info)
- [Features](#features)
- [How to Build](#how2build)
- [Device Specifications](#specs)
- [Copyright](#Copyright)

This repository contains an unofficial device tree for Lineage OS 21 for the ALT MIVE Style Folder 2 (AT-M140; codenamed _"thor2"_). 

<h2 id="info">Information</h2>
This is an unofficial device tree for building Lineage OS 21 (Android 14) for the AT-M140. Unfortunately since the source code for the kernel is not publicly available, this build works with a precompiled kernel.

The vendor tree is located at [may3aaa/lineage-android_vendor_lens_thor2](https://github.com/may3aaa/lineage-android_vendor_lens_thor2).

<h2 id="how2build">How to Build</h2>

<h2 id="features">Status Table</h2>

| Aspect            | Working?      |  Notes                                                     |
| :---------------- | :--------:       | :--------------------------------------------------------  |
| Recovery          | ✓ Yes        | Lineage Recovery is bootable and functions as normal       |
| Bootable?         | ✗ No    | Does not boot. Stuck at 'Installing System update'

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

<h2 id="Copyright">Copyright</h2>

```
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
```
