/* =====================================================================
   Multi-Device-Ladestation v6.3 - parametrisches Stecksystem
   =====================================================================

   Fuer Smartphones, Powerbanks und Tablets in Huellen. Die Geraete
   stehen quer auf ihrer langen Kante zwischen Quer-Fins und lehnen
   nach hinten zurueck (wie Teller in einem Abtropfgestell).

   PARAMETRISCH (MakerWorld "Parametric Model Maker" / OpenSCAD-
   Customizer): Alle Stellparameter stehen in Customizer-Abschnitten
   (Blockkommentare der Form [Name]), die daraus berechneten Werte
   folgen dahinter. Die Standardwerte
   erzeugen das Modell v6.3 (3 Smartphones 6", 2 Powerbanks,
   1 Tablet 10"); drei optionale Uhrenhalter mit Ladeadapter-Aufnahme
   sind eigene Druckteile (watch_row = 0: nicht montiert). Zum Drucken
   unter "Ausgabe" ein Teil waehlen und als STL laden; "Zusammenbau"
   zeigt alles (nur Vorschau).

   Grundflaeche: base_w x base_d mm. Stapel von unten nach oben:
      Schubladen-Ebene = Bodenplatte + 3 Waende (vorn offen) + Schublade
      Netzteil-Ebene  = Platte + 4 Waende (geschlossen), Kabel rechts
     Rack            = Rack-Platte + (n_slots + 1) Quer-Fins

   Stecksystem: Kein Druckteil ist groesser als eine Platte oder eine
   Wand. Alle Waende, Fins und Schubladen-Teile werden einzeln und FLACH
   gedruckt (nur 3-5 mm hoch) und nur zusammengesteckt - ohne Schrauben,
   Kleber oder Stifte.
      1. Wand -> Platte: Jede Wand steht mit ihrer Unterkante auf der
         Platte. Zwei schmale Zapfen (10 x 3 x 6 mm, mittig in der
         Wanddicke) an der Unterkante ragen durch die Platte und 3 mm in
         die geschlossenen Taschen an der Oberkante der Wand darunter.
         Die Zapfen sitzen mit wenig Luft (fit_tenon): die Verbindung
         haelt durch Reibung, laesst sich aber wieder loesen.
      2. Wand -> Wand (Ecken): Ausklinkungen an den Enden von Vorder- und
         Rueckwand, die Seitenwaende stecken darin.
      3. Platten: Die Bodenplatte (unterste Platte, 7 mm dick) hat keine
         Zapfen, nur geschlossene Taschen fuer die Zapfen der untersten
         Waende. Alle Platten darueber (Decke der Schubladen-Ebenen, Boden
         des Netzteil-Fachs) haben nur durchgehende, schmale Loecher: die
         Zapfen der Waende darueber greifen durch sie in die Taschen der
         Waende darunter.
      4. Geschlossene Taschen an allen Waenden: Die Taschen an der
         Oberkante jeder Wand (auch der Netzteil-Waende) sind nur so breit
         wie die schmalen Zapfen und mittig in der Wanddicke; an beiden
         Wandflaechen bleibt Material stehen (nur nach oben offen).
         Netzteil-Kasten -> Rack-Platte: Die Rack-Platte (immer ganz oben)
         hat an ihrer Unterseite acht schmale Zapfen (3 mm breit); sie
         greifen in die geschlossenen Taschen an der Oberkante der
         Netzteil-Waende.
    5. Fin -> Rack-Platte (Deckel): Die Rack-Platte ist zweischichtig -
       unten eine Wabenschicht, darueber eine Rillenschicht. Darin liegen
       5 Spalten nebeneinander, je Spalte 3 schmale Rillen (2 mm breit)
       durchgehend von vorn nach hinten; die Fins haben passende schmale
       Rippen mit einer Fussplatte auf dem Deck und lassen sich entlang
       der Rillen frei positionieren (Abstand selbst festlegen).
     6. Schublade: Blende mit Taschen, Seitenwaende, Rueckwand mit
        Ausklinkungen, Boden mit Nut und Feder (steckt in der Blende) - ebenfalls nur gesteckt.
    Rechte Waende: Die rechten Seitenwaende des Schubladen-Kastens und der
    Schublade sind im Zusammenbau Spiegelbilder der linken (gleiche
    Aussenflaeche, Waben-Haut innen, Zapfen oben) und deshalb eigene
    Druckteile (wall_side_r, drawer_side_r) - kein zweites Exemplar des
    linken Teils: Zapfen, Anschlagblock und Gabeln liegen nicht symmetrisch
    zur Wandmitte, ein nur gedrehtes Teil wuerde nicht passen.

   Rollen, Schienen, Auszugssperre (v4.4): Die Schublade steht auf vier
   losen Rollen in Gabeln an den Seitenwaenden (with_rollers) und ist
   dadurch um roller_d angehoben. Schienen an den Kasten-Seitenwaenden
   fuehren sie; Fanglaschen am Boden schlagen nach stop_travel mm Auszug
   auf Anschlagbloecke (with_stop).

    Rundungen (round_edges): nur Aussenkanten (Plattenrand,
   Fin-Oberkanten, Blende vorn, oberer Rand der Schubladen-Waende); alle
   Kanten in Steckverbindungen bleiben scharf. 12-Eck mit flachen
   Facetten oben/unten/am Scheitel (exakte Aussenmasse).

    Waben (wall_style): Hexagon-Oeffnungen (hex_c / hex_t) in Platten,
    Waenden, Fins, Blende und Schublade mit hex_border mm massivem Rand;
    massiv bleiben Nut, Zapfen, Taschen, Wandenden, Fin-Fuesse und
    -Oberkanten, die Kabelhalter und der 2-mm-Rahmen um jedes Kabel-
    Langloch (das volle Wabenmuster bleibt).
    Standard: "honeycomb_open" = Waben offen (keine Haut; beide Seiten
    zeigen die offenen Zellen, nichts wird ueber Zellen gedruckt).
    Option "honeycomb_skin": Haut (hex_skin mm) auf einer Seite.

    Drucklage: Jedes Teil liegt mit einer Flaeche auf dem Druckbett. Bei
    "Waben offen" ist die Lage gleichgueltig (durchgehende Oeffnungen). Bei
    "Waben mit Haut" liegt die Haut moeglichst auf dem Druckbett (erste
    Schicht, kein Ueberdrucken der offenen Zellen): dafuer werden
    die Platten (ausser der Bodenplatte), Schubladen-Boden, Schubladen-Seitenwaende und die
    Netzteil-Waende links/rechts zum Drucken gewendet (Module *_p); die
    Blende liegt bereits mit der Haut unten. Die Rack-Platte wird immer gewendet,
    weil ihre Zapfen in Einbaulage nach unten zeigen. Nicht gewendet werden koennen
    die Bodenplatte (Taschen oben), Rueckwaende (Blatt-Ausklinkung innen), Fins
    (Kabelhalter) und Kasten-Seitenwaende mit Schiene und Anschlagblock.

    Kabel: alle Oeffnungen in der RECHTEN Seitenwand des Netzteil-
    Kastens. Die Wand traegt dasselbe flaechige Wabenmuster wie die
    linke Wand (volle Flaeche, drei Reihen bei 45 mm). Die waagerechten
    Langloecher liegen mittig (Wandmitte) und haben einen 2 mm breiten
    massiven Rahmen (cable_frame): n_usb USB-C-Loecher (14 x 8 mm, das
    Steckergehaeuse bis ca. 11 x 6 mm passt liegend durch) und dahinter
    das Loch fuer das Netzkabel (C7, 21 x 11 mm). Der Rahmen ueberdeckt
    die Wabenstege, die ovalen Oeffnungen bleiben so klar erkennbar.

    Kabelhalter (with_holder): oben auf jedem Fin rechts ein niedriger
    C-Ring, der LAENGS auf der Fin-Oberkante sitzt (Kanal parallel zur
    Fin-Laenge, 12 mm lang, Kanalunterkante = Fin-Oberkante) und mit dem
    Fin mitgedruckt wird; ein Sattel in der Blattebene verbindet den Ring
    mit dem Blatt und laeuft als Nase (fin_holder_nose mm) ueber das
    Fin-Ende. Die Oeffnung zeigt nach oben: das Kabel wird von oben in
    den Schlitz gedrueckt, die Lippen schnappen ueber es hinweg. Es kommt
    von rechts aus dem Netzteil-Fach, laeuft laengs durch den Halter und
    faellt vor dem Halter zum USB-Port des Geraets ab. Alle Fins tragen
    den Halter an derselben Stelle (Einbaulage rechts, beginnend
    fin_holder_gap mm rechts neben dem rechten Ende der Geraete), damit
    keines mit seiner Front anstoesst. Hinter einem Tablet-Fach ist der
    Fin hoch (fin_h_tab); dort wird der Halter nach hinten versetzt, weil
    die Rueckflaeche des Tablets hinter der Fin-Oberkante ansteigt.

   Uhrenhalter (watch_galaxy / watch_withings / watch_xplora): Je ein
   Halter fuer Galaxy Watch 7 BT (runder Ladeadapter Samsung EP-OR900),
   Withings ScanWatch (runder Lade-Puck) und Xplora Kidzi (Magnet-Pogo-
   Ladekabel). Jeder Halter hat EINEN Fuss im Rillenraster (eine Spalte
   mit drei durchgehenden schmalen Rippen, wie ein Fin-Fuss) und steckt
   in einer der fuenf Spalten; drei Halter stehen nebeneinander in den
   Spalten 0, 2 und 4 (Abstand 70 mm bei base_w = 210) statt des Fins.
   Die Rillen laufen durchgehend von vorn nach hinten, sodass Fin- und
   Uhrenhalter-Reihen frei entlang der Rillen gesteckt werden koennen.
   Jeder Halter ist eine handgelenkaehnliche Saeule (52 x 32 mm, umlaufend
   rund 161 mm), um die die Uhr mit GESCHLOSSENEM Band von oben gelegt
   wird (Band um die Saeule, wie um ein Handgelenk). Der Ladeadapter sitzt
   in einer nach vorn offenen U-Aufnahme in der
   Vorderflaeche; die Uhr liegt seitlich (12-6 waagerecht) mit der
   Rueckseite auf dem Adapter, das Display zeigt nach vorn. Die
   Adapter-Oberflaeche steht watch_proud mm ueber der Vorderflaeche. Die
   Saeule ist um watch_lean = 5 Grad nach hinten geneigt: der Puck zeigt
   leicht nach oben und liegt auf seinem Taschenboden (faellt nicht nach
   vorn heraus), Druck ohne Stuetzen. Das Ladekabel laeuft oben aus der
   offenen U-Aufnahme heraus. Die Halter sind hohl (keine Waben: 3,5 mm
   Wand, Kammer nach oben offen) und werden aufrecht auf dem Fuss gedruckt
   (Fussrippen mit Fussplatte, Auslauf 10 x 12 auf 52 x 32 mm in 21 mm
   Hoehe, Saeule; Puck-Mitte watch_h = 70 mm ueber dem Deck,
   Saeulenoberkante 97 mm ueber dem Deck) - keine Stuetzen. Um die Halterreihe muessen zwei Faecher davor und zwei
   dahinter leer bleiben (slot = "none"); Beispiel: n_slots = 8,
   watch_row = 9.

   Druck: Jedes Teil wird in seiner Drucklage ausgegeben (liegend,
   Unterseite auf z = 0), keine Stuetzen.
   ===================================================================== */

/* [Ausgabe] */
// Zu druckendes Teil. "Zusammenbau" zeigt alles (nur Vorschau); zum Drucken ein Teil wählen und als STL herunterladen.
part = "assembly"; // [assembly:Zusammenbau (Vorschau), layout:Alle Teile nebeneinander (Vorschau), rack_only:Rack (Vorschau), psu_only:Netzteil-Kasten (Vorschau), drawer_level_only:Schubladen-Kasten (Vorschau), drawer_exploded:Schublade (Vorschau), base_plate:Bodenplatte (unterste Platte, nur mit Taschen), plate:Platte (Decke der Schubladen-Ebenen, Boden des Netzteil-Fachs), rack_plate:Rack-Platte (Waben + Rillen, mit Zapfen), wall_back:Rückwand Schubladen-Kasten, wall_side:Seitenwand Schubladen-Kasten links, wall_side_r:Seitenwand Schubladen-Kasten rechts (Spiegelbild), psu_wall_fb:Netzteil-Wand vorn und hinten, psu_wall_side:Netzteil-Wand links, psu_wall_cable:Netzteil-Wand rechts mit Kabel-Löchern, fin:Fin Standard, fin_rear:Fin hinter Tablet-Fach (hoch), watch_galaxy:Uhrenhalter Galaxy Watch 7 (Ladeadapter EP-OR900), watch_withings:Uhrenhalter Withings ScanWatch (Lade-Puck), watch_xplora:Uhrenhalter Xplora Kidzi (Magnet-Ladekabel), drawer_front:Blende der Schublade, drawer_bottom:Boden der Schublade, drawer_side:Seitenwand der Schublade links, drawer_side_r:Seitenwand der Schublade rechts (Spiegelbild), drawer_back:Rückwand der Schublade, roller:Rolle]
// Geräte im Zusammenbau anzeigen
show_devices = true;

/* [Gerätehalterungen] */
// Anzahl der Fächer (1 bis 8). Jedes Fach hat vor und hinter sich einen Fin.
n_slots = 6; // [1:1:8]
// Fach 1 (vorderstes)
slot_1 = "pbank"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 2
slot_2 = "pbank"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 3
slot_3 = "phone"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 4
slot_4 = "phone"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 5
slot_5 = "phone"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 6
slot_6 = "tablet"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 7
slot_7 = "none"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]
// Fach 8 (hinterstes)
slot_8 = "none"; // [none:leer, pbank:Powerbank, phone:Smartphone, tablet:Tablet]

/* [Schubladen] */
// Anzahl der Schubladen-Ebenen (jede Ebene: Bodenplatte, 3 Wände, Schublade)
drawer_levels = 1; // [1:1:4]
// Höhe einer Schubladen-Ebene in mm (inkl. Bodenplatte)
drawer_h = 100; // [60:5:160]
// Schublade auf Rollen (4 lose Rollen in Gabeln an den Seitenwänden)
with_rollers = true;
// Ausziehsperre (Fanglaschen am Schubladen-Boden, Anschlagblöcke und Schienen an den Kastenwänden)
with_stop = true;

/* [Netzteil-Fach] */
// Innenhöhe des Netzteil-Fachs in mm (40: zwei Waben-Reihen, ab 45 drei Reihen in allen vier Wänden)
psu_h_inner = 45; // [40:1:120]

/* [Kabeldurchlässe] */
// Anzahl der USB-Langlöcher in der rechten Netzteil-Wand (üblicherweise so viele wie Fächer)
n_usb = 6; // [0:1:8]
// Loch für das Netzkabel (C7-Stecker)
with_c7 = true;

/* [Wände] */
// Bauart der Platten, Wände, Fins, Blende und Schublade
wall_style = "honeycomb_open"; // [honeycomb_open:Waben offen, honeycomb_skin:Waben mit Haut, solid:Massiv]
// Waben auch in den Bodenplatten (sonst geschlossene Platten)
hex_plate = true;

/* [Kabelhalter] */
// Kabelhalter (C-Ring, liegt längs oben auf der Fin-Oberkante, Öffnung nach oben) mitdrucken
with_holder = true;
// Innendurchmesser der Kabelhalter in mm (passend zum Kabel, z. B. 4,4 für nylonummantelte USB-Kabel)
holder_d = 4.4; // [3:0.2:8]

/* [Uhrenhalter] */
// Höhe der Puck-Mitte über der Rack-Platte in mm (Fins sind 40 bzw. 80 mm hoch; die Uhr mit geschlossenem Band wird von oben über die Säule gelegt)
watch_h = 70; // [70:5:90]
// Luft in der Ladeadapter-Aufnahme in mm (0.4 = 0.2 je Seite)
watch_fit = 0.4; // [0.2:0.1:1]
// Fin-Reihe, in der die drei Uhrenhalter statt eines Fins sitzen (1 = vorn ... n_slots+1 = hinten; 0 = nicht montiert). Ringsum zwei Fächer leer lassen (slot = "none"); Beispiel: n_slots = 8, watch_row = 9 (Fächer 1-6 wie Standard, 7-8 leer).
watch_row = 0; // [0:1:9]

/* [Box] */
// Breite der Box in mm (höchstens 250: die Bodenplatte muss auf das 256-mm-Druckbett des P1S/X1C passen)
base_w = 210; // [160:5:250]
// Tiefe der Box in mm. Das Rack braucht seine Rack-Tiefe (Konsole: "Rack-Tiefe"); ggf. hier erhöhen.
base_d = 145; // [145:5:220]

