// Prueft die Seite der Waben-Haut (eine Schicht) im eingebauten Zustand.
// Eine 0,2 mm duenne Platte direkt an der Innen- bzw. Aussenseite (im Wabenbereich) wird mit dem
// eingebauten Teil geschnitten: Haut-Seite = volle Platte, offene Seite = nur Stege (deutlich weniger).
//   openscad --render -D teil="box_left" -D seite="in" -o out.stl skin_side.scad
no_output = 1;
include <../organizer.scad>

w_t   = 0.2;
teil  = "box_left";     // box_left, box_right, drawer_left, drawer_right, plate, drawer_floor, box_back, drawer_back
seite = "in";           // in = Innenseite (bzw. oben), out = Aussenseite (bzw. unten)

// huebsche 60 x 60 (bzw. 60 x 40) mm Probe im Wabenbereich, 3 mm hinter dem Wabenrand
if (teil == "box_left" || teil == "box_right") {
  // Schubladen-Kasten, Ebene 0: linke Wand x = rim_w..rim_w + wall, rechte Wand x = base_w - rim_w - wall..base_w - rim_w
  x = teil == "box_left" ? (seite == "in" ? rim_w + wall - w_t : rim_w)
                         : (seite == "in" ? base_w - rim_w - wall : base_w - rim_w - w_t);
  intersection() {
    box_walls(walls_z(0), false);
    translate([x, rim_w + hex_border + 3, walls_z(0) + hex_border + 3]) cube([w_t, 60, 60]);
  }
} else if (teil == "drawer_left" || teil == "drawer_right") {
  // Schublade im Zusammenbau: linke Wand x = dx0..dx0 + dwt, rechte Wand x = dx0 + body_w - dwt..dx0 + body_w
  x = teil == "drawer_left" ? (seite == "in" ? dx0 + dwt - w_t : dx0)
                            : (seite == "in" ? dx0 + body_w - dwt : dx0 + body_w - w_t);
  intersection() {
    union() { drawer_left_placed(); drawer_right_placed(); }
    translate([x, d_front + hex_border + 3, dz0 + lift + hex_border + 3]) cube([w_t, 60, 40]);
  }
} else if (teil == "plate") {
  // Bodenplatte: oben = Innenseite (geschlossene Haut), unten = Druckbett
  z = seite == "in" ? plate_t - w_t : 0;
  intersection() {
    plate();
    translate([hex_border + 3, hex_border + 3, z]) cube([60, 60, w_t]);
  }
} else if (teil == "drawer_floor") {
  // Schubladen-Boden: oben = Innenseite, unten = Aussenseite
  z = seite == "in" ? dt - w_t : 0;
  intersection() {
    translate([dx0, panel_t, lift]) drawer_bottom();
    translate([dx0 + hex_border + 3, panel_t + hex_border + 3, lift + z]) cube([60, 40, w_t]);
  }
} else if (teil == "box_back") {
  // Rueckwand Schubladen-Kasten: y = base_d - rim_w - wall..base_d - rim_w, Innenflaeche bei y = base_d - rim_w - wall
  y = seite == "in" ? base_d - rim_w - wall : base_d - rim_w - w_t;
  intersection() {
    box_walls(walls_z(0), false);
    translate([rim_w + hex_border + 3, y, walls_z(0) + hex_border + 3]) cube([60, w_t, 60]);
  }
} else if (teil == "drawer_back") {
  // Rueckwand Schublade: y = panel_t + body_d - dwt..panel_t + body_d, Innenflaeche bei y = panel_t + body_d - dwt
  y = seite == "in" ? panel_t + body_d - dwt : panel_t + body_d - w_t;
  intersection() {
    drawer_back_placed();
    translate([dx0 + hex_border + 3, y, dz0 + lift + hex_border + 3]) cube([60, w_t, 40]);
  }
} else echo(str("unbekannter Test: ", teil));
