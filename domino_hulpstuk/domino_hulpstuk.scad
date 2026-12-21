// Domino-hulpstuk (kam om domino-stenen recht te zetten)
// Ontworpen voor Bambu Lab X2D (256 x 256 mm bed) -> diagonaal printen.
// Alle tanden (ook de buitenste) zijn gelijk van breedte zodat rijen naadloos aansluiten.
// Alle maten in mm.

height         = 20;   // hoogte
slot_count     = 16;   // aantal uitsparingen (1 per domino)
slot_width     = 8.0;  // nominale breedte uitsparing
slot_depth     = 16.0; // diepte uitsparing = lengte tanden
slot_clearance = 0.0;  // extra speling (totaal, verdeeld over beide zijden). Bv. 0.2 als domino's klemmen
tooth_width    = 8.0;  // breedte van alle tanden (binnen- én buitenste tanden)
spine_depth    = 12;   // dikte rugbalk
tip_chamfer    = 1.0;  // 45° afschuining op voorkant tanden (inloop)
edge_chamfer   = 0.6;  // afschuining onder- en bovenrand (tegen elephant's foot)
chamfer_steps  = 3;    // trapjes van de randafschuining (0.6/3 = 0.2 mm = 1 laag)

sw           = slot_width + slot_clearance;
pitch        = sw + tooth_width;
end_w        = tooth_width;
total_length = slot_count * sw + (slot_count + 1) * tooth_width; // 16*8 + 17*8 = 264 mm
depth        = spine_depth + slot_depth;                         // 28 mm

module profile2d() {
  difference() {
    square([total_length, depth]);
    for (i=[0:slot_count-1]) {
      x = end_w + i*pitch;
      // uitsparing + inloop-afschuining op de tandpunten
      translate([x, spine_depth]) square([sw, slot_depth+1]);
      translate([x, depth]) polygon([[-tip_chamfer,0.01],[0,-tip_chamfer],[sw,-tip_chamfer],[sw+tip_chamfer,0.01]]);
    }
    // buitenhoeken van eindtanden
    translate([0,depth]) polygon([[-0.01,0.01],[-0.01,-tip_chamfer],[tip_chamfer,0.01]]);
    translate([total_length,depth]) polygon([[0.01,0.01],[0.01,-tip_chamfer],[-tip_chamfer,0.01]]);
  }
}

module comb() {
  st = edge_chamfer/chamfer_steps;
  union() {
    for (k=[0:chamfer_steps-1]) {
      inset = edge_chamfer - k*st;
      translate([0,0,k*st]) linear_extrude(st) offset(delta=-inset) profile2d();
      translate([0,0,height-(k+1)*st]) linear_extrude(st) offset(delta=-inset) profile2d();
    }
    translate([0,0,edge_chamfer-0.01]) linear_extrude(height-2*edge_chamfer+0.02) profile2d();
  }
}

comb();
