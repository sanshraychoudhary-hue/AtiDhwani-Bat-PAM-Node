# 3D Enclosure Mechanical Integration Guide — AtiDhwani Bat PAM Node (Revision v3.4)

The AtiDhwani carrier motherboard (**Revision v3.4**) measures strictly **98.0 mm × 98.0 mm** and has been co-registered 1:1 into a field-deployable, watertight 3D-printed dual-bay enclosure featuring an integrated **1S2P 5000 mAh battery bay (Bay 1)**, **WM8782 ADC basement bay (Bay 2)**, panel-mount toggle switch port, and vertical top-lid acoustic horn apertures aligned to bottom-port `B.Cu` MEMS microphones.

Ready-to-print watertight binary STL files and parametric OpenSCAD source are provided in [`hardware/enclosure/`](../hardware/enclosure/):
* `AtiDhwani_Enclosure_Bottom_Base_v3.4.stl` (Dual-bay base shell `114.0 x 114.0 x 35.0 mm` with `22.0 mm` M3 standoffs, `(±52.5, ±52.5)` clear corner bosses, enclosed side ports, and `1/4"-20` tripod bore)
* `AtiDhwani_Enclosure_Top_Lid_v3.4.stl` (Top lid `114.0 x 114.0 x 11.5 mm` with conical ultrasonic horns, horizontal `0.91"` OLED window, EC11 shaft bore, and `10 mm`-pitch button holes)
* `AtiDhwani_Enclosure_v3.4.scad` (Fully parametric OpenSCAD source)

---

## Visual Previews

| Bottom Base Dual-Bay Annotated | Top Lid Co-Registered Cutouts |
| :---: | :---: |
| ![Base Annotated](../assets/renders/enclosure_v3_4_base_annotated.png) | ![Lid Annotated](../assets/renders/enclosure_v3_4_lid_annotated.png) |

| Exploded 3-Tier Hardware Stack |
| :---: |
| ![Exploded Stack](../assets/renders/enclosure_v3_4_exploded_render.png) |

---

## 1. Enclosure Shell Specifications

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Outer Dimensions** | **114.0 mm × 114.0 mm × 46.5 mm** | Handheld weather-resistant field form factor |
| **Inner Cavity** | $109.0\text{ mm} \times 109.0\text{ mm}$ ($5.5\text{ mm}$ margin around 98×98 PCB) | Corner lid bosses at `(±52.5, ±52.5)` completely clear PCB & standoffs |
| **Wall / Floor / Roof** | $2.5\text{ mm}$ (Base height `35.0 mm` + Lid `11.5 mm`) | Side cutouts (`Z = 27.7..29.5 mm`) sit 100% enclosed below lid seam |
| **Battery Bay (Bay 1)** | $41.0\text{ mm} \times 72.0\text{ mm}$ at `X = -23.5 mm` | Fits 2×18650 parallel pack (`cell_dia = 18.5 mm`) |
| **WM8782 Bay (Bay 2)** | $37.0\text{ mm} \times 62.0\text{ mm}$ at `X = +23.5 mm` | Houses Wolfson WM8782 Master ADC with top ribbon notch |
| **PCB Standoff Height** | **22.0 mm** from base floor (`Z_pcb_top = 26.1 mm`) | Clears dual-18650 pack and through-hole pins |
| **Fasteners & Tripod** | 4× M3 lid screws + 4× M3 PCB screws + `1/4"-20` tripod bore | Standard brass inserts or M3 self-tapping hardware |

---

## 2. PCB Mounting Standoffs (Base Shell)

* **Mounting Pattern:** 4× M3 standoffs on a symmetrical **88.0 mm × 88.0 mm** grid (`(±44.0 mm, ±44.0 mm)`), matching `H1..H4` on the 98×98 mm PCB.
* **Transform from KiCad PCB `(100..198)`:** `X_enc = X_kicad - 149.0`, `Y_enc = 149.0 - Y_kicad`.

