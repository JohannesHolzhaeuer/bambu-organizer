// Prueft die Seite der Waben-Haut der EXPORTIERTEN STL-Dateien (Drucklage = STL-Koordinaten).
// Sonde: 0,15 mm dicke Platte (100 x ph mm) im Wabenbereich (x 13..113), einmal 0,03..0,18 mm
// ueber der Unterseite, einmal 0,03..0,18 mm unter der Oberseite und einmal in der Mittellage
// (Referenz = nur Zell-Stege). Haut-Seite: deutlich mehr als die Mittellage (bei hohen Waenden
// die volle Platte, 100 x ph x 0,15 mm^3); offene Seite: etwa wie die Mittellage.
// Sondenfenster: hohe Waende (Kasten, Schublade) y 25..55 - weg von Anschlagblock (y <= 20) und
// Schiene (y >= 56); Netzteil-Waende (41 mm hoch, Wabenbereich y 10..31) y 12..28, bei der
// gewendeten Kabel-Wand die eine Zellreihe bei y 35..43.
// Drucklage (v5): Haut UNTEN (Druckbett) bei plate, drawer_bottom, drawer_front, drawer_side,
// drawer_side_r, psu_wall_side, psu_wall_cable sowie wall_side/wall_side_r ohne Rollen und
// Sperre (gewendet, siehe organizer.scad "Drucklage mit der Waben-Haut auf dem Druckbett");
// Haut OBEN bei wall_back, psu_wall_fb, drawer_back (Blatt-Ausklinkung innen), rack_plate
// (Eckbloecke), fin/fin_rear (Kabelhalter) und wall_side/wall_side_r mit Schiene.
//   openscad --render -D part_file="drawer_bottom" -D seite="top" -o out.stl stl_skin.scad
part_file = "drawer_bottom";   // plate, drawer_bottom, drawer_side, drawer_side_r, drawer_back, wall_side, wall_side_r, wall_back, psu_wall_side, psu_wall_cable, psu_wall_fb
seite = "top";                 // top = Oberseite in Drucklage, bottom = Unterseite (Druckbett), mid = Mittellage (Referenz: nur Stege)
no_output = 1;
include <../organizer.scad>

t = part_file == "plate" ? plate_t
  : part_file == "drawer_bottom" ? dt
  : (part_file == "drawer_side" || part_file == "drawer_side_r" || part_file == "drawer_back") ? dwt : wall;
z = seite == "top" ? t - 0.18 : seite == "mid" ? t / 2 - 0.075 : 0.03;
is_psu = part_file == "psu_wall_side" || part_file == "psu_wall_cable" || part_file == "psu_wall_fb";
py0 = part_file == "psu_wall_cable" ? 35 : is_psu ? 12 : 25;
ph  = part_file == "psu_wall_cable" ? 8  : is_psu ? 16 : 30;

intersection() {
  import(str("../stl/", part_file, ".stl"));
  translate([13, py0, z]) cube([100, ph, 0.15]);
}