/* [Erweitert] */
// Steck-Luft fuer Fin-Fuesse, Schublade und Rollen: Schlitz/Nut/Tasche = Teil + Luft (0.1 = fest sitzend; bei strammem Sitz erhöhen, bei lockerem Sitz verringern)
fit = 0.1; // [0:0.05:0.6]
// Luft für die Zapfen in Taschen und Platten-Löchern (0.1 = fest sitzend, hält durch Reibung; 0.2 = leicht gangbar; bei zu festem Sitz erhöhen)
fit_tenon = 0.1; // [0:0.05:0.6]
// Wandstärke der Kästen
wall = 5; // [3:1:8]
// Plattenrand: so breit ist der Rand außen an jeder Platte massiv (die Zapfen-Löcher liegen darin)
rim_w = 3; // [2:1:6]
// Plattendicke
plate_t = 3; // [2:0.5:5]
// Fin-Stärke
fin_t = 2.9; // [2:0.1:4]
// Höhe der Fins (ohne Fuß)
fin_h = 40; // [25:5:70]
// Höhe der Fins hinter einem Tablet-Fach (ohne Fuß)
fin_h_tab = 80; // [50:5:120]
// Fachbreite Smartphone und Powerbank
slot_ph = 20; // [15:1:40]
// Fachbreite Tablet
slot_tab = 25; // [15:1:45]
// Rundung der Außenkanten (false = alle Kanten scharf)
round_edges = true;
// Ecken-Radius der Platten und der Blende im Grundriss
corner_r = 4; // [0:1:10]
// Zellweite der Waben (Abstand der gegenüberliegenden Seiten)
hex_c = 6; // [4:0.5:12]
// Steg zwischen den Wabenzellen (= 4 Perimeter à 0,42 mm)
hex_t = 1.7; // [0.8:0.1:3]
// Massiver Rand um jede Wabenfläche
hex_border = 10; // [4:1:15]
// Dicke der Waben-Haut auf der Innenseite (nur bei "Waben mit Haut"; eine Schicht = 0,2)
hex_skin = 0.2; // [0.2:0.2:0.8]
// Smartphone inkl. Hülle: [Länge, Höhe (steht hoch), Dicke]
phone = [146, 70, 11];
// Powerbank inkl. Hülle: [Länge, Höhe (steht hoch), Dicke]
pbank = [140, 70, 16];
// Tablet inkl. Hülle: [Länge, Höhe (steht hoch), Dicke]
tablet = [250, 160, 8];

/* [Hidden] */
explode = 0;             // 1 = Explosionszeichnung (Vorschau)
cut_y   = 0;             // > 0 = Schnittansicht: alles vor y = cut_y abschneiden (Vorschau)
// Welche Kanten (ueber die Dicke) gerundet werden: [y = 0, y = D, x = 0, x = L] in Drucklage.
// Gerundet werden nur Kanten, die im Zusammenbau AUSSEN liegen; Kanten in
// Steckverbindungen (Wand-Ober-/Unterkanten und -Enden, Schubladen-Innenteile) bleiben scharf.
no_round  = [false, false, false, false];   // Waende, Schubladen-Boden: alles scharf
top_round = [false, true,  false, false];   // Schubladen-Waende: nur die obere Kante (Rand der offenen Schublade)
$fn       = 48;

// ------------------------- Abgeleitete Werte --------------------------
// Pruefskripte setzen no_output = 1 vor dem include, damit die Ausgabe nicht laufen wird
// (`use` importiert keine Variablen, `include` schon).
hex_cut  = wall_style != "solid";                        // massive Variante = keine Waben
skin_t   = wall_style == "honeycomb_skin" ? hex_skin : 0;   // Waben-Haut (0 = durchgehende Oeffnungen)

slot_types = [slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8];
slot_dev   = [for (i = [0 : n_slots - 1]) slot_types[i]];                     // Geraet je Fach
// true, wenn Fach k (0-basiert) leer oder ausserhalb der Box liegt (fuer den Platz der Uhrenhalter)
function slot_is_free(k) = k < 0 || k >= n_slots || slot_dev[k] == "none";
// Uhrenhalter-Reihe r (1-basiert, Fin i = r - 1): zwei Fächer davor (i - 2, i - 1) und zwei dahinter (i, i + 1)
// müssen leer sein, damit die runde Auflage nirgends an Fins oder Geräte stößt (Fach j 0-basiert: j = r-3 .. r).
function watch_slots_free(r) = len([for (j = [max(0, r - 3) : min(n_slots - 1, r)]) if (!slot_is_free(j)) 1]) == 0;
slots      = [for (d = slot_dev) d == "tablet" ? slot_tab : slot_ph];          // Fachbreiten von vorn nach hinten

// ----------------------------- Grundmasse -----------------------------
psu_h     = psu_h_inner + plate_t;    // Hoehe der Netzteil-Ebene (inkl. Platte)

// --------------------------- Stecksystem v6 ---------------------------
// Prinzip: Zapfen unten, Taschen oben. Jede Wand traegt an ihrer UNTERKANTE
// zwei schmale Zapfen (tenon_l x tenon_h, quer zur Wand deck_tenon_w breit und
// mittig in der Wanddicke) und an ihrer OBERKANTE zwei GESCHLOSSENE Taschen
// (notch_h tief, deck_pocket_w breit und mittig in der Wanddicke; an beiden
// Wandflaechen bleibt Material stehen). Der Zapfen einer Wand reicht durch die
// Platte unter ihr (plate_t) und grip mm in die Tasche der Wand darunter; die
// Platten-Loecher und die Taschen der Bodenplatte sind ebenfalls nur
// deck_pocket_w breit. Die Zapfen der Rack-Platte greifen direkt in die
// Taschen an der Oberkante der Netzteil-Waende. Die Bodenplatte hat keine
// Zapfen, nur Taschen. Die Verbindungen halten allein durch Reibung (Luft
// fit_tenon) - kein Formschluss gegen Abheben, alles laesst sich wieder trennen.
chan_d      = 1;             // Tiefe der umlaufenden Nut im Schubladen-Boden
chan_slack  = 0.3;           // Luft zwischen Wand und Nut der Schublade bzw. Schiene und Rueckwand
grip        = 3;             // Greiftiefe: so tief reicht ein Zapfen in die Tasche der Wand darunter
tenon_l     = 10;            // Zapfen-Laenge (entlang der Wand)
tenon_h     = plate_t + grip;   // Zapfen-Hoehe unter der Wand-Unterkante: 6 (Platte + Greiftiefe)
tenon_in    = 6;             // Zapfen-Abstand vom Wand-Ende (hinter der Blatt-Ausklinkung)
notch_h     = grip + 0.3;    // Tasche an der Wand-Oberkante: 3,3 mm
pocket_h    = plate_t + notch_h;     // Taschen-Tiefe der Bodenplatte: 6,3 (Zapfen-Ende 0,3 mm ueber dem Taschenboden)
base_t      = 7;             // Dicke der Bodenplatte (Taschenboden 0,7 mm)
// Geschlossene Taschen fuer alle Waende (v6.5, vorher nur an den Netzteil-Waenden fuer die Rack-Platte):
// Die Zapfen aller Waende und der Rack-Platte sind schmaler als die Wand (deck_tenon_w) und mittig in
// der Wanddicke; die Taschen an der Oberkante jeder Wand, die Platten-Loecher und die Taschen der
// Bodenplatte sind deck_pocket_w breit. So bleibt an beiden Wandflaechen Material stehen.
deck_tenon_w  = max(1.2, min(3.0, wall - 1.6));   // Zapfenbreite quer zur Wand: 3 bei wall = 5 (Tasche 3,1 -> 0,95 mm Wand je Seite)
deck_pocket_w = deck_tenon_w + fit_tenon;         // Breite der geschlossenen Tasche und der Platten-Loecher quer zur Wand: 3,1

dw_h        = drawer_h - plate_t;                   // Hoehe der Schubladen-Kasten-Waende: 97
pw_h        = psu_h_inner;                          // Hoehe der Netzteil-Kasten-Waende: 45
yf_closed   = rim_w + wall / 2 + fit;             // Seitenwand-Anfang im geschlossenen Kasten: 5,6
side_open   = base_d - 2 * rim_w - wall / 2 - fit; // Seitenwand im offenen Kasten (vorn im Rand beginnend): 136,4
side_closed = base_d - 2 * yf_closed;             // Seitenwand im geschlossenen Kasten: 133,6
// Zapfen-Mitten in Kasten-Koordinaten (x der langen Waende, y der Seitenwaende),
// symmetrisch zur Kantenmitte, damit Platten-Loecher und Taschen uebereinstimmen
tp_long   = [rim_w + tenon_in + tenon_l / 2, base_w - rim_w - tenon_in - tenon_l / 2];   // vorn / hinten (Kasten-x)
tp_side   = [rim_w + tenon_in + tenon_l / 2, base_d - rim_w - tenon_in - tenon_l / 2];   // links / rechts (Kasten-y)
tp_long_o = [for (p = tp_long) p - rim_w];            // lange Waende (Wand beginnt bei Kasten-x = rim_w): 11 / 193
tp_side_o = [for (p = tp_side) p - rim_w];            // offener Kasten (Wand beginnt bei Kasten-y = rim_w): 11 / 128
tp_side_c = [for (p = tp_side) p - yf_closed];       // geschlossener Kasten (Wand beginnt bei yf_closed): 8,3 / 125,3

// ------------------------------- Rack (v6.3: Wabenschicht + Rillenschicht mit durchgehenden Rillen) -------------------------------
// Die Rack-Platte ist jetzt zweischichtig: unten die Wabenschicht (plate_t, Waben wie die
// uebrigen Platten, unter den Fussflaechen massiv), darueber die Rillenschicht (tab_h = plate_t).
// Die Fin-Fuesse sind keine Quadrate mehr, sondern schmale Rippen (fin_tabs = 5 Spalten
// nebeneinander, fin_ribs = 3 Rippen nebeneinander je Spalte). Die Rippen laufen in
// Einbaulage von vorn nach hinten (y) und stecken in 15 durchgehenden schmalen Rillen,
// die nur in die obere Schicht geschnitten sind (Rillenboden = Wabenschicht). Die Rillen
// laufen von vorn bis hinten durch, ohne Unterbrechung: Fins und Uhrhalter lassen sich
// entlang der Rillen frei positionieren, der Abstand zwischen ihnen ist frei waehlbar.
// Die Uhrhalter nutzen dasselbe Rillenraster: eine Spalte (3 Rippen) je Halter.
tab_h      = plate_t;         // Hoehe der Rillenschicht = Hoehe der Fuss-Rippen
rack_t     = plate_t + tab_h; // Gesamtdicke der Rack-Platte: 6 (Wabenschicht + Rillenschicht)
fin_h_std  = fin_h;           // Hoehe der Standard-Fins
fin_sh     = 8;               // Auflage: so lang liegt jedes Blatt-Ende auf der Platte (der Fuss ist entsprechend kuerzer)
fin_tabs   = 5;               // Spalten je Fin (= 5 Gruppen nebeneinander in der Rack-Platte)
fin_tab_l  = 10;              // Breite einer Fussplatte / Spalte (Laengsrichtung x)
fin_foot_d = 12;              // Tiefe des Fussbereichs (Rippen laufen in y = Drucklage z)
fin_ribs   = 3;               // schmale Rippen/Rillen nebeneinander je Spalte (5 x 3 = 15 durchgehende Rillen)
fin_rib_w  = 2;               // Breite einer schmalen Rippe/Rille (x)
fin_rib_gap = (fin_tab_l - fin_ribs * fin_rib_w) / (fin_ribs + 1);               // Rand/Steg zwischen den Rippen: 1,0
function fin_rib_x(j) = fin_rib_gap + j * (fin_rib_w + fin_rib_gap);             // Anfang der j-ten Rippe in der Spalte: 1 / 4 / 7
fin_flange_t = 1.2;           // Fussplatte auf der Rack-Platte (verbindet die Rippen mit Blatt/Saeule; 3 Perimeter)
fin_overlap  = 0.02;          // Ueberlappung der Fussplatte mit Blatt/Auslauf (eine geschlossene Schale; Auflage +0,02)
fin_rib_embed = 0.2;          // Rippen ragen so weit in die Fussplatte (volle Verschmelzung, eine Schale)
fin_rib_inset = 0.02;         // Rippen enden so weit vor den Stirnkanten der Fussplatte (keine kantengleichen Flaechen)
fin_foot_h = tab_h - fit;     // Hoehe der Fuss-Rippen (unten fit Luft zum Rillenboden)
fin_base_h = fin_foot_h + fin_flange_t;   // Hoehe der Fussplatten-Oberseite im Druckteil (Blatt/Saeule beginnen hier)
fin_r      = 6;               // Radius der abgerundeten oberen Ecken der Fins (Seitenprofil)
fin_er     = fin_t / 2;       // Kanten-Radius der Fins (obere Kante, Stirnkanten), max. fin_t/2; 0 = scharf
fin_x0     = rim_w + 19;     // Fin-Anfang: 22 mm Platz seitlich (Waben der Rack-Platte, Zapfen der Netzteil-Waende darunter)
fin_len    = base_w - 2 * fin_x0;
fin_foot_l = fin_len - 2 * fin_sh;                               // Laenge des Fussbereichs (Mitte des Fusses): 150
fin_tab_gap = (fin_foot_l - fin_tabs * fin_tab_l) / (fin_tabs - 1);   // Abstand zwischen den Spalten: 25
function fin_tab_x(k) = fin_sh + k * (fin_tab_l + fin_tab_gap);       // Anfang der k-ten Spalte in Drucklage-x
fin_foot   = 5;               // massiver Fuss der Fins auf der Platte (Wabenfreier Bereich ueber der Blatt-Unterkante)
fin_cap    = 3;               // massive Oberkante der Fins (Auflage der Geraete)

// --------------------- Geraete (inkl. Huelle) -------------------------
// [ Laenge (X) , Hoehe (Z, steht hoch) , Dicke (Y) ]
function dev_dims(name) =
  name == "phone"  ? phone  :
  name == "pbank"  ? pbank  :
  name == "tablet" ? tablet :
                     [0, 0, 0];

// Fin hinter Fach i - 1 (i = 0: vorderster Fin, i = n_slots: hinterster Fin). Hinter einem Tablet-Fach ist der
// Fin hoch (fin_h_tab), weil das Tablet breiter als die Fins ist.
function fin_is_tab(i) = i > 0 && slot_dev[min(i, n_slots) - 1] == "tablet";
// Alle Fins stehen gleich (Halter in Einbaulage rechts oben auf der Rueckseite), nur die Hoehe unterscheidet sich.
function fin_h_i(i)  = fin_is_tab(i) ? fin_h_tab : fin_h;

// ------------------------------ Kabel --------------------------------
// Alle Kabel-Oeffnungen liegen in der RECHTEN Seitenwand des Netzteil-
// Kastens. Die Wand ist eine ganz normale, flaechige Wabenwand wie die linke
// (volle Flaeche, Rand hex_border); die Langloecher liegen WAAGERECHT
// (liegend) und mittig (Wandmitte) und sind von einem 2 mm breiten massiven
// Rahmen umgeben (cable_frame, siehe wall slot_frame): der Rahmen ueberdeckt
// die Wabenstege rund um das Loch, die ovale Oeffnung bleibt in der
// Wabenwand klar erkennbar. Gleichmaessig von vorn nach hinten: je USB-Loch
// eines, dahinter das Netzkabel-Loch.
// Langloecher [Breite entlang der Wand, Hoehe] - gross genug fuer den Stecker:
// USB-C: Stecker-Gehaeuse bis ca. 11 x 6 mm passt liegend durch 14 x 8 mm;
// Netzkabel (C7-Stecker, "Acht"-Kupplung): 21 x 11 mm.
usb_slot = [14, 8];
c7_slot  = [21, 11];
cable_slots_list = concat([for (i = [0 : n_usb - 1]) usb_slot], with_c7 ? [c7_slot] : []);
cable_y0    = rim_w + wall + fit;             // zwischen den Ausklinkungen vorn
cable_y1    = base_d - rim_w - wall - fit;     // und hinten

// y-Vorderkante des i-ten Fins (vorn = 0)
function fy(i) = i <= 0 ? 0 : fy(i - 1) + fin_t + slots[i - 1];
// Rack-Tiefe: Rand + Fachbreiten + (n_slots + 1) Fins + Fussstreifen (fin_foot_d) + halbe
// Plattendicke (rack_t/2, damit die Rillen innerhalb der gerundeten Deckflaeche liegen).
// Der hinterste Fussstreifen endet rack_t/2 vor der Hinterkante der Deckflaeche.
rack_d = rim_w + fy(n_slots) + fin_foot_d + rack_t / 2;   // 160,4 (Blatt-Rueckkante bei 148,3)

// ---------------------- Rollen, Schienen, Auszugssperre (v4.4) ----------------------
// Mit Rollen (with_rollers) steht die Schublade auf vier Rollen: jede
// Seitenwand traegt unten zwei Gabeln (mitgedruckt, in der Wandebene) mit
// einem Loch, in dem die Nabe der Rolle laeuft. Die Rolle wird von innen
// durch das Gabelloch gesteckt; der Pilz am Nabenende schnappt hinter der
// Gabel und haelt sie. Die Schublade steht dadurch "lift" hoeher, die
// Blende bleibt mit panel_gap Luft ueber der Platte. Schienen auf den
// Innenflaechen der Kasten-Seitenwaende fuehren sie (mit Rollen oder mit
// Auszugssperre), und eine Fanglasche an jeder hinteren Ecke des
// Schubladen-Bodens schlaegt nach stop_travel mm Auszug auf einen
// Anschlagblock an der Kastenwand (with_stop).
roller_d      = 12;                // Rollen-Durchmesser
roller_t      = 2.5;               // Staerke der Rollenscheibe
roller_gap    = 0.5;               // Luft zwischen Scheibe und Gabel
hub_d         = 3.3;               // Nabe aussen (laeuft im Gabelloch fork_hole)
hub_bore      = 1.7;               // Nabe innen (duenne Wand, die sich ueber den Pilz dehnt)
hub_len       = 4.5;               // Nabulaenge ab Scheibe: 3 mm Gabel + 0,5 Luft + 1 mm Pilz
cap_d         = 4.0;               // Pilz am Nabenende (haelt die Rolle hinter der Gabel)
cap_h         = 0.5;               //   Hoehe
cap_ch        = 0.5;               //   Anfasung unten (Einfuehrhilfe, 45 Grad)
fork_hole     = 3.5;               // Loch in der Gabel
fork_w        = 14;                // Gabelbreite (Tiefenrichtung)
fork_drop     = 13;                // Gabelhoehe unter der Seitenwand-Unterkante (1 mm ueber der Platte)
roller_y      = [56, 116];        // Rollen-Mitten (Tiefenrichtung) in Schubladen-Koordinaten
lift          = with_rollers ? roller_d : 0;   // Anhebung der Schublade durch die Rollen
panel_gap     = 2;                 // Luft zwischen Blenden-Unterkante und Platten-Oberseite
rail_w        = 2.7;               // Schienen-Dicke (von der Wand-Innenflaeche; 0,3 mm Luft zur Schublade)
rail_h        = 3;                 // Schienen-Hoehe
with_rails    = with_rollers || with_stop;     // Schienen fuehren die Schublade (Rollen oder Sperre)
rail_z        = drawer_h - 40;     // Schienen-Unterkante, Station z (Platten-Unterkante = 0)
stop_travel   = 45;                // Auszug bis zum Anschlag
stop_len      = 8;                 // Laenge des Anschlagblocks (Tiefenrichtung)
stop_h        = 8;                 // Hoehe des Anschlagblocks
catch_w       = 2;                 // Fanglasche am Boden: Breite ueber die Aussenkante
catch_len     = 6;                 //   Laenge (Tiefenrichtung)

