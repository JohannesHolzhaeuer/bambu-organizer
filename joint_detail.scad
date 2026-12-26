// Detail-Ansichten der Steckverbindungen (v6: Zapfen unten, Taschen oben) fuer die Bilder in der README.
// Wird von render_images.ps1 aufgerufen (Vorschau-Modus mit Farben, feste Kamera).
// organizer.scad wird per include geladen (siehe unten): Variablen und Module stehen direkt zur Verfuegung.
//   which = "tenon"       : Stapel auseinandergezogen - Bodenplatte mit Taschen, Schubladen-Kastenwaende
//                           (Zapfen unten, Taschen oben), Platte mit Löchern, Netzteil-Waende, von vorn links
//   which = "tenon_rack"  : Netzteil-Waende (Taschen oben) und Rack-Platte (Zapfen unten), auseinandergezogen
//   which = "corner"      : linke vordere Ecke des Netzteil-Kastens von oben (Ausklinkungen der Wandenden)
//   which = "cable"       : rechte Netzteil-Wand aufgestellt (Kabel-Löcher im Wabenmuster)
//   which = "roller"      : Rollen-Schublade mit Rollen auf der Platte, Uebersicht
//   which = "roller_close": hintere linke Gabel mit auseinandergezogener Rolle (Nahaufnahme)
//   which = "stop"        : Auszugssperre - Fanglasche am Boden vor dem Anschlagblock der Kastenwand
//   which = "holder"      : Kabelhalter oben auf den Fin-Oberkanten (Oeffnung nach oben) mit Demokabeln, Uebersicht von rechts
//   which = "holder_close": Kabelhalter zweier Fins mit Demokabeln (Nahaufnahme)
//   which = "watches"     : die drei Uhrenhalter nebeneinander (Spalten 0, 2, 4, Saeule mit Band, Puck vorn) mit Ladeadaptern und Uhren
//   which = "watch_rack"  : die drei Uhrenhalter in der hintersten Fin-Reihe der Rack-Platte, mit Adaptern und Uhren
// Hinweis: Die Schnittbilder (intersection mit einem duennen Schnittwuerfel je Teil) werden im
// Vorschau-Modus gerendert (ohne --render): nur dort faerbt OpenSCAD jedes Teil in seiner Farbe,
// auch innerhalb von Schnitten (im Render-Modus geht die Farbe verloren).
//   which = "section"        : Schnitt durch die linke Wand am vorderen Zapfen, ganzer Stapel von der
//                             Bodenplatte bis zur Rack-Platte mit Teilnamen (Render-Modus, Farben)
//   which = "section_base"   : Ausschnitt unten - Zapfen der Seitenwand in der Tasche der Bodenplatte
//   which = "section_plate"  : Ausschnitt Mitte - Zapfen der Netzteil-Wand durch die Platte in die Tasche der Wand darunter
//   which = "section_rack"   : Ausschnitt oben - Zapfen der Rack-Platte in der geschlossenen Tasche der
//                              Netzteil-Wand; die Rillen der Rack-Platte laufen hier durchgehend von vorn nach hinten
//   which = "section_back"   : Ausschnitt hinten (Schnitt durch den Zapfen der Rueckwand) - Zapfen in der Tasche der Bodenplatte
//   which = "section_drawer" : Schnitt durch die linke Seitenwand der Schublade (Blende, Boden, Seitenwand, Rueckwand)
//   which = "stack"          : Stapelreihenfolge, auseinandergezogen und nummeriert (1 Bodenplatte ... 5 Rack-Platte)
// organizer.scad per include laden (alle Variablen und Module verfuegbar, -D ueberschreibt Modellparameter);
// no_output unterdrueckt die Ausgabe des Modells.
no_output = 1;
include <organizer.scad>

which = "tenon";

