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

module blob(p, d) translate(p) circle(d = d, $fn = 32);
module stroke(a, b, w) hull() { blob(a, w); blob(b, w); }

// Gevulde trapezium-achtige schouder/romp-silhouet (frontaal, gebogen)
module rider_body_2d() {
    // Schouderblok
    hull() {
        blob([-5.2, 6.0], 2.4);
        blob([ 5.2, 6.0], 2.4);
        blob([-2.4, 3.6], 2.0);
        blob([ 2.4, 3.6], 2.0);
    }
    // Romp naar heup
    hull() {
        blob([-2.2, 3.8], 1.9);
        blob([ 2.2, 3.8], 1.9);
        blob([-1.5, 0.4], 1.7);
        blob([ 1.5, 0.4], 1.7);
        blob([0, -0.2], 1.8);
    }
}

module mtb_front_2d() {
    // Ankers
    helm_c = [0, 8.7];
    bar_y  = 2.35;
    bar_l  = [-8.6, bar_y];
    bar_r  = [ 8.6, bar_y];
    el_l   = [-6.8, 4.2];
    el_r   = [ 6.8, 4.2];
    sh_l   = [-5.0, 5.8];
    sh_r   = [ 5.0, 5.8];
    hip    = [0, 0.0];
    kn_l   = [-4.0, -2.8];
    kn_r   = [ 4.0, -2.8];
    ft_l   = [-2.5, -6.6];
    ft_r   = [ 2.5, -6.6];
    wh_c   = [0, -5.15];

    difference() {
        union() {
            // ===== RIDER =====
            // Helm met volume
            translate(helm_c) scale([1.12, 0.95])
                circle(d = 6.0, $fn = 40);
            // Helmklep / vizier
            hull() {
                blob([-2.1, helm_c[1] - 1.9], 1.3);
                blob([ 2.1, helm_c[1] - 1.9], 1.3);
                blob([0, helm_c[1] - 2.5], 1.1);
            }

            rider_body_2d();

            // Gebogen armen naar breed stuur (duidelijk los van romp)
            stroke(sh_l, el_l, sw);
            stroke(el_l, bar_l, sw);
            stroke(sh_r, el_r, sw);
            stroke(el_r, bar_r, sw);
            blob(el_l, 1.6);
            blob(el_r, 1.6);

            // Knieën + onderbenen naast band
            blob(kn_l, 2.3);
            blob(kn_r, 2.3);
            stroke(hip + [-1.0, 0.2], kn_l, sw);
            stroke(hip + [ 1.0, 0.2], kn_r, sw);
            stroke(kn_l, ft_l, sw);
            stroke(kn_r, ft_r, sw);
            blob(ft_l, 1.35);
            blob(ft_r, 1.35);

            // ===== BIKE =====
            // Breed MTB-stuur + grips
            stroke(bar_l, bar_r, sw_h);
            blob(bar_l, 1.75);
            blob(bar_r, 1.75);
            // Stuurpen
            stroke([0, bar_y], [0, 0.6], sw);

            // Vorkkroon + benen (tot aan naaf; band blijft rond leesbaar)
            stroke([-1.85, 0.85], [1.85, 0.85], sw);
            stroke([-1.85, 0.85], [-1.85, wh_c[1]], sw);
            stroke([ 1.85, 0.85], [ 1.85, wh_c[1]], sw);

            // Voorband (duidelijke ronde ring) + naaf + kruisspaken
            difference() {
                translate(wh_c) circle(d = 6.4, $fn = 52);
                translate(wh_c) circle(d = 3.9, $fn = 44);
            }
            translate(wh_c) {
                circle(d = 1.7, $fn = 24);
                square([3.4, 1.1], center = true);
                square([1.1, 3.4], center = true);
            }
        }

        // Gezicht / helmvenster
        translate([0, helm_c[1] - 0.25])
            circle(d = 2.35, $fn = 28);

        // Lichte oksel-negatieven zodat armen los van romp lezen
        blob([-3.2, 4.5], 1.0);
        blob([ 3.2, 4.5], 1.0);
    }
}

module mtb_relief_2d() {
    intersection() {
        circle(d = diameter - 2 * rim_w - 0.6);
        mtb_front_2d();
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
