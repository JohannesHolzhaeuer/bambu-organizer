// Prueft, dass die rechten Druckteile (wall_side_r, drawer_side_r, psu_wall_cable) starr montiert
// (nur gedreht/verschoben, nicht gespiegelt) exakt die im Zusammenbau modellierte rechte Wand
// ergeben - sonst liesse sich das Modell nicht aus den Druckteilen aufbauen.
// Starre Montage: Aussenflaeche (Drucklage z = 0) bei x = x_out nach aussen, Haut innen, Zapfen
// oben, das Teil beginnt hinten (x = 0 des Teils am Kasten hinten).
//   Schnittvolumen(modellierte rechte Wand, starr montiertes Druckteil) = Wandvolumen -> passt
//   kleiner                                                                            -> Fehler
//   openscad --render -D which="box" -o out.stl mirror_check.scad
no_output = 1;
include <../organizer.scad>

which = "box";   // box, drawer, psu  (Schnitt)   vol_box, vol_drawer, vol_psu  (Volumen der modellierten Wand)

module rigid_right(L, y0, x_out, z0 = 0) {
  translate([x_out, y0, z0]) rotate([0, 0, 90]) rotate([90, 0, 0]) rotate([0, 180, 0]) translate([-L, 0, 0]) children();
}

if (which == "box")
  intersection() {
    wall_right_placed(0, false) wall_side_r();
    rigid_right(side_open, rim_w, base_w - rim_w) wall_side_r();
  }
else if (which == "drawer")
  intersection() {
    drawer_right_placed();
    rigid_right(dside_len, d_front, dx0 + body_w, dz0 + lift) drawer_side_r();
  }
else if (which == "psu")
  intersection() {
    wall_right_placed(0, true) psu_wall_cable();
    rigid_right(side_closed, yf_closed, base_w - rim_w) psu_wall_cable();
  }
else if (which == "vol_box")      wall_right_placed(0, false) wall_side_r();
else if (which == "vol_drawer")   drawer_right_placed();
else if (which == "vol_psu")      wall_right_placed(0, true) psu_wall_cable();
else echo(str("unbekannter Test: ", which));