// ------------------------------ Fin-Kabelhalter (v5.2) ------------------------------
// Jeder Fin traegt rechts in Einbaulage oben auf seiner Oberkante einen kleinen Kabelhalter,
// der LAENGS sitzt: ein niedriger C-Ring, sein Kanal verlaeuft parallel zur Fin-Laenge
// (fin_holder_len mm lang), die Kanalunterkante liegt fin_holder_lift mm ueber der Fin-Oberkante
// (0 = das Kabel liegt auf dem Fin auf). Der Ring steht mit seiner vordersten Rundung buendig mit
// der Blattvorderseite und ragt nach hinten aus dem Blatt. Drucklage: Fin liegt, der Ring steht
// mit seiner Unterseite auf dem Druckbett, der Schlitz zeigt senkrecht nach oben - kein
// schwebendes Material, keine Stuetzen. Ein Sattel in der Blattebene fuellt die Waben unter dem
// Ring, verbindet den Ring mit dem Blatt und laeuft als Nase (bis fin_holder_nose mm ueber das
// Blattende) unter dem Ring mit. Die Oeffnung zeigt in Einbaulage nach oben: das Kabel wird von
// oben in den Schlitz (fin_holder_neck) gedrueckt, die Lippen schnappen ueber es hinweg. Es kommt
// von rechts aus dem Netzteil-Fach, laeuft laengs durch den Halter und faellt vor dem Halter zum
// USB-Port des Geraets ab. Der Halter beginnt fin_holder_gap mm rechts neben dem rechten Ende der
// Geraete (Geraete stehen mittig); kein Geraet stoesst mit seiner Front an den Halter. Das im
// Fach VOR dem Fin stehende Geraet lehnt sich an die Fin-Oberkante; ist es breiter als der
// Abstand der Geraete-Enden (Tablet), erreicht seine Rueckflaeche den x-Bereich des Halters und
// steigt hinter der Fin-Oberkante an - dort wird der Halter um fin_holder_shift nach hinten
// versetzt (mindestens fin_holder_clr mm Luft zur Geraete-Rueckflaeche).
fin_holder_d     = holder_d;                                   // Innendurchmesser des Kabelrings (nylonumwickelte USB-Kabel: ca. 4 mm)
fin_holder_wall  = 1.2;                                        // Wandstaerke des Rings
fin_holder_len   = 12;                                         // Laenge des Halters entlang der Fin (Kabelrichtung)
fin_holder_neck  = fin_holder_d - 0.4;                         // Schlitzweite zwischen den Lippen (Kabel schnappt seitlich ein)
fin_holder_lift  = 0;                                         // Luft zwischen Fin-Oberkante und Kanalunterkante (0 = Kabel liegt auf dem Fin auf)
fin_holder_clr   = 1.0;                                       // Luft zwischen Haltervorderseite und Rueckflaeche eines anlehnenden Geraets
fin_holder_gap   = 1;                                         // Luft zwischen dem rechten Geraete-Ende und dem Halter
fin_holder_x0    = (base_w + max(phone[0], pbank[0])) / 2 + fin_holder_gap;      // Einbaulage x des Halter-Anfangs (rechts neben den Geraeten)
fin_holder_nose  = max(0, -fin_holder_xc0());                // Halter ragt so weit ueber das Fin-Ende hinaus (Platzbedarf im Layout)
function fin_holder_ro()      = fin_holder_d / 2 + fin_holder_wall;             // Aussenradius des Rings
function fin_holder_yc(h)     = fin_base_h + h + fin_holder_lift + fin_holder_d / 2; // Ring-Mitte (Hoehe) in Drucklage
function fin_holder_zc(shift) = fin_holder_ro() + shift;                        // Ring-Mitte (Dicke) in Drucklage: vorderste Rundung buendig mit der Blattvorderseite
function fin_holder_protr()   = 2 * fin_holder_ro() - fin_t;                    // so weit ragt der Halter hinten aus dem Blatt (ohne Versatz)
function fin_holder_top()     = fin_holder_d + fin_holder_wall;                // so weit ragt der Halter ueber die Fin-Oberkante
// Versatz nach hinten: Geraet d = [Breite, Hoehe, Dicke] im Fach der Breite w lehnt an die Oberkante eines Fins der Hoehe hf.
// Nur ein Geraet, das breiter als der Abstand der Geraete-Enden ist, erreicht den Halter; seine Rueckflaeche
// liegt hinter der Fin-Oberkante bei (Hoehe ueber der Oberkante) * tan(Neigung). Vorderster Ringpunkt:
// Fin-Oberkante + fin_holder_d/2 + (Aussenradius - 1).
function fin_holder_shift_dev(d, w, hf) =
  d[0] <= 2 * fin_holder_x0 - base_w ? 0
  : (fin_holder_d + fin_holder_wall - 1) * tan(lean(w, hf, d[2])) + fin_holder_clr;
function fin_holder_shift(i) =
  i <= 0 ? 0 : fin_holder_shift_dev(dev_dims(slot_dev[min(i, n_slots) - 1]), slots[min(i, n_slots) - 1], fin_h_i(i));
function fin_holder_shift_std() = max([for (d = [phone, pbank]) fin_holder_shift_dev(d, slot_ph, fin_h)]);   // Standard-Fin: kein Tablet-Fach davor
function fin_holder_shift_tab() = fin_holder_shift_dev(tablet, slot_tab, fin_h_tab);                           // Fin hinter einem Tablet-Fach

// ------------------------------ Uhrenhalter (v6.4: Saeule mit Band umlaufend, Puck vorn) ------------------------------
// Drei Uhrenhalter mit je EINEM Fuss im Rillenraster der Rack-Platte: eine Spalte (10 mm breit)
// mit drei schmalen, durchgehenden Rippen nebeneinander (wie ein Fin-Fuss, aber nur eine
// Spalte). Sie stecken in drei der fuenf Spalten (statt des Fins), nebeneinander in den
// Spalten 0, 2 und 4 (Abstand 70 mm bei base_w = 210); ihre Lage in Fin-Reihenrichtung (y)
// ist wie bei den Fins frei entlang der durchgehenden Rillen waehlbar.
// Jeder Halter ist eine handgelenkaehnliche Saeule (watch_col_w x watch_col_d, Eckenradius watch_col_r),
// um die eine Uhr mit GESCHLOSSENEM Band von oben gelegt wird: das Band umschliesst die Saeule
// wie ein Handgelenk (Umfang watch_col_perim, rund 161 mm), die Uhr liegt mit der Rueckseite auf
// dem Ladeadapter an der Vorderflaeche, das Display zeigt nach vorn (12-6 waagerecht, Uhr also
// seitlich). Die Vorderflaeche ist um watch_lean = 5 Grad nach hinten geneigt (Puck zeigt leicht
// nach oben); die Saeule ist ein gerades Prisma mit horizontalem Querschnitt, das nach oben um
// (z - zfl) * tan(watch_lean) nach hinten wandert.
// Der Ladeadapter sitzt in einer U-Aufnahme in der Vorderflaeche: unten folgt die Tasche dem
// Adapterumriss (rund bzw. abgerundetes Rechteck), nach oben ist sie als breiter Kanal bis zur
// Saeulen-Oberkante offen (Druck ohne Stuetzen, Adapter von oben einsetzbar, Kabel laeuft oben
// heraus). Die Tasche ist watch_depth(i) = Adapterhoehe - watch_proud tief, sodass die
// Adapter-Oberflaeche watch_proud mm vor der Vorderflaeche steht und die Uhr flach darauf liegt.
// Weil die Flaeche nach hinten geneigt ist, drueckt das Gewicht den Puck an den Taschenboden.
// Form: Fuss (drei Rippen 2 x 2,9 mm, 12 mm lang in y, + Fussplatte 10 x 12 x 1,2 mm), Auslauf
// 10 x 12 -> 52 x 32 (watch_flare_h = 21; in x 45 Grad, in y flacher), Saeule bis watch_top_z() + watch_col_top.
watch_col_w   = 52;             // Breite der Saeule (x; Halter-Abstand 70 -> 18 mm Luft)
watch_col_d   = 32;             // Tiefe der Saeule (y, Grundriss)
watch_col_r   = 4;              // Eckenradius der Saeule im Grundriss
watch_col_top = 27;             // Saeulen-Ueberstand ueber die Puck-Mitte (haelt das geschlossene Band)
watch_col_perim = 2 * (watch_col_w + watch_col_d) - (8 - 2 * 3.14159265) * watch_col_r;   // ~161 mm
watch_foot_w  = fin_tab_l;      // Breite der Fussplatte / Grundriss des 45-Grad-Auslaufs: 10
watch_flare_h = max((watch_col_w - watch_foot_w) / 2, (watch_col_d - fin_foot_d) / 2);   // Auslaufhoehe: 21 (x 45 Grad, y flacher)
watch_lean    = 5;              // Neigung der Saeule nach hinten (Grad; Puck zeigt 5 Grad nach oben)
watch_proud   = 0.4;            // so weit steht der Ladeadapter ueber die Vorderflaeche (Uhr liegt auf dem Adapter)
watch_wall    = 3.5;            // Wandstaerke der hohlen Saeule (Seiten und Boden)
watch_back_min = 3.5;           // Material hinter der Adaptertasche bzw. hinter der Hohlkammer (Rueckwand)
watch_slots   = [0, 2, 4];      // Spalten der Fin-Reihe: 1., 3. und 5. Spalte (Abstand 70 mm bei base_w = 210)

// Standard-Ladeadapter: [Form (0 = rund, 1 = abgerundetes Rechteck), Breite x, Tiefe y, Hoehe, Eckradius]
// 1 = Galaxy Watch 7 BT: Samsung EP-OR900, runder Puck Ø 29.3 x 6.8 mm (Uhr Ø 44.4 x 9.7 bzw. Ø 40.4 x 9.7 mm)
// 2 = Withings ScanWatch: runder Lade-Puck Ø 35 x 9.5 mm (Uhr Ø 42 x 13.7 bzw. Ø 38.4 x 13.2 mm)
// 3 = Xplora Kidzi: Magnet-Pogo-Stecker, ca. 10 x 20 x 4.5 mm, Kabel nach oben (Uhr 48 x 41 x 14 mm).
//     Die Stecker-Maße sind nicht oeffentlich; die Tasche ist grosszuegig (10.4 x 20.4 mm).
//     Groessere Stecker: Werte in watch_adapter anpassen.
function watch_adapter(i) =
  i == 1 ? [0, 29.3, 29.3, 6.8, 14.65] :
  i == 2 ? [0, 35.0, 35.0, 9.5, 17.5] :
  i == 3 ? [1, 10.0, 20.0, 4.5, 3.5] :
           [0, 0, 0, 0, 0];
function watch_pocket_w(i)     = watch_adapter(i)[1] + watch_fit;
function watch_pocket_d(i)     = watch_adapter(i)[2] + watch_fit;
function watch_depth(i)        = watch_adapter(i)[3] - watch_proud;   // Tiefe der Adaptertasche ab Vorderflaeche
// Puck-Mitte (Drehpunkt der Uhr) in Teil-Koordinaten; Fuss-Unterkante = 0, Deck-Oberseite = fin_foot_h.
// watch_h ist die Hoehe der Puck-Mitte ueber der Deck-Oberseite (Einbaulage).
function watch_top_z()         = fin_foot_h + watch_h;
function watch_floor_l(i)      = -watch_depth(i);                      // Taschenboden in Kopf-Koordinaten (Vorderflaeche = 0)
// Saeulen-Mitte y auf Hoehe z: Saeule lehnt sich ab dem Auslauf (zfl) nach hinten
function watch_col_y(z)        = (z - (fin_base_h + watch_flare_h)) * tan(watch_lean);
function watch_face_y()        = watch_col_y(watch_top_z()) - watch_col_d / 2;   // Vorderflaeche bei Puck-Mitte
// Hohlkammer der Saeule (nach oben offen): hinten hinter der Adaptertasche (watch_back_min), rundum watch_wall
function watch_cav_w()         = watch_col_w - 2 * watch_wall;
function watch_cav_d()         = watch_col_d - watch_depth(2) - 2 * watch_back_min;
function watch_cav_yoff()      = watch_depth(2) / 2;   // Mitte der Kammer liegt so weit hinter der Saeulen-Mitte
// Fuss-Mitten in Einbaulage: x = Mittellinie der k-ten Spalte, y = Mitte der Fin-Reihe i
// (Vorschau/Standardposition; im Raster sind die Rillen durchgehend, y ist frei waehlbar)
function watch_x(k) = fin_x0 + fin_tab_x(k) + fin_tab_l / 2;
function watch_y(i) = fyr(i) + fin_foot_d / 2;
// Uhrgehaeuse (nur fuer Vorschau/Tests), in Kopf-Koordinaten: [Breite x (12-6 waagerecht), Hoehe y, Dicke]
function watch_case_dims(i) =
  i == 1 ? [44.4, 44.4, 9.7] :
  i == 2 ? [42.0, 42.0, 13.7] :
  i == 3 ? [48.0, 41.0, 14.0] :
           [0, 0, 0];