// ======================================================================
//  Schnittbilder: Schnittebene senkrecht zu x, 0,2 mm dick. Jedes Teil wird
//  einzeln geschnitten und gefaerbt - das braucht den Render-Modus (--render),
//  nur dort bleiben die Farben in Schnitten (intersection) erhalten.
//  Beschriftung als 2D-Zeichnung in der Schnittebene (u = Kasten-y, v = Station z),
//  0,5 mm vor der Schnittflaeche (Blick von +x = von innen; vorn ist links).
// ======================================================================
sec_x = rim_w + wall / 2;                                   // Mitte der linken Wand: 5,5
ink  = "#1a1a1a";
dz   = 0.02;
module cut_part(c, y0, y1, z0, z1, x = sec_x) color(c) intersection() {
  children();
  color(c) translate([x - 0.1, y0, z0]) cube([0.2, y1 - y0, z1 - z0]);
}
// Stapel an einer Stelle: Bodenplatte, Schubladen-Kastenwand, Platte, Netzteilwand, Rack-Platte (Einbaulage)
module section_stack(y0, y1, z0, z1, x = sec_x) {
  cut_part("#d3d9de", y0, y1, z0, z1, x)          base_plate_at(0);
  cut_part("#7fa7d6", y0, y1, z0, z1, x + dz)     wall_left_placed(walls_z(0), false);
  cut_part("#f4f4f4", y0, y1, z0, z1, x + 2 * dz)  translate([0, 0, psu_level_z()]) plate();
  cut_part("#d8582c", y0, y1, z0, z1, x + 3 * dz)  wall_left_placed(walls_z(psu_level_z()), true);
  cut_part("#8fd48a", y0, y1, z0, z1, x + 4 * dz)  translate([0, 0, rack_z()]) rack_plate();
}
// Schublade an einer Stelle: Schnitt durch die Mitte der linken Seitenwand (x = dx0 + dwt/2)
module section_drawer(y0, y1, z0, z1) {
  sx = dx0 + dwt / 2;
  module dcut(c, i) color(c) intersection() {
    children();
    color(c) translate([sx - 0.1 + i * dz, y0, z0]) cube([0.2, y1 - y0, z1 - z0]);
  }
  dcut("#e6dcc8", 0) drawer_front_placed();            // Blende
  dcut("#9fb3c8", 1) drawer_bottom_placed();            // Boden mit Feder
  dcut("#4f8fd6", 2) drawer_left_placed();             // linke Seitenwand mit Gabeln
  dcut("#e07040", 3) drawer_back_placed();             // Rueckwand
  if (with_rollers) for (ry = roller_y) dcut("#f0b060", 4) roller_placed(ry, -1);   // Nabe in der Gabel
}
// Querschnitt (Schnittebene senkrecht zu y) und Beschriftung in der x-z-Ebene (Blick von vorn)
module cut_part_y(c, y, x0, x1, z0, z1) color(c) intersection() {
  children();
  color(c) translate([x0, y - 0.1, z0]) cube([x1 - x0, 0.2, z1 - z0]);
}
module annot_y(y) color(ink) translate([0, y, 0]) rotate([90, 0, 0]) linear_extrude(0.3) children();
module annot(x = sec_x + 0.5) color(ink) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.3) children();
module lbl(s, y, z, size = 2.4, ha = "left") translate([y, z]) text(s, size = size, font = "Liberation Sans", halign = ha, valign = "center");
module seg(y0, z0, y1, z1, w = 0.25) translate([y0, z0]) rotate(atan2(z1 - z0, y1 - y0)) translate([0, -w / 2]) square([norm([y1 - y0, z1 - z0]), w]);
module hl(y0, y1, z, w = 0.25) seg(y0, z, y1, z, w);
module vl(y, z0, z1, w = 0.25) seg(y, z0, y, z1, w);
// Masslinie entlang z zwischen z0 und z1 bei y (Endstriche, Pfeile)
module vdim(y, z0, z1) {
  a = 1.0;
  vl(y, z0, z1);
  hl(y - 1, y + 1, z0);
  hl(y - 1, y + 1, z1);
  translate([y, z0]) polygon([[-0.45, a], [0.45, a], [0, 0]]);
  translate([y, z1]) polygon([[-0.45, -a], [0.45, -a], [0, 0]]);
}
// Hinweislinie vom Textrand (y_t, z_t) zum Punkt (y_p, z_p) mit Punkt
module leader(y_t, z_t, y_p, z_p) {
  seg(y_t, z_t, y_p, z_p);
  translate([y_p, z_p]) circle(d = 1.4, $fn = 24);
}
// Ring mit Buchstabe (Markierung einer Verbindung)
module tag(s, y, z, d = 7) translate([y, z]) {
  difference() { circle(d = d, $fn = 48); circle(d = d - 0.8, $fn = 48); }
  text(s, size = d * 0.62, font = "Liberation Sans", halign = "center", valign = "center");
}
// Nummer in voller dunkler Scheibe mit weisser Ziffer (Stapelreihenfolge), Blick zur Kamera
module num(s, d = 18) {
  color(ink) linear_extrude(0.5) circle(d = d, $fn = 48);
  color("#ffffff") translate([0, 0, 0.5]) linear_extrude(0.3)
    text(s, size = d * 0.6, font = "Liberation Sans", halign = "center", valign = "center");
}

