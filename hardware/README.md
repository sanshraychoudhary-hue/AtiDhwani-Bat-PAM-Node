# AtiDhwani Bat PAM Motherboard Hardware (Revision v3.4 — Verified Production Release)

Welcome to the hardware repository for the **AtiDhwani Bat PAM Node Carrier Motherboard (Revision v3.4)**. This carrier board integrates all ultrasonic acoustic front-ends, high-speed digital audio converters, power management, storage, and user interface modules onto a single 2-layer PCB designed and verified in KiCad 10 (`430` copper segments, `250` vias including `220` stitched GND vias, `63` components, `0` ERC violations, `0` DRC violations, `0` unconnected items, `0` schematic parity issues, and `0` `.kicad_dru` rule waivers).

Revision v3.4 keeps the sub-100 mm **98.0 mm × 98.0 mm** outline and **9-pin 3.3V MicroSD (`J_SPI1`)**, while resolving RF antenna keepouts (`F.Cu`+`B.Cu`), bottom-port `B.Cu` MEMS acoustics (`SPV0142LR5H-1` & `IM70A135V01`), un-mirrored `AD828` preamp geometry + RC power filtering (`+5V_PRE`), isolated TP4056 `USB_5V_IN`/`BATT_NEG` battery protection, `0.80 mm` high-current power traces, `0.30 mm` analog traces, `100 nF` battery ADC filtering, and stitched solid `GND` copper pours.

---

## 1. PCB Specifications

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Dimensions** | **98.0 mm × 98.0 mm** (3.86" × 3.86") | Strictly under 100mm for manufacturer budget tiers |
| **Layer Count** | 2 Layers (`F.Cu` & `B.Cu`) | Solid stitched `GND` copper planes on both layers |
| **Routing & Validation** | **0 ERC / 0 DRC / 0 Parity / 0 Waivers** | `430` tracks, `250` vias (`220` stitched GND vias) |
| **Board Thickness** | 1.6 mm standard FR-4 | High mechanical rigidity for field deployment |
| **Copper Weight** | 1 oz / 35 µm outer layers | `0.80 mm` Power / `0.30 mm` Analog / `0.25 mm` Digital |
| **Surface Finish** | ENIG recommended (or Lead-Free HASL) | ENIG recommended for bottom-port MEMS acoustic rings |
| **Minimum Trace/Space** | 0.25 mm / 0.22 mm | Standard JLCPCB / PCBWay capability |
| **Minimum Drill** | 0.3 mm (via) / 0.5 mm (NPTH mic port) | Fabricator compliant |
| **Solder Mask / Silk** | Dark Green / White | Clear module & pin labels (`>= 0.8 mm` silk height) |
| **Mounting Holes** | 4 × M3 (3.2 mm drill, 6.0 mm clearance) | Board corners `(105, 105)` to `(193, 193)` |

---

## 2. Directory Structure

```text
hardware/
├── kicad/                               # Native KiCad 10 project files
│   ├── Esperdyne_Motherboard.kicad_pro  # KiCad Project File
│   ├── Esperdyne_Motherboard.kicad_sch  # Complete Hierarchical Schematic
│   ├── Esperdyne_Motherboard.kicad_pcb  # Fully Routed PCB Layout (389 tracks, 14 vias)
│   ├── Esperdyne_Motherboard.kicad_dru  # KiCad Design Rules
│   ├── Esperdyne_Motherboard.kicad_prl  # Project Local Settings
│   ├── sym-lib-table                    # Symbol Library Table
│   └── fp-lib-table                     # Footprint Library Table
├── gerbers/                             # Production fabrication outputs
│   ├── Esperdyne_Motherboard_v3.3_Compact_Gerbers.zip # Ready-to-upload JLCPCB/PCBWay Zip
│   ├── *.gbr                            # Standard Gerber layer extensions
│   └── *.drl                            # Drill files (Excellon NC format)
├── schematic/                           # Production schematics & prints
│   ├── Esperdyne_Schematic_v3.3.pdf     # Vector PDF schematic with pinout callouts
│   └── schematic_render_v3.3.png        # High-res graphical schematic overview
└── bom/                                 # Bill of Materials
    ├── BOM.md                           # Human-readable markdown BOM with component suppliers
    └── BOM.csv                          # CSV export for automated purchasing / distributor cart import
```

---

## 3. Subsystem Breakdown

### Acoustic Bay (Left Side)
* **MEMS Transducers (`U2`, `U3`):**
  * Knowles SPV0142LR5H-1 wideband acoustic sensor ($10\text{ kHz} - 80+\text{ kHz}$).
  * Infineon IM70A135 ultra-high SNR ($70\text{ dB(A)}$) low-distortion sensor.
* **Acoustic LDO Regulator (`U4`):**
  * AP2127K-2.8V ultra-low-noise linear regulator isolated from digital switching ripple.
