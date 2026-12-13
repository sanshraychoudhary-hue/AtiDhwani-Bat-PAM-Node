// =============================================================================
// AtiDhwani Ultrasonic Bat PAM Field Enclosure (OpenSCAD Source - v3.6)
// Author: Sanshray Choudhary (SC26) | Revision: v3.6-SC26 | 2026-12-13
// Co-registered 1:1 to Esperdyne PCB Carrier v3.6 (98.0 x 98.0 mm)
// Transform from KiCad PCB (100..198): X_enc = X_kicad - 149, Y_enc = 149 - Y_kicad
// =============================================================================

$fn = 64;

pcb_w = 98.0;
pcb_l = 98.0;
pcb_thick = 1.6;

wall = 2.5;
floor_t = 2.5;
roof_t = 2.5;

inner_w = 109.0;
inner_l = 109.0;
outer_w = inner_w + wall * 2; // 114.0 mm
outer_l = inner_l + wall * 2; // 114.0 mm

standoff_h = 22.0;
base_h = 35.0;        // Base wall reaches Z=35.0 (above 3.5mm jack Z=33.5 -> all side ports are full enclosed holes!)
lid_interior_h = 9.0;
lid_h = lid_interior_h + roof_t; // 11.5 mm -> Total height 46.5 mm

part_to_render = "assembly"; // "base", "lid", "exploded", or "assembly"

module rounded_box(w, l, h, r=4.5) {
    linear_extrude(height=h)
        offset(r=r) offset(delta=-r)
            square([w, l], center=true);
}

module sc26_canary_recess() {
    translate([-30.5, -2.0, floor_t - 0.15])
        linear_extrude(height=0.35)
            text("SC26", size=3.5, font="Liberation Sans:style=Bold", halign="left", valign="center");
}

module bottom_base() {
    difference() {
        union() {
            // Outer shell minus main cavity
            difference() {
                rounded_box(outer_w, outer_l, base_h, r=4.5);
                translate([0, 0, floor_t])
                    rounded_box(inner_w, inner_l, base_h - floor_t + 2.0, r=2.5);
            }
            // 4x M3 PCB Standoffs (+/-44.0, +/-44.0)
            for (hx = [-44.0, 44.0], hy = [-44.0, 44.0]) {
                translate([hx, hy, floor_t])
                    difference() {
                        cylinder(h=standoff_h, r=3.6);
                        translate([0, 0, 3.0]) cylinder(h=standoff_h + 2.0, r=1.4);
                    }
            }
            // 4x Corner Lid Screw Bosses (+/-52.5, +/-52.5) clear of 98x98 PCB
            for (cx = [-52.5, 52.5], cy = [-52.5, 52.5]) {
                translate([cx, cy, floor_t])
                    difference() {
                        cylinder(h=base_h - floor_t, r=3.4);
                        translate([0, 0, base_h - floor_t - 12.0]) cylinder(h=14.0, r=1.5);
                    }
            }
            // Bay 1 (Left): Dual-18650 5000mAh Cradle (41 x 72 mm at X=-23.5)
            translate([-23.5, 0, floor_t])
                difference() {
                    rounded_box(44.0, 75.0, 8.0, r=2.5);
                    translate([0, 0, -0.1]) rounded_box(41.0, 72.0, 9.0, r=2.0);
                    translate([-20.5, -22.0, 4.0]) cube([8.0, 14.0, 10.0], center=true);
                    translate([0, -15.0, 1.5]) cube([49.0, 5.0, 3.0], center=true);
                    translate([0,  15.0, 1.5]) cube([49.0, 5.0, 3.0], center=true);
                }
            // Bay 2 (Right): WM8782 ADC Cradle (37 x 62 mm at X=+23.5)
            translate([23.5, 0, floor_t])
                difference() {
                    rounded_box(40.0, 65.0, 8.0, r=2.5);
                    translate([0, 0, -0.1]) rounded_box(37.0, 62.0, 9.0, r=2.0);
                    translate([0, -31.0, 4.0]) cube([16.0, 8.0, 10.0], center=true);
                }
        }
        // Left Wall: USB-C (Y=-11.0, Z=27.7) + Panel Toggle (Y=-26.0, Z=13.0)
        translate([-outer_w/2, -11.0, 27.7]) cube([16.0, 11.0, 5.2], center=true);
        translate([-outer_w/2 - 5.0, -26.0, 13.0]) rotate([0, 90, 0]) cylinder(h=16.0, r=3.15);
        // Right Wall: MicroSD 9P Slot (Y=+27.5, Z=28.5) + PCM5102A 3.5mm Jack (Y=+8.0, Z=29.5)
        translate([outer_w/2, 27.5, 28.5]) cube([16.0, 16.0, 4.2], center=true);
        translate([outer_w/2 - 5.0, 8.0, 29.5]) rotate([0, 90, 0]) cylinder(h=16.0, r=4.0);
        // Bottom 1/4"-20 Tripod Bore & SC26 Stealth Recess
        translate([0, 0, -1.0]) cylinder(h=5.0, r=4.0);
        sc26_canary_recess();
    }
}

