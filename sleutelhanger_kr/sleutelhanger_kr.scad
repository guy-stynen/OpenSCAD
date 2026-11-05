// ============================================================================
//  Sleutelhanger KR — modern rond medaillon
//  Ontwerp voor Guy Stynen · FlashForge Adventurer 4 · PLA · 0.4 mm nozzle
//  Ronde medaille 32 mm, totale hoogte 39.5 mm, max. dikte 4 mm.
//  Verhoogde letters KR + subtiele rand (0.8 mm) op platte basis (3.2 mm).
//  Printoriëntatie: plat op de achterkant, geen support.
//  Tip: pauzeer op 3.2 mm en wissel filamentkleur voor contrast op letters/rand.
//  Lettertype: Archivo Black (geïnstalleerd op dit systeem).
// ============================================================================

/* [Afmetingen] */
diameter        = 32;     // medaillon diameter (mm)
base_h          = 3.2;    // platte basis (mm)
relief_h        = 0.8;    // hoogte letters + rand (mm)
rim_w           = 1.5;    // breedte verhoogde rand (mm)
chamfer         = 0.45;   // lichte afschuining buitenrand top (mm)

/* [Sleutelring-oog] */
hole_d          = 4.8;    // gat voor sleutelring (mm)
eye_wall        = 2.6;    // minimale wand rond gat (mm)
eye_cy          = 18.5;   // Y-centrum van het oog t.o.v. medailloncentrum

/* [Letters KR] */
letter_size     = 14;     // text size (mm)
letter_font     = "Archivo Black:style=Regular";
letter_y        = -0.2;   // verticale fine-tune
k_x             = -6.6;   // centrum K
r_x             =  6.4;   // centrum R
// Archivo Black bij size 14: stokbreedte ruim > 0.8 mm (veilig voor 0.4 mm nozzle)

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

module letters_2d() {
    // Clip binnen de binnenrand (marge t.o.v. rim)
    intersection() {
        circle(d = diameter - 2 * rim_w - 0.9);
        translate([0, letter_y]) {
            translate([k_x, 0])
                text("K", size = letter_size, font = letter_font,
                     halign = "center", valign = "center");
            translate([r_x, 0])
                text("R", size = letter_size, font = letter_font,
                     halign = "center", valign = "center");
        }
    }
}

module eye_cap_2d() {
    // Oog tot volle dikte houden (comfort + stevigheid), zonder de medaillon te bedekken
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

            // Verhoogde letters KR
            color("WhiteSmoke")
                translate([0, 0, base_h])
                    linear_extrude(height = relief_h, convexity = 10)
                        letters_2d();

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