// Demokabel O 4 mm in Station-Koordinaten: liegt laengs (parallel zur Fin-Laenge) im Kabelring
// jedes Fins und kommt von rechts aus dem Netzteil-Fach. Ring-Mitte (Einbaulage):
// y = Blattvorderseite + fin_holder_zc(shift), z = rack_z + fin_holder_yc(h) (Kanalunterkante auf der Fin-Oberkante).
module demo_cable(i) {
  color("#303030") translate([fin_holder_x0, fyr(i) + fin_holder_zc(fin_holder_shift(i)), rack_parts_z(rack_z()) + fin_holder_yc(fin_h_i(i))])
    rotate([0, 90, 0]) cylinder(d = 4, h = base_w + 6 - fin_holder_x0, $fn = 24);
}
module holder_cables() { for (i = [0 : n_slots]) demo_cable(i); }

// Explosionsansicht des Stapels um e je Ebene: Bodenplatte, Kastenwaende (Zapfen unten, Taschen oben), Platte, Netzteilwaende
module exploded(e) {
  color("#d3d9de") base_plate_at(0);                                                // Bodenplatte (hellgrau) mit Taschen
  color("#7fa7d6") translate([0, 0, e]) box_walls(walls_z(0), false);              // Schubladen-Kastenwaende (blau), Zapfen unten
  color("#f4f4f4") translate([0, 0, psu_level_z() + 2 * e]) plate();               // Platte (weiss) mit Löchern
  color("#f0b060") translate([0, 0, 3 * e]) walls_long(walls_z(psu_level_z()), true);   // Netzteil-Wand vorn/hinten (orange)
  color("#d8582c") translate([0, 0, 3 * e]) walls_sides(walls_z(psu_level_z()), true);  // Netzteil-Wand links/rechts (rotorange)
}

// Hoehen der Verbindungen (Station z): Zapfenende / Taschenboden
zb0 = plate_t - base_t;                 // Bodenplatten-Unterseite: -4
zt0 = plate_t - tenon_h;                // Zapfenende der untersten Waende: -3
zb1 = psu_level_z();                    // Platten-Unterseite der Netzteil-Ebene: 100 (Taschenboden der Kastenwaende 0,3 darunter)
zt1 = zb1 + plate_t - tenon_h;          // Zapfenende der Netzteil-Waende: 97
zt2 = rack_z() - grip;                  // Zapfenende der Rack-Platte: 145