// 2D-Umriss eines Adapters/einer Tasche (Mitte im Ursprung): rund oder abgerundetes Rechteck
module watch_shape_2d(w, d, r, round_shape) {
  if (round_shape) circle(d = w, $fn = 48);
  else translate([-w / 2, -d / 2]) polygon(rrect(w, d, r, 0, 8));
}
// Grundriss der Saeule (2D, Mitte im Ursprung)
module watch_col_2d() {
  translate([-watch_col_w / 2, -watch_col_d / 2])
    polygon(rrect(watch_col_w, watch_col_d, watch_col_r, 0, 8));
}
// Grundriss der Hohlkammer (2D, Mitte im Ursprung)
module watch_cavity_2d() {
  translate([-watch_cav_w() / 2, -watch_cav_d() / 2])
    polygon(rrect(watch_cav_w(), watch_cav_d(), 1.5, 0, 4));
}
// Kopf-Koordinaten: Vorderflaeche = z 0, +z = Display-Normale (nach vorn, 5 Grad nach oben),
// +y = Saeulenachse nach oben (entlang der Vorderflaeche), +x = waagerecht. Der Ursprung liegt
// in der Puck-Mitte auf der Vorderflaeche.
module watch_head_frame(i) {
  translate([0, watch_face_y(), watch_top_z()]) rotate([90 - watch_lean, 0, 0]) children();
}
// Obere Ende des offenen U-Kanals in Kopf-Koordinaten (etwas ueber die Saeulen-Oberkante hinaus)
function watch_cut_top() = (watch_col_top + 2) / cos(watch_lean) + 2;
// U-Aufnahme in der Vorderflaeche: Adapterumriss + senkrechter Kanal nach oben (offen bis zur
// Saeulen-Oberkante). Extrusion entlang +z (nach vorn) aus der Tasche heraus.
module watch_pocket_cut(i) {
  a  = watch_adapter(i);
  z0 = watch_floor_l(i);
  pw = watch_pocket_w(i);
  translate([0, 0, z0])
    linear_extrude(-z0 + 1)
      union() {
        watch_shape_2d(pw, watch_pocket_d(i), a[4], a[0] == 0);
        translate([-pw / 2, 0]) square([pw, watch_cut_top()]);   // Kanal nach oben offen (Druck, Einsetzen, Kabel)
      }
}
// Fuss (Rippen + Fussplatte), 45-Grad-Auslauf 10 x 12 -> 52 x 32 und Saeule (nach hinten geneigt),
// mit der U-Aufnahme in der Vorderflaeche.
module watch_post(i) {
  zfl  = fin_base_h + watch_flare_h;
  ztop = watch_top_z() + watch_col_top;
  zcav = zfl + watch_wall;                                                              // Boden der Hohlkammer (Saeule bleibt unten stabil)
  difference() {
    union() {
      for (j = [0 : fin_ribs - 1])                                                        // drei schmale Rippen in den Rillen
        translate([-fin_tab_l / 2 + fin_rib_x(j), -fin_foot_d / 2 + fin_rib_inset, 0])
          cube([fin_rib_w, fin_foot_d - 2 * fin_rib_inset, fin_foot_h + fin_rib_embed]);
      // Fussplatte 10 x 12 auf dem Deck; um fin_overlap ueber fin_base_h hinaus, damit sie den Auslauf ueberlappt
      translate([-fin_tab_l / 2, -fin_foot_d / 2, fin_foot_h])
        cube([fin_tab_l, fin_foot_d, fin_flange_t + fin_overlap]);
      hull() {                                                                            // 45-Grad-Auslauf 10 x 12 -> 52 x 32
        translate([-watch_foot_w / 2, -fin_foot_d / 2, fin_base_h])
          cube([watch_foot_w, fin_foot_d, 0.02]);
        translate([0, watch_col_y(zfl - 0.02), zfl - 0.02]) linear_extrude(0.02) watch_col_2d();
      }
      hull() {                                                                            // Saeule, nach hinten geneigt (setzt am Auslauf bei zfl an)
        translate([0, watch_col_y(zfl), zfl]) linear_extrude(0.02) watch_col_2d();
        translate([0, watch_col_y(ztop - 0.04), ztop - 0.04]) linear_extrude(0.04) watch_col_2d();
      }
    }
    watch_head_frame(i) watch_pocket_cut(i);
    // Hohlkammer (nach oben offen, Kammerboden zcav): spart Material, die Wand bleibt 3,5 mm stark
    hull() {
      translate([0, watch_col_y(zcav) + watch_cav_yoff(), zcav]) linear_extrude(0.02) watch_cavity_2d();
      translate([0, watch_col_y(ztop + 1) + watch_cav_yoff(), ztop + 1]) linear_extrude(0.02) watch_cavity_2d();
    }
  }
}
// Uhrenhalter i in Drucklage = Einbaulage (Fuss-Rippen unten auf dem Druckbett, Saeule oben)
module watch(i) {
  watch_post(i);
}
// Ladeadapter und Uhr (nur Vorschau/Tests, Halter-Koordinaten): Adapter steht auf dem Taschenboden,
// Uhr liegt flach auf dem Adapter (Rueckseite bei watch_proud vor der Vorderflaeche, Display nach vorn).
module watch_adapter_demo(i) {
  a = watch_adapter(i);
  watch_head_frame(i) translate([0, 0, watch_floor_l(i)])
    linear_extrude(a[3]) watch_shape_2d(a[1], a[2], a[4], a[0] == 0);
}
module watch_case_demo(i) {
  d = watch_case_dims(i);
  watch_head_frame(i) translate([0, 0, watch_proud])
    if (i == 1 || i == 2) cylinder(d = d[0], h = d[2], $fn = 48);
    else linear_extrude(d[2]) translate([-d[0] / 2, -d[1] / 2]) polygon(rrect(d[0], d[1], 8, 0, 8));
}
// Drei Uhrenhalter in Fin-Reihe i (0..n_slots), Reihenfolge von links: Galaxy, Withings, Xplora
module watch_row_at(z, i) {
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_x(watch_slots[m]), watch_y(i), z]) watch(m + 1);
}
// Vorschau: Adapter und Uhren in einer montierten Fin-Reihe (nur bei show_devices)
module watch_demo_row(z, i) {
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_x(watch_slots[m]), watch_y(i), z]) {
      color("#30343a") watch_adapter_demo(m + 1);
      color("#3d4450") watch_case_demo(m + 1);
    }
}

// ------------------------------ Schublade ------------------------------
dwt      = 3;                    // Wandstaerke der Schublade
dt       = 3;                    // Bodenstaerke der Schublade
dz0      = dt - chan_d;                      // Wand-Unterkante im Schubladen-Boden: 2
dchan_w  = dwt + chan_slack;     // Nut im Schubladen-Boden
body_w   = base_w - 2 * rim_w - 2 * wall - 6;   // 188 (3 mm Luft je Seite zu den Kastenwaenden)
body_d   = base_d - 20;                      // Einschubtiefe: 125
body_h   = drawer_h - plate_t - 1 - lift - dz0;   // Hoehe des Schubladen-Korpus: 82 (mit Rollen)
dx0      = (base_w - body_w) / 2;            // 11
panel_w  = base_w - 1;                       // 209 (0,5 mm Luft je Seite)
panel_h  = drawer_h - plate_t - 1 - (with_rollers ? panel_gap : 0);   // 96 (mit Rollen 94: 1 mm Luft zur Platte darueber, panel_gap darunter)
panel_t  = 4;
pk_d     = 3;                                // Taschentiefe in der Blende (Seitenwaende und Feder des Bodens); 1 mm Blende bleibt stehen
handle_w  = 60;                              // Griff auf der Blende: Breite
handle_h  = 8;                               //   Hoehe der Griffleiste (volle Rundung = halbe Hoehe)
handle_d  = 12;                              //   steht so weit vor die Blende
handle_y  = panel_h / 2;                     //   Mitte der Blende ueber ihrer Unterkante
d_h      = body_h - dz0;                     // Wandhoehe der Schublade: 80
d_front  = panel_t - pk_d + fit;             // Seitenwand-Anfang (in der Blendentasche): 1,1
d_back   = panel_t + body_d - dwt / 2 - fit; // Seitenwand-Ende (in der Rueckwand-Ausklinkung): 127,4
dside_len = d_back - d_front;                // 125,3
// Rollen-Mitte in Station-z: die Rolle steht mit roller_d / 2 ueber der Platten-Oberseite
roller_cz = plate_t + roller_d / 2;                    // 9
fork_cy   = roller_cz - plate_t - dz0 - lift;         // Rollenachse in Seitenwand-Koordinaten (Hoehe): -8
// Rueckkante des Anschlagblocks in Wand-x der Kasten-Seitenwand: Vorderkante der Fanglasche
// (Kasten-y = body_d - catch_len + panel_t - (panel_t - rim_w)) nach stop_travel Auszug, minus rim_w
stop_x1   = body_d - catch_len - stop_travel;         // 74
// Mitte der Fanglasche in Wand-y der Kasten-Seitenwand (Wand-Unterkante = Platten-Oberseite); ohne Rollen liegt sie
// direkt ueber der Platte, der Block beginnt dann an der Wand-Unterkante.
stop_y0   = max(0, lift + dt / 2 - stop_h / 2);   // mit Rollen 9,5, ohne Rollen 0

// ------------------------------ Pruefungen ------------------------------
assert(n_slots >= 1 && n_slots <= 8, "n_slots muss zwischen 1 und 8 liegen");
assert(drawer_levels >= 1, "drawer_levels muss mindestens 1 sein");
assert(n_usb >= 0 && n_usb <= 8, "n_usb muss zwischen 0 und 8 liegen");
assert(len(cable_slots_list) == 0 ||
       (cable_y1 - cable_y0 - cable_len(len(cable_slots_list) - 1)) / (len(cable_slots_list) + 1) >= 1.5,
       "Kabel-Loecher passen nicht nebeneinander in die Netzteil-Wand (Anzahl verringern oder Box tiefer machen)");
assert(body_h >= 20, "Schubladen-Ebene zu niedrig (drawer_h erhoehen)");
assert(fin_tabs >= 2 && fin_tab_gap >= 2, "Box zu schmal fuer die Fin-Fuesse (base_w erhoehen)");
assert(holder_d >= 3 && holder_d <= 8, "holder_d muss zwischen 3 und 8 liegen");
assert(watch_row >= 0 && watch_row <= n_slots + 1, "watch_row muss zwischen 0 und n_slots + 1 liegen");
assert(watch_row == 0 || watch_slots_free(watch_row),
       "Die Fin-Reihe mit den Uhrenhaltern braucht Platz: zwei Fächer davor und zwei dahinter leer (slot = none; z.B. n_slots = 8, watch_row = 9)");
assert(watch_row == 0 || 2 * (fin_tab_l + fin_tab_gap) >= watch_col_w + 2,
       "Drei Uhrenhalter nebeneinander brauchen mehr Platz zwischen den Fin-Spalten (base_w erhoehen)");
assert(watch_h >= 70 && watch_h <= 90,
       "watch_h muss zwischen 70 und 90 mm liegen (die Uhr mit geschlossenem Band muss ueber die Saeule passen)");
assert(watch_top_z() >= fin_base_h + watch_flare_h + 10,
       "watch_h zu klein fuer die Saeule (die Puck-Mitte muss ueber dem Auslauf liegen)");
assert(watch_col_w - 2 * watch_col_r >= max(watch_pocket_w(1), watch_pocket_w(2), watch_pocket_w(3)) + 4,
       "Saeule zu schmal fuer die Adapter-Aufnahme (watch_col_w erhoehen)");
assert(watch_col_d >= watch_depth(2) + 2 * watch_back_min + 4,
       "Saeule zu flach fuer Adapter-Aufnahme und Hohlkammer (watch_col_d erhoehen)");

// Summe der Langloch-Breiten 0..k (k = -1 -> 0)
function cable_len(k, i = 0, s = 0) = (i > k || i >= len(cable_slots_list)) ? s : cable_len(k, i + 1, s + cable_slots_list[i][0]);

// Senkrechtes Langloch: Breite w entlang X, Hoehe hh entlang Y, Tiefe entlang Z (0..d)
module vslot(w, hh, d) {
  hull() {
    translate([0, -(hh - w) / 2, 0]) cylinder(d = w, h = d);
    translate([0,  (hh - w) / 2, 0]) cylinder(d = w, h = d);
  }
}

// Langloch in beliebiger Lage: Breite w entlang X, Hoehe hh entlang Y, Tiefe entlang Z (0..d) - ein
// senkrechtes Langloch (vslot, Rundung = kuerzeres Mass), quer gelegt, wenn die Breite die groessere ist
module lslot(w, hh, d) {
  if (w > hh) rotate([0, 0, 90]) vslot(hh, w, d);
  else vslot(w, hh, d);
}

// Senkrechtes Langloch als 2D-Flaeche: Breite w entlang X, Hoehe hh entlang Y, Mitte im Ursprung
module vslot2d(w, hh) {
  hull() {
    translate([0, -(hh - w) / 2]) circle(d = w);
    translate([0,  (hh - w) / 2]) circle(d = w);
  }
}

// ======================================================================
//  Abgerundete Platte: Grundriss L x D mit Ecken-Radius rr, Dicke t.
//  Mit round_edges sind die mit "edges" ausgewaehlten Kanten ueber die Dicke
//  voll gerundet (Radius t/2), die uebrigen scharf. Der Koerper besteht nur
//  aus einfachen Grundkoerpern - ein um t/2 verkleinerter, extrudierter
//  Grundriss (Kern), Rohre (Zylinder) entlang der gerundeten Kanten und
//  Viertel-Ringe an den runden Ecken. Ohne round_edges: 2D-Grundriss mit
//  runden Ecken, extrudiert.
// ======================================================================
// Punkte des um re verkleinerten Grundrisses (Mittellinie der Kanten-Rundung)
function rrect(L, D, rr0, re, n = 8) =
  let (rr = max(rr0, re), R = rr - re, m = R > 0.01 ? n : 0, q = 90 / max(m, 1))
    concat(
      m > 0 ? [for (k = [0 : m]) [rr - R * cos(k * q),     rr - R * sin(k * q)]]      : [[re, re]],
      m > 0 ? [for (k = [0 : m]) [L - rr + R * sin(k * q), rr - R * cos(k * q)]]      : [[L - re, re]],
      m > 0 ? [for (k = [0 : m]) [L - rr + R * cos(k * q), D - rr + R * sin(k * q)]]   : [[L - re, D - re]],
      m > 0 ? [for (k = [0 : m]) [rr - R * sin(k * q),     D - rr + R * cos(k * q)]]  : [[re, D - re]]);

// Rechteck (x0, y0)-(x1, y1) mit eigenem Radius je Ecke (unten links, unten rechts,
// oben rechts, oben links; 0 = rechter Winkel), gegen den Uhrzeigersinn wie rrect.
function rrect4(x0, y0, x1, y1, r00, r10, r11, r01, n = 8) =
  let (q = 90 / max(n, 1))
    concat(
      [for (k = [0 : r00 > 0.01 ? n : 0]) [x0 + r00 * (1 - cos(k * q)), y0 + r00 * (1 - sin(k * q))]],
      [for (k = [0 : r10 > 0.01 ? n : 0]) [x1 - r10 * (1 - sin(k * q)), y0 + r10 * (1 - cos(k * q))]],
      [for (k = [0 : r11 > 0.01 ? n : 0]) [x1 - r11 * (1 - cos(k * q)), y1 - r11 * (1 - sin(k * q))]],
      [for (k = [0 : r01 > 0.01 ? n : 0]) [x0 + r01 * (1 - sin(k * q)), y1 - r01 * (1 - cos(k * q))]]);

// Rohr (Zylinder) entlang x bzw. y, Achse auf Hoehe z. Das 12-Eck ist um 15 Grad
// gedreht (halbe Facette): so liegt keine Knotenkante auf der Hoehe der Rohrachse
// (= Mitte der Dicke). Ein Strahl genau in der Mittelebene trifft sonst eine
// Kantenecke; Bambu Studios Pruefung auf "umgekehrte Flaechen" (Strahlentest mit
// float32-Koordinaten) verwirft so einen Treffer und meldet fälschlich eine
// Rueckseite. Mit der Drehung trifft der Strahl die Facettenmitte.
// tube_r: Umradius eines n-Ecks, dessen Facetten (nicht die Ecken) auf dem Radius r liegen -
// so bleiben Aussenmass, Ober- und Unterseite exakt auf r.
function tube_r(r, n = 12) = r / cos(180 / n);
module tube12(r, h) { rotate([0, 0, 180 / 12]) cylinder(r = tube_r(r), h = h, $fn = 12); }
module tube_x(r, x0, x1, y, z) { translate([x0, y, z]) rotate([0, 90, 0]) tube12(r, x1 - x0); }
module tube_y(r, y0, y1, x, z) { translate([x, y0, z]) rotate([-90, 0, 0]) tube12(r, y1 - y0); }

// Viertel-Ring (Torus-Segment) um (cx, cy) auf Hoehe z, Radius R, Rohr-Radius r,
// ab Winkel a0 (Grad) ueber 90 Grad. Kreuzt das Rohr die Achse (R <= r,
// z. B. Wand: Ecken-Radius 4, Kanten-Radius 2,5), uebernimmt eine Kugel-Kette
// den Bogen (15-Grad-Schritte, Abweichung von der idealen Flaeche < 0,01 mm).
module torus_seg(R, r, cx, cy, z, a0) {
  if (R > r + 0.01)
    translate([cx, cy, z]) rotate([0, 0, a0])
      rotate_extrude(angle = 90, $fn = 12)
        translate([R, 0, 0]) rotate(180 / 12) circle(r = tube_r(r), $fn = 12);   // Profil wie die Rohre gedreht (Facette am Scheitel)
  else
    for (k = [0 : 6])
      translate([cx + R * cos(a0 + 15 * k), cy + R * sin(a0 + 15 * k), z]) sphere(d = 2 * r, $fn = 12);
}

// Kern-Extrusion eines Grundrisses (Punkteliste) von z0 bis z1. cut = true: die
// 2D-Nachfolger (hex_2d) werden vor dem Extrudieren aus dem Grundriss geschnitten
// (ein Knoten statt hunderten Prisma-Schnitten).
module ext(pts, z0, z1, cut = true) {
  translate([0, 0, z0]) linear_extrude(z1 - z0)
    if (cut && $children > 0) difference() {
      polygon(pts);
      for (i = [0 : $children - 1]) children(i);
    } else polygon(pts);
}

// Kern mit Waben-Haut: skin = "top" (Haut an z1, die Wabenoefnungen an z0 - die Flaeche
// bei z1 ist geschlossen), "bottom" (Haut an z0), "none" (Waben durchgehend oder keine).
module core_z(pts, z0, z1, skin = "top") {
  s = skin_t > 0 && $children > 0 ? skin_t : 0;
  if (skin == "top" && s > 0) {
    if (z1 - z0 > s + 1e-6) ext(pts, z0, z1 - s) { if ($children > 0) for (i = [0 : $children - 1]) children(i); }
    ext(pts, z1 - s, z1, false);
  } else if (skin == "bottom" && s > 0) {
    ext(pts, z0, z0 + s, false);
    if (z1 - z0 > s + 1e-6) ext(pts, z0 + s, z1) { if ($children > 0) for (i = [0 : $children - 1]) children(i); }
  } else
    ext(pts, z0, z1) { if ($children > 0) for (i = [0 : $children - 1]) children(i); }
}
module core(pts, t, skin_top = true) { core_z(pts, 0, t, skin_top ? "top" : "bottom") { if ($children > 0) for (i = [0 : $children - 1]) children(i); } }