---

## 3. Left Wall Port Cutouts (Power Bay — `-X = -57.0 mm`)

| Control / Port | Subsystem | Position (`Y_enc, Z`) | Cutout Dimensions | Purpose |
| :--- | :--- | :---: | :---: | :--- |
| **Panel Toggle Switch** | Power Switch (`SW_PWR`) | `Y = -26.0 mm, Z = 13.0 mm` | `6.3 mm` diameter circular bore | Standard MTS-102/103 miniature toggle |
| **USB-C Charging Slot** | `J_TP4056` | `Y = -11.0 mm, Z = 27.7 mm` | `11.0 mm × 5.2 mm` rectangular slot | USB-C 5V 1A Li-Ion charging port |

---

## 4. Right Wall Port Cutouts (Peripherals — `+X = +57.0 mm`)

| Port | Subsystem | Position (`Y_enc, Z`) | Cutout Dimensions | Purpose |
| :--- | :--- | :---: | :---: | :--- |
| **MicroSD Card Slot** | `J_SPI1` (9-Pin 3.3V) | `Y = +27.5 mm, Z = 28.5 mm` | `16.0 mm × 4.2 mm` slot | Push-push MicroSD insertion without opening case |
| **3.5mm Headphone Jack** | `J_DAC1/J_DAC2` (PCM5102A) | `Y = +2.0 mm, Z = 29.5 mm` | `8.0 mm` diameter circular hole | Real-time heterodyne ultrasonic listening |

---

## 5. Top Lid Cutouts & Acoustic Horns (`Z_roof = 35.0..46.5 mm`)

1. **Dual Ultrasonic Acoustic Horn Apertures (`B.Cu` Bottom-Port Alignment):**
   * **Knowles SPV0142LR5H-1 Horn:** `(-36.5 mm, +45.0 mm)` (`3.5 mm` throat flaring to `6.5 mm` outer cone, directly over `0.50 mm` PCB port).
   * **Infineon IM70A135V01 Horn:** `(-24.2 mm, +45.0 mm)` (`3.5 mm` throat flaring to `6.5 mm` outer cone, directly over `0.50 mm` PCB port).
2. **0.91" OLED Display Viewing Window (Horizontal):**
   * Centered at `(+25.5 mm, -26.3 mm)`, size `28.0 mm × 10.5 mm`.
3. **EC11 Rotary Tuning Knob Shaft Port:**
   * Centered at `(+29.0 mm, -38.0 mm)`, `8.5 mm` diameter opening (`r = 4.25 mm`).
4. **4× Tactile Navigation Button Ports (`Y_enc = -43.75 mm`, `10.0 mm` pitch):**
   * `SW1` (REC): `X = -13.75 mm` (`5.2 mm` dia)
   * `SW2` (DISP): `X = -3.75 mm` (`5.2 mm` dia)
   * `SW3` (UP): `X = +6.25 mm` (`5.2 mm` dia)
   * `SW4` (DOWN): `X = +16.25 mm` (`5.2 mm` dia)

---

## 6. 3D Printing Recommendations

* **Recommended Filament:** PETG, ABS, or ASA (PLA is fine for prototyping, but PETG/ASA offers superior UV and heat resistance in direct sunlight field conditions).
* **Layer Height:** $0.20\text{ mm}$ standard ($0.16\text{ mm}$ for fine acoustic horn resolution).
* **Infill:** $25\% - 35\%$ Gyroid or Grid for rigidity.
* **Wall Count:** 4 perimeters (1.6 mm shell thickness) ensures water-resistance and solid screw threads.
* **Print Orientation:**
  * **Base Shell:** Print upright with the bottom face flat on the build plate (zero supports needed for standoffs; gentle tree supports recommended for wall cutouts).
  * **Top Lid:** Print upside down (exterior top face flat on the build plate) for smooth surface finish and support-free printing.
