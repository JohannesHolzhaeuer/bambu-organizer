// Pruefskript v6 (parametrisches Stecksystem, Zapfen unten / Taschen oben) - passt die Steckverbindungen nach dem Aendern
// von Parametern ab. Aufruf: pwsh -File .\tests\run_tests.ps1 (alle Tests parallel) oder einzeln wie unten.
// Schnittmengen benachbarter Teile muessen leer sein ("Top level object is empty").
// Die engage_*-Tests messen das Zapfenvolumen, das unter der Platten-Unterseite in dem Teil darunter steckt
// (Taschen der Waende darunter bzw. Taschen der Bodenplatte): es zeigt, dass die Zapfen wirklich greifen.
// Nur Module/Funktionen aus organizer.scad verwenden - `use` importiert keine Variablen!
//
//   openscad --render -D which=<test> -o out.stl joint_test.scad
//   level1         Bodenplatte / Waende der Schubladen-Ebene (Zapfen in den Taschen, leer)
//   engage_base    Zapfenvolumen der untersten Waende innerhalb der Platten-Dicke = in den Taschen der Bodenplatte
//                  (erwartet ca. 1,1 cm^3: 6 schmale Zapfen des offenen Kastens, je 10 x 3 x 6 mm abzueglich Anfasung)
//   corners        Eck-Ausklinkungen Netzteil-Kasten: Vorder-/Rueckwand gegen Seitenwaende (leer)
//   corners_open   Ecken Schubladen-Kasten (vorn offen, leer)
//   stack          Zapfen Schubladen-Kasten gegen Platte + Netzteil-Waende darueber (leer)
//   rack           Zapfen Netzteil-Kasten gegen Rack-Platte mit schmalen Zapfen in geschlossenen Taschen (leer)
//   fins           Fin-Fuss (Rippen + Fussplatten) gegen Rack-Platte mit Rillenschicht (leer)
//   fin_free       Fin und Uhrenhalter an frei gewaehlter y-Position (nicht auf dem Standardraster):
//                  die Rillen laufen durchgehend von vorn nach hinten, Fuss passt an jeder Position (leer)
//   drawer         Schublade (geschlossene Stellung) im Schubladen-Kasten (leer)
//   drawer_pushed  Schublade 4 mm ueber die geschlossene Stellung hinaus: nur die Blende
//                   an den Wandvorderkanten (ca. 3,8 cm^3)
//   roller_parts   Rollen-Schublade: Rollen gegen Boden, Waende, Blende und Platte (leer)
//   drawer_pulled  Schublade am Anschlag (stop_travel mm ausgezogen): frei (leer)
//   drawer_stop    Schublade 3 mm ueber den Anschlag hinaus: nur die Fanglaschen gegen die
//                   Anschlagbloecke (erwartet > 0, sonst fehlt die Auszugssperre)
//   drawer_parts   Schubladen-Teile untereinander (leer)
//   two_levels     zweite Schubladen-Ebene: Zapfen der Waende oben in den Taschen der Waende darunter (leer)
//   engage_stack   Zapfenvolumen der Netzteil-Waende unter der Netzteil-Platte, in den Taschen der
//                  Schubladen-Kasten-Waende darunter (erwartet ca. 0,7 cm^3, schmale Zapfen)
//   engage_rack    Zapfenvolumen der Rack-Platte unterhalb ihrer Unterseite, in den geschlossenen
//                  Taschen der Netzteil-Waende (schmale Zapfen, erwartet ca. 0,7 cm^3)
//   engage_fin     Fins 0,1 mm in die Rack-Platte gedrueckt (erwartet > 0, sonst fehlt der Auflage-Kontakt)
//   devices        Geraete gegen die Fins inkl. Kabelhalter (leer)
//   holder_cable   Kabel (0,1 mm duenner als der Kanal) laengs im Kabelhalter (Standard- und hinterster Fin) gegen den Fin (leer)
//   holder_pad     Ring-Koerper im Blatt/Sattel verankert (erwartet > 0, sonst haengt der Halter frei)
//   cable_wall     Kabel-Langloecher: ein Pruefklotz in der Groesse jedes Loches gegen die Netzteil-Kabel-Wand
//                  (leer = die Loecher gehen durch; die Wand hat keine Zellen im Lochbereich)
//   pocket_closed  geschlossene Taschen aller sechs Wandtypen (Schubladen-Kasten hinten/links/rechts,
//                  Netzteil vorn/hinten, links, rechts mit Kabel): an Aussen- und Innenflaeche steht im
//                  Taschenbereich jeder Wand Material (erwartet ca. 0,10 cm^3; leer waere ein offener Schlitz)
//   watch_fit      Ladeadapter (Galaxy EP-OR900, Withings-Puck, Xplora-Pogo) 0,05 mm angehoben in den Uhrenhaltern (leer)
//   watch_cases    Uhrgehaeuse auf den Adaptern gegen die Uhrenhalter (leer)
//   watch_rack     drei Uhrenhalter in einer Fin-Reihe gegen die Rack-Platte (leer)
//   watch_foot     Fuss-Rippen der drei Uhrenhalter in der Rillenschicht der Rack-Platte (erwartet ca. 0,6 cm^3)
//   watch_fins     die drei Uhrenhalter (Saeule, Band umlaufend) gegen alle uebrigen Fins (auch den hohen hinter einem Tablet-Fach; leer)
//   watch_side_by_side  drei Uhrenhalter nebeneinander in den Schlitzen 0, 2, 4: keine Ueberlappung (leer)
// organizer.scad per include laden: alle Variablen und Module sind verfuegbar, und -D ueberschreibt auch
// Modellparameter (Variantentests, z. B. -D drawer_h=140 -D n_slots=4). no_output unterdrueckt die Ausgabe.
no_output = 1;
include <../organizer.scad>

