// ============================================================================
//  Sleutelhanger — modern rond medaillon met fietstandwiel
//  Ontwerp voor Guy Stynen · FlashForge Adventurer 4 · PLA · 0.4 mm nozzle
//  Ronde medaille 32 mm, totale hoogte 39.5 mm, max. dikte 4 mm.
//  Verhoogd fietstandwiel (kettingblad) + subtiele rand (0.8 mm) op platte basis (3.2 mm).
//  Printoriëntatie: plat op de achterkant, geen support.
//  Tip: pauzeer op 3.2 mm en wissel filamentkleur voor contrast op tandwiel/rand.
// ============================================================================

/* [Afmetingen] */
diameter        = 32;     // medaillon diameter (mm)
base_h          = 3.2;    // platte basis (mm)
relief_h        = 0.8;    // hoogte tandwiel + rand (mm)
rim_w           = 1.5;    // breedte verhoogde rand (mm)
chamfer         = 0.45;   // lichte afschuining buitenrand top (mm)

/* [Sleutelring-oog] */
hole_d          = 4.8;    // gat voor sleutelring (mm)
eye_wall        = 2.6;    // minimale wand rond gat (mm)
eye_cy          = 18.5;   // Y-centrum van het oog t.o.v. medailloncentrum

/* [Fietstandwiel / kettingblad] */
cr_tip_r        = 11.6;   // straal tot tandpunten (mm)
cr_tooth_h      = 1.35;   // tandhoogte (mm)
cr_teeth        = 20;     // aantal tanden (herkenbaar kettingblad)
cr_ring_w       = 2.1;    // radiale breedte van de tandring (mm)
cr_arms         = 5;      // spaken / spider-armen
cr_arm_w        = 1.9;    // breedte arm in het midden (mm) — >= 0.8
cr_hub_or       = 3.9;    // buitenstraal naaf (mm)
cr_hub_ir       = 1.55;   // grafisch asgat in relief (mm); niet doorheen de sleutelhanger
cr_arm_offset   = 18;     // rotatieoffset armen t.o.v. tanden (deg)

/* [Kwaliteit] */
$fn = 96;

eye_outer_d = hole_d + 2 * eye_wall;
total_h     = base_h + relief_h;

cr_root_r   = cr_tip_r - cr_tooth_h;
cr_inner_r  = cr_root_r - cr_ring_w;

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

// Afgeronde kettingblad-tand (moderne look, printvriendelijk)
module chainring_tooth_2d() {
    tip_w   = 0.95;   // half-breedte nabij tip vóór afronding
    base_w  = 1.55;   // half-breedte aan de wortel
    hull() {
        translate([cr_root_r - 0.15, 0])
            square([0.3, 2 * base_w], center = true);
        translate([cr_tip_r - 0.45,  tip_w * 0.35])
            circle(d = 0.85, $fn = 20);
        translate([cr_tip_r - 0.45, -tip_w * 0.35])
            circle(d = 0.85, $fn = 20);
        translate([cr_tip_r - 0.15, 0])
            circle(d = 0.7, $fn = 20);
    }
}

module chainring_arms_2d() {
    for (i = [0 : cr_arms - 1])
        rotate(i * 360 / cr_arms + cr_arm_offset)
            hull() {
                translate([cr_hub_or * 0.35, 0])
                    circle(d = cr_arm_w, $fn = 28);
                // iets bredere aansluiting op de ring (spider-flens)
                translate([cr_inner_r - 0.05, 0])
                    circle(d = cr_arm_w + 0.45, $fn = 28);
            }
}

// Herkenbaar fietstandwiel: getande ring + 5 armen + naaf met asgat-grafiek
module chainring_2d() {
    difference() {
        union() {
            // Getande buitenring (hol vanbinnen → armen zichtbaar)
            difference() {
                union() {
                    circle(r = cr_root_r, $fn = 96);
                    for (i = [0 : cr_teeth - 1])
                        rotate(i * 360 / cr_teeth)
                            chainring_tooth_2d();
                }
                circle(r = cr_inner_r, $fn = 72);
            }
            // Vijf spider-armen
            chainring_arms_2d();
            // Centrale naaf
            circle(r = cr_hub_or, $fn = 48);
        }
        // Grafisch asgat (alleen relief; basis blijft dicht)
        circle(r = cr_hub_ir, $fn = 36);
    }
}

module chainring_relief_2d() {
    // Binnen de medaillon-rand houden
    intersection() {
        circle(d = diameter - 2 * rim_w - 0.7);
        chainring_2d();
    }
}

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
            // Basis + oog
            color("SteelBlue")
                linear_extrude(height = base_h, convexity = 4)
                    body_2d();

            // Verhoogde rand
            color("LightSteelBlue")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 4)
                        rim_2d();

            // Verhoogd fietstandwiel
            color("WhiteSmoke")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 12)
                        chainring_relief_2d();

            // Oog-top op volle dikte
            color("SteelBlue")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 4)
                        eye_cap_2d();
        }

        // Sleutelringgat
        translate([0, eye_cy, -0.2])
            cylinder(d = hole_d, h = total_h + 0.5, $fn = 48);

        // Subtiele top-chamfer medaillon
        top_chamfer();
    }
}

sleutelhanger_kr();