* **AD828 Operational Amplifier Preamp Sockets (`MOD_AD828`):**
  * Dedicated female header sockets matching standard AD828 dual-channel preamp modules ($33\text{ mm} \times 26.15\text{ mm}$):
    * Audio In (3-pin): `MIC1_OUT`, `GND`, `MIC2_OUT`.
    * Audio Out (3-pin): `PREAMP_OUT_L`, `GND`, `PREAMP_OUT_R`.
    * Power (2-pin): `VBUS` (+5.0V regulated), `GND`.
  * Provides selectable 20–30 dB gain stage for capturing faint ultrasonic bat calls at long distances outdoors.
* **Under-ESP32 & Bottom Bay-2 Audio Interconnect Console:**
  * `J_ADC1`: 1×06 90° right-angle header **mounted on `B.Cu` (`X = 155.0..167.7, Y = 172.0 mm`)** pointing directly over Bay 2 (`WM8782`), clearing both the ESP32-S3 DevKit overhang on top and Bay 1 18650 cells underneath.
  * `J_PREAMP_OUT`: 1×03 female header breaking out amplified L/R signals on `F.Cu`.
  * `J_MIC_OUT`: 1×03 female header breaking out direct AC-coupled microphone signals on `F.Cu`.
  * Allows instantaneous jumper selection between direct mic feed (Stage 1) and preamp boost (Stage 2).

### Audio Conversion & Processing
* **32-Bit Stereo DAC Socket (`J_DAC1` & `J_DAC2`):**
  * Dual-header socket configuration matching the purple PCM5102A breakout overhanging the right perimeter:
    * `J_DAC1`: 1×06 horizontal female header along the bottom edge (`rot = 90`).
    * `J_DAC2`: 1×09 vertical female header along the left edge (`rot = 180`).
    * Hardware configuration jumpers: `H1L=GND` (FLT), `H2L=GND` (DEMP), `H3L=3.3V` (XSMT soft un-mute), `H4L=GND` (FMT standard I2S).
    * Integrated 3.5mm stereo headphone jack oriented outwards across the right PCB edge.
* **Microcontroller Sockets (`J_ESP_L1`, `J_ESP_R1`):**
  * Dual 1×22 2.54mm female sockets accepting the ESP32-S3 DevKitC-1 (N16R8 / N8R8).
  * Accompanied by duplicate 1×22 breakout headers (`J_ESP_L2`, `J_ESP_R2`) for full oscilloscope and logic analyzer probing.

### Power & Telemetry Bay (Lower Left)
* **TP4056 Li-Ion Charger Socket (`J_TP4056_IN` & `J_TP4056_OUT`):**
  * 4-pin corner-stand layout for plug-in TP4056 USB-C charging module.
* **XL3608 5V Step-Up Boost Socket (`J_BOOST_IN` & `J_BOOST_OUT`):**
  * 4-pin rectangular header layout supporting the micro boost module.
* **Power Control & Battery In:**
  * `J_BAT_IN`: 2-pin JST-PH / 2.54mm header for 3.7V 18650/LiPo cell.
  * `SW_PWR1`: 1×03 SPDT slide switch for hard power disconnection.
  * Precision 1:2 battery voltage divider ($100\text{ k}\Omega / 100\text{ k}\Omega \pm 1\%$) with a $2.2\text{ nF}$ ceramic filter feeding GPIO2 ADC1.

### User Interface & Storage Bay (Right Side Overhang)
* **MicroSD Push-Push Socket (`J_SD1`):**
  * 1×09 female socket oriented with the card insertion slot facing outwards past the right PCB edge.
* **0.91" I2C OLED Display Socket (`J_OLED1`):**
  * 1×04 vertical socket holding the screen on the right board boundary.
* **EC11 Rotary Encoder (`SW_ENC1`):**
  * 5-pin footprint with integrated push-to-click button for rapid heterodyne tuning and menu navigation.
* **Field Buttons (`SW1` - `SW4`):**
  * Four tactile 6×6 mm momentary switches for Record, Display Mode, Frequency UP, and Frequency DOWN.

---

## 4. Fabrication Guide

To order boards from JLCPCB, PCBWay, or any standard PCB manufacturer:
1. Download the pre-built zip file:
   `hardware/gerbers/Esperdyne_Motherboard_v3.3_Compact_Gerbers.zip`
2. Upload the `.zip` archive to your fabricator's online instant quote tool.
3. Select standard options:
   * **Base Material:** FR-4 (TG 130-140)
   * **Dimensions:** 98.0 mm × 98.0 mm (qualifies for budget $\le 100\text{ mm}$ special pricing)
   * **Layers:** 2
   * **Thickness:** 1.6 mm
   * **Copper Weight:** 1 oz
   * **Surface Finish:** Lead-Free HASL (or ENIG for easier MEMS soldering)
   * **Solder Mask:** Green (or your preferred color)
   * **Silkscreen:** White
4. KiCad Design Rule Check (DRC) report status: **0 Unconnected Pads, 0 Clearance Errors, 0 Hole Clearance Errors, 0 Courtyard Overlaps**.
