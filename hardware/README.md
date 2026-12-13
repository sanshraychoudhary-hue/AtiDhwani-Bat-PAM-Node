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
  * Precision 1:2 battery voltage divider (`100 kΩ / 100 kΩ ± 1%`) with a `100 nF` ceramic filter (`C_FILT`) feeding `GPIO2` (`IO2`, ADC1), tapped after `SW_PWR` (`V_BATT_SW`) for `0 µA` off-state drain.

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

## 4. Fabrication Guide (Revision v3.6 All-Verified)

To order boards from JLCPCB, PCBWay, Robu, or any standard PCB manufacturer:
1. Download the pre-built zip file:
   `hardware/gerbers/Esperdyne_Motherboard_v3.6_Gerbers.zip`
2. Upload the `.zip` archive to your fabricator's online instant quote tool (includes all 9 Gerber layers + `Esperdyne_Motherboard-PTH.drl` + `Esperdyne_Motherboard-NPTH.drl` Excellon drill files in unambiguous `METRIC 3:3 keep-zeros` format).
3. Select standard options:
   * **Base Material:** FR-4 (TG 130-140)
   * **Dimensions:** 98.0 mm × 98.0 mm (qualifies for budget <= 100 mm special pricing)
   * **Layers:** 2
   * **Thickness:** 1.6 mm
   * **Copper Weight:** 1 oz
   * **Surface Finish:** ENIG-RoHS (recommended for flat LGA MEMS soldering) or HASL
   * **Edge Plating:** No
   * **Via Covering:** Tented
   * **Silkscreen:** White
4. KiCad 10 CLI report status (`v3.6`): **0 ERC Violations, 0 DRC Violations, 0 Unconnected Items, 0 Schematic Parity Issues, 0 Courtyard Overlaps**.
5. **TeensyBat Knowles `SPU0410LR5H-QB` 3-Pin Plug-In Female Socket (`J_MIC_KNW_HDR`):**
   * `1×03` (`2.54 mm`) vertical **female socket** (`PinSocket_1x03_P2.54mm_Vertical`) at `X = 134.5 mm, Y = 182.5 mm` (`rot = 90`, `GND | MIC1_OUT | +2.8V`, silkscreen `KNW: G-O-2V8`), stacked **equidistantly (`5.0 mm` pitch)** directly underneath `PRE: L-G-R` (`Y = 172.5`) and `MIC: L-G-R` (`Y = 177.5`) for jumper-wire connection to an external TeensyBat breakout mounted parallel to the PCB (leave bare bottom SMD `MIC_KNW` & `C_KNW` DNP when using `J_MIC_KNW_HDR`).
6. **Verified Drill & Via Totals (`v3.6` Final):** `417` PTH hits + `8` NPTH hits (`METRIC` 3:3 `keep` zeros), `242` total vias (`215` GND stitched + `27` power/analog/signal), `MIC_KNW` Pin 4 `B.Cu` ground-pour keepout (`Zone 5`) verified clear.
7. **Enclosure Assembly Caveat:** Flush / low-profile soldering (not tall `8.5 mm` female `PinSocket`s) is required on `J_TP4056`, `J_SPI1` (MicroSD), and `J_DAC1/2` (PCM5102A) so ports clear/align with the Base wall cutouts (`Z = 27.7–29.5 mm`) on `22.0 mm` standoffs. Use long-stem switches/plunger caps for `SW1–SW4`, panel-mount `EC11` & `SW_PWR` via leads, and set `WM8782` MCLK jumper (Pins 7–8) + DIP switches (`Master`, `24-bit`).

---

## 5. SMD Passive Assembly Guide (Mandatory vs. Optional / DNP)

All resistors and capacitors on the carrier use `0805` SMD footprints.

### Mandatory (Do NOT Leave Unpopulated)
* **`C_KNW` (`2.2 uF`) & `C_INF` (`2.2 uF`):** Series AC-coupling caps between MEMS mic outputs and `MOD_AD828`. *If omitted, no audio reaches the preamp.*
* **`R_PRE_FILT` (`10 Ω`):** Series power feed (`VBUS -> +5V_PRE`). *If omitted, `MOD_AD828` gets zero power.*
* **`C1` (`1 uF`), `C2` (`2.2 uF`), `C_KNW_VDD` (`100 nF`), `C_INF_VDD` (`100 nF`):** Stabilization & decoupling for `U4` (`AP2127K-2.8` 2.8 V LDO).
* **`C_PRE_1` (`100 nF`), `C_PRE_2` (`10 uF`):** RC supply filtering on `+5V_PRE`.
* **`R_DIV1` & `R_DIV2` (`100 kΩ 1%` each):** Required if reading battery voltage on `IO2`.
* **`R_LED` (`1 kΩ`):** Series current limiter for power LED `D1`.

### Optional / DNP Allowed (Still Works Without Them)
* **OLED (`C_OLED_3V3` `100 nF`, `R_I2C_SDA` `4.7 kΩ`, `R_I2C_SCL` `4.7 kΩ`):** Commercial `0.91" SSD1306` breakout boards usually include onboard pull-ups and decoupling; these pads are fallback/DNP-safe.
* **EC11 Encoder (`R_ENC_CLK/DT/SW` `3x 10 kΩ`, `C_ENC_1/2/3` `3x 10 nF`):** Optional when using ESP32-S3 internal pull-ups + software debounce; solder for cleaner hardware RC debouncing.
* **MicroSD Pull-Ups (`R_SD_CS`, `R_SD_MISO` `10 kΩ`) & Extra Parallel Bypass Caps (`C_ESP_*`, `C_SD_*`, `C_ADC_PWR`, `C_DAC_3V3`, `C_BST_*`, `C_USB_IN`, `C_FILT`):** Recommended for lower ultrasonic noise floor, but optional for basic bring-up.