which = "level1";

lv_top = (drawer_levels - 1) * drawer_h;   // oberste Schubladen-Ebene: nur sie stoesst an die Netzteil-Ebene (bei 1 Ebene = Ebene 0)
module lv_drawer_plate() { if (lv_top == 0) base_plate_at(lv_top); else translate([0, 0, lv_top]) plate(); }   // unterste Ebene: Bodenplatte
module lv_drawer_walls() { box_walls(walls_z(lv_top), false); }                  // box_walls(z) steht bereits bei z
module lv_base_plate()    { base_plate_at(0); }
module lv_base_walls()    { box_walls(walls_z(0), false); }
module lv_psu_plate()    { translate([0, 0, psu_level_z()]) plate(); }
module lv_psu_walls()    { box_walls(walls_z(psu_level_z()), true); }
module rack_at(z)        { translate([0, 0, z]) rack_plate(); }
module drawer_at(dy)     { translate([0, dy, drawer_z() + lv_top]) drawer_assembly(); }
module above(z)          { translate([-1, -1, z]) cube([600, 600, 300]); }
module below(z)          { translate([-1, -1, -1]) cube([600, 600, z + 1]); }

// Kabelhalter oben auf den Fin-Oberkanten: Kabel (0,1 mm duenner als der Kanal) liegt laengs (Achse parallel x)
// im Ring, gegen den Fin (leer). Kanal in Drucklage: y = fin_holder_yc(h), z = fin_holder_zc(shift), x = fin_holder_xc0() .. + fin_holder_len
module holder_cable(h, shift = 0) { translate([fin_holder_xc0() + 0.05, fin_holder_yc(h), fin_holder_zc(shift)]) rotate([0, 90, 0]) cylinder(d = fin_holder_d - 0.1, h = fin_holder_len - 0.1, $fn = 48); }

// Kabel-Langloecher der rechten Netzteil-Wand in Einbaulage: ein Pruefklotz in Lochform (lslot, runde Enden)
// je Loch, durch die Wanddicke. cable_slot_list() liefert Kasten-y und Hoehe ueber der Wand-Unterkante; die rechte
// Wand ist das Spiegelbild (mir = true) und trifft damit im Zusammenbau dieselben Positionen wie die linke Wand.
module cable_plugs() {
  for (s = cable_slot_list())
    translate([base_w - rim_w - wall - 1, s[0], walls_z(psu_level_z()) + s[1]])
      rotate([0, 0, 90]) rotate([90, 0, 0]) lslot(s[2], s[3], wall + 2);
}

module wall_probe(k) {
  if (k == 0) wall_back();
  else if (k == 1) wall_side();
  else if (k == 2) wall_side_r();
  else if (k == 3) psu_wall_fb();
  else if (k == 4) psu_wall_side();
  else psu_wall_cable();
}