// Abgerundete Platte: Ein optionaler 2D-Nachfolger (z. B. hex_2d) wird aus dem Kern-Grundriss
// geschnitten - vor dem Extrudieren, in 2D (siehe ext).
// edges = [Kante y = 0, Kante y = D, Kante x = 0, Kante x = L]: nur diese Kanten ueber die
// Dicke sind gerundet (Radius t/2) - Rundungen nur an Kanten, die im Zusammenbau aussen
// liegen. Kanten in Steckverbindungen bleiben scharf (volle Auflage, kein Spalt).
// Eine Grundriss-Ecke ist nur gerundet (Radius rr), wenn beide Kanten daran gerundet sind;
// sonst bleibt sie ein rechter Winkel, und das Rohr der gerundeten Kante endet dort flach.
// flat = true: flache Unterseite (Kanten scharf), nur die Oberkanten sind gerundet (
// Blende - sonst beruehrten die Rundungs-Rohre die Platten-Oberseite nur tangential).
// skin_top: Seite der Waben-Haut (siehe core) - true = Oberseite (z = t).
module rbox(L, D, t, rr, flat = false, skin_top = true, edges = [true, true, true, true], er) {
  re = is_undef(er) ? t / 2 : er;    // Kanten-Radius (Standard t/2: Kanten ueber die volle Dicke gerundet)
  if (round_edges && !flat) {
    rrm = max(rr, re);                                           // Eckzentren = Ecken des verkleinerten Grundrisses
    R  = rrm - re;
    ex0 = edges[2]; ex1 = edges[3]; ey0 = edges[0]; ey1 = edges[1];
    full = t > 2 * re + 1e-6;                                    // Kanten nicht voll gerundet: Mantel zwischen Ober- und Unterkante
    if (full)                                                    // Mantel mit vollem Grundriss zwischen den beiden Rundungen
      core_z(rrect(L, D, rrm, 0), re, t - re, "none") {
        if ($children > 0) for (i = [0 : $children - 1]) children(i);
      }
    core(rrect4(ex0 ? re : 0, ey0 ? re : 0, L - (ex1 ? re : 0), D - (ey1 ? re : 0),
                ex0 && ey0 ? R : 0, ex1 && ey0 ? R : 0, ex1 && ey1 ? R : 0, ex0 && ey1 ? R : 0), t, skin_top) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
    tx0 = ex0 ? rrm : 0;  tx1 = L - (ex1 ? rrm : 0);              // Rohre: an runden Ecken bis zum Eckzentrum
    ty0 = ey0 ? rrm : 0;  ty1 = D - (ey1 ? rrm : 0);
    for (zz = full ? [re, t - re] : [re]) {                       // Kanten unten (und oben, wenn nicht voll gerundet)
      if (ey0) tube_x(re, tx0, tx1, re, zz);
      if (ey1) tube_x(re, tx0, tx1, D - re, zz);
      if (ex0) tube_y(re, ty0, ty1, re, zz);
      if (ex1) tube_y(re, ty0, ty1, L - re, zz);
      for (c = [[ex0 && ey0, rrm, rrm, 180], [ex1 && ey0, L - rrm, rrm, 270],
                [ex1 && ey1, L - rrm, D - rrm, 0], [ex0 && ey1, rrm, D - rrm, 90]])   // runde Ecken
        if (c[0])
          if (R > 0.01) torus_seg(R, re, c[1], c[2], zz, c[3]);
          else translate([c[1], c[2], zz]) sphere(d = 2 * re, $fn = 12);
    }
  } else if (round_edges) {
    rrm = max(rr, re);
    R  = rrm - re;
    core_z(rrect(L, D, rrm, 0), 0, t - re, skin_top ? "none" : "bottom") {   // voller Grundriss bis t/2, scharfe Unterseite
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
    translate([0, 0, t - re]) {
      core_z(rrect(L, D, rrm, re), 0, re, skin_top ? "top" : "none") {       // Kern oben
        if ($children > 0) for (i = [0 : $children - 1]) children(i);
      }
      tube_x(re, rrm, L - rrm, re, 0);                                 // Kanten
      tube_x(re, rrm, L - rrm, D - re, 0);
      tube_y(re, rrm, D - rrm, re, 0);
      tube_y(re, rrm, D - rrm, L - re, 0);
      for (c = [[rrm, rrm, 180], [L - rrm, rrm, 270], [L - rrm, D - rrm, 0], [rrm, D - rrm, 90]])   // runde Ecken
        if (R > 0.01) torus_seg(R, re, c[0], c[1], 0, c[2]);
        else translate([c[0], c[1], 0]) sphere(d = 2 * re, $fn = 12);
    }
  } else
    core(rrect(L, D, rr, 0), t, skin_top) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
}

// Zelle (Mitte cu, cv, Eckradius R) berueht den Bereich a = [u0, v0, u1, v1] (je inkl. Steg)?
function rect_hit(cu, cv, R, a) =
  cu + hex_c / 2 + hex_t > a[0] && cu - hex_c / 2 - hex_t < a[2] &&
  cv + R + hex_t > a[1] && cv - R - hex_t < a[3];

function any_hit(cu, cv, R, avoid, i = 0) =
  i >= len(avoid) ? false :
  rect_hit(cu, cv, R, avoid[i]) ? true : any_hit(cu, cv, R, avoid, i + 1);


//  Waben: Hexagon-Zellen (Spitzen oben/unten) in einer rechteckigen
//  Flaeche u in [u0,u1], v in [v0,v1]. Alle Teile liegen in Drucklage
//  (Flaeche in XY), die Zellen werden entlang Z geschnitten (Mitte w,
//  Dicke d). Zellen, die einen der "avoid"-Bereiche [u0,v0,u1,v1]
//  beruehren, entfallen (Kabel-Loecher, Taschen, Schlitze).
// ======================================================================
// Mittelpunkte aller Zellen im Bereich u in [u0,u1], v in [v0,v1]; die Reihen beginnen an der Unterkante v0.
// Zellen, die einen der "avoid"-Bereiche [u0,v0,u1,v1] beruehren, entfallen (Kabel-Loecher, Taschen, Schlitze).
function hex_centers(u0, u1, v0, v1, avoid = []) =
  let (R = hex_c / sqrt(3), p = hex_c + hex_t, dy = p * sqrt(3) / 2,
       nx = floor((u1 - u0 - 2 * hex_t) / p), ny = floor((v1 - v0 - 2 * hex_t - 2 * R) / dy),
       eps = 1e-3)                              // Toleranz gegen Rundungsfehler an den Grenzen
    [for (j = [0 : ny], i = [0 : nx + 1])
      let (cu = u0 + hex_t + hex_c / 2 + i * p + (j % 2 ? p / 2 : 0),
           cv = v0 + hex_t + R + j * dy)
      if (cu - hex_c / 2 >= u0 + hex_t - eps && cu + hex_c / 2 <= u1 - hex_t + eps &&
          cv - R >= v0 + hex_t - eps && cv + R <= v1 - hex_t + eps && !any_hit(cu, cv, R, avoid))
      [cu, cv]];

// Waben als 2D-Flaeche (Spitzen oben/unten). Wird vor dem Extrudieren aus dem
// Grundriss subtrahiert - ein Knoten statt hunderten Prisma-Schnitten.
module hex_2d(u0, u1, v0, v1, avoid = []) {
  for (c = hex_centers(u0, u1, v0, v1, avoid))
    translate([c[0], c[1]]) rotate(30) circle(d = 2 * hex_c / sqrt(3), $fn = 6);
}

// Waben als 3D-Schnitt entlang Z (Mitte w, Dicke d)
module hex_cells(u0, u1, v0, v1, w, d, avoid = []) {
  translate([0, 0, w]) linear_extrude(d + 2, center = true) hex_2d(u0, u1, v0, v1, avoid);
}

// Bereich um Rechtecke vergroessern
function grow(rs, g) = [for (r = rs) [r[0] - g, r[1] - g, r[2] + g, r[3] + g]];

// ======================================================================
//  Zapfen-Positionen (Platten-Koordinaten): 8 Rechtecke [x0,y0,x1,y1],
//  entlang der Wand ll lang, quer zur Wand hw breit, mittig im Wandstreifen
//  (rim_w .. rim_w + wall bzw. gegenueber). tenon_rects() = Locher der
//  Platten und Taschen der Bodenplatte (Lochbreite deck_pocket_w, Zapfenlaenge
//  + Luft fit_tenon); tenon_rects(deck_tenon_w, tenon_l) = Zapfen der Rack-Platte.
// ======================================================================
function tenon_rects(hw = deck_pocket_w, ll = tenon_l + fit_tenon) =
  let (tl = ll / 2, c0 = rim_w + wall / 2, c1 = base_w - rim_w - wall / 2, d1 = base_d - rim_w - wall / 2)
  concat(
    [for (x = tp_long) [x - tl, c0 - hw / 2, x + tl, c0 + hw / 2]],      // vorn
    [for (x = tp_long) [x - tl, d1 - hw / 2, x + tl, d1 + hw / 2]],      // hinten
    [for (y = tp_side) [c0 - hw / 2, y - tl, c0 + hw / 2, y + tl]],      // links
    [for (y = tp_side) [c1 - hw / 2, y - tl, c1 + hw / 2, y + tl]]       // rechts
  );

// Platten-Locher: Rechtecke der Zapfenpositionen, von der Platten-Oberseite depth tief (depth = t: durchgehend)
module plate_holes(t, depth) {
  for (r = tenon_rects())
    translate([r[0], r[1], t - depth]) cube([r[2] - r[0], r[3] - r[1], depth + 1]);
}

// Platten-Kern (Waben um die Zapfenpositionen ausgespart, ohne Locher). Kanten mit Radius plate_t/2
// gerundet - auch bei der dickeren Bodenplatte, damit die Taschen im vollen Material bleiben.
module plate_body(t = plate_t, skin_top = true) {
  rbox(base_w, base_d, t, corner_r, skin_top = skin_top, er = plate_t / 2)
    if (hex_cut && hex_plate)
      hex_2d(hex_border, base_w - hex_border, hex_border, base_d - hex_border, grow(tenon_rects(), 1.5));
}

// ======================================================================
//  Platte base_w x base_d x 3 (Decke der Schubladen-Ebenen, Boden des Netzteil-
//  Fachs): nur mit acht durchgehenden Lochern. Die Zapfen der Waende darunter
//  greifen durch sie hindurch in die Taschen der Waende darueber.
//  Drucklage = Einbaulage (Waben-Haut oben; mit Haut zum Drucken gewendet).
// ======================================================================
module plate()   { difference() { plate_body(); plate_holes(plate_t, plate_t); } }
module plate_p() { bed_flip(base_d, plate_t) plate(); }

// ======================================================================
//  Bodenplatte: unterste Platte des Stapels, base_t dick, keine Zapfen -
//  nur acht Taschen (pocket_h tief, von der Oberseite) fuer die Zapfen der
//  untersten Waende. Im Stapel liegt ihre Oberseite wie bei jeder Platte bei
//  level_z + plate_t (sie ragt nach unten). Drucklage = Einbaulage
//  (Taschen oben, Waben-Haut unten).
// ======================================================================
module base_plate()   { difference() { plate_body(base_t, skin_top = false); plate_holes(base_t, pocket_h); } }
module base_plate_p() { base_plate(); }

// ======================================================================
//  Rack-Platte base_w x rack_d x rack_t (6 mm) aus zwei Schichten:
//    unten Wabenschicht (plate_t, Waben wie die uebrigen Platten; unter den
//    Fussflaechen und Zapfen massiv),
//    darueber Rillenschicht (tab_h = plate_t) mit den schmalen Rillen.
//  5 Spalten (fin_tabs) nebeneinander, je Spalte fin_ribs (3) schmale Rillen
//  (fin_rib_w + fit breit) NEBENEINANDER; jede Rille laeuft von vorn bis hinten
//  durch (y = rim_w .. rack_d - rack_t/2), ohne Unterbrechung nach drei Rillen.
//  So lassen sich Fins und Uhrhalter entlang der Rillen frei positionieren und
//  der Abstand zwischen ihnen selbst festlegen. Die Uhrhalter nutzen je eine
//  Spalte. Die Rillen sind nur in die obere Schicht geschnitten, der Rillenboden
//  ist die massive untere Schicht. Dazu acht schmale Zapfen (deck_tenon_w x
//  tenon_l, grip mm) an der Unterseite fuer die geschlossenen Taschen an der
//  Oberkante der Netzteil-Waende.
//  Einbaulage: Zapfen unten; Drucklage: gewendet (rack_plate_p: Zapfen oben,
//  Rillen unten auf dem Bett; die 2,1-mm-Rillen werden von der unteren Schicht
//  als lange, gerade Bruecken ueberdeckt).
// ======================================================================
function fyr(i) = rim_w + fy(i);   // y-Vorderkante des i-ten Fins auf der Rack-Platte (Vorschau/Standardraster)
// Durchgehende Rillen in Einbaulage: [x0, y0, x1, y1] je Spalte k und Rippe j (mit Luft fit).
// Sie laufen ueber den gesamten Fussbereich von der Vorderkante der ersten Fin-Reihe
// (rim_w) bis zum Ende des hintersten Fussstreifens (rack_d - rack_t/2).
function rack_groove_y0() = rim_w;
function rack_groove_y1() = rack_d - rack_t / 2;
function rack_grooves() =
  [for (k = [0 : fin_tabs - 1], j = [0 : fin_ribs - 1])
    let (x0 = fin_x0 + fin_tab_x(k) + fin_rib_x(j))
    [x0 - fit / 2, rack_groove_y0(), x0 + fin_rib_w + fit / 2, rack_groove_y1()]];

// Zapfen-Profil (a = Laengsrichtung, z): von der Platten-Unterseite h nach unten, Spitze um c angefast
function tenon_poly(a0, a1, h, c) =
  [[a0, 0.5], [a1, 0.5], [a1, -h + c], [a1 - c, -h], [a0 + c, -h], [a0, -h + c]];
// Zapfen unterhalb einer Platte (z < 0) an den 8 Wandpositionen: w breit (quer zur Wand), h hoch
module plate_tenons(h, w = deck_tenon_w) {
  c = 1;                                                        // Anfasung der Zapfen
  for (r = tenon_rects(w, tenon_l))
    if (r[2] - r[0] > r[3] - r[1])                                 // vorn/hinten: Profil (x, z), entlang y extrudiert
      translate([0, r[3], 0]) rotate([90, 0, 0]) linear_extrude(r[3] - r[1]) polygon(tenon_poly(r[0], r[2], h, c));
    else                                                           // links/rechts: Profil (y, z), entlang x extrudiert
      translate([r[0], 0, 0]) rotate([0, 0, 90]) rotate([90, 0, 0]) linear_extrude(r[2] - r[0]) polygon(tenon_poly(r[1], r[3], h, c));
}

module rack_plate() {
  grooves = rack_grooves();
  tenons_r = tenon_rects(deck_tenon_w, tenon_l);
  av = concat(grow(grooves, 1.5), grow(tenons_r, 1.5));   // Fussflaechen und Zapfen bleiben massiv (Rillenboden)
  difference() {
    rbox(base_w, rack_d, rack_t, corner_r)
      if (hex_cut && hex_plate)
        hex_2d(hex_border, base_w - hex_border, hex_border, rack_d - hex_border, av);
    // Rillen nur in der oberen Schicht (z = plate_t .. rack_t); die untere Schicht bleibt als Boden stehen
    for (s = grooves)
      translate([s[0], s[1], plate_t - 0.01])
        cube([s[2] - s[0], s[3] - s[1], tab_h + 1.01]);
  }
  plate_tenons(grip, deck_tenon_w);
}

// ======================================================================
//  Wand in Wand-Koordinaten (Drucklage der Druckteile siehe *_p): x = Laenge, y = Hoehe
//  (0 = Unterkante bis h; Zapfen von -tenon_h bis 0), z = Staerke (0 = Aussenflaeche,
//  Haut bei z = t = Innenseite).
//  tpos   = Zapfen-Mitten entlang x: Zapfen an der Unterkante, Taschen an der Oberkante
//  rebate = Ausklinkung an beiden Enden (innere Haelfte der Staerke) fuer die Seitenwand
//  slots  = Kabel-Langloecher [[Mitte x, Mitte y, Breite, Hoehe], ...] (waagerecht oder senkrecht)
//  hex_area = Wabenbereich [x0, y0, x1, y1]; [] = [hex_border, hex_border, L - hex_border, h - hex_border]
//             (Seitenwaende Kasten: bis 5 mm unter die Oberkante, damit eine Wabenreihe mehr Platz hat)
//  slot_gap = Abstand der Zellen um die Langloecher (nur wirksam, wenn slot_frame = 0)
//  slot_frame = Breite der massiven Umrandung um jedes Langloch (> 0: das volle Wabenmuster bleibt,
//             keine Zelle wird ausgelassen; um jedes Langloch liegt ein massiver Rahmen dieser Breite,
//             der die Wabenstege darunter ueberdeckt) - Kabel-Wand
//  avoid_extra = zusaetzliche Bereiche [x0, y0, x1, y1] ohne Wabenzellen (Schiene, Anschlagblock)
//  pocket_w = Breite der geschlossenen Taschen an der Oberkante (Standard deck_pocket_w, mittig
//             in der Wanddicke; an beiden Wandflaechen bleibt Material stehen)
//  mir = true: Spiegelbild der Wand (rechtes Teil, gleiche Wand-Koordinaten). Zapfen, Taschen und
//         Langloecher liegen dann an gespiegelten Positionen (x -> L - x) und das Wabenmuster
//         ist gespiegelt - die Werte tpos/slots/avoid_extra beschreiben dabei immer die linke
//         Wand. Der Grundriss ist achsensymmetrisch; die Rundungs-Rohre werden nicht
//         gespiegelt (sie beruehren den Kern nur tangential, beim Spiegeln entarteten sie).
// ======================================================================
module wall(L, h, t, tpos, rebate = false, slots = [], hex = true, hex_area = [], avoid_extra = [], mir = false, slot_gap = 1.5, slot_frame = 0, pocket_w = deck_pocket_w) {
  c = 1;                                        // Anfasung der Zapfen
  ha = len(hex_area) ? hex_area : [hex_border, hex_border, L - hex_border, h - hex_border];
  tp3 = mir ? [for (tp = tpos) L - tp] : tpos;                 // Zapfen und Taschen (3D)
  sl3 = mir ? [for (s = slots) [L - s[0], s[1], s[2], s[3]]] : slots;   // Langloecher (3D)
  // Zellen um die Langloecher (ausser bei Rahmen) und die Taschen an der Oberkante auslassen
  avoid = concat(avoid_extra,
    slot_frame > 0 ? [] : [for (s = slots) [s[0] - s[2] / 2 - slot_gap, s[1] - s[3] / 2 - slot_gap, s[0] + s[2] / 2 + slot_gap, s[1] + s[3] / 2 + slot_gap]],
    [for (tp = tpos) [tp - tenon_l / 2 - fit_tenon / 2 - 1.5, h - notch_h - 1.5, tp + tenon_l / 2 + fit_tenon / 2 + 1.5, h + 1.5]]);
  difference() {
    union() {
      difference() {
        // Kern mit Waben (2D, vor dem Extrudieren geschnitten); Waben-Haut oben = Innenseite
        rbox(L, h, t, corner_r, edges = no_round) {
          if (hex_cut && hex)
            if (mir) mirror([1, 0, 0]) translate([-L, 0, 0]) hex_2d(ha[0], ha[2], ha[1], ha[3], avoid);
            else hex_2d(ha[0], ha[2], ha[1], ha[3], avoid);
        }
        // Blatt-Ausklinkung an den Enden: innen duenner, hier steckt die Seitenwand.
        // Der Boden der Ausklinkung liegt 0,3 mm unter der Mittelebene - auf ihr wuerde
        // ein Strahl genau entlang der Flaeche laufen (numerisch unbestimmt, siehe tube12).
        // Sie reicht nur ueber den Wandkoerper (nicht in die Zapfen).
        if (rebate)
          for (sx = [0, 1])
            translate([sx ? L - t - fit : -1, 0, t / 2 - 0.3])
              cube([t + fit + 1, h + 1, t + 1]);
      }
      // Umrandung der Kabel-Langloecher: jedes Langloch um slot_frame vergroessert (Stadium mit
      // demselben Mittelpunkt und derselben Laenge, nur breiter/hoeher) als massive Flaeche ueber
      // die ganze Wanddicke. Benachbarte Rahmen ueberlappen und bilden zwischen den Loechern einen
      // durchgehenden Steg; die Wabenzellen laufen darunter weiter (das volle Muster bleibt).
      if (slot_frame > 0)
        for (s = sl3)
          translate([s[0], s[1], 0]) lslot(s[2] + 2 * slot_frame, s[3] + 2 * slot_frame, t);
      // Zapfen unten (schmal und mittig in der Wanddicke; ragen durch die Platte darunter in die
      // geschlossenen Taschen der Wand darunter)
      for (tp = tp3)
        translate([0, 0, (t - deck_tenon_w) / 2])
          linear_extrude(deck_tenon_w)
            polygon([[tp - tenon_l / 2, 0.5], [tp + tenon_l / 2, 0.5],
                     [tp + tenon_l / 2, -tenon_h + c], [tp + tenon_l / 2 - c, -tenon_h],
                     [tp - tenon_l / 2 + c, -tenon_h], [tp - tenon_l / 2, -tenon_h + c]]);
    }
    // Kabel-Langloecher: 3D durch die ganze Dicke (auch durch die Waben-Haut)
    for (s = sl3)
      translate([s[0], s[1], -1]) lslot(s[2], s[3], t + 2);
    // Geschlossene Taschen an der Oberkante fuer die Zapfen der Wand (bzw. der Rack-Platte) darueber:
    // pocket_w breit und mittig in der Wanddicke, an beiden Wandflaechen bleibt Material stehen.
    for (tp = tp3)
      translate([tp - tenon_l / 2 - fit_tenon / 2, h - notch_h, (t - pocket_w) / 2])
        cube([tenon_l + fit_tenon, notch_h + 1, pocket_w]);
  }
}

// ======================================================================
//  Kabel-Langloecher in der rechten Seitenwand (Wand-Koordinaten in
//  Drucklage: x entlang der Wand, y = Hoehe ueber der Wand-Unterkante).
// ======================================================================
// Waagerechte Langloecher als [Mitte x (Kasten-y), Mitte y (Hoehe), Breite, Hoehe] - gleichmaessig zwischen
// vorn und hinten verteilt, alle mittig in der Wandhoehe (Mitte pw_h / 2)
function cable_slot_list() =
  let (n = len(cable_slots_list), g = (cable_y1 - cable_y0 - cable_len(n - 1)) / (n + 1))
    [for (k = [0 : n - 1])
      [cable_y0 + g + cable_len(k - 1) + k * g + cable_slots_list[k][0] / 2, pw_h / 2,
       cable_slots_list[k][0], cable_slots_list[k][1]]];

// ======================================================================
//  Die einzelnen Waende (Wand-Koordinaten; Drucklage = *_p). Alle Waende haben
//  Zapfen an der Unterkante und Taschen an der Oberkante; die Netzteil-Waende
//  tragen dasselbe flaechige Wabenmuster (bei 45 mm drei Reihen). Die Kabel-
//  Wand ist eine normale Wabenwand, in die die Langloecher mittig gestanzt
//  sind (siehe psu_wall_cable).
// ======================================================================
module wall_back()       { wall(base_w - 2 * rim_w, dw_h, wall, tp_long_o, true); }          // Schubladen-Kasten, hinten
// Schubladen-Kasten, links/rechts - mit Schiene (bei Rollen oder Auszugssperre) und Anschlagblock
// (Auszugssperre) auf der Innenflaeche = Oberseite in Drucklage; Wand-Koordinaten, siehe wall).
// Schiene: Wand-y = rail_z - plate_t (Station z - Plattendicke), ueber die ganze Laenge. Anschlagblock:
// Wand-x bis stop_x1, Wand-y ab stop_y0 (faengt die Fanglasche des Schubladen-Bodens, beginnt an der Platten-Oberseite).
// r = true: rechtes Teil - Spiegelbild des linken Teils bei gleichen Wand-Koordinaten (Aussenflaeche z = 0,
// Haut oben): Zapfen, Taschen und Anschlagblock werden von hinten gezaehlt (x -> L - x). Im Zusammenbau
// wird es starr montiert (stand_right) und trifft damit dieselben Positionen wie das linke Teil.
// Die rechten Waende muessen eigene Druckteile sein: Zapfen, Anschlagblock und Gabeln liegen nicht
// symmetrisch zur Wandmitte - ein nur gedrehtes zweites Exemplar des linken Teils wuerde nicht passen.
function rail_avoid() =
  let (L = side_open)
    concat(with_rails ? [[-1, rail_z - plate_t - 1, L + 1, rail_z - plate_t + rail_h + 1]] : [],   // Schiene: kein zusaetzlicher Rand, das Zell-Mass hex_t reicht
           with_stop  ? grow([[stop_x1 - stop_len, stop_y0, stop_x1, stop_y0 + stop_h]], 1.5) : []);
module wall_side_dir(r = false) {
  L  = side_open;
  rail_l = base_d - 2 * rim_w - wall - chan_slack;   // bis 0,3 mm vor der Rueckwand-Innenflaeche
  // Wabenfeld bis notch_h + hex_t (5 mm) unter die Wand-Oberkante: so traegt die Wand 11 statt 10 Reihen
  // (oberste Reihe 85,3 mm ueber der Unterkante, 11,7 mm Rand unter der Wand-Oberkante). Die Taschen an
  // der Oberkante bleiben frei (avoid in wall); Schiene und Anschlagblock bleiben ausgespart (rail_avoid).
  hex_area = [hex_border, hex_border, L - hex_border, dw_h - notch_h - hex_t];
  union() {
    wall(L, dw_h, wall, tp_side_o, false, [], true, hex_area, rail_avoid(), r);
    if (with_rails)
      translate([r ? L - rail_l : 0, rail_z - plate_t, wall]) cube([rail_l, rail_h, rail_w]);       // Schiene, endet vor der Rueckwand
    if (with_stop)
      translate([r ? L - stop_x1 : stop_x1 - stop_len, stop_y0, wall]) cube([stop_len, stop_h, rail_w]);   // Anschlagblock
  }
}
module wall_side()            { wall_side_dir(false); }                                 // linke Seitenwand
module wall_side_r()          { wall_side_dir(true); }                                  // rechte Seitenwand (Spiegelbild)
// Die vier Netzteil-Waende tragen wie alle Waende geschlossene Taschen an der Oberkante
// (Standard deck_pocket_w) fuer die schmalen Zapfen der Rack-Platte bzw. der Wand darueber.
module psu_wall_fb()     { wall(base_w - 2 * rim_w, pw_h, wall, tp_long_o, true); }          // Netzteil-Kasten, vorn/hinten
module psu_wall_side()   { wall(side_closed, pw_h, wall, tp_side_c); }                // Netzteil-Kasten, links
// Breite der massiven Umrandung um jedes Kabel-Langloch: so weit steht die ovale Oeffnung rundum
// in massivem Material, bevor die Waben beginnen (2 mm = etwas mehr als ein Wabensteg)
cable_frame = 2;
module psu_wall_cable() {
  L = side_closed;
  // Druckteil = Spiegelbild der Wand (rechte Seite, mir = true, siehe wall): Die Langloecher liegen
  // gespiegelt (von hinten gezaehlt) - das C7-Loch steht am Teilanfang und im Zusammenbau hinten.
  // Die Wand ist eine ganz normale, flaechige Wabenwand wie die linke (volle Flaeche, Rand
  // hex_border, bei 45 mm drei Reihen); um jedes mittige Langloch liegt ein massiver Rahmen
  // (slot_frame), damit die ovale Oeffnung in der Wabenwand klar erkennbar bleibt.
  wall(L, pw_h, wall, tp_side_c, false,
       [for (s = cable_slot_list()) [s[0] - yf_closed, s[1], s[2], s[3]]], true, [], [], true, 1.5, cable_frame);   // Netzteil-Kasten, rechts (Kabel)
}

// ======================================================================
//  Fin in Drucklage: Blatt x = 0..fin_len, y = fin_base_h..fin_base_h+h, z = 0..fin_t;
//  Fuss: fin_tabs Spalten x = fin_tab_x(k)..+fin_tab_l, je Spalte fin_ribs schmale
//  Rippen (x = fin_rib_x(j)..+fin_rib_w, Laenge fin_foot_d in z, Hoehe fin_foot_h) auf
//  dem Druckbett, darueber eine Fussplatte (y = fin_foot_h..fin_base_h + fin_overlap,
//  z = 0..fin_foot_d) auf dem Deck. Im Rack stecken die Rippen in den durchgehenden
//  Rillen der oberen Rack-Schicht (fin_rib_w + fit breit, volle Rack-Tiefe); die
//  Fussplatten liegen auf der Deck-Oberseite auf. In Einbaulage laufen die Rippen
//  in y (vorn-hinten), der Fin ist entlang der Rillen frei verschiebbar.
//  Rundungen: Die beiden oberen Ecken des Blattes (Seitenprofil) sind mit
//  fin_r abgerundet, seine obere Kante und die Stirnkanten mit fin_er
//  (volle Rundung = halbe Fin-Staerke). Die Unterkante bleibt scharf.
// ======================================================================
// Punkte des um re verkleinerten Seitenprofils (Mittellinie der Kanten-Rundung),
// Unterkante bleibt auf y = 0 (Auflage)
function fin_profile(L, h, rr0, re, n = 8) =
  let (rr = max(rr0, re), R = rr - re, m = R > 0.01 ? n : 0, q = 90 / max(m, 1), cy = h - rr)
    concat([[re, 0], [L - re, 0]],
           m > 0 ? [for (k = [0 : m]) [L - rr + R * cos(k * q), cy + R * sin(k * q)]] : [[L - re, cy]],
           m > 0 ? [for (k = [0 : m]) [rr - R * sin(k * q),     cy + R * cos(k * q)]] : [[re, cy]]);

// Fin-Blatt mit runden Kanten (nur einfache Grundkoerper): Kern, Rohre an den
// Stirnkanten und der Oberkante, Viertel-Ringe an den runden oberen Ecken.
// Die Unterkante bleibt scharf und voll dick - mit ihr steht der Fin auf der Platte.
// Ein optionaler 2D-Nachfolger (hex_2d) wird vor dem Extrudieren aus dem Kern geschnitten.
// skin_top: Seite der Waben-Haut (siehe core) - true = z = fin_t (Rueckseite im Rack).
module fin_blade(L, h, t, rr, re, skin_top = true) {
  if (re > 0.01) {
    rr = max(rr, re);                                            // Eckzentren = Ecken des verkleinerten Grundrisses
    R  = rr - re;
    cy = h - rr;
    core(fin_profile(L, h, rr, re), t, skin_top) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
    tube_y(re, 0, cy, re, t / 2);                                   // Stirnkanten
    tube_y(re, 0, cy, L - re, t / 2);
    tube_x(re, rr, L - rr, h - re, t / 2);                          // Oberkante
    if (R > 0.01) { torus_seg(R, re, rr, cy, t / 2, 90); torus_seg(R, re, L - rr, cy, t / 2, 0); }
    else { translate([rr, cy, t / 2]) sphere(d = t, $fn = 12); translate([L - rr, cy, t / 2]) sphere(d = t, $fn = 12); }
  } else
    core(fin_profile(L, h, rr, 0), t, skin_top) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
}

// Querschnitt des Kabelhalter-Koerpers (2D, Ring-Mitte im Ursprung): Kreis mit flachem, abgerundetem
// Kopf nach +y (Oeffnungsseite); die beiden Lippen des Schlitzes sitzen am Kopf.
module fin_clip_body_2d() {
  ri = fin_holder_d / 2;
  ro = ri + fin_holder_wall;
  hull() {
    circle(d = 2 * ro, $fn = 72);
    translate([-(ro - 1), ro - 1]) circle(d = 2, $fn = 24);
    translate([ro - 1, ro - 1]) circle(d = 2, $fn = 24);
  }
}
// Ausschnitt: Kabelkanal und Schlitz nach +y. Die Schlitzweite fin_holder_neck ist kleiner als der Kanal:
// das Kabel schnappt zwischen den Lippen ein.
module fin_clip_cut_2d() {
  ri = fin_holder_d / 2;
  ro = ri + fin_holder_wall;
  union() {
    circle(d = 2 * ri, $fn = 72);
    translate([-fin_holder_neck / 2, 0]) square([fin_holder_neck, ro + 1]);
  }
}
// Ring-Koerper (body = true) oder Ausschnitt (false) entlang der Drucklage-x (Laenge len):
// 2D-x (Blattdicke) -> Drucklage z, 2D-y (Hoehe, Oeffnung nach oben) -> Drucklage y.
module fin_clip_extrude(len, body) {
  rotate([90, 0, 90]) linear_extrude(len) rotate(-90) if (body) fin_clip_body_2d(); else fin_clip_cut_2d();
}
// Position des Halters in Drucklage (alle Fins gleich): x des Halter-Anfangs, Ring-Mitte (y, z)
function fin_holder_xc0() = base_w - fin_x0 - fin_holder_x0 - fin_holder_len;   // Einbaulage x = fin_holder_x0 .. + fin_holder_len (rechts)
// Ring-Koerper an seiner Position (fuer den Test holder_pad)
module fin_ring_body(h, shift = 0) { translate([fin_holder_xc0(), fin_holder_yc(h), fin_holder_zc(shift)]) fin_clip_extrude(fin_holder_len, true); }

// Fin in Drucklage mit Kabelhalter oben auf der Oberkante am rechten Ende (Einbaulage), laengs zur Fin
// (Drucklage z = fin_t = Rueckseite in Einbaulage), Kanal parallel zur Fin-Laenge, Oeffnung nach oben.
// shift: Versatz des Halters nach hinten (Geraet lehnt an der Fin-Oberkante, siehe fin_holder_shift).
// ring = false: nur Blatt und Sattel (Pruefung der Verankerung).
module fin(h, ring = true, shift = 0) {
  ro  = fin_holder_ro();
  re  = round_edges ? min(fin_er, fin_t / 2) : 0;                // Kanten-Rundung des Blattes (wie fin_blade)
  xc0 = fin_holder_xc0();
  yc  = fin_holder_yc(h);
  zc  = fin_holder_zc(shift);
  difference() {
    union() {
      // Waben im Blatt (2D im Kern), Bereich fin_foot..h - fin_cap ueber der Blatt-Unterkante
      translate([0, fin_base_h, 0]) fin_blade(fin_len, h, fin_t, fin_r, re) {
        if (hex_cut && h - fin_foot - fin_cap > hex_c + 2 * hex_t)
          hex_2d(hex_border, fin_len - hex_border, fin_foot, h - fin_cap);
      }
      for (k = [0 : fin_tabs - 1]) {                                           // Fuss je Spalte: Fussplatte + schmale Rippen
        x0 = fin_tab_x(k);
        // Fussplatte um fin_overlap ueber fin_base_h hinaus, damit sie das Blatt ueberlappt (eine geschlossene Schale)
        translate([x0, fin_foot_h, 0]) cube([fin_tab_l, fin_flange_t + fin_overlap, fin_foot_d]);
        // drei schmale Rippen nebeneinander, in Drucklage entlang z (Fusstiefe 12 mm);
        // fin_rib_embed verbindet sie voll mit der Fussplatte, fin_rib_inset haelt die
        // Stirnkanten der Rippen von den Fussplatten-Stirnkanten frei
        for (j = [0 : fin_ribs - 1])
          translate([x0 + fin_rib_x(j), 0, fin_rib_inset])
            cube([fin_rib_w, fin_foot_h + fin_rib_embed, fin_foot_d - 2 * fin_rib_inset]);
      }
      if (with_holder) {
        // Sattel in der Blattebene: fuellt die Waben unter dem Ring und verbindet den Ring mit dem
        // Blatt (bis zur Ring-Mitte), laeuft ueber das Blattende hinaus (Nase unter dem Ring).
        // Er folgt dem Versatz des Rings (shift), damit seine Vorderseite hinter der Rueckflaeche
        // eines an der Fin-Oberkante lehnenden Geraets bleibt.
        translate([xc0, yc - ro, shift]) cube([fin_holder_len, ro, fin_t]);
        // Ring: sitzt auf der Fin-Oberkante, Oeffnung nach oben
        if (ring) fin_ring_body(h, shift);
      }
    }
    // Kabelkanal und Schlitz
    if (with_holder && ring)
      translate([xc0 - 1, yc, zc]) fin_clip_extrude(fin_holder_len + 2, false);
  }
}
module fin_std()  { fin(fin_h, shift = fin_holder_shift_std()); }
module fin_tab()  { fin(fin_h_tab, shift = fin_holder_shift_tab()); }
// Fin hinter Fach i - 1 in Drucklage: hinter einem Tablet-Fach hoch (fin_rear), sonst Standard-Fin (fin)
module fin_i(i)   { fin(fin_h_i(i), shift = fin_holder_shift(i)); }
// Hoehe des Fin-Druckteils in Drucklage (mit Halter oberhalb der Fin-Oberkante) - Platzbedarf im Layout
function fin_part_h(h) = fin_base_h + h + (with_holder ? fin_holder_top() : 0);

// ======================================================================
//  Schublade (Schubladen-Koordinaten: x wie Kasten, Blende y = 0..4,
//  Korpus y = 4..194, Boden z = 0..3). Alle Teile in Drucklage.
// ======================================================================
// Griff der Blende: Leiste auf der Vorderseite (Drucklage z ab panel_t), Laenge entlang X.
// Querschnitt (Y/Z): Rechteck in voller Breite (handle_h) von der Blende bis zur Mitte der
// Front-Rundung, davor ein Halbkreis (Radius halbe Griffhoehe) - an der Blende steht der
// Griff mit scharfer Kante (keine Rundung zur Blendenflaeche). In der Draufsicht runde Enden.
// Zusammengesetzt aus Grundkoerpern (Kern, Rohre, Kugeln).
function handle_x0() = (panel_w - handle_w) / 2;
function handle_z1() = panel_t + handle_d - handle_h / 2;    // Mitte der Front-Rundung
function handle_rect() = [handle_x0() - 1.5, handle_y - handle_h / 2 - 1.5,
                          handle_x0() + handle_w + 1.5, handle_y + handle_h / 2 + 1.5];
module tube_z(r, z0, z1, x, y) { translate([x, y, z0]) rotate([0, 0, 180 / 24]) cylinder(r = tube_r(r, 24), h = z1 - z0, $fn = 24); }
module handle() {
  hr = handle_h / 2;
  x0 = handle_x0() + hr;
  x1 = handle_x0() + handle_w - hr;
  zb = panel_t - 1;                              // beginnt 1 mm in der Blende (verschmilzt mit ihr)
  z1 = handle_z1();
  translate([x0, handle_y - hr, zb]) cube([x1 - x0, 2 * hr, z1 - zb]);   // Kern: volle Breite, scharf an der Blende
  tube_x(hr, x0, x1, handle_y, z1);                                       // Rundung vorn
  for (x = [x0, x1]) {                                                    // runde Enden
    tube_z(hr, zb, z1, x, handle_y);
    translate([x, handle_y, z1]) sphere(d = handle_h, $fn = 24);
  }
}
// Blende 209 x 96 x 4: Vorderseite oben (z = 4), Rueckseite auf dem Bett.
// Taschen in der Rueckseite: zwei senkrechte fuer die Seitenwaende, eine waagrechte an der
// Unterkante des Bodens fuer dessen Feder (pk_d tief). Griffleiste auf der Vorderseite.
// Waben durchgehend (Oeffnungen zeigen nach vorn und hinten; mit Haut liegt sie unten).
module drawer_front() {
  pk  = lift - (with_rollers ? panel_gap : 0);          // Versatz der Taschen: Seitenwaende stehen so viel hoeher als die Blende
  yb  = lift - (with_rollers ? panel_gap : 0);         // Unterkante des Schubladen-Bodens in Blenden-Koordinaten
  xl  = dx0 - 0.5 - fit / 2;                            // Taschenanlage links (Blenden-x = Kasten-x - 0,5)
  xr  = dx0 + body_w - dwt - 0.5 - fit / 2;             // Taschenanfang rechts
  pockets = [[xl, d_front - fit / 2 + pk, xl + dwt + fit, body_h + fit / 2 + pk],      // Seitenwand links
             [xr, d_front - fit / 2 + pk, xr + dwt + fit, body_h + fit / 2 + pk],      // Seitenwand rechts
             [xl + dwt + fit, yb - fit / 2, xr, yb + dt + fit / 2]];                   // Feder des Bodens
  difference() {
    rbox(panel_w, panel_h, panel_t, corner_r, flat = true, skin_top = false) {
      if (hex_cut)
        hex_2d(hex_border, panel_w - hex_border, hex_border, panel_h - hex_border,
               concat(grow(pockets, 1.5), [handle_rect()]));
    }
    for (p = pockets)                                                  // Taschen in der Rueckseite
      translate([p[0], p[1], -1]) cube([p[2] - p[0], p[3] - p[1], pk_d + 1]);
  }
  handle();
}

// Boden body_w x body_d x 3 mit Nut auf der Oberseite (links, rechts, hinten) und Feder an der
// Vorderkante (liegt in der Tasche der Blende: der Boden steckt in der Blende, nichts ist nur
// angeklebt). Mit Rollen: offene Schlitze an den Seitenraendern fuer die Gabeln der Seitenwaende
// und Fanglaschen an den hinteren Ecken (Auszugssperre gegen die Anschlagbloecke).
module drawer_bottom() {
  difference() {
    union() {
      rbox(body_w, body_d, dt, 3, edges = no_round) {
        if (hex_cut) hex_2d(hex_border, body_w - hex_border, hex_border, body_d - hex_border);
      }
      // Feder: in der Ebene des Bodens, reicht (pk_d - fit) vor die Vorderkante in die Blendentasche,
      // zwischen den Seitenwaenden (je fit Luft)
      translate([dwt + fit, -(pk_d - fit), 0]) cube([body_w - 2 * dwt - 2 * fit, pk_d - fit + 1, dt]);
      if (with_stop)
        for (sx = [0, 1])                                                    // Fanglaschen
          translate([sx ? body_w : -catch_w, body_d - catch_len, 0]) cube([catch_w, catch_len, dt]);
    }
    translate([0, 0, dt - chan_d]) {
      cube([dchan_w, body_d, chan_d + 1]);                                         // links
      translate([body_w - dchan_w, 0, 0]) cube([dchan_w, body_d, chan_d + 1]);      // rechts
      translate([0, body_d - dchan_w, 0]) cube([body_w, dchan_w, chan_d + 1]);     // hinten
    }
    if (with_rollers)
      for (ry = roller_y, sx = [0, 1])                                              // Gabel-Schlitze
        translate([sx ? body_w - dwt - fit / 2 : -1, ry - panel_t - fork_w / 2 - fit / 2, -1])
          cube([dwt + fit / 2 + 1, fork_w + fit, dt + 2]);
  }
}

// Seitenwand dside_len x d_h x 3 (Aussenflaeche z = 0; Drucklage gewendet mit der Haut auf dem Druckbett: drawer_side_p).
// Mit Rollen: zwei Gabeln (mitgedruckt, in der Wandebene) unter der Unterkante mit Loch
// fuer die Rollen-Nabe; die Rollen-Mitte liegt fork_cy unter der Unterkante (Hoehe).
// r = true: rechtes Teil (Spiegelbild des linken Teils, gleiche Wand-Koordinaten: Aussenflaeche z = 0, Haut
// oben) - die Gabeln werden von hinten gezaehlt und das Wabenmuster gespiegelt (der Grundriss mit seiner
// Rundung ist achsensymmetrisch und bleibt unangetastet). Im Zusammenbau starr montiert (drawer_right_placed).
module drawer_side_dir(r = false) {
  fx = [for (ry = roller_y) r ? dside_len - (ry - d_front) : ry - d_front];   // Gabel-Mitten (Tiefenrichtung)
  difference() {
    union() {
      rbox(dside_len, d_h, dwt, 3, edges = top_round) {
        if (hex_cut) {
          if (r) mirror([1, 0, 0]) translate([-dside_len, 0, 0]) hex_2d(hex_border, dside_len - hex_border, hex_border, d_h - hex_border);
          else hex_2d(hex_border, dside_len - hex_border, hex_border, d_h - hex_border);
        }
      }
      if (with_rollers)
        for (x = fx)
          translate([x, 0, 0]) linear_extrude(dwt)
            hull() {
              for (sx = [-1, 1]) translate([sx * (fork_w / 2 - 3), -fork_drop + 3]) circle(3);
              translate([-fork_w / 2, 0]) square([fork_w, 0.5]);
            }
    }
    if (with_rollers)
      for (x = fx)
        translate([x, fork_cy, -1]) cylinder(d = fork_hole, h = dwt + 2);
  }
}
module drawer_side()      { drawer_side_dir(false); }                                  // linke Seitenwand
module drawer_side_r()    { drawer_side_dir(true); }                                   // rechte Seitenwand (Spiegelbild)

// Rueckwand 188 x 80 x 3 mit Ausklinkungen an den Enden (innen) fuer die Seitenwaende.
// Boden der Ausklinkung 0,3 mm unter der Mittelebene (siehe wall).
module drawer_back() {
  difference() {
    rbox(body_w, d_h, dwt, 3, edges = top_round) {
      if (hex_cut) hex_2d(hex_border, body_w - hex_border, hex_border, d_h - hex_border);
    }
    for (sx = [0, 1])
      translate([sx ? body_w - dwt - fit : -1, -1, dwt / 2 - 0.3])
        cube([dwt + fit + 1, d_h + 2, dwt + 1]);
  }
}

// ======================================================================
//  Rolle in Drucklage: Scheibe (roller_d x roller_t) auf dem Druckbett,
//  Nabe (hub_d, Bohrung hub_bore) nach oben, am Ende der Pilz (cap_d) mit
//  Anfasung. In der Schublade laeuft die Nabe im Gabelloch (fork_hole) der
//  Seitenwand; der Pilz hinter der Gabel haelt die Rolle. Die duenne
//  Nabenwand (0,8 mm) dehnt sich beim Einsetzen ueber den Pilz.
// ======================================================================
module roller() {
  h1 = roller_t + hub_len - cap_h - cap_ch;        // Beginn der Pilz-Anfasung
  difference() {
    union() {
      cylinder(d = roller_d, h = roller_t);                                  // Scheibe
      translate([0, 0, roller_t]) cylinder(d = hub_d, h = h1 - roller_t);     // Nabe
      translate([0, 0, h1]) cylinder(d1 = hub_d, d2 = cap_d, h = cap_ch);    // Pilz-Anfasung
      translate([0, 0, h1 + cap_ch]) cylinder(d = cap_d, h = cap_h);          // Pilzkopf
    }
    translate([0, 0, -1]) cylinder(d = hub_bore, h = roller_t + hub_len + 2);  // Bohrung (0,8 mm Wand)
  }
}

// ======================================================================
//  Geraete: stehen auf der langen Kante und lehnen nach hinten.
//  Vordere Unterkante an der Rueckseite des vorderen Fins, Rueckflaeche
//  auf der Oberkante des hinteren Fins.
// ======================================================================
function lean(D, hf, T, th = 0, n = 0) =
  (n > 25) ? th : lean(D, hf, T, atan((D - T * cos(th)) / hf), n + 1);

module device_at(i, d, z0) {
  hf = fin_h_i(i + 1);                          // Finhoehe hinter dem Fach (hoch hinter einem Tablet-Fach)
  th = lean(slots[i], hf, d[2]);                  // Neigungswinkel (lichte Fachbreite zwischen den Blaettern)
  y0 = fyr(i + 1) - hf * tan(th);               // y der unteren hinteren Kante
  translate([(base_w - d[0]) / 2, y0, z0])
    rotate([-th, 0, 0])
      translate([0, -d[2], 0])
        cube([d[0], d[2], d[1]]);
}

module devices(z0) {
  for (i = [0 : n_slots - 1]) {
    d = dev_dims(i < len(slot_dev) ? slot_dev[i] : "none");
    if (d[0] > 0) color("#3d4450") device_at(i, d, z0);
  }
}

// ======================================================================
//  Zusammenbau: Die Teile werden aus der Drucklage nur aufgestellt.
// ======================================================================
// Wand-Aufstellung: Aussenflaeche (Drucklage z = 0) zeigt nach aussen, im Plattenrand.
// hinten:  Aussenflaeche bei y = base_d - rim_w
// vorn:    Aussenflaeche bei y = rim_w   (Spiegelung der Staerke)
// links:   Aussenflaeche bei x = rim_w, Anfang bei Kasten-y = y0
// rechts:  Aussenflaeche bei x = base_w - rim_w, Anfang bei Kasten-y = y0. Das Teil ist das Spiegelbild
//          des linken (wall_side_r / psu_wall_cable, siehe wall mit mir = true) und wird starr montiert:
//          wie links aufgestellt, aber zusaetzlich um 180 Grad um seine Hoehenachse gedreht (rotate([0, 180, 0])) - Haut innen, Zapfen oben,
//          sein Anfang (x = 0) liegt hinten. L = Teil-Laenge (side_open bzw. side_closed).
module stand_back()        { translate([rim_w, base_d - rim_w, 0]) rotate([90, 0, 0]) children(); }
module stand_front()       { translate([rim_w, rim_w, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children(); }
module stand_left(y0)      { translate([rim_w, y0, 0]) rotate([0, 0, 90]) rotate([90, 0, 0]) children(); }
module stand_right(y0, L)    { translate([base_w - rim_w, y0, 0]) rotate([0, 0, 90]) rotate([90, 0, 0]) rotate([0, 180, 0]) translate([-L, 0, 0]) children(); }

// Waende eines Kastens, Wand-Unterkante bei z (Einzel-Module auch fuer Pruefskripte)
module wall_back_placed(z, closed)  { translate([0, 0, z]) stand_back()  { if (closed) psu_wall_fb(); else wall_back(); } }
module wall_front_placed(z, closed) { translate([0, 0, z]) stand_front() { if (closed) psu_wall_fb(); else wall_back(); } }
module wall_left_placed(z, closed)  { translate([0, 0, z]) stand_left(closed ? yf_closed : rim_w)  { if (closed) psu_wall_side(); else wall_side(); } }
module wall_right_placed(z, closed) { translate([0, 0, z]) stand_right(closed ? yf_closed : rim_w, closed ? side_closed : side_open) { if (closed) psu_wall_cable(); else wall_side_r(); } }
module walls_long(z, closed)  { wall_back_placed(z, closed); if (closed) wall_front_placed(z, closed); }   // vorn + hinten
module walls_sides(z, closed) { wall_left_placed(z, closed); wall_right_placed(z, closed); }            // links + rechts
module box_walls(z, closed)   { walls_long(z, closed); walls_sides(z, closed); }
// Wand-Unterkante einer Ebene mit Platten-Unterkante level_z: die Wand steht auf der Platten-Oberseite
function walls_z(level_z) = level_z + plate_t;
// Ebenen-Hoehen (Platten-Unterkante) fuer Zusammenbau und Pruefskripte
function drawer_level_z(k) = k * drawer_h;            // k-te Schubladen-Ebene (k ab 0)
function psu_level_z()    = drawer_levels * drawer_h; // Netzteil-Ebene
function rack_z()         = psu_level_z() + psu_h;    // Rack-Platte (Unterkante)
function plate_top(level_z) = level_z + plate_t;      // Platten-Oberseite
function rack_top(level_z)  = level_z + rack_t;        // Deck-Oberseite der Rack-Platte
// Einbaulage der Rack-Teile (Fins, Uhrenhalter): Fuss-Rippen unten (fit ueber dem Rillenboden),
// Fussplatten liegen auf der Deck-Oberseite (rack_z + rack_t).
function rack_parts_z(level_z) = level_z + plate_t + fit;
// Bodenplatte in Einbaulage bei level_z: ihre Oberseite liegt wie bei jeder Platte bei level_z + plate_t
module base_plate_at(z) { translate([0, 0, z + plate_t - base_t]) base_plate(); }

// Schubladen-Ebene: Bodenplatte (unterste Ebene) bzw. Platte + Waende (vorn offen)
module drawer_level(z, base = false) {
  lift = explode ? 25 : 0;
  color("#d3d9de") if (base) base_plate_at(z); else translate([0, 0, z]) plate();
  color("#c3cad1") translate([0, 0, lift]) box_walls(walls_z(z), false);
}

// Netzteil-Ebene: Bodenplatte + 4 Waende
module psu_level(z) {
  lift = explode ? 25 : 0;
  color("#d3d9de") translate([0, 0, z]) plate();
  color("#c3cad1") translate([0, 0, lift]) box_walls(walls_z(z), true);
}

// Rack: Platte + Fins (hinterstem Fin hoch)
module rack(z) {
  lift = explode ? 25 : 0;
  color("#d3d9de") translate([0, 0, z]) rack_plate();
  color("#c3cad1") translate([0, 0, lift]) rack_fins(z);                     // Rippen stecken in den Rillen, Fussplatten liegen auf dem Deck
}
// Alle Fins stehen gleich: Drucklage x = 0 (Halter-Ende) liegt in Einbaulage rechts, der Halter auf der Rueckseite.
// Ist watch_row gesetzt (1..n_slots+1), wird der Fin dieser Reihe weggelassen und durch die drei
// Uhrenhalter in den Schlitzen 0, 2 und 4 ersetzt.
module rack_fins(z) {
  zp = rack_parts_z(z);
  for (i = [0 : n_slots])
    if (watch_row <= 0 || i != watch_row - 1)
      translate([base_w - fin_x0, fyr(i), zp]) rotate([0, 0, 180]) rotate([90, 0, 0]) fin_i(i);
  if (watch_row > 0) watch_row_at(zp, watch_row - 1);
}
// Ein einzelner Fin in Einbaulage an frei gewaehlter y-Position (fuer den Test fin_free)
module fin_placed(y, z = rack_z(), h = fin_h, shift = 0) {
  translate([base_w - fin_x0, y, rack_parts_z(z)]) rotate([0, 0, 180]) rotate([90, 0, 0]) fin(h, shift = shift);
}

// Schublade im Zusammenbau (Blende liegt 4 mm vor dem Kasten)
module drawer_placed(z) {
  color("#b9c0c7") translate([0, 0, z]) drawer_assembly();
}
module drawer_front_placed(e = 0)  { translate([0.5, panel_t - e, with_rollers ? panel_gap : 0]) rotate([90, 0, 0]) drawer_front(); }   // Blende
module drawer_bottom_placed(e = 0) { translate([dx0, panel_t, lift - e]) drawer_bottom(); }                                           // Boden
module drawer_left_placed(e = 0)   { translate([dx0 - e, d_front, dz0 + lift]) rotate([0, 0, 90]) rotate([90, 0, 0]) drawer_side(); }                // links
module drawer_right_placed(e = 0)  { translate([dx0 + body_w + e, d_front, dz0 + lift]) rotate([0, 0, 90]) rotate([90, 0, 0]) rotate([0, 180, 0]) translate([-dside_len, 0, 0]) drawer_side_r(); }   // rechts (Spiegelbild, starr montiert)
module drawer_back_placed(e = 0)   { translate([dx0, panel_t + body_d + e, dz0 + lift]) rotate([90, 0, 0]) drawer_back(); }  // hinten
// Rolle in der Gabel (side = -1 links, +1 rechts): Scheibe innen neben der Gabel, Nabe durch das Gabelloch, Pilz aussen dahinter
module roller_placed(ry, side) {
  x0 = side < 0 ? dx0 + dwt + roller_gap + roller_t : dx0 + body_w - dwt - roller_gap - roller_t;
  translate([x0, ry, roller_cz - plate_t]) rotate([0, side < 0 ? -90 : 90, 0]) roller();
}
module rollers_placed() {
  if (with_rollers)
    for (ry = roller_y) {
      roller_placed(ry, -1);
      roller_placed(ry, 1);
    }
}
module drawer_assembly(e = 0) {
  drawer_front_placed(e);
  drawer_bottom_placed(e);
  drawer_left_placed(e);
  drawer_right_placed(e);
  drawer_back_placed(e);
  rollers_placed();
}
function drawer_z() = plate_t;                       // Schubladen-Unterkante im Kasten

// ======================================================================
//  Drucklage mit der Waben-Haut auf dem Druckbett (besseres Druckbild: die Haut
//  ist die erste Schicht, nichts wird ueber die offenen Zellen gedruckt).
//  Teile, deren Innenflaeche (Seite der Haut) keinen Aufbau traegt, werden zum
//  Drucken gewendet (180 Grad um die Laengsachse) - die Module *_p liefern jedes
//  Druckteil in Drucklage (output, layout). Im Zusammenbau liegt die Haut dadurch
//  weiterhin innen; die Geometrie der Teile und der Zusammenbau aendern sich nicht.
//  Nur bei wall_style = "honeycomb_skin" (skin_t > 0) werden die Teile gewendet,
//  deren Haut sonst oben laege; ohne Haut (Waben offen, massiv) bleiben sie in
//  Einbaulage. Ausnahme Rack-Platte: ihre Zapfen zeigen in Einbaulage nach unten
//  und muessen beim Druck nach oben zeigen - sie wird immer gewendet.
//  Gewendet: Platten (Waben-Haut oben), Rack-Platte (immer), Schubladen-Boden
//  (Nut = Vertiefung, Fanglaschen in der Plattenebene), Seitenwaende der
//  Schublade (Gabeln in der Wandebene), Netzteil-Waende links und rechts
//  (Langloecher durch), Kasten-Seitenwaende ohne Schiene und Anschlagblock
//  (with_rails = false). Die Blende liegt bereits mit der Haut unten.
//  Nicht gewendet: Bodenplatte (Taschen oben, Haut unten), Rueckwaende (Blatt-
//  Ausklinkung an den Enden innen: die Enden wuerden ueber dem Bett schweben),
//  Fins (Fuss und Kabelhalter ragen ueber die Blattflaeche), Kasten-Seitenwaende
//  mit Schiene und Anschlagblock.
//  bed_flip(ymax, t): ymax = groesste y-Koordinate des Teilkorpers, t = Staerke; das gewendete
//  Teil liegt bei y = 0 .. ymax - ymin, z = 0 .. t. Die Zapfen der Waende ragen in Wand-Koordinaten
//  unter die Unterkante (y < 0): zum Drucken werden alle Waende zunaechst um tenon_h verschoben
//  (Zapfen y = 0 .. tenon_h, Korper darueber) und erst danach gegebenenfalls gewendet.
// ======================================================================
module bed_flip(ymax, t) { if (skin_t > 0) translate([0, ymax, t]) rotate([180, 0, 0]) children(); else children(); }
module plate_p()             { bed_flip(base_d, plate_t) plate(); }
module base_plate_p()        { base_plate(); }                     // nicht wenden: Taschen oben, Haut unten
module drawer_bottom_p()     { bed_flip(body_d, dt) drawer_bottom(); }
module psu_wall_side_p()     { bed_flip(pw_h + tenon_h, wall) translate([0, tenon_h, 0]) psu_wall_side(); }
module psu_wall_cable_p()    { bed_flip(pw_h + tenon_h, wall) translate([0, tenon_h, 0]) psu_wall_cable(); }
module drawer_side_p()       { bed_flip(d_h, dwt) drawer_side(); }
module drawer_side_r_p()     { bed_flip(d_h, dwt) drawer_side_r(); }
module wall_side_p()         { if (with_rails) translate([0, tenon_h, 0]) wall_side();     else bed_flip(dw_h + tenon_h, wall) translate([0, tenon_h, 0]) wall_side(); }
module wall_side_r_p()       { if (with_rails) translate([0, tenon_h, 0]) wall_side_r(); else bed_flip(dw_h + tenon_h, wall) translate([0, tenon_h, 0]) wall_side_r(); }
// uebrige Druckteile: Drucklage = Teil-Koordinaten (Aufbau auf der Innenflaeche oder hinter dem Blatt)
// Rack-Platte: immer gewendet (Zapfen nach oben, Haut unten)
module rack_plate_p()        { translate([0, rack_d, rack_t]) rotate([180, 0, 0]) rack_plate(); }
// rack_plate_p ist die Drucklage; die Rillen laufen dort ebenfalls durchgehend (in y).
// uebrige Druckteile: Drucklage = Teil-Koordinaten (Aufbau auf der Innenflaeche oder hinter dem Blatt); Waende um tenon_h verschoben (Zapfen unter der Unterkante)
module wall_back_p()         { translate([0, tenon_h, 0]) wall_back(); }
module psu_wall_fb_p()       { translate([0, tenon_h, 0]) psu_wall_fb(); }
module drawer_front_p()      { drawer_front(); }
module drawer_back_p()       { drawer_back(); }
module fin_p()               { fin_std(); }
module fin_rear_p()          { fin_tab(); }
module roller_p()            { roller(); }
// Hoehe der Schubladen-Seitenwand in Drucklage (Gabeln ragen mit Rollen unter die Unterkante)
dside_ph = d_h + (with_rollers ? fork_drop : 0);

// Alle Druckteile in Drucklage, uebersichtlich nebeneinander (Teile-Uebersicht)
module layout() {
  g = 8;
  color("#d3d9de") {                                                       // Platten
    base_plate_p();
    translate([base_w + g, 0, 0]) plate_p();
    translate([2 * (base_w + g), 0, 0]) rack_plate_p();
  }
  color("#c3cad1") {                                                       // Waende Schubladen-Kasten
    translate([0, base_d + g, 0]) wall_back_p();
    translate([0, base_d + g + dw_h + tenon_h + g, 0]) wall_side_p();
    translate([0, base_d + 2 * (dw_h + tenon_h + g), 0]) wall_side_r_p();
  }
  y0 = base_d + 3 * (dw_h + tenon_h + g);
  color("#b9c0c7") {                                                       // Waende Netzteil-Kasten
    for (k = [0 : 3])
      translate([0, y0 + k * (pw_h + tenon_h + g), 0])
        if (k < 2) psu_wall_fb_p(); else if (k == 2) psu_wall_side_p(); else psu_wall_cable_p();
  }
  xb = base_w + g + fin_holder_nose;                                        // Platz fuer den Halter ueber dem Fin-Ende
  color("#c3cad1") {                                                       // Fins: Standard-Fins, dahinter die Tablet-Fins
    n_tab = len([for (i = [0 : n_slots]) if (fin_is_tab(i)) 1]);
    for (k = [0 : n_slots - n_tab]) translate([xb, base_d + g + k * (fin_part_h(fin_h) + g), 0]) fin_p();
    for (k = [0 : n_tab - 1]) translate([xb, base_d + g + (n_slots + 1 - n_tab) * (fin_part_h(fin_h) + g) + k * (fin_part_h(fin_h_tab) + g), 0]) fin_rear_p();
  }
  xc = xb + fin_len + g;
  color("#b9c0c7") {                                                       // Schublade (rechts neben den Fins)
    yc = base_d + g;                                                       // wie Waende und Fins erst hinter der Platten-Reihe
    yd0 = yc + body_d + g;                                                  // Blende
    yd1 = yd0 + panel_h + g;                                               // Rueckwand
    yd2 = yd1 + d_h + g;                                                   // Seitenwand links
    yd3 = yd2 + dside_ph + g;                                              // Seitenwand rechts (Gabeln oben)
    translate([xc, yc, 0]) drawer_bottom_p();
    translate([xc, yd0, 0]) drawer_front_p();
    translate([xc, yd1, 0]) drawer_back_p();
    translate([xc, yd2, 0]) drawer_side_p();
    translate([xc, yd3, 0]) drawer_side_r_p();
    if (with_rollers)
      for (i = [0 : 3])                                                     // Rollen
        translate([xc + dside_len + g + 12 + i * 18, yd3 + dside_ph + g + 10, 0]) roller_p();
  }
  color("#c3cad1")                                                         // Uhrenhalter (rechts neben der Schublade)
    for (m = [0 : len(watch_slots) - 1])
      translate([xc + body_w + g + watch_col_w / 2,
                 base_d + g + watch_col_d / 2 + m * (watch_col_d + g), 0]) watch(m + 1);
}

module assembly() {
  gap = explode ? 70 : 0;
  // Die Bodenplatte ragt um base_t - plate_t unter die Unterkante der ersten Ebene: der Stapel steht deshalb
  // auf z = 0, alle Ebenen-Hoehen (drawer_level_z, psu_level_z, rack_z) bleiben unveraendert.
  translate([0, 0, base_t - plate_t]) {
    for (k = [0 : drawer_levels - 1]) {
      zk = k * (drawer_h + gap);
      drawer_level(zk, k == 0);                           // unterste Ebene: Bodenplatte (darueber Platten)
      translate([0, -(panel_t - rim_w) - (explode ? 80 : 0), zk + plate_t]) drawer_placed(0);   // Blende stoesst an die Seitenwand-Enden (y = rim_w)
    }
    zp = drawer_levels * (drawer_h + gap);
    psu_level(zp);
    zr = zp + psu_h + gap;
    rack(zr);
    if (show_devices) {
      devices(zr + rack_t + fin_flange_t + fin_overlap);     // Geraete liegen auf den Fussplatten der Fins auf (1,22 mm ueber dem Deck)
      if (watch_row > 0) watch_demo_row(rack_parts_z(zr) + (explode ? 25 : 0), watch_row - 1);
    }
  }
}

// ======================================================================
//  Ausgabe: jedes Teil in Drucklage
// ======================================================================
n_std_fins = len([for (i = [0 : n_slots]) if (!fin_is_tab(i)) 1]);   // Standard-Fins (fin), inkl. hinterstem Fin ohne Tablet-Fach
n_tab_fins = n_slots + 1 - n_std_fins;                             // Fins hinter einem Tablet-Fach (fin_rear)
echo(str("Teil: ", part, "   Rack-Tiefe: ", rack_d, " mm (Box-Tiefe ", base_d, " mm)   Schubladen-Ebenen: ", drawer_levels,
         "   Waben: ", hex_cut ? (skin_t > 0 ? "mit Haut" : "offen") : "nein", "   Plattenrand: ", rim_w, " mm",
         "   Kabelhalter: ", with_holder ? str("ja, Innendurchmesser ", fin_holder_d, " mm") : "nein"));
echo(str("Stueckliste: Bodenplatte x1, Platte x", drawer_levels, ", Rack-Platte x1, Rueckwand Schubladen-Kasten x", drawer_levels,
         ", Seitenwand Schubladen-Kasten links x", drawer_levels, ", Seitenwand Schubladen-Kasten rechts (Spiegelbild) x", drawer_levels, ", Netzteil-Wand vorn/hinten x2, Netzteil-Wand links x1, Netzteil-Wand rechts x1,",
         " Fin Standard x", n_std_fins, ", Fin hinter Tablet-Fach x", n_tab_fins, ", Blende x", drawer_levels, ", Boden Schublade x", drawer_levels,
         ", Seitenwand Schublade links x", drawer_levels, ", Seitenwand Schublade rechts (Spiegelbild) x", drawer_levels, ", Rueckwand Schublade x", drawer_levels, ", Rolle x", with_rollers ? 4 * drawer_levels : 0));
echo(str("Uhrenhalter (optional, je 1): watch_galaxy, watch_withings, watch_xplora - je ein Rillen-Fuss (10 x 12 mm, 3 durchgehende Rippen), Saeule 52 x 32 mm (Band umlaufend, geschlossen von oben aufgelegt), Puck vorn offen",
         watch_row > 0 ? str("; montiert in Fin-Reihe ", watch_row, " (Spalten 1, 3, 5 statt Fin)") : " (watch_row = 0: nicht montiert)"));
echo("Rillen: 5 Spalten x 3 schmale Rillen (2,1 mm breit) durchgehend von vorn nach hinten - Fins/Uhrenhalter entlang y frei steckbar");
if (rack_d > base_d + fin_foot_d + rack_t / 2 + 1)
  echo(str("Hinweis: Das Rack ist mit ", rack_d, " mm tiefer als die Box (", base_d, " mm) - base_d erhoehen, sonst ragt die Rack-Platte hinten ueber die Box."));

module output() {
  if (part == "base_plate")        color("#d3d9de") base_plate_p();
  else if (part == "plate")          color("#d3d9de") plate_p();
  else if (part == "rack_plate")   color("#d3d9de") rack_plate_p();
  else if (part == "wall_back")    color("#c3cad1") wall_back_p();
  else if (part == "wall_side")    color("#c3cad1") wall_side_p();
  else if (part == "wall_side_r")  color("#c3cad1") wall_side_r_p();
  else if (part == "psu_wall_fb")  color("#c3cad1") psu_wall_fb_p();
  else if (part == "psu_wall_side") color("#c3cad1") psu_wall_side_p();
  else if (part == "psu_wall_cable") color("#c3cad1") psu_wall_cable_p();
  else if (part == "fin")          color("#c3cad1") fin_p();
  else if (part == "fin_rear")     color("#c3cad1") fin_rear_p();
  else if (part == "watch_galaxy") color("#c3cad1") watch(1);
  else if (part == "watch_withings") color("#c3cad1") watch(2);
  else if (part == "watch_xplora") color("#c3cad1") watch(3);
  else if (part == "drawer_front") color("#b9c0c7") drawer_front_p();
  else if (part == "drawer_bottom") color("#b9c0c7") drawer_bottom_p();
  else if (part == "drawer_side")  color("#b9c0c7") drawer_side_p();
  else if (part == "drawer_side_r") color("#b9c0c7") drawer_side_r_p();
  else if (part == "drawer_back")  color("#b9c0c7") drawer_back_p();
  else if (part == "roller")       color("#b9c0c7") roller_p();

  else if (part == "layout")        layout();
  else if (part == "drawer_exploded") drawer_assembly(40);
  else if (part == "rack_only")     rack(0);
  else if (part == "psu_only")      psu_level(0);
  else if (part == "drawer_level_only") drawer_level(0);
  else                             assembly();
}

// Zusammenbau als Vorschau fuer den MakerWorld Parametric Model Maker (nur Vorschau, kein Druckteil)
module mw_assembly_view() { assembly(); }

// Ausgabe (Pruefskripte setzen no_output = 1 vor dem include). Schnittansicht: alles vor der Ebene y = cut_y entfernen
if (is_undef(no_output)) {
  if (cut_y > 0) intersection() {
    output();
    translate([-1, cut_y, -1]) cube([base_w + 2, base_d, 500]);
  } else output();
}