if (which == "tenon") exploded(18);
else if (which == "tenon_rack") {
  color("#d8582c") walls_sides(walls_z(psu_level_z()), true);               // Netzteil-Waende (Taschen oben)
  color("#f0b060") walls_long(walls_z(psu_level_z()), true);
  color("#8fd48a") translate([0, 0, rack_z() + 22]) rack_plate();          // Rack-Platte (gruen) mit Zapfen unten
}
else if (which == "corner") {
  color("#f0b060") walls_long(walls_z(psu_level_z()), true);
  color("#d8582c") walls_sides(walls_z(psu_level_z()), true);
}
// vier Netzteil-Waende in Drucklage nebeneinander (wie auf Platte 7): lange Waende vorn/hinten links,
// Seitenwand links und Kabel-Wand rechts daneben; alle mit den Zapfen an der Unterkante (oben im Bild)
else if (which == "psu_walls") {
  color("#f0b060") psu_wall_fb_p();
  color("#f0b060") translate([0, 62, 0]) psu_wall_fb_p();
  color("#d8582c") translate([214, 0, 0]) psu_wall_side_p();
  color("#d8582c") translate([214, 62, 0]) psu_wall_cable_p();
}
else if (which == "cable") wall_right_placed(walls_z(psu_level_z()), true);
// Rollen-Schublade (v4.4): Schublade mit Rollen auf der Platte (Uebersicht)
else if (which == "roller") {
  color("#d3d9de") plate();
  translate([0, -(panel_t - rim_w), drawer_z()]) color("#b9c0c7") drawer_assembly();
}
// Rollen-Detail: linke Schubladenseite mit ihren beiden Gabeln auf der Platte, davor die linke
// Kastenwand; vordere Rolle eingesetzt, hintere Rolle auseinandergezogen (Scheibe, Nabe, Pilz)
else if (which == "roller_close") {
  color("#d3d9de") plate();
  color("#7fa7d6") wall_left_placed(walls_z(0), false);
  translate([0, -(panel_t - rim_w), drawer_z()]) {
    color("#b9c0c7") drawer_left_placed();
    color("#f0b060") roller_placed(56, -1);                          // roller_y = [56, 116] (organizer.scad)
    color("#f0b060") translate([8, 10, 12]) roller_placed(116, -1);
  }
}
// Auszugssperre: Schubladen-Boden (ohne Seitenwand) 6 mm vor dem Anschlag, ohne Platte,
// Blick von hinten-innen-oben auf die Fanglasche (Boden) und den Anschlagblock (Kastenwand)
else if (which == "stop") {
  color("#7fa7d6") wall_left_placed(walls_z(0), false);
  translate([0, -(panel_t - rim_w) - stop_travel + 6, drawer_z()]) color("#b9c0c7") drawer_bottom_placed();
  // Hervorhebung (0,1 mm ueber den echten Konturen, Station-Koordinaten): Fanglasche rot, Anschlagblock gruen
  color("#e05050", 0.8) translate([8.9, 82.9, 14.9]) cube([2.2, 6.2, 3.2]);
  color("#30b060", 0.8) translate([7.9, 68.9, 12.4]) cube([2.9, 8.2, 8.2]);
}
else if (which == "holder") {
  color("#d3d9de") translate([0, 0, rack_z()]) rack_plate();                        // Rack-Platte (weiss)
  color("#c3cad1") rack_fins(rack_z());                                            // Fins mit Kabelhaltern
  color("#7fa7d6") wall_right_placed(walls_z(psu_level_z()), true);                // rechte Netzteil-Wand (blau)
  holder_cables();                                                                  // Demokabel (O 4 mm) in jedem Ring
}
else if (which == "holder_close") {
  color("#d3d9de") translate([0, 0, rack_z()]) rack_plate();
  color("#c3cad1") rack_fins(rack_z());
  holder_cables();
}
else if (which == "section") {
  section_stack(-3, 26, zb0 - 1, rack_z() + rack_t + 3);
  annot() {
    for (a = [["Bodenplatte 7 mm", 0, 1.5], ["Schubladen-Kastenwand", 50, 5], ["Platte 3 mm", 101.5, 1.5],
              ["Netzteil-Wand", 125, 5]]) {
      lbl(a[0], -7, a[1], 3, "right");
      leader(-7, a[1], a[2], a[1]);
    }
    lbl("Rack-Platte 6 mm", -7, 153, 3, "right");
    lbl("Waben + Rillen", -7, 148.6, 3, "right");
    leader(-7, 151, 1.5, 151);
    for (a = [["A", 0, 14], ["B", 101.5, 14], ["C", 146.5, 14]]) {
      tag(a[0], 34, a[1]);
      leader(30.4, a[1], a[2], a[1]);
    }
  }
}
// Ausschnitt unten (Schnitt x = 5,5, Mitte der linken Wand): Zapfen der Seitenwand in der Tasche der Bodenplatte
else if (which == "section_base") {
  section_stack(-3, 24, zb0 - 2, 16);
  annot() {
    lbl("Bodenplatte 7 mm", -5, -1, 2.2, "right");        leader(-5, -1, 1.5, -1);
    lbl("Tasche 6,3 mm", 26, 1, 2.2);                      leader(26, 1, 16.8, 0.8);
    lbl("Seitenwand", -5, 9.5, 2.2, "right");             leader(-5, 9.5, 6, 8.5);
    lbl("Zapfen 6 mm", 26, 9.5, 2.2);                     leader(26, 9.5, 14, 1.5);
    vdim(10.5, zt0, plate_t);  lbl("6", 11.5, (zt0 + plate_t) / 2, 1.8);
    lbl("0,3 mm Luft", 26, -2.5, 2.2);                   leader(26, -2.5, 14, zt0 - 0.15);
  }
}
// Ausschnitt Mitte: Zapfen der Netzteil-Wand durch die Platte in die Tasche der Kastenwand darunter
else if (which == "section_plate") {
  section_stack(-3, 24, 93, 113);
  annot() {
    lbl("Kastenwand", -5, 94.5, 2.2, "right");     leader(-5, 94.5, 5, 96);
    lbl("Tasche 3,3 mm", 26, 96, 2.2);             leader(26, 96, 16.8, 98.4);
    lbl("Platte 3 mm", -5, 101.5, 2.2, "right");   leader(-5, 101.5, 1.5, 101.5);
    lbl("Loch", 26, 101.5, 2.2);                   leader(26, 101.5, 16.8, 101.5);
    lbl("Netzteil-Wand", -5, 108, 2.2, "right");  leader(-5, 108, 7.5, 108);
    lbl("Zapfen 6 mm", 26, 108, 2.2);              leader(26, 108, 14, 98.5);
    vdim(10.5, zt1, zb1 + plate_t);  lbl("6", 11.4, (zt1 + zb1 + plate_t) / 2, 1.8);
    lbl("0,3 mm Luft", 26, 93.5, 2.2);             leader(26, 93.5, 16, zt1 - 0.15);
  }
}
// Ausschnitt oben: Zapfen der Rack-Platte in der Tasche der Netzteil-Wand
else if (which == "section_rack") {
  section_stack(-3, 24, 138, 162);
  annot() {
    lbl("Netzteil-Wand", -5, 141, 2.2, "right");         leader(-5, 141, 7.5, 141);
    lbl("geschlossene Tasche", 26, 143.5, 2.2);           leader(26, 143.5, 16.8, 146.2);
    lbl("Rack-Platte 6 mm", -5, 151, 2.2, "right");      leader(-5, 151, 1.5, 151);
    lbl("Zapfen 3 mm", 26, 145.5, 2.2);                  leader(26, 145.5, 14, 146.5);
    vdim(10.5, zt2, rack_z());  lbl("3", 11.4, (zt2 + rack_z()) / 2, 1.8);
    lbl("0,3 mm Luft", 26, 138.5, 2.2);                  leader(26, 138.5, 16, zt2 - 0.15);
  }
}
// Ausschnitt hinten (Schnitt x = 14 durch den linken Zapfen der Rueckwand): Zapfen der Rueckwand in der Tasche der Bodenplatte
else if (which == "section_back") {
  section_stack(112, 186, zb0 - 2, 16, tp_long[0]);
  cut_part("#7fa7d6", 112, 186, zb0 - 2, 16, tp_long[0] + 2 * dz) wall_back_placed(walls_z(0), false);
  annot(tp_long[0] + 0.5) {
    lbl("Bodenplatte", 114, -1.5, 2.2);
    lbl("Rueckwand", 118, 12.5, 2.2);                  leader(134, 12.5, 139.5, 11);
    lbl("Zapfen der Rueckwand", 146, 10, 2.2);         leader(146, 10, 141.5, 1);
    lbl("Tasche der Bodenplatte", 146, 5.5, 2.2);      leader(146, 5.5, 141.5, 0);
    vdim(133, zt0, plate_t);  lbl("6", 134.3, 0, 1.8);
    lbl("0,3 mm Luft", 146, -3, 2.2);                  leader(146, -3, 140.5, zt0 - 0.15);
  }
}
// Schublade: Blende, Boden mit Feder, Seitenwand, Rueckwand (Schnitt durch die linke Seitenwand)
else if (which == "section_drawer") {
  section_drawer(-3, 136, -1, 100);
  dx = dx0 + dwt / 2;
  annot(dx + 0.5) {
    lbl("Blende", -5, 90, 2.4, "right");                       leader(-5, 90, 0.5, 90);
    lbl("Seitenwand,", -5, 42, 2.4, "right");                  lbl("vorn in der Blende", -5, 39.2, 2.4, "right");
    leader(-5, 40.6, 2.6, 16.5);
    lbl("Feder des Bodens", -5, 27, 2.4, "right");             lbl("in der Blendentasche", -5, 24.2, 2.4, "right");
    leader(-5, 25.6, 2.6, 13.5);
    lbl("Boden mit Nut", -5, 11, 2.4, "right");                leader(-5, 11, 20, 13);
    lbl("Gabel mit", -5, 5, 2.4, "right");  lbl("Rollen-Nabe", -5, 2.2, 2.4, "right");
    leader(-5, 3.6, 50.5, 6);
    lbl("Rueckwand", 131, 107, 2.4);                          leader(131, 106, 128.4, 92);
    lbl("Ende der Seitenwand in der Ausklinkung der Rueckwand", 124, 114, 2.4, "right");
    leader(124, 112.6, 125.5, 90);
  }
}
// Uhrenhalter: drei Halter nebeneinander (Spalten 0, 2, 4) mit Ladeadaptern und Uhren (Vorschau)
else if (which == "watches") {
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_x(watch_slots[m]), 0, 0]) {
      color("#c3cad1") watch(m + 1);
      color("#30343a") watch_adapter_demo(m + 1);
      color("#3d4450") watch_case_demo(m + 1);
    }
}
// Uhrenhalter in der hintersten Fin-Reihe der Rack-Platte (Vorschau)
else if (which == "watch_rack") {
  color("#d3d9de") translate([0, 0, rack_z()]) rack_plate();
  color("#c3cad1") watch_row_at(rack_parts_z(rack_z()), n_slots);
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_x(watch_slots[m]), watch_y(n_slots), rack_parts_z(rack_z())]) {
      color("#30343a") watch_adapter_demo(m + 1);
      color("#3d4450") watch_case_demo(m + 1);
    }
}
// Stapelreihenfolge: 1 Bodenplatte, 2 Kastenwaende, 3 Platte, 4 Netzteilwaende, 5 Rack-Platte
else if (which == "stack") {
  e = 20;
  color("#d3d9de") base_plate_at(0);
  color("#7fa7d6") translate([0, 0, e]) box_walls(walls_z(0), false);
  color("#f4f4f4") translate([0, 0, walls_z(0) + dw_h + 2 * e]) plate();
  color("#d8582c") translate([0, 0, 3 * e]) walls_sides(walls_z(psu_level_z()), true);
  color("#f0b060") translate([0, 0, 3 * e]) walls_long(walls_z(psu_level_z()), true);
  color("#8fd48a") translate([0, 0, rack_z() + 4 * e]) rack_plate();
  for (n = [["1", -1], ["2", e + 51], ["3", 2 * e + 101.5], ["4", 3 * e + 125], ["5", 4 * e + 149.5]])
    translate([226, -10, n[1]]) rotate([66, 0, 32]) num(n[0]);
}
else echo(str("unbekanntes Detail: ", which));