if (which == "level1") intersection() { lv_base_plate(); lv_base_walls(); }
// Zapfen der untersten Waende stecken in den Taschen der Bodenplatte (Volumen unter der Platten-Oberseite)
else if (which == "engage_base") intersection() { lv_base_walls(); translate([-1, -1, plate_t - pocket_h]) cube([600, 600, pocket_h]); }   // Zapfenteil innerhalb der Platten-Dicke = in den Taschen
else if (which == "corners") intersection() { walls_long(walls_z(psu_level_z()), true); walls_sides(walls_z(psu_level_z()), true); }
else if (which == "corners_open") intersection() { walls_long(walls_z(0), false); walls_sides(walls_z(0), false); }
else if (which == "stack") intersection() { lv_drawer_walls(); union() { lv_psu_plate(); lv_psu_walls(); } }
else if (which == "rack")  intersection() { lv_psu_walls(); rack_at(rack_z()); }
else if (which == "fins")  intersection() { rack_fins(rack_z()); rack_at(rack_z()); }
// Durchgehende Rillen: Fin und Uhrenhalter an frei gewaehlter y-Position (17,3 mm neben der
// ersten Standardreihe) muessen genauso in die Rillen passen (leer)
else if (which == "fin_free") union() {
  intersection() { fin_placed(rack_groove_y0() + 17.3); rack_at(rack_z()); }
  intersection() { translate([watch_x(0), rack_groove_y0() + 6 + 17.3, rack_parts_z(rack_z())]) watch(1); rack_at(rack_z()); }
}
else if (which == "drawer") intersection() { drawer_at(-(panel_t - rim_w)); union() { lv_drawer_plate(); lv_drawer_walls(); } }
else if (which == "drawer_pushed") intersection() { drawer_at(4 - (panel_t - rim_w)); union() { lv_drawer_plate(); lv_drawer_walls(); } }
else if (which == "drawer_parts") intersection() {
  union() { drawer_front_placed(); drawer_bottom_placed(); }
  union() { drawer_left_placed(); drawer_right_placed(); drawer_back_placed(); }
}
// Rollen-Schublade: Rollen gegen Boden, Waende, Blende und Platte
else if (which == "roller_parts") intersection() {
  rollers_placed();
  union() { drawer_front_placed(); drawer_bottom_placed(); drawer_left_placed(); drawer_right_placed(); drawer_back_placed(); translate([0, 0, -plate_t]) lv_drawer_plate(); }
}
// am Anschlag (stop_travel ausgezogen): frei - die Fanglaschen beruehren die Anschlagbloecke nur
else if (which == "drawer_pulled") intersection() { drawer_at(-(panel_t - rim_w) - stop_travel); union() { lv_drawer_plate(); lv_drawer_walls(); } }
// 3 mm ueber den Anschlag hinaus: nur die Fanglaschen gegen die Anschlagbloecke (erwartet > 0)
else if (which == "drawer_stop") intersection() { drawer_at(-(panel_t - rim_w) - stop_travel - 3); union() { lv_drawer_plate(); lv_drawer_walls(); } }
// zweite Schubladen-Ebene: Waende der untersten Ebene gegen Platte + Waende der Ebene darueber (unabhaengig von drawer_levels)
else if (which == "two_levels") intersection() {
  box_walls(walls_z(0), false);
  union() { translate([0, 0, drawer_h]) plate(); box_walls(walls_z(drawer_h), false); }
}
// Zapfenvolumen der Netzteil-Waende unter der Platten-Unterseite (= in den Taschen der Schubladen-Kasten-Waende)
else if (which == "engage_stack") intersection() { lv_psu_walls(); below(psu_level_z()); }
// Zapfenvolumen der Rack-Platte unterhalb ihrer Unterseite (= in den Taschen der Netzteil-Waende)
else if (which == "engage_rack")  intersection() { rack_at(rack_z()); below(rack_z()); }
else if (which == "engage_fin")   intersection() { translate([0, 0, -0.1]) rack_fins(rack_z()); rack_at(rack_z()); }
// Kabel-Langloecher: Pruefklotz in Lochgroesse durch die Kabel-Wand (leer = Loch frei, kein Zell-Rand im Loch)
else if (which == "cable_wall")  intersection() { cable_plugs(); wall_right_placed(walls_z(psu_level_z()), true); }
// geschlossene Taschen aller Waende: im Taschenbereich ist an beiden Wandflaechen jeder Wand Material
else if (which == "pocket_closed") union() {
  // [Wandtyp (wall_probe), Laenge, Hoehe, erste Zapfenmitte in Wand-Koordinaten, Spiegelbild]
  specs = [
    [0, base_w - 2 * rim_w, dw_h, tp_long_o[0], false],   // wall_back
    [1, side_open, dw_h, tp_side_o[0], false],            // wall_side
    [2, side_open, dw_h, tp_side_o[0], true],             // wall_side_r
    [3, base_w - 2 * rim_w, pw_h, tp_long_o[0], false],   // psu_wall_fb
    [4, side_closed, pw_h, tp_side_c[0], false],          // psu_wall_side
    [5, side_closed, pw_h, tp_side_c[0], true]            // psu_wall_cable
  ];
  for (sp = specs)
    translate([sp[0] * 20, 0, 0])   // versetzt, damit sich die sechs Pruefkoerper nicht ueberlagern
      for (zs = [[0.1, 0.3], [wall - 0.4, 0.3]])
        intersection() {
          wall_probe(sp[0]);
          translate([(sp[4] ? sp[1] - sp[3] : sp[3]) - tenon_l / 2, sp[2] - notch_h + 0.2, zs[0]])
            cube([tenon_l, notch_h - 0.4, zs[1]]);
        }
}
else if (which == "holder_cable") union() {
  intersection() { fin_std(); holder_cable(fin_h, fin_holder_shift_std()); }
  intersection() { fin_tab(); holder_cable(fin_h_tab, fin_holder_shift_tab()); }
}
// Halter im Blatt verankert: Ring-Koerper gegen den Fin ohne Ring (Blatt + Sattel) (erwartet > 0)
else if (which == "holder_pad") intersection() { fin(fin_h, ring = false); fin_ring_body(fin_h); }
// Geraete (inkl. Huelle, angelehnt) gegen die Fins inkl. Kabelhalter (leer)
else if (which == "devices") intersection() { devices(rack_top(rack_z()) + fin_flange_t + fin_overlap); rack_fins(rack_z()); }
// Uhrenhalter: Adapter und Uhrengehaeuse sitzen in/auf dem Halter, Fuesse in der Platte, drei Halter nebeneinander
else if (which == "watch_fit") union() {
  for (i = [1 : 3]) intersection() { watch(i); translate([0, 0, 0.05]) watch_adapter_demo(i); }
}
else if (which == "watch_cases") union() {
  for (i = [1 : 3]) intersection() { watch(i); watch_case_demo(i); }
}
else if (which == "watch_rack") intersection() { watch_row_at(rack_parts_z(rack_z()), n_slots); rack_at(rack_z()); }
// Uhrenhalter der eingestellten Reihe (bzw. hinten, wenn watch_row = 0) gegen alle uebrigen Fins
else if (which == "watch_fins") {
  r = watch_row > 0 ? watch_row - 1 : n_slots;
  intersection() {
    watch_row_at(rack_parts_z(rack_z()), r);
    for (i = [0 : n_slots]) if (i != r)
      translate([base_w - fin_x0, fyr(i), rack_parts_z(rack_z())]) rotate([0, 0, 180]) rotate([90, 0, 0]) fin_i(i);
  }
}
else if (which == "watch_foot") intersection() {
  watch_row_at(rack_parts_z(rack_z()), n_slots);
  translate([-1, -1, rack_z() + plate_t]) cube([base_w + 2, rack_d + 2, tab_h]);
}
else if (which == "watch_side_by_side") union() {
  intersection() { translate([watch_x(watch_slots[0]), watch_y(n_slots), 0]) watch(1); translate([watch_x(watch_slots[1]), watch_y(n_slots), 0]) watch(2); }
  intersection() { translate([watch_x(watch_slots[1]), watch_y(n_slots), 0]) watch(2); translate([watch_x(watch_slots[2]), watch_y(n_slots), 0]) watch(3); }
}
else echo(str("unbekannter Test: ", which));
