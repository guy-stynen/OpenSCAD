// ============================================================================
//  Sleutelhanger — modern rond medaillon met frontale mountainbiker
//  Ontwerp voor Guy Stynen · FlashForge Adventurer 4 · PLA · 0.4 mm nozzle
//  Ronde medaille 32 mm, totale hoogte 39.5 mm, max. dikte 4 mm.
//  Verhoogde frontale MTB-icoon + subtiele rand (0.8 mm) op platte basis (3.2 mm).
//  Printoriëntatie: plat op de achterkant, geen support.
//  Tip: pauzeer op 3.2 mm en wissel filamentkleur voor contrast op icoon/rand.
// ============================================================================

/* [Afmetingen] */
diameter        = 32;
base_h          = 3.2;
relief_h        = 0.8;
rim_w           = 1.5;
chamfer         = 0.45;

/* [Sleutelring-oog] */
hole_d          = 4.8;
eye_wall        = 2.6;
eye_cy          = 18.5;

/* [Frontale MTB-icoon — minimale features ~0.9+ mm] */
sw              = 1.15;
sw_h            = 1.45;

/* [Kwaliteit] */
$fn = 96;

eye_outer_d = hole_d + 2 * eye_wall;
total_h     = base_h + relief_h;

module body_2d() {
    hull() {
        circle(d = diameter);
        translate([0, eye_cy]) circle(d = eye_outer_d);
    }
}

module rim_2d() {
    difference() {
        circle(d = diameter - 0.02);
        circle(d = diameter - 2 * rim_w);
    }
}

include <rider_v5.scad>
module mtb_relief_2d() intersection(){ mtb_icon_2d(); circle(d=diameter-2*rim_w-1.2); }

module eye_cap_2d() {
    intersection() {
        translate([0, eye_cy]) circle(d = eye_outer_d);
        translate([-eye_outer_d, diameter / 2 - 0.4])
            square([eye_outer_d * 2, eye_outer_d + 5]);
    }
}

module top_chamfer() {
    translate([0, 0, total_h - chamfer])
        rotate_extrude($fn = $fn)
            translate([diameter / 2 - chamfer, 0])
                polygon([
                    [chamfer, chamfer + 0.05],
                    [chamfer + 0.05, chamfer + 0.05],
                    [chamfer + 0.05, -0.05]
                ]);
}

module sleutelhanger_kr() {
    difference() {
        union() {
            color("SteelBlue")
                linear_extrude(height = base_h, convexity = 4)
                    body_2d();
            color("LightSteelBlue")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 4)
                        rim_2d();
            color("WhiteSmoke")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 16)
                        mtb_relief_2d();
            color("SteelBlue")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 4)
                        eye_cap_2d();
        }
        translate([0, eye_cy, -0.2])
            cylinder(d = hole_d, h = total_h + 0.5, $fn = 48);
        top_chamfer();
    }
}

sleutelhanger_kr();