module top_lid() {
    difference() {
        union() {
            difference() {
                rounded_box(outer_w, outer_l, lid_h, r=4.5);
                translate([0, 0, -1.0])
                    rounded_box(inner_w, inner_l, lid_interior_h + 2.0, r=2.5);
            }
            // Mating Lip outside +/-49.0 PCB perimeter (+/-52.0..+/-54.2)
            translate([0, 0, -2.0])
                difference() {
                    rounded_box(inner_w - 0.6, inner_l - 0.6, 2.0, r=2.2);
                    translate([0, 0, -1.0]) rounded_box(inner_w - 5.0, inner_l - 5.0, 4.0, r=1.8);
                    for (cx = [-52.5, 52.5], cy = [-52.5, 52.5])
                        translate([cx, cy, -1.0]) cylinder(h=6.0, r=3.8);
                }
        }
        // Knowles SPV0142 Horn (-36.5, +45.0)
        translate([-36.5, 45.0, -2.0]) cylinder(h=lid_h + 6.0, r=1.75);
        translate([-36.5, 45.0, lid_h - 2.5]) cylinder(h=3.0, r1=1.75, r2=3.25);
        // Infineon IM70A Horn (-24.2, +45.0)
        translate([-24.2, 45.0, -2.0]) cylinder(h=lid_h + 6.0, r=1.75);
        translate([-24.2, 45.0, lid_h - 2.5]) cylinder(h=3.0, r1=1.75, r2=3.25);
        // TeensyBat Knowles 3P Breakout Horn (+9.0, -31.5)
        translate([9.0, -31.5, -2.0]) cylinder(h=lid_h + 6.0, r=1.75);
        translate([9.0, -31.5, lid_h - 2.5]) cylinder(h=3.0, r1=1.75, r2=3.25);
        // Horizontal 0.91" OLED Window (+25.5, -26.3)
        translate([25.5, -26.3, lid_h/2]) cube([28.0, 10.5, lid_h + 10.0], center=true);
        // EC11 Encoder Shaft (+29.0, -38.0)
        translate([29.0, -38.0, -2.0]) cylinder(h=lid_h + 10.0, r=4.25);
        // 4x Tactile Button Holes (REC, DISP, UP, DOWN)
        for (bx = [-13.75, -3.75, 6.25, 16.25])
            translate([bx, -43.75, -2.0]) cylinder(h=lid_h + 10.0, r=2.6);
        // 4x Corner Countersunk Screw Holes
        for (cx = [-52.5, 52.5], cy = [-52.5, 52.5]) {
            translate([cx, cy, -3.0]) cylinder(h=lid_h + 10.0, r=1.7);
            translate([cx, cy, lid_h - 2.2]) cylinder(h=6.0, r=3.1);
        }
    }
}

module pcb_dummy() {
    color([0.1, 0.35, 0.15, 0.85])
        translate([0, 0, floor_t + standoff_h])
            linear_extrude(height=pcb_thick)
                difference() {
                    square([pcb_w, pcb_l], center=true);
                    for (hx = [-44.0, 44.0], hy = [-44.0, 44.0])
                        translate([hx, hy]) circle(r=1.6);
                }
}

module internal_modules_dummy() {
    cell_dia = 18.5;
    cell_len = 65.0;
    color([0.85, 0.35, 0.1]) {
        for (bx = [-33.0, -14.0])
            translate([bx, 0, floor_t + cell_dia/2 + 0.5])
                rotate([90, 0, 0]) cylinder(h=cell_len, r=cell_dia/2, center=true);
    }
    color([0.1, 0.25, 0.5])
        translate([23.5, 0, floor_t + 0.5])
            cube([35.0, 60.0, 6.0], center=true);
}

if (part_to_render == "base") {
    bottom_base();
} else if (part_to_render == "lid") {
    top_lid();
} else if (part_to_render == "exploded") {
    color("DimGray") bottom_base();
    internal_modules_dummy();
    translate([0, 0, 12.0]) pcb_dummy();
    color("SlateGray", 0.9) translate([0, 0, base_h + 26.0]) top_lid();
} else {
    color("DimGray") bottom_base();
    internal_modules_dummy();
    pcb_dummy();
    color("SlateGray", 0.85) translate([0, 0, base_h]) top_lid();
}
